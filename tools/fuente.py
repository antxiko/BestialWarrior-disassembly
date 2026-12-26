#!/usr/bin/env python3
"""Los trozos de la fuente de los autores que quedaron en la cinta (src/mapas.asm): el numero de cada linea y su texto.

Cada linea son dos bytes con el numero, el texto (con tabuladores) y un 13. Las que estan cortadas por delante o por detras van con puntos.

Uso: fuente.py [fichero de salida]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from formatos import M  # noqa: E402

TROZOS = [(0x6A0F, 0x7090), (0x7110, 0x7530), (0x768A, 0x7918), (0x7F60, 0x8000)]


def lineas(a, b):
    """[(direccion, numero o None, texto, cortada)]"""
    r, primera = [], True
    while a < b:
        e = a if primera else a + 2
        while e < b and M.b(e) != 13:
            e += 1
        if primera:
            r.append((a, None, M.m(a, e - a).decode("latin-1"), True))
        elif e > a + 2:
            r.append((a, M.w(a), M.m(a + 2, e - a - 2).decode("latin-1"), e >= b))
        else:
            r.append((a, M.w(a) if a + 1 < b else None, "", e >= b))
        a, primera = e + 1, False
    return r


def texto():
    o = []
    for a, b in TROZOS:
        o.append("; 0x%04X-0x%04X" % (a, b - 1))
        for _d, n, t, c in lineas(a, b):
            et, _x, resto = t.partition(":") if ":" in t.split("\t")[0] else ("", "", t)
            op, _y, arg = resto.partition("\t")
            o.append(("%5s  %-8s %-5s %s" % (n if n is not None else "...", et + ":" if et else "", op, arg)).rstrip() + ("   ..." if c and n else ""))
    return "\n".join(o) + "\n"


if __name__ == "__main__":
    t = texto()
    if len(sys.argv) > 1:
        with open(sys.argv[1], "w", encoding="utf-8", newline="\n") as f:
            f.write(t)
    print(len([x for x in t.splitlines() if x[0] != ";"]), "lineas")
    if len(sys.argv) < 2:
        print(t)
