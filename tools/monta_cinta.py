#!/usr/bin/env python3
"""La cinta, en las dos direcciones.

  prepara   de los bloques que saca tools/tsx_parse.py (work/cinta) a los cinco binarios que se desensamblan, uno por fichero, y al cargador en
            BASIC (src/cargador.bas, dos bloques de 256 bytes)
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original

Fichero de la cinta   carga          listado    donde se ejecuta
  SCR                 0xB3B0-0xD8CB  portada    donde carga
  DATOS (1)           0x8E20-0xCE1F  mapas      0x4000-0x7FFF: lo baja 0xD6D8
  DATOS (2)           0xA620-0xCE1F  enemigos   0x1800-0x3FFF: lo baja 0xD6D8, con la copia de la BIOS delante
  MARC                0xB3B0-0xCEAF  marco      donde carga
  CODE                0x84D0-0xDABF  juego      donde carga
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "c40f47784da4cb370d1560dabfe84f63744440ca54b92618b56481aeaa4d5467"
# nombre en la cinta, listado, direccion de carga, final y arranque de la cabecera, bytes que no son del fichero (detras del final)
FICHEROS = [("SCR", "portada", 0xB3B0, 0xD8CB, 0xB3B0, "11_SCR"), ("DATOS", "mapas", 0x8E20, 0xCE1F, 0x8E20, "13_DATOS"),
            ("DATOS", "enemigos", 0xA620, 0xCE1F, 0xA620, "15_DATOS"), ("MARC", "marco", 0xB3B0, 0xCEAF, 0xB3B0, "17_MARC"),
            ("CODE", "juego", 0x84D0, 0xDABF, 0x84D0, "19_CODE")]


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def prepara():
    for _n, m, a, b, r, f in FICHEROS:
        d = lee(W, "cinta", f + ".bin")
        assert struct.unpack("<HHH", d[:6]) == (a, b, r) and len(d) == 6 + b - a + 1, m
        with open(os.path.join(W, m + ".raw"), "wb") as s:
            s.write(d[6:])


def monta(d):
    bas = lee(RAIZ, "src", "cargador.bas")
    datos = [b"\xEA" * 10 + b"bestia", bas[:256], bas[256:]]
    for n, m, a, b, r, _f in FICHEROS:
        datos += [b"\xD0" * 10 + n.ljust(6).encode(), struct.pack("<HHH", a, b, r) + lee(d, m + ".bin")]
    man = json.loads(lee(RAIZ, "src", "cinta.json").decode("utf-8"))
    out, q = bytearray(b"ZXTape!\x1a" + bytes(man["version"])), iter(datos)
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        out.append(b["id"])
        if b["id"] == 0x4B:
            pay = next(q)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
