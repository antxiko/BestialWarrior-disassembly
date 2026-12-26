"""Lo que se puede comprobar con los listados y la cinta, sin ejecutar el juego. Solo la biblioteca de Python."""
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import fuente  # noqa: E402
import monta_cinta as MC  # noqa: E402

M = F.M
MODS = ("portada", "mapas", "enemigos", "marco", "juego")
# codigo al que no llega nadie: ni un salto ni una palabra de la cinta que no sea casualidad
HUERFANAS = {0x858A: [], 0x85D4: [0xAEDD], 0x8F7C: [], 0x900C: [], 0x90C0: [], 0x93A6: [], 0xBCBD: [], 0xBD08: []}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def asm(m):
    return lee("src", m + ".asm")


def instrucciones(m):
    """(direccion, texto, comentario) de cada linea de codigo."""
    r = []
    for ln in asm(m).splitlines():
        x = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})\b\s*(;.*)?$", ln)
        if x and not re.match(r"def[bwm]\s.*;\s*$", x.group(1)):
            r.append((int(x.group(2), 16), x.group(1), x.group(3) or ""))
    return r


class Cinta(unittest.TestCase):
    def test_sha_de_la_cinta(self):
        with open(os.path.join(RAIZ, "bestial.tsx"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), MC.SHA)

    def test_los_listados_rehacen_la_cinta(self):
        d = os.path.join(RAIZ, "work", "prueba")
        os.makedirs(d, exist_ok=True)
        pasmo = shutil.which("pasmo") or os.path.expanduser("~/AppData/Local/Programs/pasmo/pasmo.exe")
        for m in MODS:
            subprocess.run([pasmo, "--bin", os.path.join(RAIZ, "src", m + ".asm"), os.path.join(d, m + ".bin")], check=True, capture_output=True)
        self.assertEqual(hashlib.sha256(MC.monta(d)).hexdigest(), MC.SHA)

    def test_cabeceras(self):
        c = [struct.unpack("<HHH", F.lee(n)[:6]) for n in range(5)]
        self.assertEqual(c, [(0xB3B0, 0xD8CB, 0xB3B0), (0x8E20, 0xCE1F, 0x8E20), (0xA620, 0xCE1F, 0xA620), (0xB3B0, 0xCEAF, 0xB3B0), (0x84D0, 0xDABF, 0x84D0)])

    def test_el_cargador(self):
        with open(os.path.join(RAIZ, "src", "cargador.bas"), "rb") as f:
            t = f.read().rstrip(b"\x1a").decode("ascii").split("\r\n")
        self.assertEqual(t[0], "10 CLEAR 200,33999!:COLOR 0,0,0:SCREEN2")
        self.assertEqual(t[-2], "130 DEFUSR1=35000!:A=USR1(0)")
        self.assertEqual(sum('BLOAD"cas:' in x for x in t), 5)

    def test_la_tsx_dice_cual_es_el_fallo(self):
        b = json.loads(lee("src", "cinta.json"))["blocks"]
        info = next(x["info"] for x in b if x["id"] == 0x32)
        self.assertIn("BUG: too fast access to VRAM on MSX1. Graphical corruption.", info)
        self.assertIn("Zeus Soft", info)


class Listado(unittest.TestCase):
    def test_medio_listado_comentado(self):
        i = instrucciones("juego")
        self.assertGreater(len(i), 6300)
        self.assertGreaterEqual(sum(1 for x in i if x[2]) / len(i), 0.5)

    def test_segunda_linea(self):
        for m in MODS:
            self.assertRegex(asm(m).splitlines()[1], r"^; BESTIAL WARRIOR - MSX \(Dinamic\) - \w")

    def test_rutinas_llamadas_con_nombre(self):
        for m in MODS:
            self.assertEqual(re.findall(r"^\tcall (?:\w+,)?(L_[0-9A-F]{4})", asm(m), re.M), [], m)

    def test_ni_un_byte_sin_explicar(self):
        for m in MODS:
            self.assertNotIn("sin identificar", asm(m), m)

    def test_solo_estan_los_cinco_listados(self):
        self.assertEqual(sorted(f for f in os.listdir(os.path.join(RAIZ, "src")) if f.endswith(".asm")), sorted(m + ".asm" for m in MODS))

    def test_nadie_llega_a_lo_que_se_da_por_muerto(self):
        prog = M.m(0x84D0, 0xCB52 - 0x84D0)
        for h, casuales in HUERFANAS.items():
            w = struct.pack("<H", h)
            self.assertEqual([0x84D0 + i for i in range(len(prog) - 1) if prog[i:i + 2] == w], casuales, hex(h))

    def test_el_programa_no_toca_las_variables_de_nadie(self):
        """0x7463 es la unica variable que se pregunta y nunca se escribe: por eso las balas aciertan siempre."""
        t = asm("juego")
        self.assertEqual(len(re.findall(r"ld a,\(07463h\)", t)), 2)
        self.assertEqual(re.findall(r"ld \(07463h\),", t), [])

    def test_el_record_esta_dentro_de_lo_que_se_borra(self):
        self.assertEqual(M.m(0x90C3, 13), bytes.fromhex("217d71117e7101200336 00edb0".replace(" ", "")))
        self.assertTrue(0x717D <= 0x7434 and 0x7437 <= 0x717D + 0x320)


class Datos(unittest.TestCase):
    def test_salas(self):
        n = [k for k in range(250) if F.dir_sala(k) != F.VACIA]
        self.assertEqual(len(n), 130)
        self.assertEqual({k: len(v) for k, v in F.SECTORES.items()}, {1: 21, 2: 49, 3: 40, 4: 20})
        todas = set().union(*F.SECTORES.values())
        self.assertEqual(set(n) - todas, {5})
        for k in F.SECTORES:
            self.assertIn(F.INICIO[k], F.SECTORES[k])
            self.assertIn(F.SALIDA[k], F.SECTORES[k])

    def test_objetos(self):
        o = F.objetos()
        self.assertEqual(len(o), 39)
        self.assertEqual([x[1] for x in o], list(M.m(0xC0B4, 39)))
        self.assertEqual([x[0] for x in o if x[1] == 0xFE], [22, 32, 36, 37, 38])
        self.assertTrue(all(x[4] >> 4 == x[5] for x in o))
        self.assertEqual(M.b(0xC0B4 + 39), 0xFF)

    def test_una_pieza_y_una_llave_por_sector(self):
        d = {x[1]: x[5] for x in F.objetos()}
        for k, e in {1: [8, 9], 2: [6, 7], 3: [4, 5], 4: []}.items():
            self.assertEqual(sorted(d[n] for n in F.SECTORES[k] if n in d and 4 <= d[n] <= 9), e)

    def test_enemigos(self):
        a = {F.ficha(n)["andante"] for v in F.SECTORES.values() for n in v if F.ficha(n)["conducta"] in (1, 2) and any(F.ficha(n)["cuantos"])}
        v = {F.ficha(n)["volador"] for s in F.SECTORES.values() for n in s if F.ficha(n)["conducta"] in (0, 2) and any(F.ficha(n)["cuantos"])}
        self.assertEqual((sorted(a), sorted(v)), ([0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12], [0, 1]))
        self.assertEqual([k for k in range(13) if F.enemigo("andante", k)["golpes"] != 1], [3])
        self.assertEqual([F.enemigo("jefe", k)["golpes"] for k in range(3)], [40, 70, 100])

    def test_solo_disparan_los_soldados(self):
        """Las salas en que se dispara son del ultimo sector, con los andantes 6, 7 y 8, que son los que tienen su bala en el programa."""
        s = [n for n in range(250) if F.dir_sala(n) != F.VACIA and F.ficha(n)["disparan"] and F.ficha(n)["conducta"] in (1, 2)]
        self.assertTrue(set(s) <= set(F.SECTORES[4]))
        self.assertEqual({F.ficha(n)["andante"] for n in s}, {6, 7, 8})
        self.assertEqual({F.enemigo("andante", k)["bala"] for k in (6, 7, 8)}, {0xA506, 0xA50E})

    def test_el_jefe_tapa_dos_dibujos(self):
        """Ni un byte del volador 2 ni del andante 4 queda a salvo del jefe y del cangrejo."""
        def sitio(e):
            return set(range(e["dibujo"], e["dibujo"] + 4 * e["w"] * e["h"]))
        jefe, cangrejo = sitio(F.enemigo("jefe", 0)), sitio(F.enemigo("andante", 5))
        self.assertEqual((min(jefe), max(jefe)), (0x3260, 0x357F))
        self.assertTrue(sitio(F.enemigo("volador", 2)) <= jefe)
        self.assertTrue(sitio(F.enemigo("andante", 4)) <= jefe | cangrejo)

    def test_los_coches_solo_estan_en_la_sala_secreta(self):
        self.assertEqual([n for n in range(250) if F.dir_sala(n) != F.VACIA and any(p[3] == 62 for p in F.partes(n)[0])], [0x5B])

    def test_textos(self):
        t = lambda a: F.texto(a)[3].decode("ascii")
        self.assertEqual([t(a) for a in (0xCA7F, 0xCA8C, 0xCA9C, 0xCAA9, 0xCAB7)], ["PROGRAMA:", "JULIO SANTOS", "GRAFICOS:", "RAUL LOPEZ", "<C> 1989 ZEUS SOFT"])
        self.assertEqual([t(a) for a in (0xC20F, 0xC21F, 0xC237, 0xC24B, 0xC261, 0xC275)],
                         ["HAS  ACABADO", "TU MISION  CON EXITO", "NO HAY  MEDALLAS", "NI  FELICITACIONES", "SIGUES  CON VIDA", "ESE ES EL PREMIO"])
        self.assertEqual([t(a) for a in (0xC89F, 0xC8B9, 0xC8C9, 0xC8D7)], ["YA TIENES  EN TU PODER", "LA  PODEROSA", "MSX MAGNUM", "   A  POR ELLOS   "])

    def test_la_fuente_de_los_autores(self):
        t = fuente.texto()
        for x in ("LETECL:  LD    BC,#F782", "INICIA:  LD    HL,29053", 'DEFM  "MAGNUM"', "POAT11:  OUT   (#98),A", "LD    HL,16384\t;PUNTERO JUEGO CARACTERES"):
            self.assertIn(x, t)
        for a, b in fuente.TROZOS:
            n = [x[1] for x in fuente.lineas(a, b) if x[1] is not None]
            self.assertEqual({q - p for p, q in zip(n, n[1:])}, {10})

    def test_restos_del_amstrad(self):
        for a, s in ((0xD5EA, b"RSMSX   OBJ"), (0xD811, b"MAPA11  BAK"), (0xD831, b"PANTPAGIBAK"), (0xD871, b"PANTPAGIENS"), (0xD6CC, b"SFOR\xcdSSEN\xc4"),
                     (0xD9EB, b"PERIFERICO NO CONECTADO!!"), (0xD949, b"ERROR EN DATOS!!"), (0xDA07, b"* BREAK *")):
            self.assertEqual(M.m(a, len(s)), s)
        self.assertEqual(M.m(0x93A6, 4), bytes.fromhex("c50182f7"))          # ld bc,0xF782


if __name__ == "__main__":
    unittest.main()
