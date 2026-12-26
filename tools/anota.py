#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano).

  - "= direccion a|b||c" reparte comentarios entre las instrucciones que siguen a esa direccion.
  - "0f1a texto" comenta la instruccion de esa direccion.
  - "@ destino origen n" repite en destino los comentarios de las n instrucciones de origen: para las rutinas que el juego lleva copiadas.
  - lo que queda sin comentar y lee o escribe una variable lleva su nombre (src/variables.txt); lo que va con IX, el campo de la ficha.
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.

Uso: anota.py [--repasa modulo]    con --repasa escribe cada comentario al lado de su instruccion
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"portada": 0xB3B0, "mapas": 0x4000, "enemigos": 0x1800, "marco": 0xB3B0, "juego": 0x84D0}
FICHA = {0: "su X", 1: "su Y", 2: "su ancho, en columnas", 3: "su alto, en lineas", 4: "su dibujo", 5: "su dibujo", 6: "el bufer de lo que tapa",
         7: "el bufer de lo que tapa", 8: "su estado", 9: "su contador", 0x0A: "su otro contador", 0x0B: "los golpes que le quedan; 0, no esta"}


# lo que hace cada rutina, dicho donde la llaman
LLAMADAS = {0x85A3: "un numero al azar", 0x857A: "su sitio en el bufer de tipos", 0x8639: "lo que hay en esa fila de casillas",
            0x8616: "lo que hay en esa columna de casillas", 0x85F5: "su sitio en el bufer de dibujo", 0x8E81: "lo escribe", 0x91B9: "cierra el cuadro",
            0x9664: "monta la sala y la pinta", 0x8ED1: "su dibujo", 0xC718: "la pinta", 0xB164: "lo que hay en esas tres casillas",
            0xB177: "lo que hay en esas dos casillas", 0xC464: "una casilla", 0x8654: "se tocan?", 0xC193: "0,66 segundos", 0xC094: "apunta que lo tiene",
            0xC3A2: "suena", 0xC3B0: "suena", 0x8534: "catorce bytes", 0x8B87: "espera una tecla", 0x8D37: "una sola?", 0x92AE: "una casilla",
            0xC60C: "los suma", 0xB1A5: "a la sala de arriba", 0xB1B6: "a la sala de abajo", 0x84E1: "su direccion en la VRAM"}


def giro(mod, a):
    """Lo que se repite siempre igual: el VDP y las preguntas por el tipo de casilla."""
    n, op = mod.t.ilen(a), mod.b(a)
    i = mod.k[a]
    ant = mod.ins[i - 1] if i else a
    if op == 0xCD:
        return LLAMADAS.get(mod.t.word(a + 1))
    if op in (0xC4, 0xCC) and 0xA6C7 <= mod.t.word(a + 1) < 0xA776:
        return "si esta en pantalla"
    if n == 2 and op == 0xD3 and mod.b(a, 1) == 0x98:
        return "a la VRAM"
    if n == 2 and op == 0xF6 and mod.b(a, 1) == 0x40:
        return "bit 6: para escribir"
    if n == 2 and op == 0xD3 and mod.b(a, 1) == 0x99:
        return "el byte alto de la direccion" if mod.b(ant) == 0xF6 else "el byte bajo de la direccion de la VRAM"
    if n == 2 and op == 0xE6 and mod.b(a, 1) == 0x0F and mod.b(ant) in (0xCD, 0xC1, 0x32):
        return "sin los cuatro bits de lo que se coge"
    if n == 2 and op == 0xFE and mod.b(a, 1) in (2, 3) and mod.b(ant) in (0xE6, 0xC1) and a > 0xAE00:
        return "%d o mas: no deja pasar" % mod.b(a, 1)
    return None


class Modulo:
    def __init__(self, m):
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        self.org = ORG[m]
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins = []
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def oper(self, a):
        """La direccion de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.t.word(a + 1)
        if n == 4 and (op == 0xED or (op in (0xDD, 0xFD) and self.b(a, 1) in (0x21, 0x22, 0x2A))):
            return self.t.word(a + 2)
        return None


def lee(n):
    with open(os.path.join(S, n + ".mano"), encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln.startswith("@ "):
            _i, d, o, n = ln.split()
            i, j = mod.k[int(d, 16)], mod.k[int(o, 16)]
            for q in range(int(n)):
                if mod.b(mod.ins[i + q]) != mod.b(mod.ins[j + q]):
                    raise SystemExit("%s: %s: %04X no es la misma instruccion que %04X" % (nombre, ln, mod.ins[i + q], mod.ins[j + q]))
                if mod.ins[j + q] in com:
                    com[mod.ins[i + q]] = com[mod.ins[j + q]]
        elif ln.startswith("= "):
            _i, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, ln))
            for i, c in enumerate(t.split("|")):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        elif re.match(r"[0-9a-f]{4} ", ln):
            a, c = int(ln[:4], 16), ln[5:].strip()
            if a not in mod.k:
                raise SystemExit("%s: no es el principio de una instruccion: %s" % (nombre, ln))
            com[a] = c
        else:
            resto.append(ln)
    return resto + ["C 0x%04x %s" % (a, t) for a, t in sorted(com.items())]


def variables():
    v = {}
    with open(os.path.join(S, "variables.txt"), encoding="utf-8") as f:
        for ln in f:
            if ln.strip() and not ln.startswith("#"):
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def nombres(mod, hechos, va):
    out = []
    for a in mod.ins:
        if a in hechos:
            continue
        g = giro(mod, a)
        if g:
            out.append("C 0x%04x %s" % (a, g))
            continue
        n = mod.t.ilen(a)
        op, op2 = mod.b(a), mod.b(a, 1) if n > 1 else 0
        if op == 0xDD and n >= 3 and op2 not in (0x21, 0x22, 0x2A) and 0xA295 <= a < 0xA843:
            out.append("C 0x%04x %s" % (a, FICHA[mod.b(a, 2)]))
            continue
        v = mod.oper(a)
        if v is None or op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4):
            continue
        guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x73))
        if v in va:
            out.append("C 0x%04x %s%s" % (a, "guarda " if guarda else "", va[v]))
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n, ent = set(con.values()), [], None, 0, set(mod.tr["entries"])
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    rep = sys.argv[2] if "--repasa" in sys.argv else None
    va = variables()
    for m in ORG:
        mod = Modulo(m)
        L = reparte(lee(m), mod, m)
        L += nombres(mod, {int(x.split()[1], 16) for x in L if x[0] == "C"}, va)
        L += etiquetas(mod, L)
        if rep == m:
            com = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L if x[0] == "C"}
            nom = {int(x.split()[1], 16): " ".join(x.split(" ", 3)[2:]) for x in L if x[0] == "L"}
            with open(os.path.join(S, m + ".asm"), encoding="utf-8") as f:
                for ln in f:
                    k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
                    if k:
                        a = int(k.group(2), 16)
                        if a in nom:
                            print("--", nom[a])
                        print("%s %-26s %s" % (k.group(2), k.group(1).replace("\t", " "), com.get(a, "")))
            return
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
