# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `bestial.tsx` (66,724 bytes, sha1 `fa0fa21ec2cb082f2555bd5883a922bba407c359`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the listing tests
    make test_juego   # the game tests (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the five listings, puts the tape together from them and compares it whole with the original.

## The figures

| | |
|---|---|
| bytes in the five listings | 65,036 |
| of which, code | 14,100 |
| and data, named | 50,936 |
| unidentified bytes | 0 |
| instructions | 6,650 |
| commented instructions | 3,318 (49.9%) |
| routines and labels | 766 |

The whole game played, drawn from the tape: 6,942 screens compared with the game running and **0 bytes different**. It has not been tried on a real MSX.

## The tape

| File | Listing | What it brings |
|---|---|---|
| SCR | `portada.asm` | the loading screen and the program that takes the data to its place |
| DATOS | `mapas.asm` | the letters, the rooms, the pieces, the sounds and the warrior |
| DATOS | `enemigos.asm` | the enemies and the blasts |
| MARC | `marco.asm` | the frame |
| CODE | `juego.asm` | the game |

The enemies are kept **where the MSX has its BIOS**. Before that, the program copies the first 6,030 bytes of the BIOS into memory, and from then on the game calls its own copy: the keyboard, the joystick and the sound go on working.

| In `juego.asm` | |
|---|---|
| `repetida_pausa` (0x8CD1) | changing the keys |
| `esta_apretada` (0x90AF) | looking at a key |
| `suena` (0x9312) | playing a sound |
| `vuelca_colores` (0x9BD3) | the room's colours |
| `mueve_todo` (0xA604) | moving and painting everything |
| `volador` (0xB463) | the flyers chase |
| `jefe` (0xBBC4) | the boss |
| `mira_salidas` (0xBEDB) | the ways out of each sector |
| `sin_vidas` (0xC146) | the mission fails |
| `gana` (0xC19F) | the ending |
| `bonos` (0xC72C) | the bonus |
| `premio_magnum` (0xC84A) | putting the MAGNUM together |
| `abre_hueco` (0xC9A7) | the secret gap |

## How it is made

- **There is not a single sprite.** The picture of 224 by 112 dots is built in memory and sent over whole on each turn.
- **The colour belongs to the room**, not to the figures: that is why the enemies change colour as they pass in front of things.
- **The world is a grid of 25 by 10 rooms** (0x9C95). Each room is a list of pieces, and takes between 4 and 60 bytes.
- **The walkers come out at random, without end**, through the doors at the sides. They do not if the warrior is right beside that door.
- **It runs a little slower on a 60 Hz MSX**: 15 turns per second, against 16.7 on a 50 Hz one. It cannot finish the turn in three screen refreshes and waits for the fourth.
