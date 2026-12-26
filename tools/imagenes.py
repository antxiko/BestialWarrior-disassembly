#!/usr/bin/env python3
"""Las imagenes fijas de Bestial Warrior, dibujadas desde la cinta (tools/formatos.py y tools/pintor.py). No hay ninguna captura.

Uso: imagenes.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from PIL import Image, ImageDraw, ImageFont  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from formatos import M  # noqa: E402
from pantalla import PALETA, imagen, pantalla_vram  # noqa: E402

D = sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes"
AMARILLO, BLANCO, ROJO, VERDE, CELESTE, FONDO = (255, 230, 90), (255, 255, 255), (255, 120, 110), (120, 240, 130), (110, 230, 250), (28, 28, 44)
OBJ = {1: ("VIDA", "LIFE"), 2: ("ARMA", "WEAPON"), 3: ("ESCUDO (voladores)", "SHIELD (flyers)"), 10: ("ESCUDO TOTAL", "FULL SHIELD")}
MAGNUM, LLAVE = ("PIEZA DE LA MAGNUM", "MAGNUM PART"), ("LLAVE", "KEY")
BICHO = {"es": ["cavernicola", "insecto", "pajaro", "motorista", "", "cangrejo", "soldado de capucha", "soldado de gorra", "soldado de casco", "latiguero",
                "escorpion", "motorista", "pajaro"],
         "en": ["caveman", "insect", "bird", "biker", "", "crab", "hooded soldier", "capped soldier", "helmet soldier", "whipper", "scorpion", "biker", "bird"]}
VUELA = {"es": ["demonio", "medusa"], "en": ["demon", "jellyfish"]}


def fuente(t=11):
    for f in ("consolab.ttf", "consola.ttf", "DejaVuSansMono.ttf"):
        try:
            return ImageFont.truetype(f, t)
        except OSError:
            pass
    return ImageFont.load_default()


def guarda(im, n, peq=0):
    im.save(os.path.join(D, n + ".png"), optimize=True)
    if peq:
        im.convert("RGB").resize((im.width // peq, im.height // peq), Image.BOX).save(os.path.join(D, n + "_peq.png"), optimize=True)


def de_vram(v, z=2):
    return imagen(pantalla_vram(v.v, v.borde), z)


def dibujo(a, w, h, k=0, c=15, fondo=1, z=1, justas=1):
    """Una de las cuatro copias de un enemigo; las `justas` primeras van sin la columna de mas."""
    cols = w - 1 if k < justas else w
    b = a + k * (w * h & 255)
    return imagen([[c if M.b(b + l * cols + i // 8) >> (7 - i % 8) & 1 else fondo for i in range(cols * 8)] for l in range(h)], z)


def figura(a, c=15, fondo=1, z=1):
    """El guerrero: 16x24, dibujo y mascara."""
    f = []
    for l in range(24):
        r = []
        for q in range(2):
            d, k = M.b(a + 4 * l + 2 * q), M.b(a + 4 * l + 2 * q + 1)
            r += [c if d >> (7 - i) & 1 else (fondo if k >> (7 - i) & 1 else 1) for i in range(8)]
        f.append(r)
    return imagen(f, z)


def objeto(d, z=1):
    a = M.w(F.DIB_OBJETOS + 2 * (d - 1))
    f = [[0] * 16 for _ in range(16)]
    for l in range(16):
        for q in range(2):
            b, c = M.b(a + 2 * l + q), M.b(a + 32 + (l >> 3) * 2 + q)
            for i in range(8):
                f[l][q * 8 + i] = (c >> 4 if b >> (7 - i) & 1 else c & 14) or 1
    return imagen(f, z)


# ---------------------------------------------------------------- los mapas
def quien_sale(n, idioma):
    f, i = F.ficha(n), 0 if idioma == "es" else 1
    if not any(f["cuantos"]):
        return []
    r = []
    if f["conducta"] == 3:
        return [("jefe", "boss")[i]]
    if f["conducta"] in (1, 2):
        r.append(BICHO[idioma][f["andante"]])
    if f["conducta"] in (0, 2):
        r.append(VUELA[idioma][f["volador"]])
    return r


def mapa(k, idioma=None, z=1):
    """El sector k. Con idioma, con lo que sale: los enemigos en sus puertas y huecos, los objetos, el principio y la salida."""
    s = F.SECTORES[k]
    x0, x1 = min(n % 25 for n in s), max(n % 25 for n in s)
    y0, y1 = min(n // 25 for n in s), max(n // 25 for n in s)
    W, H, T = 224, 112, 44 if idioma else 0
    im = Image.new("RGB", ((x1 - x0 + 1) * (W + 6), (y1 - y0 + 1) * (H + T + 4)), FONDO)
    dr, i = ImageDraw.Draw(im), 0 if idioma == "es" else 1
    for n in s:
        S = P.sala(n)
        x, y = (n % 25 - x0) * (W + 6) + 3, (n // 25 - y0) * (H + T + 4) + 2 + T
        im.paste(imagen(S.lineas()).convert("RGB"), (x, y))
        if not idioma:
            continue
        f, q = F.ficha(n), quien_sale(n, idioma)
        arriba, col = "%02X" % n, BLANCO
        if S.objeto and (k, n) != (1, 0x0B):                     # desde el sector 1 no se llega a esa vida: hay un muro
            t = S.objeto[2]
            arriba, col = arriba + " " + (OBJ[t] if t in OBJ else MAGNUM if t in (4, 6, 8) else LLAVE)[i], AMARILLO
            dr.rectangle((x + (S.objeto[3] - 2) * 8 - 3, y + (S.objeto[4] - 2) * 8 - 3, x + (S.objeto[3]) * 8 + 2, y + S.objeto[4] * 8 + 2), outline=AMARILLO)
        if n == F.INICIO[k]:
            arriba, col = arriba + (" EMPIEZA", " START")[i], VERDE
        if n == F.SALIDA[k]:
            arriba, col = arriba + (" SALIDA", " EXIT")[i], VERDE
        abajo, color = ", ".join(q) + (" x%d" % sum(f["cuantos"]) if q else ""), CELESTE
        if f["conducta"] == 3:
            abajo, color = ("JEFE: %d disparos", "BOSS: %d hits")[i] % {0xB2: 40, 0x8F: 70, 0xC2: 100}[n], ROJO
            e = F.enemigo("jefe", 0)
            pega(im, dibujo(e["dibujo"], e["w"], e["h"]), x + 160 - 16, y + {0xB2: 80, 0x8F: 72, 0xC2: 64}[n] - 16)
        elif any(f["cuantos"]):
            if f["conducta"] in (1, 2):
                e = F.enemigo("andante", f["andante"])
                for (px, py), v in ((f["puerta_izq"], 2), (f["puerta_der"], 3)):
                    if py:
                        pega(im, dibujo(e["dibujo"], e["w"], e["h"], v), x + px - 16 + (8 if v == 2 else -8), y + py - 16)
            if f["conducta"] in (0, 2):
                e = F.enemigo("volador", f["volador"])
                for px, py in (f["hueco1"], f["hueco2"]):
                    pega(im, dibujo(e["dibujo"], e["w"], e["h"]), x + px - 16, y + py - 16)
        for j, (t, c) in enumerate(((arriba, col), (abajo, color))):
            tam = 18
            while dr.textlength(t, font=fuente(tam)) > W:
                tam -= 1
            dr.text((x, y - T + 2 + 20 * j), t, fill=c, font=fuente(tam))
    return im


def pega(im, d, x, y):
    """Suma el dibujo, como el juego: lo negro no tapa."""
    d = d.convert("RGB")
    p, q = im.load(), d.load()
    for j in range(d.height):
        for i in range(d.width):
            if q[i, j] != (0, 0, 0) and 0 <= x + i < im.width and 0 <= y + j < im.height:
                p[x + i, y + j] = q[i, j]


# ---------------------------------------------------------------- las pantallas
def pantallas():
    guarda(de_vram(P.Vram(0)), "pantalla_de_carga")
    guarda(de_vram(P.Vram()), "marco")
    v = P.Vram()
    v.rotulo()
    for a in (0xCA7F, 0xCA8C, 0xCA9C, 0xCAA9, 0xCAB7):
        v.letrero(a)
    guarda(de_vram(v), "creditos")
    v = P.Vram()
    v.cierra()
    v.rotulo()
    for a in (0x8E36, 0x8E44, 0x8E52, 0x8E60, 0x8E6B):
        v.letrero(a)
    guarda(de_vram(v), "pantalla_menu")
    v = P.Vram()
    v.cierra()
    for a in (0x8B1E, 0x8B2D, 0x8B3C, 0x8B4B, 0x8B5A, 0x8B69, 0x8B78):
        v.letrero(a)
    for f, (t, c) in enumerate((("P ", 1), ("O ", 1), ("Q ", 1), ("A ", 1), ("SP", 1), ("0 ", 3), ("9 ", 3))):
        v.escribe(21, 5 + f, c, t.encode())
    guarda(de_vram(v), "pantalla_redefinir")
    for n, textos in (("sector_1", (0x9416,)), ("sector_2", (0xC35F,)), ("sector_3", (0xC36B,)), ("sector_4", (0xC377,))):
        v = P.Vram()
        s = P.sala(F.INICIO[int(n[-1])])
        partida(v)
        if n != "sector_1":
            v.cambia_arma(1, 4 if n != "sector_4" else 5)
        v.cuadro(s.pix, s.col)
        for a in textos:
            v.letrero(a)
        guarda(de_vram(v), n)
    for n, textos in (("pantalla_mision_fracasada", (0xC179, 0xC16D)), ("lo_conseguiste", (0xC1CD,)), ("pantalla_bonos", (0xC76D,)),
                      ("pantalla_final", (0xC20F, 0xC21F, 0xC237, 0xC24B, 0xC261, 0xC275))):
        v = P.Vram()
        partida(v)
        if n == "pantalla_final":
            s = P.sala(5)
            v.cambia_arma(1, 5)
            v.cuadro(s.pix, s.col)
        else:
            v.cierra()
        for a in textos:
            v.letrero(a)
        guarda(de_vram(v), n)
    v = P.Vram()
    partida(v)
    s = F.Sala(4)
    for k in range(3):
        _s, x, y, t, d = M.m(0xC92D + 5 * k, 5)
        a = M.w(F.DIB_OBJETOS + 2 * (d - 1))
        s.sello(M.m(a, 32), M.m(a + 32, 4), 2, 2, x, y - 2, t, 0, None)
    v.cuadro(s.pix, s.col)
    for a in (0xC89F, 0xC8B9, 0xC8C9, 0xC8D7):
        v.letrero(a)
    guarda(de_vram(v), "la_magnum")


def partida(v):
    """El marco como esta al empezar una partida."""
    v.vidas(3)
    v.arma_al_empezar()
    v.barra(88)
    v.cifras((0, 0, 0, 0))
    v.proteccion(0, 0)
    v.proteccion(1, 0)
    v.cartel(0x24)


# ---------------------------------------------------------------- los dibujos sueltos
def tira(ds, n, z=4, sep=8):
    """Varios dibujos en fila."""
    ds = [d.convert("RGB").resize((d.width * z, d.height * z), Image.NEAREST) for d in ds]
    im = Image.new("RGB", (sum(d.width + sep for d in ds) + sep, max(d.height for d in ds) + 2 * sep), FONDO)
    x = sep
    for d in ds:
        im.paste(d, (x, sep + max(e.height for e in ds) - d.height))
        x += d.width + sep
    guarda(im, n)


def sueltos():
    for k, n in ((0, "enemigo_cavernas"), (1, "enemigo_insecto"), (2, "enemigo_pajaro"), (3, "enemigo_motorista"), (5, "enemigo_cangrejo"), (6, "enemigo_capucha"),
                 (7, "enemigo_gorra"), (8, "enemigo_casco"), (9, "enemigo_latigo"), (10, "enemigo_escorpion")):
        e = F.enemigo("andante", k)
        tira([dibujo(e["dibujo"], e["w"], e["h"], q, justas=2) for q in (0, 2, 1, 3)], n)
    for k, n in ((0, "enemigo_demonio"), (1, "enemigo_medusa")):
        e = F.enemigo("volador", k)
        tira([dibujo(e["dibujo"], e["w"], e["h"], q) for q in range(4)], n)
    e = F.enemigo("jefe", 0)
    tira([dibujo(e["dibujo"], e["w"], e["h"])], "jefe_calavera")
    tira([figura(0x7918 + 96 * i, fondo=1) for i in range(12)], "guerrero_dibujos")
    tira([figura(0x7F00)], "guerrero_esqueleto")
    tira([dibujo(0x1980, 4, 24), dibujo(0x1B00, 4, 24), dibujo(0x1800, 3, 16), dibujo(0x18C0, 3, 16), dibujo(0x1C90, 3, 8), dibujo(0x1CF0, 3, 8),
          dibujo(0x1C80, 2, 8), dibujo(0x1C88, 2, 8)], "estallidos")
    tira([dibujo(a, 2, 8) for a in (0x4040, 0x4048, 0x4050, 0x4058, 0xA506, 0xA50E, 0xA516)], "disparos_y_balas", 6)
    tira([objeto(i) for i in range(1, 11)], "objetos_dibujos")
    fs = [[0] * 8 * 32 for _ in range(16)]
    for c in range(59):
        b = F.letra(32 + c)
        for l in range(8):
            for i in range(8):
                fs[(c // 32) * 8 + l][(c % 32) * 8 + i] = 15 if b[l] >> (7 - i) & 1 else 1
    guarda(imagen(fs, 3), "letras")
    f = [[15 if M.b(0xD558 + 8 * (i // 8) + l) >> (7 - i % 8) & 1 else 1 for i in range(128)] for l in range(8)]
    guarda(imagen(f, 4), "dibujos_sin_dueno")


def decorado():
    """Las 60 piezas, con su numero y para que sirven: gris, de fondo; rojo, solidas; verde, se sube; morado, mortales."""
    ps = [(n, F.pieza(n)) for n in range(64) if 0x4000 <= F.pieza(n)["dir"] < 0x8000 and F.pieza(n)["w"]]
    ps = [(n, p) for i, (n, p) in enumerate(ps) if p["dir"] not in [q["dir"] for _m, q in ps[:i]]]
    im = Image.new("RGB", (1000, 1400), FONDO)
    dr, ft = ImageDraw.Draw(im), fuente(14)
    x = y = 8
    alto = 0
    for n, p in ps:
        l = [[0] * p["w"] * 8 for _ in range(p["h"] * 8)]
        for j in range(p["h"] * 8):
            for c in range(p["w"]):
                b, k = p["dibujo"][j * p["w"] + c], p["color"][(j >> 3) * p["w"] + c] & 0xFE
                for i in range(8):
                    l[j][c * 8 + i] = (k >> 4 if b >> (7 - i) & 1 else k & 15) or 1
        d = imagen(l, 2).convert("RGB")
        if x + d.width + 8 > im.width:
            x, y, alto = 8, y + alto + 28, 0
        im.paste(d, (x, y + 18))
        dr.text((x, y), str(n), fill={0: (190, 190, 200), 3: ROJO, 0xB0: (220, 140, 255)}.get(p["tipo"], VERDE), font=ft)
        dr.rectangle((x - 1, y + 17, x + d.width, y + 18 + d.height), outline=(70, 70, 90))
        x, alto = x + max(d.width, 26) + 10, max(alto, d.height)
    guarda(im.crop((0, 0, im.width, y + alto + 28)), "piezas_del_decorado")


if __name__ == "__main__":
    os.makedirs(D, exist_ok=True)
    pantallas()
    sueltos()
    decorado()
    for k in F.SECTORES:
        guarda(mapa(k, "es"), "mapa_sector%d" % k, 2)
        guarda(mapa(k, "en"), "mapa_sector%d_en" % k, 2)
        guarda(mapa(k), "escenario_sector%d" % k, 4)
        print("sector", k, mapa(k, "es").size, flush=True)
