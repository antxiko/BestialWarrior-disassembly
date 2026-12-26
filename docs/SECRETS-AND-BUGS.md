# Secrets and bugs

## The secret room of the cars

![the secret room](imagenes/sala_secreta.gif)

In room 5A, in the top row of sector 4, the wall on the right **has a gap that cannot be seen**. It is drawn whole, but afterwards the game takes away, by hand, what makes it solid (0xC9A7). Behind it there are **two sports cars parked by the water and a life**. The cars are nowhere else in the game.

## It was made on an Amstrad, and the tape carries the proof

The tape drags along pieces of the memory of the computer it was programmed on:

- **259 lines of the original program**, with their numbers, their labels and their names (0x6A0F in `mapas.asm`). The one that looks at the keyboard does it the **Amstrad CPC** way.
- In that program the menu **does not say BESTIAL WARRIOR, but MAGNUM**. That it was the game's title while it was being made is a guess of ours.
- **The program they used to send the game to the MSX through the serial port** (0xD912), with its messages: `ERROR EN DATOS!!` ("data error"), `PERIFERICO NO CONECTADO!!` ("device not connected").
- **A piece of the file list of their disk**: `MAPA11.BAK`, `PANTPAGI.BAK`, `RSMSX.OBJ`.

A piece of that program, just as it is on the tape (`tools/fuente.py` gets them out):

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

## The colours that slip

The surviving tape is marked as "bugged", and the bug is **the game's own**: when the room changes it sends the colours to the screen faster than a first generation MSX can take (0x9BEE). Some are lost and the rest stay out of place until the next room. It does not stop you finishing. Our pictures show the colours the game sends, without that fault.

## The record that does not last

The game keeps the record inside the part it sets to zero when each game starts (0x90C3). **The figure is still painted at the top, but it no longer counts**: at the end of the next game any score will do.

## The channel with no tone

One of the three sound channels has its switch the wrong way round (0x933B): with volume it closes, and only the noise is heard. That is why the same blow sounds different depending on which channel it goes through.

## Those left out

- **Two enemies** are still in the tables and come out in no room (0xA453 and 0xA480). Nothing is left of their drawings: the boss's and the crab's are on top.
- **Five objects**, three lives and two weapons, are written down in a room that does not exist (0xA0D9).
- The stars were meant to be shifted at random, but the number is lost in the very next instruction (0x9B68).

## And small things

- **You cannot give up while paused**: you have to end the pause first.
- When looking for memory the game breaks two letters, the space and the `!`. It never mends the second, but no caption uses it.
- At 1,000,000 points the score goes back to zero (0xC677). This is read, not played.
