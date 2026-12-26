#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Bestial Warrior'
EDITOR = 'Dinamic'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/BestialWarrior-disassembly'
SHA1 = 'fa0fa21ec2cb082f2555bd5883a922bba407c359'
TAM = 65036
CODIGO = 14100
DATOS = 50936
RUTINAS = 766
INSTRUCCIONES = 6650
COMENTARIOS = 3318


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Bestial Warrior</em> es un juego de Zeus Soft y Dinamic de 1989 para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Bestial Warrior</em> is a 1989 Zeus Soft and Dinamic game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Bestial Warrior - desensamblado comentado',
        'claim': 'Cuatro sectores, 130 salas y un arma por piezas. Aqu&iacute; est&aacute;n <b>los cuatro mapas</b>, con lo que '
                 'hay en cada sala, y el juego <b>acabado sin perder una vida</b>. Y sus secretos: <b>una sala escondida con dos '
                 'coches deportivos</b> y trozos del <b>programa original de sus autores</b>, que viajan en la cinta desde 1989.',
        'ficha': ['Dinamic - <b>1989</b>',
                  'programa de <b>Julio Santos</b>',
                  'gr&aacute;ficos de <b>Ra&uacute;l L&oacute;pez</b>',
                  '<b>Zeus Soft</b>',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>fa0fa21e...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Bestial Warrior - commented disassembly',
        'claim': 'Four sectors, 130 rooms and a weapon in pieces. Here are <b>the four maps</b>, with what is in each room, and '
                 'the game <b>finished without losing a life</b>. And its secrets: <b>a hidden room with two sports cars</b> and '
                 "pieces of <b>its authors' original program</b>, travelling on the tape since 1989.",
        'ficha': ['Dinamic - <b>1989</b>',
                  'program by <b>Julio Santos</b>',
                  'graphics by <b>Ra&uacute;l L&oacute;pez</b>',
                  '<b>Zeus Soft</b>',
                  '<b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>fa0fa21e...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the energy, the weapons and the objects',
   'las teclas, la energ&iacute;a, las armas y los objetos'),
  ('THE-SECTORS.html',
   'LOS-SECTORES.html',
   'The sectors',
   'Los sectores',
   'the four maps, the solution and each one played',
   'los cuatro mapas, la soluci&oacute;n y cada uno jugado'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the warrior, the enemies and the pieces of the scenery',
   'el guerrero, los enemigos y las piezas del decorado'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'fourteen effects in MP3, and no music',
   'catorce efectos en MP3, y ninguna m&uacute;sica'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and the light gun version',
   'todo lo que escribe, traducido, y la versi&oacute;n de pistola')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   "the room of the cars, the authors' source and a record that does not last",
   'la sala de los coches, la fuente de los autores y un r&eacute;cord que no dura')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the program and a game in the place of the BIOS',
   'la cinta, el programa y un juego en el sitio de la BIOS')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_de_carga.png'
