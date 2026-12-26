# Secretos y fallos

## La sala secreta de los coches

![la sala secreta](../imagenes/sala_secreta.gif)

En la sala 5A, en la fila de arriba del sector 4, la pared de la derecha **tiene un hueco que no se ve**. Se dibuja entera, pero el juego quita después, a mano, lo que la hace sólida (0xC9A7). Detrás hay **dos coches deportivos aparcados junto al agua y una vida**. Los coches no están en ningún otro sitio del juego.

## Se hizo en un Amstrad, y la cinta lleva la prueba

La cinta arrastra trozos de la memoria del ordenador donde se programó:

- **259 líneas del programa original**, con sus números, sus etiquetas y sus nombres (0x6A0F de `mapas.asm`). La que mira el teclado lo hace como en un **Amstrad CPC**.
- En ese programa el menú **no pone BESTIAL WARRIOR, sino MAGNUM**. Que fuera el título del juego mientras se hacía es suposición nuestra.
- **El programa con que mandaban el juego al MSX por el puerto serie** (0xD912), con sus avisos: `ERROR EN DATOS!!`, `PERIFERICO NO CONECTADO!!`.
- **Un trozo de la lista de ficheros de su disco**: `MAPA11.BAK`, `PANTPAGI.BAK`, `RSMSX.OBJ`.

Un trozo de ese programa, tal como está en la cinta (los saca `tools/fuente.py`):

     6530           DEFM  "::::::::"
     6540           DEFB  13
     6550  MENS31:  DEFB  13,2,3
     6560           DEFM  "MAGNUM"
     6570           DEFB  13
     6580  MENS32:  DEFB  11,9,1
     6590           DEFM  "3-REDEFINE"
     6600           DEFB  13
     6610  MENSA4:  DEFB  12,12,2
     6620           DEFM  "0-JUGAR"

## Los colores que se corren

La cinta que se conserva va marcada como «con fallos», y el fallo es **del juego**: al cambiar de sala manda los colores a la pantalla más deprisa de lo que admite un MSX de primera generación (0x9BEE). Se pierden algunos y quedan descolocados hasta la sala siguiente. No impide acabar. Nuestras imágenes enseñan los colores que manda el juego, sin ese fallo.

## El récord que no dura

El juego guarda el récord dentro de lo que pone a cero al empezar cada partida (0x90C3). **La cifra sigue pintada arriba, pero ya no cuenta**: al acabar la siguiente vale cualquier puntuación.

## El canal que no da tono

Uno de los tres canales de sonido tiene la llave puesta al revés (0x933B): con volumen se cierra, y solo se oye el ruido. Por eso el mismo golpe suena distinto según por qué canal salga.

## Los que se quedaron fuera

- **Dos enemigos** siguen apuntados en las tablas y no salen en ninguna sala (0xA453 y 0xA480). De sus dibujos no queda nada: encima están los del jefe y el cangrejo.
- **Cinco objetos**, tres vidas y dos armas, están apuntados en una sala que no existe (0xA0D9).
- Las estrellas tendrían que salir corridas al azar, pero el número se pierde en la instrucción siguiente (0x9B68).

## Y pequeñeces

- **En pausa no se puede abandonar**: hay que quitarla antes.
- Al buscar la memoria, el juego rompe dos letras, el espacio y la `!`. La segunda no la arregla, pero ningún letrero la usa.
- Al llegar a 1.000.000 de puntos el marcador vuelve a cero (0xC677). Está leído, no jugado.
