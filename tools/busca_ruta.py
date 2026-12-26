#!/usr/bin/env python3
"""Busca como pasar el juego entero solo con las teclas y lo deja en tests/ruta.json.

Va por tramos: de un objeto al siguiente, al jefe, a la salida. Para cada uno, tools/plano.py da a cuantas vueltas queda la meta desde cada sitio, sin
enemigos. Con eso, un haz sobre el propio juego, con el disparo apretado: prueba las siete jugadas y se queda con las situaciones que mas se acercan
con mas energia. Contra los jefes cuenta lo que se les quita. La partida no toca la memoria: solo el plano lo hace, y aparte.

Uso: busca_ruta.py [ancho del haz] [tramo desde el que sigue]
"""
import json
import os
import pickle
import sys
import time

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from partida import CAE, ENERGIA, ESCALA, FIN_SECTOR, GANA, PREMIO, SALA, SALTO, SIN_VIDAS, MUERE, VIDAS, VUELTA, X, Y  # noqa: E402
from plano import JUGADAS, Rapida, clave, distancias  # noqa: E402

RAIZ = os.path.dirname(AQUI)
SALIDA, PUNTO = os.path.join(RAIZ, "tests", "ruta.json"), os.path.join(RAIZ, "work", "tramo_%02d.pkl")
JEFES = {0xB2: 0x7454, 0x8F: 0x7455, 0xC2: 0x7456}
# un numero, un objeto; "jefe", la sala del jefe; "salida", el final del sector
TRAMOS = [23, 10, 31, "salida", 17, 21, 26, 16, ("sala", 0xB2), ("jefe", 0xB2), "salida",
          0, 2, 3, 7, 8, 28, ("sala", 0x8F), ("jefe", 0x8F), "salida", ("sala", 0xC2), ("jefe", 0xC2), "salida"]
PASO, PLANOS = 3, {}


def cumplido(g, p, que):
    if que == "salida":
        return p in (FIN_SECTOR, PREMIO, GANA)
    if isinstance(que, int):
        return p == VUELTA and g.tiene(que)
    if que[0] == "sala":
        return p == VUELTA and g.mem[SALA] == que[1]
    return p == VUELTA and g.mem[JEFES[que[1]]]


def tramo(g, que, ancho):
    """Las teclas de cada vuelta hasta la meta, con los enemigos."""
    s0 = g.foto()
    if que not in PLANOS:
        PLANOS[que] = distancias(g, lambda g, p: cumplido(g, p, que))
        g.pon_foto(s0)
    dist, n = PLANOS[que]
    k0 = clave(g)
    if k0 not in dist:
        raise SystemExit("no hay camino a %s" % (que,))
    print("  a %s hay %d vueltas (%d situaciones, %d jugadas probadas)" % (que, dist[k0], len(dist), n), flush=True)
    haz, t, n = [(s0, None)], time.time(), 0
    while True:
        nuevos = {}
        for s, h in haz:
            g.pon_foto(s)
            aire = (g.mem[SALTO] or g.mem[CAE]) and not g.mem[ESCALA]
            for j in ("", "D", "I") if aire else JUGADAS:
                g.pon_foto(s)
                hh, vivo = h, True
                for _ in range(PASO):
                    p = g.vuelta(j + "F", FIN_SECTOR)
                    hh = (hh, j + "F")
                    if p in (MUERE, SIN_VIDAS):
                        vivo = False
                        break
                    if cumplido(g, p, que):
                        return desenrolla(hh), g.foto(), p
                q = clave(g) if vivo else None
                if q not in dist:
                    continue
                m = g.mem
                v = -dist[q] + 4 * m[ENERGIA]
                c = (m[SALA], m[X] >> 2, m[Y] >> 2, m[SALTO], m[ENERGIA] >> 3, m[0x71E6] + m[0x7215] + m[0x7244] + m[0x7273])
                if c not in nuevos or nuevos[c][0] < v:
                    nuevos[c] = (v, g.foto(), hh)
        if not nuevos:
            raise RuntimeError("sin salida en %s, paso %d" % (que, n))
        haz = [(s, h) for _v, s, h in sorted(nuevos.values(), key=lambda x: -x[0])[:ancho]]
        n += 1
        if n % 40 == 0:
            g.pon_foto(haz[0][0])
            print("    faltan %d, %s, %.0f s" % (dist[clave(g)], g.estado(), time.time() - t), flush=True)
        if n > 1500:
            raise RuntimeError("no avanza")


def desenrolla(h):
    r = []
    while h:
        h, j = h
        r.append(j)
    return r[::-1]


def pelea(g, que, ancho):
    """El jefe: todas las jugadas, de cuatro en cuatro vueltas, sin salir de la sala. Vale mas lo que se le quita."""
    haz, t, n, var = [(g.foto(), None)], time.time(), 0, JEFES[que[1]]
    while True:
        nuevos = {}
        for s, h in haz:
            for j in ("F", "DF", "IF", "AF", "ADF", "AIF"):
                g.pon_foto(s)
                hh = h
                vivo = True
                for _ in range(PASO):
                    p = g.vuelta(j, FIN_SECTOR)
                    hh = (hh, j)
                    if p != VUELTA or g.mem[SALA] != que[1]:
                        vivo = False
                        break
                    if g.mem[var]:
                        return desenrolla(hh), g.foto(), p
                if not vivo:
                    continue
                m = g.mem
                b = m[0x71E6] if m[0x71E6] else 101
                v = 3 * m[ENERGIA] - 6 * b - (abs(m[X] - 92) if b == 101 else 0) * .5
                c = (b, m[ENERGIA], m[X] >> 3, m[Y] >> 3)
                if c not in nuevos or nuevos[c][0] < v:
                    nuevos[c] = (v, g.foto(), hh)
        if not nuevos:
            raise RuntimeError("el jefe gana en el paso %d" % n)
        haz = [(s, h) for _v, s, h in sorted(nuevos.values(), key=lambda x: -x[0])[:ancho * 2]]
        n += 1
        if n % 20 == 0:
            g.pon_foto(haz[0][0])
            print("    paso %d, al jefe le quedan %d, %s, %.0f s" % (n, g.mem[0x71E6], g.estado(), time.time() - t), flush=True)


def junta(js):
    out = []
    for j in js:
        if out and out[-1][0] == j:
            out[-1][1] += 1
        else:
            out.append([j, 1])
    return out


def main():
    ancho = int(sys.argv[1]) if len(sys.argv) > 1 else 16
    desde = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    g = Rapida().empieza()
    hechos = []
    if desde:
        with open(PUNTO % desde, "rb") as f:
            foto, hechos, extra = pickle.load(f)
        ram, vram = extra
        g.mem[:], g.vram[:] = ram, vram
        g.pon_foto(foto)
    for i in range(desde, len(TRAMOS)):
        que = TRAMOS[i]
        print("tramo %d: %s. %s" % (i, que, g.estado()), flush=True)
        a = ancho
        PLANOS.clear()
        s0 = g.foto()
        while True:
            try:
                js, fin, p = (pelea if isinstance(que, tuple) and que[0] == "jefe" else tramo)(g, que, a)
                break
            except RuntimeError as e:
                print("  ", e, flush=True)
                a *= 2
                g.pon_foto(s0)
                if a > 300:
                    raise
        g.pon_foto(fin)
        hechos.append([str(que), junta(js)])
        with open(SALIDA, "w", encoding="utf-8", newline="\n") as f:
            json.dump(hechos, f)
        print("  hecho: %d vueltas; %s" % (len(js), g.estado()), flush=True)
        if p == GANA:
            print("GANADO")
            return
        if p == PREMIO:
            g.pasa_premio()
        elif p == FIN_SECTOR:
            g.pulsa()
            g.hasta_pc(VUELTA)
        with open(PUNTO % (i + 1), "wb") as f:
            pickle.dump((g.foto(), hechos, (bytes(g.mem), bytes(g.vram))), f)


if __name__ == "__main__":
    main()
