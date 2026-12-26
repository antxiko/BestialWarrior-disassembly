# The game

![the loading screen](imagenes/pantalla_de_carga.png)

*The loading screen (0xB3B0 in `portada.asm`).*

Walk, jump and shoot, seen from the side and room by room. There are four sectors. The first three hide **a piece of a weapon and a key**; with both you can leave. The three pieces make up the **MAGNUM**, the weapon for the last one.

![the menu](imagenes/pantalla_menu.png)

*0 JUGAR means play.*

## The keys

| | Keyboard | Joystick |
|---|---|---|
| Walk | O and P | stick |
| Jump and climb a vine | Q | up |
| Go down a vine | A | down |
| Fire | space | button 1 |
| Pause | 0 | 0 |
| Back to the menu | 9 | 9 |

On the menu: 0 plays, 1 keyboard, 2 joystick and 3 changes the keys.

![changing the keys](imagenes/redefinir.gif)

![climbing a vine](imagenes/escala.gif)

![jumping](imagenes/salto.gif)

*You can change direction in the air.*

## The lives

Three lives and an energy bar of 88 points.

| | Takes |
|---|---|
| Touching an enemy or a boss | 11 per turn |
| A soldier's bullet | 31 |
| A boss's bullet | 3 |
| Touching one of the flyers | 1 per turn |
| **The spikes** | **everything, at once** |

![the spikes](imagenes/muerte_mortal.gif)

![out of energy](imagenes/muerte_por_enemigos.gif)

When you die you go back to the last ground you stood on, with a full bar and **a worse weapon**. Energy does not come back until the next sector, and whatever is left turns into points.

![the bonus](imagenes/bonos.gif)

![no lives left](imagenes/mision_fracasada.gif)

*THE MISSION HAS FAILED, IT IS OVER.*

## The weapons

| | Shots at a time | How far |
|---|---|---|
| 1 | 1 | 80 dots |
| 2 | 2 | 96 |
| 3 | 3 | 112 |
| 4 | 4 | 128 |
| MAGNUM | 4 | 192 |

They all take off the same. **The MAGNUM is not lost when you die.**

![weapon 1](imagenes/arma_1.gif)

![weapon 2](imagenes/arma_2.gif)

![weapon 3](imagenes/arma_3.gif)

![weapon 4](imagenes/arma_4.gif)

![the MAGNUM](imagenes/arma_5.gif)

## The objects

![the objects](imagenes/objetos_dibujos.png)

*A life, a weapon, the shield against flyers, the three pairs of piece and key, and the shield against everything. That they are keys is what they look like to us.*

![the shield against flyers](imagenes/escudo_voladores.gif)

![the shield against everything](imagenes/escudo_total.gif)

*The shields last ten seconds, and the drawing on the frame blinks. They are no use against spikes.*
