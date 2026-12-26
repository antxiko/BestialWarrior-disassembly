#!/usr/bin/env python3
"""Compara lo dibujado desde la cinta (tools/pintor.py) con la VRAM del emulador, byte a byte: las pantallas fijas y la partida entera.

Uso: coteja.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from partida import CREDITOS, FIN_SECTOR, GANA, MENU, PREMIO, Partida, VUELTA, lee_ruta  # noqa: E402
import pintor as P  # noqa: E402


def distintos(v, g):
    a, b = bytes(v.v)[:0x3800], bytes(g.vram)[:0x3800]
    return sum(x != y for i, (x, y) in enumerate(zip(a, b)) if i != 0x1B00)       # 0x1B00: la marca que apaga los sprites


def portada():
    g = Partida()
    g.portada()
    return distintos(P.Vram(0), g)


def menus():
    """Los creditos y el menu, montados aqui letrero a letrero."""
    g = Partida().creditos()
    v = P.Vram()
    v.rotulo()
    for a in (0xCA7F, 0xCA8C, 0xCA9C, 0xCAA9, 0xCAB7):
        v.letrero(a)
    r = [distintos(v, g)]
    g.pulsa("disparo")
    g.hasta_pc(MENU)
    v = P.Vram()
    v.cierra()
    v.rotulo()
    for a in (0x8E36, 0x8E44, 0x8E52, 0x8E60, 0x8E6B):
        v.letrero(a)
    r.append(distintos(v, g))
    g.pulsa()
    g.hasta_pc(MENU)
    g.pulsa("3")
    g.hasta_pc(0x8BC6)
    v = P.Vram()
    v.cierra()
    for a in (0x8B1E, 0x8B2D, 0x8B3C, 0x8B4B, 0x8B5A, 0x8B69, 0x8B78):
        v.letrero(a)
    r.append(distintos(v, g))
    return r


def ruta(habla=False):
    """La partida entera de tests/ruta.json: pantallas comparadas, bytes distintos y como acaba."""
    g = Partida().carga()
    s = P.Sesion(g)
    g.pulsa()
    s.hasta(CREDITOS)
    g.pulsa("disparo")
    s.hasta(MENU)
    g.pulsa()
    s.hasta(MENU)
    g.pulsa("0")
    s.hasta(0x8EE8)
    g.pulsa()
    s.hasta(VUELTA)
    r = dict(vueltas=0, sectores=[], perdidas=0)
    c0 = g.ciclos
    for que, js in lee_ruta():
        for t, k in js:
            for _ in range(k):
                p = s.vuelta(t, FIN_SECTOR)
                r["vueltas"] += 1
        if habla:
            print(que, r["vueltas"], g.estado(), s.cotejos, flush=True)
        if p in (FIN_SECTOR, PREMIO, GANA):
            r["sectores"].append((r["vueltas"], g.puntos(), g.mem[0x7417], g.mem[0x7418]))
        if p == FIN_SECTOR:
            g.pulsa()
            s.hasta(VUELTA)
        elif p == PREMIO:
            g.pulsa()
            s.hasta(0xC87D)
            g.pulsa("disparo")
            s.hasta(0xC887)
            g.pulsa()
            s.hasta(VUELTA)
        elif p != VUELTA and p != GANA:
            r["perdidas"] += 1
    r["segundos"] = (g.ciclos - c0) / 3579545
    if p == GANA:
        s.hasta(0xC1BA)
        s.coteja("final")
    r.update(ganada=p == GANA, cotejos=s.cotejos, distintos=s.distintos, puntos=g.puntos(), vidas=g.mem[0x7417])
    return r


if __name__ == "__main__":
    print("pantalla de carga:", portada(), "bytes distintos")
    print("creditos, menu y redefinir:", menus(), "bytes distintos")
    print(ruta(True))
