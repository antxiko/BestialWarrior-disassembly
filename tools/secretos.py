#!/usr/bin/env python3
"""Lo que se afirma de los fallos y rarezas del juego, comprobado ejecutandolo. Cada funcion devuelve lo que miran los tests.

Uso: secretos.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from partida import ENERGIA, MENU, MUERE, Partida, SALA, SIN_VIDAS, VIDAS, VUELTA  # noqa: E402

RECORD = 0x7434


def vram_deprisa():
    """{direccion del out: bytes de VRAM mandados con menos de 29 ciclos desde el anterior mientras se ve la imagen}: al cambiar de sala una vez y,
    aparte, en las vueltas de juego sin cambiar de sala."""
    from partida import lee_ruta
    g = Partida().empieza()
    r, sala = [{}, {}], g.mem[SALA]
    for t, n in lee_ruta("guiones")["a_la_sala_25"]:
        for _ in range(n):
            g.rapidas[:] = [0] * 65536
            g.vuelta(t)
            q = r[0] if g.mem[SALA] != sala else r[1]
            sala = g.mem[SALA]
            for a in range(0x84D0, 0xCB52):
                if g.rapidas[a]:
                    q[a - 2] = q.get(a - 2, 0) + g.rapidas[a]
    return r


def record():
    """Dos partidas seguidas: el record tras la primera, el que hay al empezar la segunda y el que queda tras perderla con menos puntos."""
    g = Partida().empieza()
    from partida import lee_ruta
    p, r = VUELTA, []
    ida = [tuple(x) for x in lee_ruta("guiones")["a_la_sala_25"]]
    for espera in (400, 0):
        for t, n in ida:
            for _ in range(n):
                p = g.vuelta(t)
        for _ in range(espera):                                    # disparando se suman unos puntos
            if p == SIN_VIDAS:
                break
            p = g.vuelta("F")
            if p == MUERE:
                p = g.hasta_pc(VUELTA, SIN_VIDAS)
        while p != SIN_VIDAS:
            p = g.vuelta("")
            if p == MUERE:
                p = g.hasta_pc(VUELTA, SIN_VIDAS)
        puntos = g.puntos()
        g.pulsa()
        g.hasta_pc(MENU)
        tras = int("".join(map(str, g.mem[RECORD:RECORD + 4])))
        g.pulsa("0")
        g.hasta_pc(0x8EEB)
        g.pulsa()
        r.append((puntos, tras, int("".join(map(str, g.mem[RECORD:RECORD + 4])))))
        g.hasta_pc(VUELTA)
        p = VUELTA
    return r


def canal_b():
    """El registro 7 en cada paso del mismo sonido (0x7677) por el canal B y por el C: los bits de tono y ruido de cada uno."""
    import sonidos
    r = {}
    for n, tono, ruido in (("cae_andante", 1, 4), ("golpe_andante", 2, 5)):
        c, _u = sonidos.sonido(n)
        reg7, vol = 0x3F, 0
        s = set()
        for cu in c[1:]:
            for a, v in cu:
                if a == 7:
                    reg7 = v
                if a == {1: 9, 2: 10}[tono]:
                    vol = v
            if vol:
                s.add((reg7 >> tono & 1, reg7 >> ruido & 1))
        r[n] = s
    return r


def ritmo():
    """Vueltas por segundo a 50 y a 60 Hz."""
    r = []
    for hz in (50, 60):
        g = Partida(hz=hz).empieza()
        c = g.ciclos
        for _ in range(60):
            g.vuelta("")
        r.append(round(60 * 3579545 / (g.ciclos - c), 1))
    return r


def pausa_y_abortar():
    """En pausa ABORTAR no hace nada; con cualquier otra tecla sigue, y entonces si."""
    g = Partida().empieza()
    g.pulsa("pausa")
    g.hasta_pc(0x8F6E)
    g.pulsa("abortar")
    for _ in range(50):
        g.hasta_pc(0x8F6E)
    sigue = g.mem[0x73F3]
    g.pulsa("izquierda")
    g.hasta_pc(0x8F7D)
    g.pulsa("abortar")
    return sigue, g.hasta_pc(MENU) == MENU


def golpes():
    """Lo que quita cada cosa: un roce con un andante, una bala, la bala del jefe. Se llama a las rutinas con la barra llena."""
    g = Partida().empieza()
    r = []
    for d in (0xCA0A, 0xCA1B, 0xBD7E):
        g.mem[ENERGIA] = 88
        g.llama(d)
        r.append(88 - g.mem[ENERGIA])
    return r


def sala_secreta():
    """La ruta hasta el sector 4 y, desde alli, el guion de los coches: las salas por las que pasa al final y las vidas antes y despues."""
    from partida import FIN_SECTOR, PREMIO, lee_ruta
    g = Partida().empieza()
    for _q, js in lee_ruta():
        for t, k in js:
            for _ in range(k):
                p = g.vuelta(t, FIN_SECTOR)
        if p == FIN_SECTOR:
            g.pulsa()
            g.hasta_pc(VUELTA)
        if p == PREMIO:
            g.pasa_premio()
            break
    antes, salas = g.mem[VIDAS], []
    for t, k in lee_ruta("guiones")["a_los_coches"]:
        for _ in range(k):
            g.vuelta(t)
            if not salas or salas[-1] != g.mem[SALA]:
                salas.append(g.mem[SALA])
    return salas[-2:], antes, g.mem[VIDAS]


if __name__ == "__main__":
    print("la sala secreta:", sala_secreta())
    print("bytes demasiado seguidos, por direccion:", [{"%04X" % a: n for a, n in q.items()} for q in vram_deprisa()])
    print("canal B y C:", canal_b())
    print("vueltas por segundo a 50 y 60 Hz:", ritmo())
    print("pausa:", pausa_y_abortar())
    print("golpes:", golpes())
    print("puntos, record al volver al menu y al empezar otra:", record())
