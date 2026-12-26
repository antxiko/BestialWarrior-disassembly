# The sound

**There is no music**: the longest sound lasts under two seconds. The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| | |
|---|---|
| Weapon 1's shot; also when picking something up (0x7530 in `mapas.asm`) | <audio controls src="audio/disparo_1.mp3"></audio> |
| Weapon 2's (0x754B) | <audio controls src="audio/disparo_2.mp3"></audio> |
| Weapon 3's (0x7564) | <audio controls src="audio/disparo_3.mp3"></audio> |
| Weapon 4's and the MAGNUM's (0x757D) | <audio controls src="audio/disparo_4.mp3"></audio> |
| An enemy fires (0x7596) | <audio controls src="audio/bala_enemiga.mp3"></audio> |
| Hitting one that takes more (0x7677) | <audio controls src="audio/golpe_andante.mp3"></audio> |
| Hitting the boss (0x765B) | <audio controls src="audio/golpe_jefe.mp3"></audio> |
| A walker falls (0x7677) | <audio controls src="audio/cae_andante.mp3"></audio> |
| A flyer falls (0x7664) | <audio controls src="audio/cae_volador.mp3"></audio> |
| A boss falls (0x75DD and 0x761A) | <audio controls src="audio/cae_jefe.mp3"></audio> |
| The menu comes up (0x7596) | <audio controls src="audio/menu.mp3"></audio> |
| Choosing on the menu (0x765B) | <audio controls src="audio/opcion.mp3"></audio> |
| Each key when changing them (0x75CC) | <audio controls src="audio/tecla.mp3"></audio> |
| Leaving the credits, and with the MAGNUM (0x75B7) | <audio controls src="audio/aviso.mp3"></audio> |

Two of them are written with the same bytes, 0x7677, and do not sound the same. [It is a bug](SECRETS-AND-BUGS.html).
