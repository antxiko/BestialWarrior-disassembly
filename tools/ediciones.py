#!/usr/bin/env python3
"""Compara esta cinta con las otras copias y ediciones que haya en una carpeta (.cas, .tsx, .rom y .dsk). Solo lee.

Uso: ediciones.py [carpeta] [filtro]
"""
import os
import re
import struct
import subprocess
import sys
import tempfile

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

CAS = bytes.fromhex("1FA6DEBACC137D74")
OTRAS = "C:/Users/Antxiko/Documents/FERPECT/FERPECT MSX1"
NOMBRES = ("SCR", "DATOS 1", "DATOS 2", "MARC", "CODE")


def bloques(ruta):
    """Los bloques de una cinta: los contenidos, sin las cabeceras de sincronia."""
    with open(ruta, "rb") as f:
        d = f.read()
    if ruta.lower().endswith(".cas"):
        p = [m.start() for m in re.finditer(re.escape(CAS), d)] + [len(d)]
        return [d[a + 8:b] for a, b in zip(p, p[1:])]
    with tempfile.TemporaryDirectory(dir=os.path.join(os.path.dirname(AQUI), "work")) as t:
        subprocess.run([sys.executable, os.path.join(AQUI, "tsx_parse.py"), ruta, t], check=True, stdout=subprocess.DEVNULL)
        n = sorted((x for x in os.listdir(t) if x.startswith("block")), key=lambda x: int(re.sub(r"\D", "", x)))
        out = []
        for x in n:
            with open(os.path.join(t, x), "rb") as f:
                out.append(f.read())
        return out


def compara(ruta):
    """Por cada BIN de esta cinta, (direcciones distintas, contenido) del que carga en el mismo sitio, o None."""
    datos, r = [x for x in bloques(ruta) if len(x) > 300], []
    for i in range(5):
        v = F.lee(i)
        org, mejor = v[0] | v[1] << 8, None
        for x in datos:
            a, b, _c = struct.unpack("<HHH", x[:6])
            y = x[6:6 + b - a + 1]
            if (a, len(y)) == (org, len(v) - 6):
                dif = [org + k for k in range(len(y)) if v[6 + k] != y[k]]
                if mejor is None or len(dif) < len(mejor[0]):
                    mejor = (dif, y)
        r.append(mejor)
    return r


def tramos(dif, junta=3):
    t = []
    for a in dif:
        if t and a - t[-1][1] <= junta:
            t[-1][1] = a
        else:
            t.append([a, a])
    return t


def copias(carpeta, filtro="bestial"):
    for raiz, _c, fs in os.walk(carpeta):
        for n in sorted(fs):
            if re.search(filtro, n.lower()) and n.lower().endswith((".cas", ".tsx", ".rom", ".dsk")):
                yield os.path.join(raiz, n)


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else OTRAS
    for ruta in copias(d, sys.argv[2] if len(sys.argv) > 2 else "bestial"):
        print("== " + os.path.basename(ruta) + "  [" + os.path.basename(os.path.dirname(ruta)) + "]")
        if ruta.lower().endswith((".cas", ".tsx")):
            bas = b"".join(x for x in bloques(ruta) if len(x) == 256)
            print("   cargador:", bas.replace(b"\x1a", b"").decode("latin-1").replace("\r\n", " / ")[:400])
            for x in bloques(ruta):
                if len(x) > 300:
                    print("   BIN %04X-%04X, arranca en %04X" % struct.unpack("<HHH", x[:6]))
            for i, q in enumerate(compara(ruta)):
                if q is None:
                    print("   %s: no esta igual colocado" % NOMBRES[i])
                elif not q[0]:
                    print("   %s: igual" % NOMBRES[i])
                else:
                    ts = tramos(q[0], 8)
                    print("   %s: %d bytes distintos en %d tramos: %s" % (NOMBRES[i], len(q[0]), len(ts), " ".join("%04X-%04X" % tuple(t) for t in ts[:60])))
        else:
            with open(ruta, "rb") as f:
                v = f.read()
            for i in range(5):
                x = F.lee(i)[6:]
                ts = [x[k:k + 64] for k in range(0, len(x) - 63, 64) if len(set(x[k:k + 64])) > 4]
                print("   %s: %d de %d trozos de 64 bytes estan dentro" % (NOMBRES[i], sum(t in v for t in ts), len(ts)))


if __name__ == "__main__":
    main()
