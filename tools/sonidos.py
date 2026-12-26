#!/usr/bin/env python3
"""Los sonidos de Bestial Warrior, ejecutando las rutinas del juego que los piden y apuntando lo que la interrupcion escribe en el PSG.

No hay musica: el juego solo tiene las trece listas de 0x7530-0x7689, y todas duran menos de dos segundos y medio.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
from partida import Partida  # noqa: E402
from psg_sintesis import MUESTREO, a_mp3, sintetiza  # noqa: E402

CORTO = 0.6                                              # los MP3 mas cortos se alargan con silencio
LISTAS = {"A": 0x9437, "B": 0x9439, "C": 0x943B}
# nombre: (rutina que lo pide, lo que hay que poner antes, que es)
SONIDOS = {"disparo_1": (0x9440, None, "el disparo de la primera arma; tambien al coger algo, al morir y al contar los puntos"),
           "disparo_2": (0xB6A4, 2, "el disparo de la segunda arma"), "disparo_3": (0xB6A4, 3, "el de la tercera"),
           "disparo_4": (0xB6A4, 4, "el de la cuarta y el de la MAGNUM"), "bala_enemiga": (0xB6E3, None, "un enemigo dispara"),
           "golpe_andante": (0xBDC5, None, "un disparo le da a un enemigo que aguanta mas de uno"), "golpe_jefe": (0xBDCC, None, "un disparo le da al jefe"),
           "cae_andante": (0xC9DA, None, "cae un enemigo de los que andan"), "cae_volador": (0xC9E1, None, "cae uno de los que vuelan"),
           "cae_jefe": (0xC9EF, None, "cae un jefe: dos canales"), "menu": (0x945D, None, "al salir el menu"), "opcion": (0x9447, None, "al elegir en el menu"),
           "tecla": (0x9456, None, "cada tecla al redefinir"), "aviso": (0xC9E8, None, "en los letreros de la MAGNUM y al dejar los creditos")}


def sonido(n, hz=50):
    """[[(registro, valor)] de cada cuadro], desde que se pide hasta que las tres listas acaban; y las listas que usa."""
    rutina, armas, _q = SONIDOS[n]
    g = Partida(hz=hz).menu()
    while any(g.mem[g.w(a)] != 0xFF for a in LISTAS.values()):     # que se calle el menu
        g.un_cuadro()
    for _ in range(4):
        g.un_cuadro()
    antes = [g.w(a) for a in LISTAS.values()]
    if armas:
        g.mem[0x7410], g.mem[0x7403], g.mem[0x717D] = armas, 1, 100  # cuantos disparos, mirando a la derecha y lejos del borde
    ini = [(r, g.psg[r]) for r in range(14)]
    g.al_psg()
    g.llama(rutina)
    usa = {c: g.w(a) for (c, a), b in zip(LISTAS.items(), antes) if g.w(a) != b}
    out = [ini]
    while True:
        g.un_cuadro()
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if all(g.mem[g.w(a)] == 0xFF for a in LISTAS.values()) and len(out) > 3:
            for _ in range(4):
                g.un_cuadro()
                out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
            return out, usa


def larga(m):
    k = int(CORTO * MUESTREO) + 1
    return np.concatenate([m.astype(float), np.zeros(max(k - len(m), MUESTREO // 20))]).astype(np.int16)


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    for n, (a, _x, q) in SONIDOS.items():
        c, usa = sonido(n)
        w = larga(sintetiza(c, 50))
        a_mp3(w, os.path.join(d, n + ".mp3"))
        print("%-14s 0x%04X  %-24s %.2f s, MP3 %.2f s, %d bytes: %s" % (
            n, a, " ".join("%s 0x%04X" % x for x in usa.items()), (len(c) - 5) / 50, len(w) / MUESTREO, os.path.getsize(os.path.join(d, n + ".mp3")), q))
