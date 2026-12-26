# El sonido

**No hay música**: el sonido más largo dura menos de dos segundos. Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX.

| | |
|---|---|
| El disparo del arma 1; también al coger algo (0x7530 de `mapas.asm`) | <audio controls src="../audio/disparo_1.mp3"></audio> |
| El del arma 2 (0x754B) | <audio controls src="../audio/disparo_2.mp3"></audio> |
| El del arma 3 (0x7564) | <audio controls src="../audio/disparo_3.mp3"></audio> |
| El del arma 4 y la MAGNUM (0x757D) | <audio controls src="../audio/disparo_4.mp3"></audio> |
| Un enemigo dispara (0x7596) | <audio controls src="../audio/bala_enemiga.mp3"></audio> |
| Darle a uno que aguanta más (0x7677) | <audio controls src="../audio/golpe_andante.mp3"></audio> |
| Darle al jefe (0x765B) | <audio controls src="../audio/golpe_jefe.mp3"></audio> |
| Cae uno de los que andan (0x7677) | <audio controls src="../audio/cae_andante.mp3"></audio> |
| Cae uno de los que vuelan (0x7664) | <audio controls src="../audio/cae_volador.mp3"></audio> |
| Cae un jefe (0x75DD y 0x761A) | <audio controls src="../audio/cae_jefe.mp3"></audio> |
| Sale el menú (0x7596) | <audio controls src="../audio/menu.mp3"></audio> |
| Elegir en el menú (0x765B) | <audio controls src="../audio/opcion.mp3"></audio> |
| Cada tecla al cambiarlas (0x75CC) | <audio controls src="../audio/tecla.mp3"></audio> |
| Al dejar los créditos y con la MAGNUM (0x75B7) | <audio controls src="../audio/aviso.mp3"></audio> |

Dos de ellos están escritos con los mismos bytes, 0x7677, y no suenan igual. [Es un fallo](SECRETOS-Y-FALLOS.html).
