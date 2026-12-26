#!/usr/bin/env python3
"""Jugar a Bestial Warrior con las teclas: de los creditos al menu, y del menu a la partida; en ella, una decision por vuelta (0x8EFA).

Un guion es una lista de (teclas, vueltas); las teclas, letras juntas: D derecha, I izquierda, A arriba (saltar), B abajo, F disparo.
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina  # noqa: E402

VUELTA, CREDITOS, MENU, MUERE, GANA, SIN_VIDAS, PREMIO, FIN_SECTOR = 0x8EFA, 0xCA71, 0x8A1E, 0xBE68, 0xC19F, 0xC146, 0xC84A, 0xC328
VUELCA, ESPERA, REPONE = 0xA67A, 0x8B87, 0xA67D
TECLAS = {"D": "derecha", "I": "izquierda", "A": "arriba", "B": "abajo", "F": "disparo", "P": "pausa", "X": "abortar"}
SALA, X, Y, VIDAS, ENERGIA, ARMA, COGIDOS, ESCALA, SALTO, CAE = 0x73B4, 0x71AC, 0x71AD, 0x7417, 0x7418, 0x745D, 0x73B6, 0x73F9, 0x73FA, 0x73FB


class Partida(Maquina):
    def creditos(self):
        self.carga()
        self.hasta_pc(CREDITOS)
        return self

    def menu(self):
        """Los creditos esperan una tecla: el espacio."""
        self.creditos()
        self.pulsa("disparo")
        self.hasta_pc(MENU)
        self.pulsa()
        self.hasta_pc(MENU)
        return self

    def empieza(self, palanca=False):
        self.menu()
        if palanca:
            self.pulsa("2")
            self.hasta_pc(0x8AB2)
        self.pulsa("0")
        self.hasta_pc(0x8EE8)
        self.pulsa()
        self.hasta_pc(0x8FA7 if palanca else VUELTA)
        return self

    def aprieta(self, teclas):
        self.pulsa(*(TECLAS[t] for t in teclas))

    def vuelta(self, teclas="", *otras):
        """Una vuelta con esas teclas, hasta la decision siguiente. Devuelve donde se ha parado."""
        self.aprieta(teclas)
        return self.hasta_pc(VUELTA, MUERE, GANA, SIN_VIDAS, PREMIO, *otras)

    def pasa_premio(self):
        """El letrero de la MAGNUM espera una tecla."""
        self.pulsa()
        self.hasta_pc(0xC87D)
        self.un_cuadro()
        self.pulsa("disparo")
        self.hasta_pc(0xC887)
        self.pulsa()
        return self.hasta_pc(VUELTA)

    def puntos(self):
        return int("".join(str(c) for c in self.mem[0x742C:0x7430]))

    def tiene(self, k):
        return self.mem[COGIDOS + k]

    def estado(self):
        m = self.mem
        return "sala %02X x %d y %d energia %d vidas %d arma %d puntos %d" % (m[SALA], m[X], m[Y], m[ENERGIA], m[VIDAS], m[ARMA], self.puntos())


def lee_ruta(n="ruta"):
    with open(os.path.join(os.path.dirname(AQUI), "tests", n + ".json"), encoding="utf-8") as f:
        return json.load(f)


if __name__ == "__main__":
    from pantalla import guarda
    g = Partida().empieza()
    c0 = g.ciclos
    print(g.estado())
    for i in range(60):
        g.vuelta("")
    print("ciclos por vuelta", (g.ciclos - c0) / 60, "cuadros", (g.ciclos - c0) / 60 / (313 * 228), g.estado())
    guarda(g.indices(), "work/p0.png", 2)
