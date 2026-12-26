#!/usr/bin/env python3
"""Los GIF de Bestial Warrior. Todo se juega con las teclas (tests/ruta.json y los guiones de aqui); cada cuadro se dibuja desde la cinta con
tools/pintor.py y se compara con la VRAM del emulador: si algo no coincide, falla. No se toca la memoria del juego.

Los cuadros llevan la duracion de verdad, en ciclos: una vuelta del juego son tres interrupciones, 60 milesimas a 50 Hz.

Uso: escenas.py <carpeta> [nombre ...]
"""
import os
import sys
import zlib

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from PIL import Image  # noqa: E402
import formatos as F  # noqa: E402
from formatos import M  # noqa: E402
from maquina import HZ  # noqa: E402
from pantalla import PALETA, pantalla_vram  # noqa: E402
from partida import ARMA, COGIDOS, CREDITOS, FIN_SECTOR, GANA, MENU, MUERE, PREMIO, Partida, SALA, SIN_VIDAS, VUELTA, lee_ruta  # noqa: E402
from pintor import Sesion  # noqa: E402

DENTRO = (8, 8, 248, 136)                                      # el cuadro, sin el marcador


class Gif:
    def __init__(self, z=2, recorte=None):
        self.c, self.t, self.z, self.recorte, self.ultimo = [], [], z, recorte, None

    def cuadro(self, vram, ciclos):
        b = bytes(vram[:0x3800])
        if b == self.ultimo:
            return
        self.ultimo = b
        im = Image.frombytes("P", (256, 192), bytes(sum(pantalla_vram(b, 1), [])))
        if self.recorte:
            im = im.crop(self.recorte)
        self.c.append(zlib.compress(im.tobytes(), 1))
        self.t.append(ciclos)
        self.tam = im.size

    def guarda(self, ruta, fin):
        pal = [v for c in PALETA for v in c]
        ims = []
        for b in self.c:
            im = Image.frombytes("P", self.tam, zlib.decompress(b))
            if self.z != 1:
                im = im.resize((im.width * self.z, im.height * self.z), Image.NEAREST)
            im.putpalette(pal)
            ims.append(im)
        cs = [round((t - self.t[0]) / HZ * 100) for t in self.t + [fin]]
        dur = [max(2, b - a) * 10 for a, b in zip(cs, cs[1:])]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=dur, loop=0, optimize=False, disposal=1)
        return len(ims), sum(dur) / 1000


class Rodaje:
    """Una partida con la pantalla dibujada aqui, y las tomas abiertas: a cada una le llega cada cuadro nuevo."""

    def __init__(self, d, cuales=()):
        self.d, self.cuales, self.abiertas = d, cuales, {}
        self.g = Partida().carga()
        self.s = Sesion(self.g)
        self.s.al_cambiar = self.nuevo
        self.hechas = {}

    def nuevo(self, s):
        for gif in self.abiertas.values():
            gif.cuadro(s.v.v, self.g.ciclos)

    def abre(self, n, z=2, recorte=None):
        if (not self.cuales or n in self.cuales) and n not in self.abiertas and n not in self.hechas:
            self.abiertas[n] = Gif(z, recorte)

    def cierra(self, *ns):
        for n in ns:
            gif = self.abiertas.pop(n, None)
            if gif and gif.c:
                self.hechas[n] = gif.guarda(os.path.join(self.d, n + ".gif"), max(self.g.ciclos, gif.t[-1] + HZ // 2))
                print("%-26s %4d cuadros, %6.1f s, %5d KB" % ((n,) + self.hechas[n] + (os.path.getsize(os.path.join(self.d, n + ".gif")) // 1024,)), flush=True)

    # ------------------------------------------------------------ hasta la partida
    def menu(self):
        g, s = self.g, self.s
        g.pulsa()
        s.hasta(CREDITOS)
        g.pulsa("disparo")
        s.hasta(MENU)
        g.pulsa()
        s.hasta(MENU)

    def empieza(self, palanca=False):
        self.g.pulsa("0")
        self.s.hasta(0x8EE8)
        self.g.pulsa()
        self.s.hasta(VUELTA)

    def juega(self, guion):
        """[(teclas, vueltas)]"""
        p = VUELTA
        for t, n in guion:
            for _ in range(n):
                p = self.s.vuelta(t)
                if p != VUELTA:
                    return p
        return p

    def espera(self, pc, *teclas):
        self.g.pulsa(*teclas)
        self.s.hasta(pc)


# que gif se graba la primera vez que sale en la partida entera cada enemigo: (tipo, numero) -> nombre
NOMBRES = {("a", 0): "cavernicola", ("a", 1): "insecto", ("a", 2): "pajaro", ("a", 3): "motorista", ("a", 5): "cangrejo", ("a", 6): "soldado_capucha", ("a", 7): "soldado_gorra",
           ("a", 8): "soldado_casco", ("a", 9): "hombre_latigo", ("a", 10): "escorpion", ("a", 11): "motorista", ("a", 12): "pajaro", ("v", 0): "demonio",
           ("v", 1): "medusa"}


def ruta(d, cuales):
    """La partida entera de tests/ruta.json."""
    r = Rodaje(d, cuales)
    g, s, m = r.g, r.s, r.g.mem
    r.menu()
    r.abre("sector1_entero", 1)
    r.empieza()
    sector, dura, antes, vueltas = 1, {}, {}, 0
    for que, js in lee_ruta():
        jefe = que.startswith("('jefe")
        if jefe:
            suyo = "jefe_sector%d" % {0xB2: 2, 0x8F: 3, 0xC2: 4}[int(que.split(", ")[1][:-1])]
            r.abre(suyo)
        for t, k in js:
            for _ in range(k):
                p = s.vuelta(t, FIN_SECTOR)
                vueltas += 1
                sala = m[SALA]
                f = F.ficha(sala)
                # enemigos: desde que hay uno en pantalla
                for a in (0x71DB, 0x720A, 0x7239, 0x7268):
                    if m[a + 11] and m[a + 8] in (2, 3, 4):
                        n = NOMBRES.get(("v", f["volador"]) if m[a + 8] == 4 else ("a", f["andante"]))
                        if n and n not in r.hechas and n not in r.abiertas:
                            r.abre(n, 2, DENTRO)
                            dura[n] = 110
                arma = m[ARMA]
                if m[0x72A2] and "arma_%d" % arma not in dura:
                    r.abre("arma_%d" % arma, 2)
                    dura["arma_%d" % arma] = 60
                for v, n in ((0x745B, "escudo_voladores"),):
                    if m[v] and n not in dura:
                        r.abre(n)
                        dura[n] = 175
                if m[0x73F9] and "escala" not in dura:
                    r.abre("escala", 2, DENTRO)
                    dura["escala"] = 45
                if m[0x73FA] and "salto" not in dura:
                    r.abre("salto", 2, DENTRO)
                    dura["salto"] = 40
                for n in list(dura):
                    if n in r.abiertas:
                        dura[n] -= 1
                        if dura[n] <= 0:
                            r.cierra(n)
                if p != VUELTA:
                    break
        if jefe:
            dura[suyo] = 14                                    # y el estallido
        if p in (FIN_SECTOR, PREMIO, GANA):
            r.cierra("sector%d_entero" % sector, *[n for n in dura if n in r.abiertas])
            print("sector %d: %d vueltas, %s; %d pantallas cotejadas" % (sector, vueltas, g.estado(), s.cotejos), flush=True)
            if p == GANA:
                r.abre("final")
                r.espera(0xC1BA)
                for _ in range(50):
                    r.g.un_cuadro()
                r.nuevo(s)
                r.cierra("final")
                return r
            r.abre("bonos" if p == FIN_SECTOR else "premio_magnum")
            g.pulsa()
            if p == PREMIO:
                s.hasta(0xC87D)
                r.cierra("premio_magnum")
                for _ in range(30):
                    g.un_cuadro()
                g.pulsa("disparo")
                s.hasta(0xC887)
                g.pulsa()
            sector += 1
            r.abre("sector%d_entero" % sector, 1)
            s.hasta(VUELTA)
            r.cierra("bonos")
        elif p in (MUERE, SIN_VIDAS):
            raise SystemExit("la ruta pierde en %s" % g.estado())
    return r


# ---------------------------------------------------------------- tomas cortas
def menus(d, cuales):
    r = Rodaje(d, cuales)
    g, s = r.g, r.s
    r.menu()
    r.abre("redefinir")
    g.pulsa("3")
    s.hasta(0x8BC6)
    for fila, bit in ((3, 5), (3, 3), (3, 4), (3, 6), (4, 2), (7, 4), (7, 5)):          # tres letras seguidas y las de al lado
        g.pulsa()
        for _ in range(20):
            g.un_cuadro()
        g.pulsa((fila, bit))
        s.hasta(0x9456)
        r.nuevo(s)
    g.pulsa()
    s.hasta(MENU)
    for _ in range(40):
        g.un_cuadro()
    r.cierra("redefinir")


def muertes(d, cuales):
    """Quieto en la segunda sala hasta que los enemigos acaban con el; y las tres vidas, hasta el letrero."""
    r = Rodaje(d, cuales)
    g, s, m = r.g, r.s, r.g.mem
    r.menu()
    r.empieza()
    p = r.juega(lee_guion("a_la_sala_25"))
    r.abre("muerte_por_enemigos")
    while p == VUELTA:
        p = s.vuelta("")
    s.hasta(VUELTA)
    r.cierra("muerte_por_enemigos")
    while p != SIN_VIDAS:
        r.abre("mision_fracasada") if m[0x7417] == 1 and m[0x7418] < 30 else None
        p = s.vuelta("")
        if p == MUERE:
            p = s.hasta(VUELTA, SIN_VIDAS)
    r.abre("mision_fracasada")
    g.pulsa()
    s.hasta(MENU)
    r.cierra("mision_fracasada")


def lee_guion(n):
    return [tuple(x) for x in lee_ruta("guiones")[n]]


def huesos(d, cuales):
    """Con las teclas de la ruta hasta la sala 0x2C; alli espera un poco y va siempre a la derecha: cae en los pinchos. El esqueleto."""
    r = Rodaje(d, cuales)
    r.menu()
    r.empieza()
    p, m = VUELTA, r.g.mem
    for t in (t for _q, js in lee_ruta() for t, k in js for _ in range(k)):
        if m[SALA] == 0x2C:
            break
        p = r.s.vuelta(t)
    r.abre("muerte_mortal")
    r.juega([("F", 18)])                                        # deja pasar a los enemigos: si no, lo matan ellos antes de caer
    while p == VUELTA:
        p = r.s.vuelta("DF")
    if not m[0x7460]:
        raise SystemExit("no ha muerto en los pinchos: %s" % r.g.estado())
    r.s.hasta(VUELTA)
    r.cierra("muerte_mortal")


def al_sector_4(d, cuales):
    """Con las teclas de la ruta hasta el principio del sector 4."""
    r = Rodaje(d, cuales)
    r.menu()
    r.empieza()
    g, s, p = r.g, r.s, VUELTA
    for _q, js in lee_ruta():
        for t, k in js:
            for _ in range(k):
                p = s.vuelta(t, FIN_SECTOR)
        if p == FIN_SECTOR:
            g.pulsa()
            s.hasta(VUELTA)
        if p == PREMIO:
            g.pulsa()
            s.hasta(0xC87D)
            g.pulsa("disparo")
            s.hasta(0xC887)
            g.pulsa()
            s.hasta(VUELTA)
            return r


def coches(d, cuales):
    """Desde el sector 4, el guion que lleva a la sala secreta: el hueco de la 0x5A y la vida de la 0x5B."""
    r = al_sector_4(d, cuales)
    m = r.g.mem
    for t, k in lee_guion("a_los_coches"):
        for _ in range(k):
            if m[SALA] == 0x5A:
                r.abre("sala_secreta")
            r.s.vuelta(t)
    if m[SALA] != 0x5B or not m[COGIDOS + 34]:
        raise SystemExit("no ha llegado a los coches: %s" % r.g.estado())
    r.juega([("", 30)])
    r.cierra("sala_secreta")


def escudo(d, cuales):
    """Desde el sector 4, el guion que lleva al escudo total de la 0x72; despues, quieto entre los enemigos hasta que se acaba."""
    r = al_sector_4(d, cuales)
    guion = lee_guion("al_escudo_total")
    quedan = sum(k for _t, k in guion)
    for t, k in guion:
        for _ in range(k):
            if quedan == 25:
                r.abre("escudo_total")
            r.s.vuelta(t)
            quedan -= 1
    if not r.g.mem[0x745A]:
        raise SystemExit("no ha cogido el escudo: %s" % r.g.estado())
    r.juega([("", 170)])
    r.cierra("escudo_total")


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(d, exist_ok=True)
    c = sys.argv[2:]
    if not c or "redefinir" in c:
        menus(d, c)
    if not c or set(c) & {"muerte_por_enemigos", "mision_fracasada"}:
        muertes(d, c)
    if not c or "muerte_mortal" in c:
        huesos(d, c)
    if not c or "sala_secreta" in c:
        coches(d, c)
    if not c or "escudo_total" in c:
        escudo(d, c)
    if not c or set(c) - {"redefinir", "muerte_por_enemigos", "mision_fracasada", "muerte_mortal", "sala_secreta", "escudo_total"}:
        ruta(d, c)
