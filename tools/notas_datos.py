#!/usr/bin/env python3
"""Las notas de los ficheros de datos que salen de contar: las letras, cada sala, cada pieza y cada sonido (src/mapas.mano) y cada dibujo
(src/enemigos.mano). Lo que no encaja en ninguna tabla se escribe a mano aqui, con lo que es.

Uso: notas_datos.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from formatos import M  # noqa: E402

SRC = os.path.join(os.path.dirname(AQUI), "src")
SONIDOS = [(0x7530, "disparo_1", "El disparo de la primera arma; tambien suena al coger cosas, al morir y al contar los puntos"),
           (0x754B, "disparo_2", "El disparo de la segunda arma"), (0x7564, "disparo_3", "El de la tercera"),
           (0x757D, "disparo_4", "El de la cuarta y el de la MAGNUM"),
           (0x7596, "bala_enemiga", "Un enemigo dispara (canal B); tambien al salir el menu (canal A)"),
           (0x75B7, "aviso", "En los letreros de entre sectores (canal B)"), (0x75CC, "tecla", "Cada tecla que se elige al redefinir"),
           (0x75DD, "jefe_grave", "Cae un jefe: lo que suena por el canal B"), (0x761A, "jefe_agudo", "Cae un jefe: lo que suena por el canal C"),
           (0x7658, "cola", "La ultima nota de la tabla anterior y su final: solo lo apunta 0xC9FC, que nadie llama"),
           (0x765B, "golpe_al_jefe", "Un disparo le da al jefe (canal C) o se elige algo en el menu (canal A)"),
           (0x7664, "cae_volador", "Cae un volador; tambien con cada pieza de la MAGNUM (canal B)"),
           (0x7677, "cae_andante", "Cae un andante (canal B) o un disparo le da a uno (canal C)")]
CUERPO = {(4, 24): "24x24", (3, 16): "16x16", (3, 8): "16x8", (5, 40): "32x40", (5, 24): "32x24", (4, 16): "24x16", (4, 8): "24x8"}


def salas():
    out, visto = [], {}
    for n in range(F.N_SALAS):
        visto.setdefault(F.dir_sala(n), []).append(n)
    ds = sorted(a for a in visto if 0x4300 <= a < 0x52A0)
    fin = 0x4300
    for a in ds:
        if a > fin:
            out.append(sobra(fin, a))
        n = visto[a]
        ps, f = F.partes(n[0])
        q = "la que llevan las %d salas que no existen: sin piezas" % len(n) if a == F.VACIA else \
            "Sala %s: %d piezas" % (", ".join("0x%02X" % x for x in n), len(ps))
        out.append("D 0x%04x 0x%04x sala_%s %s" % (a, f + 3, "vacia" if a == F.VACIA else "%02x" % n[0], q[0].upper() + q[1:]))
        out.append("F 0x%04x %s1,3" % (a, "3," * len(ps)))
        fin = f + 3
    out.append("D 0x%04x 0x52a0 hueco_salas Ceros, y tres bytes sueltos que nadie apunta" % fin)
    return out


SOBRAS = {}


def sobra(a, b):
    return "D 0x%04x 0x%04x sobra_%04x Ninguna de las 250 direcciones de 0x9C95 lleva aqui: restos de salas corregidas" % (a, b, a)


def piezas():
    out, fin, vistas = [], 0x52A0, set()
    ds = {}
    for n in range(64):
        a = F.pieza(n)["dir"]
        if 0x4000 <= a < 0x8000:
            ds.setdefault(a, []).append(n)
    for a in sorted(ds):
        n, P = ds[a], F.pieza(ds[a][0])
        if a > fin:
            out.append("D 0x%04x 0x%04x sobra_%04x Lo que sobra de la pieza anterior: era mas alta y le han recortado la cabecera" % (fin, a, fin))
            out.append("F 0x%04x 8" % fin)
        if not P["w"]:
            out.append("D 0x%04x 0x%04x pieza_%02d Una pieza de 0x0: nada" % (a, a + 2, n[0]))
            fin = a + 2
            continue
        t = {0: "de fondo", 1: "escala", 2: "suelo por el que se sube", 3: "solida", 0xB0: "mortal"}.get(P["tipo"], "tipo %02X" % P["tipo"])
        out.append("D 0x%04x 0x%04x pieza_%02d Pieza %s: %dx%d casillas, %s. Tamano y tipo, %d lineas de dibujo y %d de colores" % (
            a, P["fin"], n[0], " y ".join(map(str, n)), P["w"], P["h"], t, P["h"] * 8, P["h"]))
        out.append("F 0x%04x 2,%d" % (a, P["w"]))
        fin = P["fin"]
    out.append("D 0x%04x 0x6a0f hueco_piezas Ceros" % fin)
    return out


def sonidos():
    out = []
    for i, (a, n, t) in enumerate(SONIDOS):
        b = SONIDOS[i + 1][0] if i + 1 < len(SONIDOS) else 0x768A
        out += ["D 0x%04x 0x%04x sonido_%s %s. Dos bytes por paso: volumen y banderas, y el periodo; 0xFF, el final" % (a, b, n, t), "F 0x%04x 2" % a]
    return out


def mapas():
    out = ["D 0x4000 0x41d8 letras Las letras, de la 32 (espacio) a la 90 (Z), 8 bytes cada una. El espacio trae basura; al buscar RAM se pisan ese y la ! "
           "(0x892E), y 0x89C7 borra solo el espacio. De la ( a la + son los cuatro disparos; de la ! a la ', trozos de otro dibujo", "F 0x4000 8",
           "D 0x41d8 0x4300 sin_letras Donde irian las letras 91 a 127 hay codigo Z80 de otro programa (mira bits de (IY+1)); ningun letrero las usa", "F 0x41d8 8"]
    out += salas() + piezas()
    out += ["B 0x6a0f ===== LA FUENTE DE LOS AUTORES =====",
            "B 0x6a0f Aqui, en 0x7110-0x752F, en 0x768A-0x7917 y en 0x7F60-0x7FFF hay trozos del texto del programa, tal como lo escribian: dos bytes con",
            "B 0x6a0f el numero de linea, la linea y un 13. Es memoria que el juego usa de bufer o de variables, y al grabar la cinta llevaba lo de antes.",
            "B 0x6a0f LETECL (linea 8310) lee el teclado por los puertos 0xF4, 0xF6 y 0xF7 del Amstrad CPC: tools/fuente.py los saca con sus lineas.",
            "D 0x6a0f 0x7090 fuente_1 Lineas 5930 a 6980, del teclado a los letreros. El juego lo tapa con lo que guarda de debajo de cada figura (0x6A10), "
            "los colores de la sala (0x6C80) y los tipos de casilla (0x6E40)", "F 0x6a0f 16",
            "D 0x7090 0x70a0 filas_sin_usar Cuatro parejas como las de detras, para otro sitio: nadie las lee", "F 0x7090 w2",
            "D 0x70a0 0x70d8 filas_dibujo Para volcar el cuadro: de donde sale cada fila de casillas (bufer de 0xDE00) y a donde va en la VRAM. 0x9B8C "
            "lleva la primera en los registros y saca las demas con pop desde 0x70A4", "F 0x70a0 w2",
            "D 0x70d8 0x7110 filas_color Lo mismo para los colores: del bufer de 0x6C80 a la VRAM", "F 0x70d8 w2",
            "D 0x7110 0x7530 fuente_2 Lineas 7130 a 7970: imprimir una letra y el bucle de la partida. Despues son las variables del juego (0x717D-0x751B)",
            "F 0x7110 16"]
    out += sonidos()
    out += ["D 0x768a 0x7918 fuente_3 Lineas 8270 a 8780: leer una tecla en el Amstrad y poner las variables de salida", "F 0x768a 16"]
    nom = ["parado, a la izquierda", "andando a la izquierda, 1", "andando a la izquierda, 2", "andando a la izquierda, 3", "andando a la izquierda, 4",
           "parado, a la derecha", "andando a la derecha, 1", "andando a la derecha, 2", "andando a la derecha, 3", "andando a la derecha, 4",
           "en la escala, una mano", "en la escala, la otra"]
    for i, t in enumerate(nom):
        a = 0x7918 + 96 * i
        out += ["D 0x%04x 0x%04x guerrero_%02d El guerrero %s: 16x24, por linea dos parejas de dibujo y mascara" % (a, a + 96, i, t), "F 0x%04x 4" % a]
    q = ["una vida", "el arma", "proteccion contra los voladores", "pieza de la MAGNUM, sector 3", "llave del sector 3", "pieza de la MAGNUM, sector 2", "llave del sector 2",
         "pieza de la MAGNUM, sector 1", "llave del sector 1", "proteccion contra todo"]
    for i, t in enumerate(q):
        a = 0x7D98 + 36 * i
        out += ["D 0x%04x 0x%04x objeto_%02d Objeto: %s. 16x16 puntos y cuatro colores" % (a, a + 36, i + 1, t), "F 0x%04x 2" % a]
    out += ["D 0x7f00 0x7f60 guerrero_huesos El guerrero al tocar algo mortal: el esqueleto. Como los demas", "F 0x7f00 4",
            "D 0x7f60 0x8000 fuente_4 Lineas 10070 a 10180, esta ya para el MSX: es la rutina que en el juego quedo en 0x9259", "F 0x7f60 16"]
    return out


def enemigos():
    out = ["B 0x1800 Cada dibujo va cuatro veces seguidas, corrido 0, 2, 4 y 6 puntos (0xA863 escoge con los bits bajos de la X). La primera no necesita la",
           "B 0x1800 columna de mas, asi que va sin ella y deja sitio sin usar. Los que andan avanzan de 4 en 4: solo usan la 1 y la 3, y las 2 y 4 son los",
           "B 0x1800 mismos mirando al otro lado (0xB1E1)."]
    f = [(0x1800, 3, 16, "chispas16", "Estallido de 16x16, primer dibujo"), (0x18C0, 3, 16, "chispas16_b", "Segundo dibujo"),
         (0x1980, 4, 24, "blam", "El BLAM! que dejan los andantes al caer, primer dibujo"), (0x1B00, 4, 24, "blam_b", "Segundo dibujo")]
    for a, w, h, n, t in f:
        out += ["D 0x%04x 0x%04x %s %s" % (a, a + 4 * w * h, n, t), "F 0x%04x %s" % (a, ",".join([str(w - 1)] * h + [str(w)]))]
    out += ["D 0x1c80 0x1c90 chispa8 Lo que deja un disparo al dar: dos dibujos de 8x8", "F 0x1c80 8"]
    for a, n, t in ((0x1C90, "chispas8", "Estallido de 16x8, primer dibujo"), (0x1CF0, "chispas8_b", "Segundo dibujo")):
        out += ["D 0x%04x 0x%04x %s %s" % (a, a + 96, n, t), "F 0x%04x 2,2,2,2,2,2,2,2,3" % a]
    out += ["D 0x1d50 0x2b00 vacio_1 Ceros: 3.504 bytes"]
    T = [(0x2B00, 4, 24, "andante_00", "Andante 0"), (0x2C80, 4, 24, "andante_01", "Andante 1"), (0x2E00, 5, 24, "andante_02", "Andantes 2 y 12"),
         (0x2FE0, 4, 24, "andante_03", "Andantes 3 y 11: el que va en moto"), (0x3160, 4, 16, "andante_10", "Andante 10")]
    for a, w, h, n, t in T:
        out += ["D 0x%04x 0x%04x %s %s, %s" % (a, a + 4 * w * h, n, t, CUERPO[(w, h)]), "F 0x%04x %d" % (a, w)]
    out += ["D 0x3260 0x3580 jefe El jefe de los tres sectores, 32x40. Tapa los dibujos que habia para el volador 2 (0x3280) y el andante 4 (0x34C0), "
            "que siguen en las tablas y no salen en ninguna sala", "F 0x3260 5"]
    T = [(0x3580, 4, 8, "andante_05", "Andante 5"), (0x3600, 4, 24, "andante_06", "Andante 6"), (0x3780, 4, 24, "andante_07", "Andante 7"),
         (0x3900, 4, 24, "andante_08", "Andante 8"), (0x3A80, 4, 24, "andante_09", "Andante 9")]
    for a, w, h, n, t in T:
        out += ["D 0x%04x 0x%04x %s %s, %s" % (a, a + 4 * w * h, n, t, CUERPO[(w, h)]), "F 0x%04x %d" % (a, w)]
    for a, w, h, n, t in ((0x3C00, 3, 16, "volador_0", "Volador 0"), (0x3CC0, 3, 8, "volador_1", "Volador 1")):
        out += ["D 0x%04x 0x%04x %s %s, %s" % (a, a + 4 * w * h, n, t, CUERPO[(w, h)]), "F 0x%04x %d" % (a, w)]
    out += ["D 0x3d20 0x4000 vacio_2 Ceros"]
    return out


if __name__ == "__main__":
    for n, f in (("mapas", mapas), ("enemigos", enemigos)):
        with open(os.path.join(SRC, n + ".mano"), "w", encoding="utf-8", newline="\n") as s:
            s.write("# Generado por tools/notas_datos.py\n" + "\n".join(f()) + "\n")
