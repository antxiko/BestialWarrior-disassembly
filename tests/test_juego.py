"""Lo que solo se ve ejecutando el juego. Hace falta la BIOS de un MSX1 (MSX_BIOS); sin ella, fallan."""
import os
import random
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import secretos as S  # noqa: E402
import sonidos  # noqa: E402
import z80run  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import Partida  # noqa: E402


class Emulador(unittest.TestCase):
    def test_los_dos_z80_dan_lo_mismo(self):
        """El de C y el de Python (tools/z80run.py), con siete rutinas del juego y entradas al azar con semilla fija."""
        a, b, r = Partida().empieza(), z80run.Z80(), random.Random(1989)
        a.z.iff = 0
        for d in (0x84E1, 0x8561, 0x857A, 0x85A3, 0x85F5, 0x8654, 0xB423):
            for _ in range(60):
                hl, bc, de = r.randrange(65536), r.randrange(65536), r.randrange(65536)
                a.mem[0x85D2], a.mem[0x717D], a.mem[0x741D] = r.randrange(256), r.randrange(256), r.randrange(256)
                b.mem[:] = bytes(a.mem)
                b.hl, b.bc, b.de, b.a = hl, bc, de, hl & 255
                b.sp = a.z.sp - 2
                b.mem[b.sp], b.mem[b.sp + 1] = 0xF6, 0xFF
                a.llama(d, a=hl & 255, hl=hl, bc=bc, de=de)
                b.corre_hasta(d, 0xFFF6)
                z = a.z
                self.assertEqual((z.a, z.b, z.c, z.d, z.e, z.h, z.l), (b.a, b.b, b.c, b.d, b.e, b.h, b.l), hex(d))

    def test_la_carga_deja_el_juego_donde_dice_formatos(self):
        g = Maquina().carga()
        self.assertEqual([a for a in range(0x1800, 0x8000) if g.mem[a] != F.M.b(a) and not 0x4000 <= a < 0x4010], [])
        self.assertEqual(bytes(g.mem[0x84D0:0xDAC0]), F.M.m(0x84D0, 0x55F0))
        self.assertEqual(bytes(g.mem[0:0x178E]), bytes(g.rom[0:0x178E]))          # la copia de la BIOS

    def test_al_buscar_ram_se_pisan_dos_letras(self):
        g = Maquina().carga()
        g.hasta_pc(0x89EE)
        self.assertEqual([a for a in range(0x4010, 0x41D8) if g.mem[a] != F.M.b(a)], [])
        self.assertEqual(bytes(g.mem[0x4000:0x4008]), bytes(8))
        self.assertNotEqual(bytes(g.mem[0x4008:0x4010]), F.M.m(0x4008, 8))


class Dibujos(unittest.TestCase):
    def test_pantallas(self):
        self.assertEqual(coteja.portada(), 0)
        self.assertEqual(coteja.menus(), [0, 0, 0])


class Jugado(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.r = coteja.ruta()

    def test_cada_pantalla_dibujada_desde_la_cinta(self):
        self.assertEqual(self.r["distintos"], 0)
        self.assertGreater(self.r["cotejos"], CUANTAS)

    def test_el_juego_se_acaba_solo_con_las_teclas(self):
        self.assertTrue(self.r["ganada"])
        self.assertEqual(self.r["perdidas"], 0)
        self.assertEqual(len(self.r["sectores"]), 4)


class Secretos(unittest.TestCase):
    def test_colores_demasiado_deprisa(self):
        """Solo al cambiar de sala, y solo en los ocho out de 0x9BEF."""
        cambio, resto = S.vram_deprisa()
        self.assertEqual(resto, {})
        self.assertTrue(cambio and all(0x9BEF <= a <= 0x9C04 for a in cambio))
        self.assertGreater(sum(cambio.values()), 1000)

    def test_el_record_se_pierde(self):
        (p1, tras1, luego1), (_p2, _t2, _l2) = S.record()
        self.assertGreater(p1, 0)
        self.assertEqual((tras1, luego1), (p1, 0))

    def test_el_canal_b_no_da_tono(self):
        self.assertEqual(S.canal_b(), {"cae_andante": {(1, 0)}, "golpe_andante": {(0, 0)}})

    def test_la_sala_secreta(self):
        self.assertEqual(S.sala_secreta(), ([0x5A, 0x5B], 4, 5))

    def test_ritmo(self):
        self.assertEqual(S.ritmo(), [16.7, 15.0])

    def test_en_pausa_no_se_aborta(self):
        self.assertEqual(S.pausa_y_abortar(), (1, True))

    def test_lo_que_quita_cada_cosa(self):
        self.assertEqual(S.golpes(), [11, 31, 3])


class Sonidos(unittest.TestCase):
    def test_listas(self):
        d = {n: tuple(sorted(sonidos.sonido(n)[1].items())) for n in sonidos.SONIDOS}
        self.assertEqual(d["cae_jefe"], (("B", 0x75DD), ("C", 0x761A)))
        self.assertEqual({a for v in d.values() for _c, a in v}, {0x7530, 0x754B, 0x7564, 0x757D, 0x7596, 0x75B7, 0x75CC, 0x75DD, 0x761A, 0x765B, 0x7664, 0x7677})
        self.assertEqual(len(d), 14)


CUANTAS = 6900

if __name__ == "__main__":
    unittest.main()
