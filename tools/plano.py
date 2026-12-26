#!/usr/bin/env python3
"""A donde se puede llegar y por donde: recorre el juego entero sobre el propio juego, probando las siete jugadas en cada situacion distinta.

Para que los enemigos no estorben, aqui se escribe un 0xFF en 0x73EC (en esta sala no sale nada) antes de cada vuelta: es para hacer el plano, no
para jugar. La partida de verdad la busca tools/busca_ruta.py siguiendo estos caminos, sin tocar la memoria.

Uso: plano.py <sala> <x> <y>      a cuantas vueltas esta cada sala y cada objeto. Los principios de sector: 24 96 48, 3A 120 64, 00 128 24 y 6D 120 64
"""
from collections import deque
import ctypes
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import L, _tira  # noqa: E402
import formatos as F  # noqa: E402
from partida import CAE, COGIDOS, ESCALA, FIN_SECTOR, MUERE, Partida, SALA, SALTO, VUELTA, X, Y  # noqa: E402

JUGADAS = ("", "D", "I", "A", "AD", "AI", "B")
QUE_SALE = 0x73EC


class Rapida(Partida):
    """Guarda y repone solo lo que cambia el juego: la RAM desde 0x6A00 y sin la imagen."""

    def foto(self):
        o = ctypes.create_string_buffer(16)
        L.saca(o)
        return (ctypes.string_at(ctypes.addressof(self.mem) + 0x6A00, 0x1100), ctypes.string_at(ctypes.addressof(self.mem) + 0x8200, 0x7E00),
                bytes(self.vr), bytes(self.z), o.raw, self._reloj.value, self._ref.value, self._a8.value, self._lin.value, self._tlin.value)

    def pon_foto(self, f):
        m = ctypes.addressof(self.mem)
        ctypes.memmove(m + 0x6A00, f[0], 0x1100)
        ctypes.memmove(m + 0x8200, f[1], 0x7E00)
        self.vr[:] = f[2]
        ctypes.memmove(ctypes.addressof(self.z), f[3], len(f[3]))
        L.mete(f[4])
        self._reloj.value, self._ref.value, self._a8.value, self._lin.value, self._tlin.value = f[5:]
        self._npsg.value, self._mal.value = 0, -1


def clave(g):
    m = g.mem
    return (m[SALA], m[X], m[Y], m[ESCALA], m[SALTO], m[CAE], m[0x73FC], m[0x73E8]) + tuple(m[COGIDOS + k] for k in CUENTAN)


CUENTAN = ()


def en(g, sala, x, y, cogidos=()):
    """Pone al guerrero en una sala, solo para el plano."""
    g.empieza()
    g.mem[SALA], g.mem[X], g.mem[Y] = sala, x, y
    for k in cogidos:
        g.mem[COGIDOS + k] = 1
    g.z.sp -= 2
    g.mem[g.z.sp], g.mem[g.z.sp + 1] = VUELTA & 255, VUELTA >> 8
    g.z.pc = 0x9664
    g.hasta_pc(VUELTA)
    return g


def distancias(g, fin, de_mas=60, tope=2000000):
    """A cuantas vueltas esta la meta desde cada situacion: anchura hacia delante hasta `de_mas` vueltas despues de encontrarla y, con todas las
    flechas apuntadas, anchura hacia atras desde ella. fin(g, p) dice si se ha llegado."""
    k0 = clave(g)
    nivel, cola, llegan, metas, hasta, n = {k0: 0}, deque([(k0, g.foto())]), {}, set(), None, 0
    while cola and n < tope:
        k, s = cola.popleft()
        if hasta is not None and nivel[k] > hasta:
            break
        for j in JUGADAS:
            if (k[4] or k[5]) and j in ("A", "AD", "AI", "B") and not k[3]:
                continue
            g.pon_foto(s)
            g.mem[QUE_SALE] = 0xFF
            p = g.vuelta(j, FIN_SECTOR)
            n += 1
            if p != MUERE and fin(g, p):
                metas.add(k)
                if hasta is None:
                    hasta = nivel[k] + de_mas
                continue
            if p != VUELTA:
                continue
            q = clave(g)
            llegan.setdefault(q, []).append(k)
            if q not in nivel:
                nivel[q] = nivel[k] + 1
                cola.append((q, g.foto()))
    d, cola = {k: 1 for k in metas}, deque(metas)
    while cola:
        q = cola.popleft()
        for k in llegan.get(q, ()):
            if k not in d:
                d[k] = d[q] + 1
                cola.append(k)
    return d, n


def recorre(g, fin=None, tope=400000, cogidos=None):
    """Anchura desde donde esta g. fin(g): si se cumple, para. Devuelve (padres, clave final): padres[clave] = (clave anterior, jugada)."""
    k0 = clave(g)
    padres, cola, primero = {k0: None}, deque([(k0, g.foto())]), {}
    n = 0
    while cola and n < tope:
        k, s = cola.popleft()
        for j in JUGADAS:
            if (k[4] or k[5]) and j in ("A", "AD", "AI", "B") and not k[3]:
                continue                                       # en el aire, arriba y abajo no hacen nada
            g.pon_foto(s)
            g.mem[QUE_SALE] = 0xFF
            p = g.vuelta(j, FIN_SECTOR)
            n += 1
            if p != VUELTA:
                if p != MUERE and fin and fin(g, p):
                    padres["fin"] = (k, j)
                    return padres, "fin", n
                continue
            q = clave(g)
            if q in padres:
                continue
            padres[q] = (k, j)
            if cogidos is not None:
                for o in range(39):
                    if g.mem[COGIDOS + o] and o not in cogidos:
                        cogidos[o] = q
            if fin and fin(g, p):
                return padres, q, n
            cola.append((q, g.foto()))
    return padres, None, n


def camino(padres, q):
    r = []
    while padres[q]:
        q, j = padres[q]
        r.append((j, q))
    return r[::-1]


if __name__ == "__main__":
    import time
    g = Rapida()
    en(g, int(sys.argv[1], 16), int(sys.argv[2]), int(sys.argv[3]))
    t, quien, pasos, cogidos = time.time(), {}, {}, {}
    padres, _q, n = recorre(g, None, 2000000, cogidos)
    for q in padres:                                           # el diccionario guarda el orden de llegada
        pasos[q] = pasos[padres[q][0]] + 1 if padres[q] else 0
        quien.setdefault(q[0], pasos[q])
    print("%d situaciones, %d jugadas, %.0f s, %d salas" % (len(padres), n, time.time() - t, len(quien)))
    print("salas:", " ".join("%02X:%d" % x for x in quien.items()))
    print("objetos:", " ".join("%d(%02X):%d" % (o, F.objetos()[o][1], pasos[q]) for o, q in cogidos.items()))
