#!/usr/bin/env python3
"""Los formatos de Bestial Warrior, leidos de los ficheros de la cinta y en las direcciones donde los usa el juego. Sin PIL ni numpy.

  letra(c)      8 bytes de la letra c (0x4000)
  texto(a)      columna, fila, color y texto de un letrero (0x8E81)
  pieza(n)      una pieza del decorado (0x9C15): ancho, alto, tipo, dibujo y colores
  Sala(n)       una sala (0x9C95) montada con las mismas cuentas que 0x9664: dibujo, colores y tipos
  ficha(n)      lo que sale en la sala (0x9E89) y por donde (los tres bytes que van detras de sus piezas)
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CINTA = os.path.join(RAIZ, "work", "cinta")
FICHEROS = [("11_SCR.bin", 0xB3B0), ("13_DATOS.bin", 0x4000), ("15_DATOS.bin", 0x1800), ("17_MARC.bin", 0xB3B0), ("19_CODE.bin", 0x84D0)]


def lee(n):
    with open(os.path.join(CINTA, FICHEROS[n][0]), "rb") as f:
        return f.read()


class Memoria:
    """La memoria del juego recien cargado: los dos ficheros de datos en su sitio y el programa."""

    def __init__(self):
        self.d = bytearray(65536)
        for n in (1, 2, 4):
            a, x = FICHEROS[n][1], lee(n)[6:]
            self.d[a:a + len(x)] = x

    def b(self, a):
        return self.d[a & 0xFFFF]

    def w(self, a):
        return self.b(a) | self.b(a + 1) << 8

    def m(self, a, n):
        return bytes(self.d[a:a + n])


M = Memoria()
LETRAS, COLORES_LETRA, SALAS, FICHAS, PIEZAS, OBJETOS, DIB_OBJETOS = 0x4000, 0x9464, 0x9C95, 0x9E89, 0x9C15, 0xA0D9, 0xA19D
ANCHO_MAPA, N_SALAS, VACIA = 25, 250, 0x4321
INICIO = {1: 0x24, 2: 0x3A, 3: 0x00, 4: 0x6D}                       # la sala en que empieza cada sector
SALIDA = {1: 0x14, 2: 0xB3, 3: 0x90, 4: 0xC2}                       # y aquella por la que se sale

# las salas a las que se llega desde el principio de cada sector (tools/plano.py). La 0x0B es de dos: un muro la parte por la mitad
SECTORES = {
    1: (0x0B, 0x0C, 0x14, 0x15, 0x16, 0x17, 0x18, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2A, 0x2B, 0x2C, 0x2D, 0x2E, 0x2F, 0x30, 0x31),
    2: (0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3A, 0x4B, 0x4C, 0x4D, 0x4E, 0x4F, 0x50, 0x52, 0x64, 0x65, 0x66, 0x67, 0x68, 0x69, 0x6B,
        0x6C, 0x7E, 0x7F, 0x84, 0x97, 0x98, 0x9D, 0xB1, 0xB2, 0xB3, 0xB6, 0xCF, 0xE3, 0xE4, 0xE5, 0xE6, 0xE7, 0xE8, 0xE9, 0xEA, 0xEB,
        0xEC, 0xED, 0xEE, 0xEF, 0xF0),
    3: (0x00, 0x01, 0x02, 0x03, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x1C, 0x1D, 0x1E, 0x1F, 0x20, 0x21, 0x22, 0x23, 0x3B, 0x3C, 0x3D, 0x3E, 0x3F, 0x40,
        0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x5C, 0x5F, 0x60, 0x61, 0x75, 0x8E, 0x8F, 0x90),
    4: (0x58, 0x59, 0x5A, 0x5B, 0x6D, 0x6E, 0x6F, 0x70, 0x71, 0x72, 0x73, 0x8B, 0xA4, 0xBC, 0xBD, 0xBE, 0xBF, 0xC0, 0xC1, 0xC2),
}


def letra(c):
    """0x8ED1; el espacio lo deja a cero 0x89C7."""
    return bytes(8) if c == 32 else M.m(LETRAS + (c - 32) * 8, 8)


def texto(a):
    """(columna, fila, colores: 1, 2 o 3, bytes)"""
    b = a + 3
    while M.b(b) != 13:
        b += 1
    return M.b(a), M.b(a + 1), M.b(a + 2), M.m(a + 3, b - a - 3)


def pieza(n):
    a = (M.w(PIEZAS + 2 * n) - 0x0F08) & 0xFFFF
    w, h, t = M.b(a) & 15, M.b(a) >> 4, M.b(a + 1)
    return dict(dir=a, w=w, h=h, tipo=t, dibujo=M.m(a + 2, w * h * 8), color=M.m(a + 2 + w * h * 8, w * h), fin=a + 2 + w * h * 9)


def dir_sala(n):
    return (M.w(SALAS + 2 * n) - 0x8050) & 0xFFFF


def partes(n):
    """Las piezas de una sala, [(x, y, repeticiones, pieza, banderas, tono)], y la direccion que sigue al 0xFF."""
    a, r = dir_sala(n), []
    while M.b(a) != 255:
        x, y, z = M.m(a, 3)
        r.append((x & 31, y & 15, y >> 4, z & 63, z & 0xC0, x >> 5))
        a += 3
    return r, a + 1


def objetos():
    """[(numero, sala, x, y, tipo, dibujo)] de la tabla de 0xA0D9."""
    r, a = [], OBJETOS
    while M.b(a) != 255:
        s, x, y, t, d = M.m(a, 5)
        r.append((len(r), s, x, y, t, d))
        a += 5
    return r


class Sala:
    """El bufer de 0xDE00 (32 x 18 casillas; la fila 2 es la primera que se ve), el de colores de 0x6C80 y el de tipos de 0x6E40."""

    def __init__(self, n, cogidos=(), cielo=None):
        """cielo: la rutina que pone las estrellas (tools/pintor.py), que va entre las piezas y el objeto."""
        self.n = n
        self.pix = bytearray(32 * 144)
        self.col = bytearray(32 * 16)                             # 0x6C80: la fila 0 es la segunda de arriba del cuadro
        self.tip = bytearray(32 * 32)                             # 0x6E80
        for f in range(14):                                       # 0x84FE: blanco sobre negro donde se ve
            self.col[2 + 32 * f:30 + 32 * f] = b"\xF1" * 28
        ps, self.fin = partes(n)
        for p in ps:
            self.pon(*p)
        if cielo:
            cielo(self)
        self.objeto = None
        for k, s, x, y, t, d in objetos():
            if s == n and k not in cogidos:
                self.objeto = (k, t, d, x, y)
                a = M.w(DIB_OBJETOS + 2 * (d - 1))
                self.sello(M.m(a, 32), M.m(a + 32, 4), 2, 2, x, y - 2, t, 0, None)
                break

    def sello(self, dib, col, w, h, x, y, tipo, band, tono):
        """0x98F7: el dibujo por lineas; los colores, y el tipo en las casillas cuyo color es par."""
        for l in range(h * 8):
            for c in range(w):
                p = ((y + 2) * 8 + l) * 32 + x + c
                if p < len(self.pix):
                    self.pix[p] = dib[l * w + c]
        for f in range(h):
            for c in range(w):
                self.casilla(x + c, y + f, col[f * w + c], tipo, tono)

    def casilla(self, x, y, v, tipo, tono):
        p = y * 32 + x
        if p < len(self.col):
            self.col[p] = v & 0xFE if tono is None else tono | v & 0x0E
        if not v & 1:
            self.tip[p] = tipo

    def espejo(self, P, x, y, tono):
        """0x9994: el dibujo dado la vuelta."""
        w = P["w"]
        g = lambda b: int("{:08b}".format(b)[::-1], 2)
        d = bytes(g(P["dibujo"][l * w + w - 1 - c]) for l in range(P["h"] * 8) for c in range(w))
        k = bytes(P["color"][f * w + w - 1 - c] for f in range(P["h"]) for c in range(w))
        self.sello(d, k, w, P["h"], x, y, P["tipo"], 0, tono)

    def pon(self, x, y, veces, n, band, tono):
        P = pieza(n)
        t = M.b(0x979F + tono + 8) << 4 & 0xF0 if band & 0x80 else None
        if not veces:
            if band & 0x40:
                self.espejo(P, x, y, t)
            else:
                self.sello(P["dibujo"], P["color"], P["w"], P["h"], x, y, P["tipo"], 0, t)
            return
        for i in range(veces):
            self.sello(P["dibujo"], P["color"], P["w"], P["h"], x + (0 if band & 0x40 else i * P["w"]), y + (i * P["h"] if band & 0x40 else 0),
                       P["tipo"], 0, t)

    def lineas(self, y0=0, y1=14):
        """Las filas del cuadro que se ve, en colores del MSX: 224 puntos de ancho."""
        r = []
        for l in range(y0 * 8, y1 * 8):
            f = []
            for c in range(2, 30):
                p, k = self.pix[(l + 16) * 32 + c], self.col[(l >> 3) * 32 + c]
                f += [(k >> 4 if p >> (7 - i) & 1 else k & 15) or 1 for i in range(8)]
            r.append(f)
        return r


def ficha(n):
    """0x97B1: de donde salen los enemigos, cuantos hay a la vez, como se portan y si disparan."""
    _p, a = partes(n)
    x, y, z = M.m(a, 3)
    p, q = M.b(FICHAS + 2 * n), M.b(FICHAS + 2 * n + 1)
    return dict(puerta_der=(224, (x & 15) * 8), puerta_izq=(8, (x & 0xF0) >> 1), hueco1=((y & 0x78) << 1, (y & 7) * 16), hueco2=((z & 0x78) << 1, (z & 7) * 16),
                saltan=y >> 7, disparan=z >> 7, conducta=p & 7, cuantos=[p >> 3 & 1, p >> 4 & 1, p >> 5 & 1, int(p >> 6 > 0)], volador=q & 7,
                andante=(q & 0x78) >> 3, estrellas=q >> 7)


def enemigo(t, k):
    """Una linea de las tablas de 0xA441 (voladores), 0xA45C (los que andan) y 0xA426 (los jefes): nueve bytes."""
    a = {"volador": 0xA441, "andante": 0xA45C, "jefe": 0xA426}[t] + 9 * k
    w, h, d, g, y, b, s = M.b(a), M.b(a + 1), M.w(a + 2), M.b(a + 4), M.b(a + 5), M.w(a + 6), M.b(a + 8)
    return dict(dir=a, w=w, h=h, dibujo=(d - 0x7CF8) & 0xFFFF, golpes=g, dy_bala=y, bala=b, no_salta=s)
