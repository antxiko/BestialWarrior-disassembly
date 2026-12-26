#!/usr/bin/env python3
"""Las pantallas de Bestial Warrior, dibujadas desde la cinta con las mismas cuentas que el juego. tools/coteja.py las compara con la VRAM.

Vram      un VDP en SCREEN 2 al que se le aplican las rutinas de pintar del juego: el marco, los letreros, las cifras, la barra y los adornos
Cuadro    lo de dentro del marco durante la partida: la sala, las estrellas, el objeto y todo lo que se mueve
Sesion    la pantalla entera mientras corre el juego, repitiendo aqui cada cosa que manda pintar
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from formatos import M  # noqa: E402


class Vram:
    def __init__(self, imagen=3):
        """imagen: 0, la pantalla de carga; 3, el marco. 0xD860: el dibujo, y un color por casilla repetido en sus ocho lineas."""
        d = F.lee(imagen)[6:]
        self.v = bytearray(16384)
        self.v[0x1800:0x1B00] = bytes(range(256)) * 3
        self.v[:0x1800] = d[:0x1800]
        for i in range(768):
            self.v[0x2000 + 8 * i:0x2008 + 8 * i] = bytes([d[0x1800 + i]]) * 8
        self.borde = 1

    def cierra(self):
        """0x91B9: el cuadro, a cero y en negro."""
        for f in range(2, 16):
            self.v[f * 256 + 16:f * 256 + 240] = bytes(224)
            self.v[0x2000 + f * 256 + 16:0x2000 + f * 256 + 240] = b"\x11" * 224

    def casilla(self, p, ocho, colores=None):
        self.v[p:p + 8] = ocho
        if colores is not None:
            self.v[p + 0x2000:p + 0x2008] = colores

    def color(self, p, c):
        """0xC464: p, en la tabla de colores."""
        self.v[p:p + 8] = bytes([c]) * 8

    def letrero(self, a, sin=()):
        """0x8E81"""
        x, y, c, t = F.texto(a)
        self.escribe(x, y, c, t)

    def escribe(self, x, y, c, t):
        for i, b in enumerate(t):
            self.casilla(y * 256 + (x + i) * 8, F.letra(b), M.m(F.COLORES_LETRA + 8 * (c - 1), 8))

    def rotulo(self):
        """0xCACD: BESTIAL WARRIOR, 12x3 casillas desde la fila 3, columna 10."""
        for f in range(3):
            for c in range(12):
                p = 0x350 + f * 256 + c * 8
                self.casilla(p, bytes(M.b(0xD2F0 + (f * 8 + l) * 12 + c) for l in range(8)), bytes([M.b(0xD410 + f * 12 + c)]) * 8)

    # ------------------------------------------------------------ lo que cambia en el marco
    def vidas(self, n):
        self.v[0x1220:0x1228] = F.letra(48 + n)

    def cifras(self, puntos, record=None):
        """0xC6DF: cuatro cifras; los dos ceros de detras son del marco. El record, 0xC7A7."""
        for i in range(4):
            self.v[0x30 + 8 * i:0x38 + 8 * i] = F.letra(48 + puntos[i])
            if record:
                self.v[0xA0 + 8 * i:0xA8 + 8 * i] = F.letra(48 + record[i])

    def barra(self, e):
        """0x92E2 y 0xC056: un punto por cada uno de energia, cuatro lineas."""
        for c in range(11):
            n = max(0, min(8, e - 8 * c))
            self.v[0x1558 + 8 * c + 2:0x1558 + 8 * c + 6] = bytes([0xFF << (8 - n) & 0xFF]) * 4

    def arma_al_empezar(self):
        """0x9259"""
        for f in (0x3248, 0x3348):
            self.v[f:f + 128] = bytes(128)
        for i, c in enumerate((0xA1, 0xB1, 0xC1)):
            self.color(0x3248 + 8 * i, c)
            self.color(0x3348 + 8 * i, c + 0x30)

    def cambia_arma(self, antes, ahora):
        """0xC418"""
        if antes == 5:
            for i in range(4):
                self.color(0x32A8 + 8 * i, 0x11)
                self.color(0x33A8 + 8 * i, 0x11)
            return
        for i in range(3):
            self.color(0x3248 + 24 * (antes - 1) + 8 * i, 0x11)
            self.color(0x3348 + 24 * (antes - 1) + 8 * i, 0x11)
        if ahora == 5:
            for i in range(4):
                self.color(0x32A8 + 8 * i, 0x31)
                self.color(0x33A8 + 8 * i, 0x51)
            return
        for i in range(3):
            self.color(0x3248 + 24 * (ahora - 1) + 8 * i, 0x71)
            self.color(0x3348 + 24 * (ahora - 1) + 8 * i, 0xB1)

    def proteccion(self, cual, queda, acaba=False):
        """0xC2A3. cual: 0, contra los voladores (izquierda); 1, contra todo (derecha)."""
        c = M.b(0xC318 + (queda & 15)) if queda or acaba else 0x41
        for f in range(2):
            for k in range(2):
                self.color((0x3230, 0x32D0)[cual] + f * 256 + 8 * k, c)

    def cartel(self, sala):
        """0xC94A"""
        if sala == 0x5A:
            return
        a, b = (0x18, 0xF8) if sala in F.SALIDA.values() else (0x11, 0xF1)
        for p, c in ((0x35C8, a), (0x35D0, b), (0x36C8, a), (0x36D0, a)):
            self.color(p, c)

    def cuadro(self, pix, col):
        """0x9B8C y 0x9BD3"""
        for f in range(14):
            for c in range(28):
                p = (f + 2) * 256 + (c + 2) * 8
                self.v[p:p + 8] = pix[((f + 2) * 8 * 32 + c + 2):((f + 3) * 8 * 32):32]
                self.v[p + 0x2000:p + 0x2008] = bytes([col[f * 32 + c + 2]]) * 8


class Azar:
    """0x85A3"""

    def __init__(self, s):
        self.s = s

    def __call__(self):
        s = self.s
        self.s = ((6 * s & 255) << 8 | 0x29) - 27 * s & 0xFFFF
        return (self.s ^ self.s >> 8) & 255


def estrellas(s):
    """0x9AEF, sobre una formatos.Sala."""
    n, e = s.n, M.b(0xA07D + 2 * s.n)
    r = Azar(M.b(0xA07E + 2 * n) << 8)
    for _ in range(e or 256):
        for _i in range(3):
            x = r()
            if x < 0xE0:
                break
        else:
            continue
        x += 16
        y = r()
        for _i in range(10):
            y >>= 1
            if y < 0x60:
                break
        y += 16
        if s.col[(y - 16 >> 3) * 32 + (x >> 3)] != 0xF1:
            continue
        p, k = y * 32 + (x >> 3), r()
        if k < 0xC8:
            s.pix[p] = 0x80 >> (x & 7)
        elif k < 0xF5:
            r()                                                # lo pide y no lo usa: gira 192 veces, que es no girar
            s.pix[p] = 0xC0
        else:
            s.pix[p], s.pix[p + 32], s.pix[p + 64] = 8, 0x1C, 8


def sala(n, cogidos=()):
    """La sala como la deja 0x9664: piezas, estrellas y el objeto encima."""
    s = F.Sala(n, cogidos, estrellas if F.ficha(n)["estrellas"] else None)
    return s


def suma(pix, m, x, y, w, h, a):
    """0xA8F9: el dibujo, corrido segun los bits bajos de la X, con OR."""
    k = (x & 7) >> 1
    a, cols = a + k * (w * h & 255), w - 1 if k == 0 else w
    for l in range(h):
        for c in range(cols):
            p = (y + l) * 32 + (x >> 3) + c
            if 0 <= p < len(pix):
                pix[p] |= m[a + l * cols + c & 0xFFFF]


def guerrero(pix, m, x, y, a):
    """0xAA7C: con mascara; si la X no es multiplo de ocho, gira cada byte media casilla."""
    for l in range(24):
        for c in range(2):
            d, k = m[a + 4 * l + 2 * c], m[a + 4 * l + 2 * c + 1]
            p = (y + l) * 32 + (x >> 3) + c
            if x & 7:
                d, k = (d >> 4 | d << 4) & 255, (k >> 4 | k << 4) & 255
                pix[p] = pix[p] & (k & 15 | 0xF0) | d & 15
                pix[p + 1] = pix[p + 1] & (k & 0xF0 | 15) | d & 0xF0
            else:
                pix[p] = pix[p] & k | d


class Cuadro:
    """Guarda las salas ya montadas."""

    def __init__(self):
        self.hechas = {}

    def sala(self, m):
        n, c = m[0x73B4], tuple(k for k in range(39) if m[0x73B6 + k])
        if (n, c) not in self.hechas:
            self.hechas[n, c] = sala(n, c)
        return self.hechas[n, c]

    def pinta(self, m, figuras=()):
        """figuras: lo que se mueve, por orden: ("guerrero", x, y, dibujo) o (x, y, columnas, lineas, dibujo)."""
        s = self.sala(m)
        pix = bytearray(s.pix) + bytes(32 * 32)
        for f in figuras:
            if f[0] == "guerrero":
                guerrero(pix, m, *f[1:])
            else:
                suma(pix, m, *f)
        return pix, s.col


class Sesion:
    """Lo que hay en la pantalla mientras corre el juego, pintado aqui: cada vez que el juego llama a una de sus rutinas de pintar, se hace lo mismo
    con los datos de la cinta. coteja() mira que la VRAM del emulador sea igual."""

    PINTA, GUERRERO, VUELCA, SALA_YA, FILA, OCHO, CIFRA, COLOR, COLOR2, DOS, MAS, MENOS, ROTULO, ROTULO_C, ARMAS0, PIEZA = (
        0xA8F9, 0xAA7C, 0xA67D, 0x9882, 0x91E0, 0x8EBA, 0xC718, 0xC464, 0x92AE, 0xC2C1, 0x92E2, 0xC056, 0xCB00, 0xCB3F, 0x9259, 0x98B5)
    ESPERAS = (0x91DA, 0x924F, 0xC193, 0xC38D, 0xC838, 0xC93C, 0x8B87, 0x92C9, 0xC735)
    PIEZAS_YA = (0xC8FE, 0xC912, 0xC926)
    TODAS = (PINTA, GUERRERO, VUELCA, SALA_YA, FILA, OCHO, CIFRA, COLOR, COLOR2, DOS, MAS, MENOS, ROTULO, ROTULO_C, ARMAS0, PIEZA) + ESPERAS + PIEZAS_YA

    def __init__(self, g, vram=None):
        self.g, self.c, self.figuras, self.pieza = g, Cuadro(), [], None
        self.v = Vram()
        if vram:
            self.v.v[:] = vram
        self.cotejos = self.distintos = 0
        self.al_cambiar = None                                 # se llama cuando hay un cuadro nuevo que ensenar

    def coteja(self, que=""):
        self.v.v[0x1B00] = self.g.vram[0x1B00]                 # los sprites, apagados
        self.cotejos += 1
        a, b = bytes(self.g.vram)[:0x3800], bytes(self.v.v)[:0x3800]
        if a != b:
            mal = [i for i in range(0x3800) if a[i] != b[i]]
            self.distintos += len(mal)
            raise SystemExit("%s: %d bytes distintos de la VRAM, %s; %s" % (que, len(mal), [hex(i) for i in mal[:8]], self.g.estado()))

    def ensenia(self):
        if self.al_cambiar:
            self.al_cambiar(self)

    def evento(self, p):
        g, z, v, m = self.g, self.g.z, self.v, self.g.mem
        hl, de = z.h << 8 | z.l, z.d << 8 | z.e
        if p == self.PINTA:
            self.figuras.append((z.l, z.h, z.c, z.b, de))
        elif p == self.GUERRERO:
            self.figuras.append(("guerrero", m[0x71AC], m[0x71AD], de))
        elif p == self.VUELCA:
            v.cuadro(*self.c.pinta(m, self.figuras))
            self.figuras = []
            self.coteja("vuelta")
            self.ensenia()
        elif p == self.SALA_YA:
            if m[0x73B4] != 5 or self.c.sala(m):
                v.cuadro(*self.c.pinta(m))
            self.figuras = []
            self.coteja("sala")
            self.ensenia()
        elif p == self.PIEZA:
            self.pieza = hl
        elif p in self.PIEZAS_YA:
            s = F.Sala(0xFE - 0xFE + 4)                          # una sala que no existe: negra; encima, las piezas que lleva puestas
            for k in range(self.PIEZAS_YA.index(p) + 1):
                _s, x, y, t, d = M.m(0xC92D + 5 * k, 5)
                a = M.w(F.DIB_OBJETOS + 2 * (d - 1))
                s.sello(M.m(a, 32), M.m(a + 32, 4), 2, 2, x, y - 2, t, 0, None)
            v.cuadro(s.pix, s.col)
            self.coteja("piezas de la MAGNUM")
            self.ensenia()
        elif p == self.FILA:
            for c in range(28):
                for q, e in ((0, 0), (0x2000, 0x11)):
                    a = q + (z.b >> 3 << 8) + (2 + c) * 8
                    v.v[a:a + 4] = bytes([e]) * 4
                    if z.b & 4:                                  # a media casilla empieza en la linea 4
                        v.v[a:a + 4], v.v[a + 4:a + 8] = v.v[a:a + 4], bytes([e]) * 4
            for f in range(14):
                v.casilla((2 + f) * 256 + (z.c & 0xF8), bytes(8), b"\x11" * 8)
        elif p in (self.OCHO, self.CIFRA):
            v.v[hl:hl + 8] = bytes(8) if 0x4000 <= de < 0x4008 else M.m(de, 8)
        elif p in (self.COLOR, self.COLOR2):
            v.color(hl, z.a)
        elif p == self.DOS:
            for q in (hl, hl + 8, hl + 256, hl + 264):
                v.color(q, z.e)
        elif p == self.MAS:
            v.barra(m[0x7418] + 1)
        elif p == self.MENOS:
            v.barra(m[0x7418])
        elif p == self.ROTULO:
            v.v[hl:hl + 8] = bytes(M.b(de + 12 * i) for i in range(8))
        elif p == self.ROTULO_C:
            v.color(hl, M.b(de))
        elif p == self.ARMAS0:
            for q in (0x3248, 0x3348):
                v.v[q:q + 128] = bytes(128)
        elif p in self.ESPERAS:
            self.ensenia()

    def hasta(self, *pcs):
        """Sigue hasta una de esas direcciones, pintando por el camino."""
        while True:
            p = self.g.hasta_pc(*self.TODAS, *pcs)
            if p in self.TODAS:
                self.evento(p)
            if p in pcs:
                return p

    def vuelta(self, teclas, *otras):
        from partida import GANA, MUERE, PREMIO, SIN_VIDAS, VUELTA
        self.g.aprieta(teclas)
        return self.hasta(VUELTA, MUERE, GANA, SIN_VIDAS, PREMIO, *otras)
