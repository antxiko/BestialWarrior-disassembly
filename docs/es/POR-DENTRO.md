# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `bestial.tsx` (66.724 bytes, sha1 `fa0fa21ec2cb082f2555bd5883a922bba407c359`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los cinco listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los cinco listados | 65.036 |
| de ellos, código | 14.100 |
| y datos, con nombre | 50.936 |
| bytes sin identificar | 0 |
| instrucciones | 6.650 |
| instrucciones comentadas | 3.318 (49,9 %) |
| rutinas y etiquetas | 766 |

La partida entera, dibujada desde la cinta: 6.942 pantallas comparadas con el juego ejecutado y **0 bytes distintos**. No se ha probado en un MSX de verdad.

## La cinta

| Fichero | Listado | Qué trae |
|---|---|---|
| SCR | `portada.asm` | la pantalla de carga y el programa que lleva los datos a su sitio |
| DATOS | `mapas.asm` | las letras, las salas, las piezas, los sonidos y el guerrero |
| DATOS | `enemigos.asm` | los enemigos y los estallidos |
| MARC | `marco.asm` | el marco |
| CODE | `juego.asm` | el juego |

Los enemigos se guardan **donde está la BIOS del MSX**. Antes, el programa copia a la memoria los 6.030 primeros bytes de la BIOS, y a partir de ahí el juego llama a su copia: el teclado, el joystick y el sonido siguen funcionando.

| En `juego.asm` | |
|---|---|
| `repetida_pausa` (0x8CD1) | cambiar las teclas |
| `esta_apretada` (0x90AF) | mirar una tecla |
| `suena` (0x9312) | tocar un sonido |
| `vuelca_colores` (0x9BD3) | los colores de la sala |
| `mueve_todo` (0xA604) | mover y pintar todo |
| `volador` (0xB463) | los que vuelan persiguen |
| `jefe` (0xBBC4) | el jefe |
| `mira_salidas` (0xBEDB) | las salidas de cada sector |
| `sin_vidas` (0xC146) | la misión fracasa |
| `gana` (0xC19F) | el final |
| `bonos` (0xC72C) | los bonos |
| `premio_magnum` (0xC84A) | montar la MAGNUM |
| `abre_hueco` (0xC9A7) | el hueco secreto |

## Cómo está hecho

- **No hay ni un sprite.** El cuadro de 224 por 112 puntos se monta en memoria y se manda entero en cada vuelta.
- **El color es de la sala**, no de las figuras: por eso los enemigos cambian de color al pasar por delante de las cosas.
- **El mundo es una rejilla de 25 por 10 salas** (0x9C95). Cada sala es una lista de piezas, y ocupa entre 4 y 60 bytes.
- **Los que andan salen al azar, sin fin**, por las puertas de los lados. No salen si el guerrero está pegado a esa puerta.
- **Va un poco más despacio en un MSX de 60 Hz**: 15 vueltas por segundo, contra 16,7 en uno de 50. No le da tiempo a acabar la vuelta en tres pantallazos y espera al cuarto.
