; ==========================================================================
; BESTIAL WARRIOR - MSX (Dinamic) - las letras, las salas, las piezas del decorado, los sonidos y el guerrero
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS letras: Las letras, de la 32 (espacio) a la 90 (Z), 8 bytes cada una.
;   El espacio trae basura; al buscar RAM se pisan ese y la ! (0x892E), y
;   0x89C7 borra solo el espacio. De la ( a la + son los cuatro disparos; de
;   la ! a la ', trozos de otro dibujo
;   0x4000..0x41d8  (472 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4000  ........
	defb 000h,007h,00eh,01ch,038h,000h,0e0h,000h	; 4008  ....8...
	defb 000h,033h,066h,0cch,000h,000h,000h,000h	; 4010  .3f.....
	defb 000h,038h,060h,0c7h,0cch,0ceh,062h,01eh	; 4018  .8`...b.
	defb 000h,038h,060h,076h,035h,0eeh,00ch,008h	; 4020  .8`v5...
	defb 038h,060h,072h,0c7h,0c2h,032h,02ah,029h	; 4028  8`r..2*)
	defb 000h,038h,062h,072h,034h,0eeh,01ah,01ch	; 4030  .8br4...
	defb 000h,000h,018h,02ch,018h,000h,000h,000h	; 4038  ...,....
	defb 000h,000h,01ch,02eh,01ch,000h,000h,000h	; 4040  ........
	defb 000h,000h,03ch,04eh,03ch,000h,000h,000h	; 4048  ..<N<...
	defb 000h,000h,03ch,066h,05eh,03ch,000h,000h	; 4050  ..<f^<..
	defb 000h,000h,07ch,0c6h,0beh,07ch,000h,000h	; 4058  ..|..|..
	defb 05ah,000h,000h,0bdh,000h,000h,05ah,000h	; 4060  Z.....Z.
	defb 000h,000h,000h,01eh,078h,000h,000h,000h	; 4068  ....x...
	defb 000h,000h,000h,000h,000h,00eh,01ch,000h	; 4070  ........
	defb 000h,000h,011h,036h,06ch,088h,000h,000h	; 4078  ...6l...
	defb 000h,0feh,0ceh,0c6h,0c2h,0feh,000h,000h	; 4080  ........
	defb 000h,01ch,03ch,01ch,01ch,01ch,000h,000h	; 4088  ..<.....
	defb 000h,07ch,08eh,03ch,070h,0feh,000h,000h	; 4090  .|.<p...
	defb 000h,07eh,04eh,01ch,08eh,0feh,000h,000h	; 4098  .~N.....
	defb 000h,03ch,05ch,09ch,0feh,01ch,000h,000h	; 40a0  .<\.....
	defb 000h,07eh,070h,07eh,086h,0feh,000h,000h	; 40a8  .~p~....
	defb 000h,03ch,070h,0feh,0c2h,07ch,000h,000h	; 40b0  .<p..|..
	defb 000h,0feh,01ch,038h,070h,0e0h,000h,000h	; 40b8  ...8p...
	defb 000h,0feh,0c6h,07ch,0c6h,0feh,000h,000h	; 40c0  ...|....
	defb 000h,0feh,0ceh,0feh,006h,07ch,000h,000h	; 40c8  .....|..
	defb 000h,000h,018h,000h,000h,018h,000h,000h	; 40d0  ........
	defb 000h,000h,030h,000h,010h,010h,020h,000h	; 40d8  ..0... .
	defb 006h,00ch,018h,018h,018h,00ch,006h,000h	; 40e0  ........
	defb 000h,000h,000h,03eh,000h,03eh,000h,000h	; 40e8  ...>.>..
	defb 060h,030h,018h,018h,018h,030h,060h,000h	; 40f0  `0...0`.
	defb 000h,03ch,042h,004h,008h,000h,008h,000h	; 40f8  .<B.....
	defb 000h,03ch,04ah,056h,05eh,040h,03ch,000h	; 4100  .<JV^@<.
	defb 000h,0feh,0c2h,0feh,0c2h,0c2h,000h,000h	; 4108  ........
	defb 000h,0fch,0c2h,0fch,0c2h,0feh,000h,000h	; 4110  ........
	defb 000h,07ch,0c2h,0c0h,0c2h,07ch,000h,000h	; 4118  .|...|..
	defb 000h,0f8h,0c4h,0c2h,0c2h,0fch,000h,000h	; 4120  ........
	defb 000h,0feh,0c0h,0fch,0c0h,0feh,000h,000h	; 4128  ........
	defb 000h,0feh,0c0h,0f8h,0c0h,0c0h,000h,000h	; 4130  ........
	defb 000h,07ch,0c0h,0ceh,0c2h,07ch,000h,000h	; 4138  .|...|..
	defb 000h,0c2h,0c2h,0feh,0c2h,0c2h,000h,000h	; 4140  ........
	defb 000h,018h,018h,018h,018h,018h,000h,000h	; 4148  ........
	defb 000h,00eh,006h,006h,086h,07ch,000h,000h	; 4150  .....|..
	defb 000h,0c6h,0cch,0d8h,0c4h,0c2h,000h,000h	; 4158  ........
	defb 000h,0c0h,0c0h,0c0h,0c0h,0feh,000h,000h	; 4160  ........
	defb 000h,0c2h,0e6h,0deh,0cah,0c2h,000h,000h	; 4168  ........
	defb 000h,0c2h,0e2h,0d2h,0ceh,0c6h,000h,000h	; 4170  ........
	defb 000h,07ch,0c2h,0c2h,0c2h,07ch,000h,000h	; 4178  .|...|..
	defb 000h,0fch,0c2h,0fch,0c0h,0c0h,000h,000h	; 4180  ........
	defb 000h,07ch,0c2h,0c2h,0d2h,07ch,000h,000h	; 4188  .|...|..
	defb 000h,0fch,0c2h,0fch,0c2h,0c2h,000h,000h	; 4190  ........
	defb 000h,07ch,0c0h,07ch,086h,07ch,000h,000h	; 4198  .|.|.|..
	defb 000h,07eh,018h,018h,018h,018h,000h,000h	; 41a0  .~......
	defb 000h,0c2h,0c2h,0c2h,0c2h,07ch,000h,000h	; 41a8  .....|..
	defb 000h,0c2h,0c2h,0c2h,064h,038h,000h,000h	; 41b0  ....d8..
	defb 000h,0c2h,0c2h,0cah,0dah,0eeh,000h,000h	; 41b8  ........
	defb 000h,0c6h,06ch,038h,07ch,0c6h,000h,000h	; 41c0  ..l8|...
	defb 000h,0c6h,06ch,038h,010h,010h,000h,000h	; 41c8  ..l8....
	defb 000h,0feh,00ch,038h,060h,0feh,000h,000h	; 41d0  ...8`...

; ----------------------------------------------------------------------
; DATOS sin_letras: Donde irian las letras 91 a 127 hay codigo Z80 de otro
;   programa (mira bits de (IY+1)); ningun letrero las usa
;   0x41d8..0x4300  (296 bytes)
DATA_sin_letras:
	defb 038h,003h,0ach,027h,054h,03ch,096h,01eh	; 41d8  8..'T<..
	defb 040h,017h,0ffh,07fh,0e0h,01fh,00fh,03ch	; 41e0  @......<
	defb 0a8h,02fh,06bh,09ah,040h,002h,083h,05ah	; 41e8  ./k.@..Z
	defb 0c0h,007h,0b7h,051h,022h,000h,075h,0b2h	; 41f0  ...Q".u.
	defb 0a2h,00bh,06dh,08ah,0d5h,000h,000h,000h	; 41f8  ..m.....
	defb 0b7h,018h,001h,0beh,0ebh,028h,004h,0c1h	; 4200  .....(..
	defb 0d1h,018h,01eh,0cbh,07eh,023h,013h,020h	; 4208  ....~#. 
	defb 005h,010h,0deh,0c3h,016h,01bh,005h,028h	; 4210  .......(
	defb 00dh,0ebh,0cdh,0efh,01ch,0ebh,0cbh,071h	; 4218  .......q
	defb 028h,004h,0b7h,037h,018h,0e1h,0afh,018h	; 4220  (..7....
	defb 0deh,0e1h,028h,017h,0d5h,0e5h,02bh,02bh	; 4228  ..(...++
	defb 0dah,025h,01bh,02bh,02bh,05eh,023h,056h	; 4230  .%.++^#V
	defb 07ah,0b3h,028h,04ch,01bh,0e1h,0e1h,0ebh	; 4238  z.(L....
	defb 0c3h,0dbh,01ah,0cbh,040h,028h,007h,0cbh	; 4240  ....@(..
	defb 046h,03eh,013h,0cah,03fh,01fh,022h,07ah	; 4248  F>..?."z
	defb 025h,0fdh,0cbh,001h,076h,028h,024h,0fdh	; 4250  %...v($.
	defb 0cbh,001h,0b6h,0fdh,0cbh,001h,07eh,028h	; 4258  ......~(
	defb 025h,0cbh,046h,03eh,004h,020h,025h,0cbh	; 4260  %.F>. %.
	defb 0c6h,023h,0cbh,07eh,028h,0fbh,023h,022h	; 4268  .#.~(.#"
	defb 09fh,025h,0edh,05bh,09bh,025h,073h,023h	; 4270  .%.[.%s#
	defb 072h,0e1h,0c9h,023h,0cbh,07eh,028h,0fbh	; 4278  r..#.~(.
	defb 023h,05eh,023h,056h,0afh,03ch,0e1h,0c9h	; 4280  #^#V.<..
	defb 0cbh,040h,03eh,013h,0c2h,03fh,01fh,0e3h	; 4288  .@>..?..
	defb 0e1h,0e5h,02ah,09dh,025h,0c5h,006h,004h	; 4290  ..*.%...
	defb 036h,000h,023h,010h,0fbh,036h,001h,022h	; 4298  6.#..6."
	defb 07ah,025h,0fdh,0cbh,001h,076h,0fdh,0cbh	; 42a0  z%...v..
	defb 001h,0b6h,020h,002h,0cbh,086h,023h,0c1h	; 42a8  .. ...#.
	defb 0e3h,0d1h,072h,02bh,073h,0e1h,0ebh,0e5h	; 42b0  ..r+s...
	defb 0d5h,0c5h,006h,006h,01ah,0cbh,0bfh,0ebh	; 42b8  ........
	defb 0c5h,0cdh,0f0h,01ch,0cbh,071h,0c1h,0ebh	; 42c0  .....q..
	defb 028h,005h,077h,023h,013h,010h,0edh,0c1h	; 42c8  (.w#....
	defb 02bh,0cbh,0feh,023h,0f1h,0e3h,0d1h,0d5h	; 42d0  +..#....
	defb 0e5h,0f5h,0ebh,022h,09fh,025h,0edh,05bh	; 42d8  ...".%.[
	defb 09bh,025h,073h,023h,072h,023h,022h,09dh	; 42e0  .%s#r#".
	defb 025h,011h,00eh,000h,019h,0ebh,02ah,097h	; 42e8  %.....*.
	defb 025h,0b7h,0edh,052h,030h,009h,021h,0e8h	; 42f0  %..R0.!.
	defb 024h,0cdh,06fh,009h,0c3h,092h,005h,0e1h	; 42f8  $.o.....

; ----------------------------------------------------------------------
; DATOS sala_32 (tramo): Sala 0x32: 11 piezas
;   0x4300..0x4321  (33 bytes)  de 0x4300..0x4325 (37 bytes)
DATA_sala_32:
	defb 004h,030h,003h	; 4300
	defb 00ch,000h,001h	; 4303
	defb 002h,000h,013h	; 4306
	defb 002h,005h,012h	; 4309
	defb 01ch,000h,011h	; 430c
	defb 012h,03dh,00dh	; 430f
	defb 00ch,003h,023h	; 4312
	defb 00ch,0a4h,064h	; 4315
	defb 011h,00dh,033h	; 4318
	defb 013h,00ch,034h	; 431b
	defb 018h,00ch,035h	; 431e

; ----------------------------------------------------------------------
; DATOS sala_vacia: La que llevan las 120 salas que no existen: sin piezas
;   0x4321..0x4325  (4 bytes)
DATA_sala_vacia:
	defb 0ffh	; 4321
	defb 00ch,013h,06bh	; 4322

; ----------------------------------------------------------------------
; DATOS sala_4b: Sala 0x4B: 9 piezas
;   0x4325..0x4344  (31 bytes)
DATA_sala_4b:
	defb 002h,000h,017h	; 4325
	defb 004h,004h,018h	; 4328
	defb 005h,009h,019h	; 432b
	defb 016h,000h,003h	; 432e
	defb 012h,000h,002h	; 4331
	defb 012h,03dh,00dh	; 4334
	defb 011h,00dh,033h	; 4337
	defb 00ch,0e0h,064h	; 433a
	defb 012h,02ch,035h	; 433d
	defb 0ffh	; 4340
	defb 00ch,073h,073h	; 4341

; ----------------------------------------------------------------------
; DATOS sala_64: Sala 0x64: 19 piezas
;   0x4344..0x4381  (61 bytes)
DATA_sala_64:
	defb 005h,000h,015h	; 4344
	defb 007h,005h,01dh	; 4347
	defb 005h,004h,056h	; 434a
	defb 008h,004h,01ch	; 434d
	defb 006h,009h,054h	; 4350
	defb 00dh,007h,01fh	; 4353
	defb 00bh,00ch,01dh	; 4356
	defb 072h,02ch,0aeh	; 4359
	defb 01ch,000h,010h	; 435c
	defb 01ch,005h,011h	; 435f
	defb 00fh,009h,005h	; 4362
	defb 00fh,008h,004h	; 4365
	defb 00ch,030h,064h	; 4368
	defb 00ch,002h,025h	; 436b
	defb 008h,067h,05bh	; 436e
	defb 009h,077h,05bh	; 4371
	defb 00ah,077h,05bh	; 4374
	defb 00bh,077h,05bh	; 4377
	defb 00ch,067h,05bh	; 437a
	defb 0ffh	; 437d
	defb 000h,069h,069h	; 437e

; ----------------------------------------------------------------------
; DATOS sala_33: Sala 0x33: 5 piezas
;   0x4381..0x4394  (19 bytes)
DATA_sala_33:
	defb 002h,070h,032h	; 4381
	defb 002h,07dh,00dh	; 4384
	defb 002h,000h,051h	; 4387
	defb 002h,000h,050h	; 438a
	defb 01ah,00ch,035h	; 438d
	defb 0ffh	; 4390
	defb 0cch,012h,072h	; 4391

; ----------------------------------------------------------------------
; DATOS sala_34: Sala 0x34, 0x36, 0x38: 4 piezas
;   0x4394..0x43a4  (16 bytes)
DATA_sala_34:
	defb 002h,070h,032h	; 4394
	defb 002h,07dh,00dh	; 4397
	defb 002h,00ch,035h	; 439a
	defb 006h,00ch,034h	; 439d
	defb 0ffh	; 43a0
	defb 0cch,0a2h,05ah	; 43a1

; ----------------------------------------------------------------------
; DATOS sala_35: Sala 0x35, 0x37: 4 piezas
;   0x43a4..0x43b4  (16 bytes)
DATA_sala_35:
	defb 002h,070h,032h	; 43a4
	defb 002h,07dh,00dh	; 43a7
	defb 00eh,003h,022h	; 43aa
	defb 016h,02ch,035h	; 43ad
	defb 0ffh	; 43b0
	defb 0cch,032h,04ah	; 43b1

; ----------------------------------------------------------------------
; DATOS sala_4c: Sala 0x4C: 12 piezas
;   0x43b4..0x43dc  (40 bytes)
DATA_sala_4c:
	defb 002h,000h,002h	; 43b4
	defb 006h,000h,000h	; 43b7
	defb 00eh,000h,003h	; 43ba
	defb 016h,000h,001h	; 43bd
	defb 002h,02dh,00dh	; 43c0
	defb 008h,00dh,00dh	; 43c3
	defb 016h,02dh,00dh	; 43c6
	defb 014h,00dh,00dh	; 43c9
	defb 014h,00dh,033h	; 43cc
	defb 010h,003h,023h	; 43cf
	defb 010h,0a4h,064h	; 43d2
	defb 015h,00ch,035h	; 43d5
	defb 0ffh	; 43d8
	defb 0cch,033h,04bh	; 43d9

; ----------------------------------------------------------------------
; DATOS sala_65: Sala 0x65: 10 piezas
;   0x43dc..0x43fe  (34 bytes)
DATA_sala_65:
	defb 002h,000h,050h	; 43dc
	defb 002h,005h,051h	; 43df
	defb 004h,000h,001h	; 43e2
	defb 01ch,000h,053h	; 43e5
	defb 01ch,005h,052h	; 43e8
	defb 014h,000h,003h	; 43eb
	defb 005h,007h,005h	; 43ee
	defb 009h,00ah,005h	; 43f1
	defb 009h,009h,004h	; 43f4
	defb 010h,0e0h,064h	; 43f7
	defb 0ffh	; 43fa
	defb 000h,06bh,06eh	; 43fb

; ----------------------------------------------------------------------
; DATOS sala_7e: Sala 0x7E: 7 piezas
;   0x43fe..0x4417  (25 bytes)
DATA_sala_7e:
	defb 002h,000h,017h	; 43fe
	defb 004h,004h,018h	; 4401
	defb 005h,009h,019h	; 4404
	defb 019h,000h,057h	; 4407
	defb 018h,004h,058h	; 440a
	defb 017h,009h,059h	; 440d
	defb 010h,0e0h,064h	; 4410
	defb 0ffh	; 4413
	defb 000h,01ah,05dh	; 4414

; ----------------------------------------------------------------------
; DATOS sala_97: Sala 0x97: 13 piezas
;   0x4417..0x4442  (43 bytes)
DATA_sala_97:
	defb 006h,000h,054h	; 4417
	defb 006h,005h,055h	; 441a
	defb 009h,00ah,01dh	; 441d
	defb 008h,009h,056h	; 4420
	defb 016h,000h,014h	; 4423
	defb 016h,005h,015h	; 4426
	defb 00fh,00ch,01dh	; 4429
	defb 014h,009h,016h	; 442c
	defb 00bh,05ch,01bh	; 442f
	defb 00bh,05dh,01bh	; 4432
	defb 010h,080h,064h	; 4435
	defb 010h,008h,025h	; 4438
	defb 010h,00bh,004h	; 443b
	defb 0ffh	; 443e
	defb 000h,022h,051h	; 443f

; ----------------------------------------------------------------------
; DATOS sala_4d: Sala 0x4D: 6 piezas
;   0x4442..0x4458  (22 bytes)
DATA_sala_4d:
	defb 002h,000h,003h	; 4442
	defb 00ah,000h,002h	; 4445
	defb 00eh,000h,001h	; 4448
	defb 016h,000h,000h	; 444b
	defb 002h,07dh,00dh	; 444e
	defb 01ah,00ch,035h	; 4451
	defb 0ffh	; 4454
	defb 0cch,013h,06bh	; 4455

; ----------------------------------------------------------------------
; DATOS sala_4e: Sala 0x4E: 5 piezas
;   0x4458..0x446b  (19 bytes)
DATA_sala_4e:
	defb 002h,000h,000h	; 4458
	defb 00ch,000h,003h	; 445b
	defb 016h,000h,003h	; 445e
	defb 002h,07dh,00dh	; 4461
	defb 002h,00ch,035h	; 4464
	defb 0ffh	; 4467
	defb 0cch,02bh,055h	; 4468

; ----------------------------------------------------------------------
; DATOS sala_4f: Sala 0x4F: 7 piezas
;   0x446b..0x4484  (25 bytes)
DATA_sala_4f:
	defb 002h,000h,003h	; 446b
	defb 010h,000h,001h	; 446e
	defb 002h,03dh,00dh	; 4471
	defb 008h,00ch,034h	; 4474
	defb 012h,004h,023h	; 4477
	defb 012h,095h,064h	; 447a
	defb 00ch,001h,022h	; 447d
	defb 0ffh	; 4480
	defb 0c0h,06ah,075h	; 4481

; ----------------------------------------------------------------------
; DATOS sala_68: Sala 0x68: 5 piezas
;   0x4484..0x4497  (19 bytes)
DATA_sala_68:
	defb 002h,000h,051h	; 4484
	defb 004h,000h,003h	; 4487
	defb 002h,07dh,00dh	; 448a
	defb 012h,0a0h,064h	; 448d
	defb 012h,00ah,025h	; 4490
	defb 0ffh	; 4493
	defb 0cch,071h,013h	; 4494

; ----------------------------------------------------------------------
; DATOS sala_50: Sala 0x50: 9 piezas
;   0x4497..0x44b6  (31 bytes)
DATA_sala_50:
	defb 018h,000h,017h	; 4497
	defb 01ah,004h,018h	; 449a
	defb 01bh,009h,019h	; 449d
	defb 002h,000h,001h	; 44a0
	defb 00bh,000h,000h	; 44a3
	defb 016h,002h,023h	; 44a6
	defb 016h,0b3h,064h	; 44a9
	defb 00fh,00ch,005h	; 44ac
	defb 00fh,00bh,004h	; 44af
	defb 0ffh	; 44b2
	defb 000h,00bh,00eh	; 44b3

; ----------------------------------------------------------------------
; DATOS sala_69: Sala 0x69: 6 piezas
;   0x44b6..0x44cc  (22 bytes)
DATA_sala_69:
	defb 01ch,000h,010h	; 44b6
	defb 01ch,005h,011h	; 44b9
	defb 002h,07dh,00dh	; 44bc
	defb 018h,00ch,035h	; 44bf
	defb 016h,0a0h,064h	; 44c2
	defb 016h,00ah,025h	; 44c5
	defb 0ffh	; 44c8
	defb 0c0h,009h,022h	; 44c9

; ----------------------------------------------------------------------
; DATOS sala_67: Sala 0x67: 8 piezas
;   0x44cc..0x44e8  (28 bytes)
DATA_sala_67:
	defb 002h,000h,000h	; 44cc
	defb 00bh,000h,001h	; 44cf
	defb 014h,000h,003h	; 44d2
	defb 01ch,000h,052h	; 44d5
	defb 002h,07dh,00dh	; 44d8
	defb 002h,00ch,01dh	; 44db
	defb 003h,00bh,01ch	; 44de
	defb 009h,00ch,035h	; 44e1
	defb 0ffh	; 44e4
	defb 0bch,012h,06bh	; 44e5

; ----------------------------------------------------------------------
; DATOS sala_66: Sala 0x66: 9 piezas
;   0x44e8..0x4507  (31 bytes)
DATA_sala_66:
	defb 002h,000h,051h	; 44e8
	defb 002h,009h,013h	; 44eb
	defb 005h,030h,003h	; 44ee
	defb 00dh,000h,001h	; 44f1
	defb 017h,00ch,01dh	; 44f4
	defb 018h,00bh,01ch	; 44f7
	defb 00dh,003h,023h	; 44fa
	defb 00dh,0a4h,064h	; 44fd
	defb 00fh,00bh,005h	; 4500
	defb 0ffh	; 4503
	defb 00bh,092h,016h	; 4504

; ----------------------------------------------------------------------
; DATOS sala_7f: Sala 0x7F: 13 piezas
;   0x4507..0x4532  (43 bytes)
DATA_sala_7f:
	defb 002h,000h,017h	; 4507
	defb 004h,004h,018h	; 450a
	defb 005h,009h,019h	; 450d
	defb 017h,000h,01eh	; 4510
	defb 017h,003h,01eh	; 4513
	defb 017h,008h,020h	; 4516
	defb 018h,080h,05bh	; 4519
	defb 019h,0e0h,05bh	; 451c
	defb 01ah,0e0h,05bh	; 451f
	defb 01bh,0e0h,05bh	; 4522
	defb 01ch,0e0h,05bh	; 4525
	defb 01dh,0e0h,05bh	; 4528
	defb 00dh,0e0h,064h	; 452b
	defb 0ffh	; 452e
	defb 000h,011h,05eh	; 452f

; ----------------------------------------------------------------------
; DATOS sala_98: Sala 0x98: 13 piezas
;   0x4532..0x455d  (43 bytes)
DATA_sala_98:
	defb 005h,000h,014h	; 4532
	defb 005h,005h,015h	; 4535
	defb 003h,009h,016h	; 4538
	defb 017h,000h,01eh	; 453b
	defb 017h,003h,01eh	; 453e
	defb 017h,008h,020h	; 4541
	defb 018h,080h,05bh	; 4544
	defb 019h,0e0h,05bh	; 4547
	defb 01ah,0e0h,05bh	; 454a
	defb 01bh,0e0h,05bh	; 454d
	defb 01ch,0e0h,05bh	; 4550
	defb 01dh,0e0h,05bh	; 4553
	defb 00dh,0e0h,064h	; 4556
	defb 0ffh	; 4559
	defb 000h,01fh,051h	; 455a

; ----------------------------------------------------------------------
; DATOS sala_b1: Sala 0xB1: 16 piezas
;   0x455d..0x4591  (52 bytes)
DATA_sala_b1:
	defb 004h,000h,054h	; 455d
	defb 004h,005h,055h	; 4560
	defb 008h,00ah,01dh	; 4563
	defb 006h,009h,056h	; 4566
	defb 00eh,00ch,01dh	; 4569
	defb 01ah,000h,032h	; 456c
	defb 017h,000h,032h	; 456f
	defb 015h,02dh,00dh	; 4572
	defb 01ah,00dh,00dh	; 4575
	defb 00fh,00bh,01ch	; 4578
	defb 015h,00ch,074h	; 457b
	defb 019h,00ch,035h	; 457e
	defb 00dh,070h,064h	; 4581
	defb 00dh,007h,025h	; 4584
	defb 009h,06ch,01bh	; 4587
	defb 009h,06dh,01bh	; 458a
	defb 0ffh	; 458d
	defb 00ch,0d1h,019h	; 458e

; ----------------------------------------------------------------------
; DATOS sala_b2: Sala 0xB2: 7 piezas
;   0x4591..0x45aa  (25 bytes)
DATA_sala_b2:
	defb 002h,000h,003h	; 4591
	defb 00ah,000h,001h	; 4594
	defb 010h,000h,001h	; 4597
	defb 016h,000h,000h	; 459a
	defb 002h,07dh,00dh	; 459d
	defb 008h,03ch,035h	; 45a0
	defb 00eh,002h,022h	; 45a3
	defb 0ffh	; 45a6
	defb 0cch,033h,0cbh	; 45a7

; ----------------------------------------------------------------------
; DATOS sobra_45aa: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x45aa..0x45ad  (3 bytes)
DATA_sobra_45aa:
	defb 000h,000h,000h	; 45aa

; ----------------------------------------------------------------------
; DATOS sala_b3: Sala 0xB3: 6 piezas
;   0x45ad..0x45c3  (22 bytes)
DATA_sala_b3:
	defb 002h,000h,003h	; 45ad
	defb 00ah,000h,017h	; 45b0
	defb 00ch,004h,018h	; 45b3
	defb 002h,03dh,00dh	; 45b6
	defb 00dh,009h,019h	; 45b9
	defb 009h,00ch,035h	; 45bc
	defb 0ffh	; 45bf
	defb 000h,000h,000h	; 45c0

; ----------------------------------------------------------------------
; DATOS sala_39: Sala 0x39: 7 piezas
;   0x45c3..0x45dc  (25 bytes)
DATA_sala_39:
	defb 002h,070h,032h	; 45c3
	defb 002h,03dh,00dh	; 45c6
	defb 012h,03dh,00dh	; 45c9
	defb 011h,00dh,033h	; 45cc
	defb 00fh,003h,023h	; 45cf
	defb 00fh,0a4h,064h	; 45d2
	defb 01ah,00ch,035h	; 45d5
	defb 0ffh	; 45d8
	defb 0cch,01ah,062h	; 45d9

; ----------------------------------------------------------------------
; DATOS sala_52: Sala 0x52: 7 piezas
;   0x45dc..0x45f5  (25 bytes)
DATA_sala_52:
	defb 002h,000h,050h	; 45dc
	defb 002h,005h,051h	; 45df
	defb 004h,000h,003h	; 45e2
	defb 01ch,000h,052h	; 45e5
	defb 01ch,009h,053h	; 45e8
	defb 014h,000h,000h	; 45eb
	defb 00fh,0e0h,064h	; 45ee
	defb 0ffh	; 45f1
	defb 000h,012h,06ah	; 45f2

; ----------------------------------------------------------------------
; DATOS sala_6b: Sala 0x6B: 5 piezas
;   0x45f5..0x4608  (19 bytes)
DATA_sala_6b:
	defb 002h,000h,013h	; 45f5
	defb 002h,005h,051h	; 45f8
	defb 042h,02dh,0a7h	; 45fb
	defb 015h,03ch,029h	; 45fe
	defb 00fh,0e0h,064h	; 4601
	defb 0ffh	; 4604
	defb 00bh,096h,069h	; 4605

; ----------------------------------------------------------------------
; DATOS sala_84: Sala 0x84: 5 piezas
;   0x4608..0x461b  (19 bytes)
DATA_sala_84:
	defb 007h,030h,068h	; 4608
	defb 0c7h,00ah,0a8h	; 460b
	defb 015h,030h,068h	; 460e
	defb 015h,026h,068h	; 4611
	defb 00fh,0e0h,064h	; 4614
	defb 0ffh	; 4617
	defb 000h,07ah,04eh	; 4618

; ----------------------------------------------------------------------
; DATOS sala_9d: Sala 0x9D: 5 piezas
;   0x461b..0x462e  (19 bytes)
DATA_sala_9d:
	defb 0c7h,030h,0e8h	; 461b
	defb 0c7h,026h,0e8h	; 461e
	defb 015h,020h,068h	; 4621
	defb 0d5h,026h,0e8h	; 4624
	defb 00fh,0e0h,064h	; 4627
	defb 0ffh	; 462a
	defb 000h,07eh,04ah	; 462b

; ----------------------------------------------------------------------
; DATOS sala_b6: Sala 0xB6: 6 piezas
;   0x462e..0x4644  (22 bytes)
DATA_sala_b6:
	defb 0c7h,000h,0a8h	; 462e
	defb 0a7h,032h,0e8h	; 4631
	defb 0d5h,020h,0e8h	; 4634
	defb 0b5h,026h,0e8h	; 4637
	defb 00fh,0e0h,064h	; 463a
	defb 002h,000h,01ah	; 463d
	defb 0ffh	; 4640
	defb 000h,029h,04fh	; 4641

; ----------------------------------------------------------------------
; DATOS sala_cf: Sala 0xCF: 5 piezas
;   0x4644..0x4657  (19 bytes)
DATA_sala_cf:
	defb 0a7h,030h,0e8h	; 4644
	defb 0a7h,00ah,0a8h	; 4647
	defb 0b5h,020h,0e8h	; 464a
	defb 0b5h,026h,0e8h	; 464d
	defb 00fh,0e0h,064h	; 4650
	defb 0ffh	; 4653
	defb 000h,02dh,04ah	; 4654

; ----------------------------------------------------------------------
; DATOS sala_e8: Sala 0xE8: 5 piezas
;   0x4657..0x466a  (19 bytes)
DATA_sala_e8:
	defb 002h,000h,003h	; 4657
	defb 016h,000h,001h	; 465a
	defb 002h,07bh,008h	; 465d
	defb 00fh,090h,064h	; 4660
	defb 00fh,009h,025h	; 4663
	defb 0ffh	; 4666
	defb 0aah,031h,051h	; 4667

; ----------------------------------------------------------------------
; DATOS sala_3f: Sala 0x3F: 6 piezas
;   0x466a..0x4680  (22 bytes)
DATA_sala_3f:
	defb 002h,000h,001h	; 466a
	defb 00ah,000h,003h	; 466d
	defb 012h,000h,000h	; 4670
	defb 016h,000h,000h	; 4673
	defb 002h,07dh,00dh	; 4676
	defb 005h,02ch,035h	; 4679
	defb 0ffh	; 467c
	defb 0cch,000h,000h	; 467d

; ----------------------------------------------------------------------
; DATOS sobra_4680: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4680..0x468f  (15 bytes)
DATA_sobra_4680:
	defb 0e1h,01ah,062h,07dh,08dh,005h,02ch,035h,01ah,00ch,035h,0ffh,0cch,012h,06ah	; 4680  ..b}..,5..5...j

; ----------------------------------------------------------------------
; DATOS sala_40: Sala 0x40: 8 piezas
;   0x468f..0x46ab  (28 bytes)
DATA_sala_40:
	defb 002h,000h,003h	; 468f
	defb 00ah,000h,002h	; 4692
	defb 00eh,000h,001h	; 4695
	defb 016h,000h,000h	; 4698
	defb 00dh,003h,022h	; 469b
	defb 002h,07dh,00dh	; 469e
	defb 002h,00ch,035h	; 46a1
	defb 012h,00ch,034h	; 46a4
	defb 0ffh	; 46a7
	defb 0cch,080h,000h	; 46a8

; ----------------------------------------------------------------------
; DATOS sobra_46ab: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x46ab..0x46b1  (6 bytes)
DATA_sobra_46ab:
	defb 00ch,034h,0ffh,0cch,0aah,052h	; 46ab

; ----------------------------------------------------------------------
; DATOS sala_41: Sala 0x41: 8 piezas
;   0x46b1..0x46cd  (28 bytes)
DATA_sala_41:
	defb 002h,000h,000h	; 46b1
	defb 00ah,000h,003h	; 46b4
	defb 012h,000h,002h	; 46b7
	defb 016h,000h,001h	; 46ba
	defb 002h,07dh,00dh	; 46bd
	defb 008h,02ch,035h	; 46c0
	defb 01ah,00ch,035h	; 46c3
	defb 00eh,003h,022h	; 46c6
	defb 0ffh	; 46c9
	defb 0cch,000h,000h	; 46ca

; ----------------------------------------------------------------------
; DATOS sobra_46cd: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x46cd..0x46d6  (9 bytes)
DATA_sobra_46cd:
	defb 02ch,035h,01ah,00ch,004h,0ffh,0cch,01ah,06bh	; 46cd  ,5......k

; ----------------------------------------------------------------------
; DATOS sala_42: Sala 0x42: 7 piezas
;   0x46d6..0x46ef  (25 bytes)
DATA_sala_42:
	defb 002h,000h,000h	; 46d6
	defb 00ah,000h,001h	; 46d9
	defb 012h,000h,003h	; 46dc
	defb 01ah,000h,002h	; 46df
	defb 002h,07dh,00dh	; 46e2
	defb 002h,02ch,035h	; 46e5
	defb 01ah,00ch,035h	; 46e8
	defb 0ffh	; 46eb
	defb 0cch,080h,000h	; 46ec

; ----------------------------------------------------------------------
; DATOS sobra_46ef: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x46ef..0x46f2  (3 bytes)
DATA_sobra_46ef:
	defb 0cch,01bh,053h	; 46ef

; ----------------------------------------------------------------------
; DATOS sala_43: Sala 0x43: 10 piezas
;   0x46f2..0x4714  (34 bytes)
DATA_sala_43:
	defb 002h,000h,002h	; 46f2
	defb 006h,000h,001h	; 46f5
	defb 00eh,000h,000h	; 46f8
	defb 016h,000h,003h	; 46fb
	defb 002h,02dh,00dh	; 46fe
	defb 002h,00ch,035h	; 4701
	defb 00eh,003h,023h	; 4704
	defb 00eh,0a4h,064h	; 4707
	defb 012h,03dh,00dh	; 470a
	defb 014h,00ch,035h	; 470d
	defb 0ffh	; 4710
	defb 0cch,09ah,06ah	; 4711

; ----------------------------------------------------------------------
; DATOS sobra_4714: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4714..0x4720  (12 bytes)
DATA_sobra_4714:
	defb 0e1h,01ah,010h,0e1h,01ah,013h,00ch,035h,0ffh,0cch,09bh,06ah	; 4714  .......5...j

; ----------------------------------------------------------------------
; DATOS sala_5c: Sala 0x5C: 8 piezas
;   0x4720..0x473c  (28 bytes)
DATA_sala_5c:
	defb 068h,005h,099h	; 4720
	defb 067h,000h,098h	; 4723
	defb 008h,00ah,01ah	; 4726
	defb 067h,009h,094h	; 4729
	defb 072h,000h,0d4h	; 472c
	defb 072h,005h,0d5h	; 472f
	defb 072h,009h,096h	; 4732
	defb 00eh,0e0h,064h	; 4735
	defb 0ffh	; 4738
	defb 000h,02eh,042h	; 4739

; ----------------------------------------------------------------------
; DATOS sala_75: Sala 0x75: 8 piezas
;   0x473c..0x4758  (28 bytes)
DATA_sala_75:
	defb 067h,000h,095h	; 473c
	defb 066h,004h,094h	; 473f
	defb 066h,009h,095h	; 4742
	defb 066h,00ah,095h	; 4745
	defb 072h,000h,097h	; 4748
	defb 074h,004h,098h	; 474b
	defb 075h,009h,099h	; 474e
	defb 00eh,0e0h,064h	; 4751
	defb 0ffh	; 4754
	defb 000h,024h,055h	; 4755

; ----------------------------------------------------------------------
; DATOS sala_8e: Sala 0x8E: 13 piezas
;   0x4758..0x4783  (43 bytes)
DATA_sala_8e:
	defb 066h,000h,0d0h	; 4758
	defb 066h,005h,0d1h	; 475b
	defb 006h,06ch,036h	; 475e
	defb 00ah,006h,04ah	; 4761
	defb 009h,025h,00ch	; 4764
	defb 008h,005h,04eh	; 4767
	defb 00fh,005h,00eh	; 476a
	defb 006h,02ah,036h	; 476d
	defb 011h,009h,045h	; 4770
	defb 015h,000h,041h	; 4773
	defb 00eh,040h,064h	; 4776
	defb 00eh,003h,025h	; 4779
	defb 011h,008h,044h	; 477c
	defb 0ffh	; 477f
	defb 00bh,0dah,06bh	; 4780

; ----------------------------------------------------------------------
; DATOS sala_8f: Sala 0x8F: 5 piezas
;   0x4783..0x4796  (19 bytes)
DATA_sala_8f:
	defb 002h,07ch,036h	; 4783
	defb 002h,000h,001h	; 4786
	defb 00bh,000h,000h	; 4789
	defb 013h,000h,003h	; 478c
	defb 016h,000h,003h	; 478f
	defb 0ffh	; 4792
	defb 000h,04eh,00fh	; 4793

; ----------------------------------------------------------------------
; DATOS sala_90: Sala 0x90: 10 piezas
;   0x4796..0x47b8  (34 bytes)
DATA_sala_90:
	defb 018h,000h,011h	; 4796
	defb 002h,05ch,036h	; 4799
	defb 00eh,02ah,036h	; 479c
	defb 012h,028h,036h	; 479f
	defb 016h,029h,008h	; 47a2
	defb 016h,02bh,008h	; 47a5
	defb 003h,000h,001h	; 47a8
	defb 009h,000h,001h	; 47ab
	defb 007h,002h,022h	; 47ae
	defb 01bh,002h,022h	; 47b1
	defb 0ffh	; 47b4
	defb 000h,008h,017h	; 47b5

; ----------------------------------------------------------------------
; DATOS sobra_47b8: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x47b8..0x47be  (6 bytes)
DATA_sobra_47b8:
	defb 06bh,008h,0ffh,000h,000h,000h	; 47b8

; ----------------------------------------------------------------------
; DATOS sala_44: Sala 0x44: 5 piezas
;   0x47be..0x47d1  (19 bytes)
DATA_sala_44:
	defb 00ah,003h,022h	; 47be
	defb 00eh,000h,041h	; 47c1
	defb 016h,000h,043h	; 47c4
	defb 062h,07dh,08dh	; 47c7
	defb 01ah,00ch,035h	; 47ca
	defb 0ffh	; 47cd
	defb 0cch,092h,06ah	; 47ce

; ----------------------------------------------------------------------
; DATOS sala_45: Sala 0x45: 5 piezas
;   0x47d1..0x47e4  (19 bytes)
DATA_sala_45:
	defb 002h,000h,003h	; 47d1
	defb 00ah,000h,001h	; 47d4
	defb 013h,003h,022h	; 47d7
	defb 062h,07dh,08dh	; 47da
	defb 002h,00ch,035h	; 47dd
	defb 0ffh	; 47e0
	defb 0cch,022h,06bh	; 47e1

; ----------------------------------------------------------------------
; DATOS sala_46: Sala 0x46: 6 piezas
;   0x47e4..0x47fa  (22 bytes)
DATA_sala_46:
	defb 062h,00dh,08eh	; 47e4
	defb 00bh,00ch,01dh	; 47e7
	defb 00ch,00bh,01ch	; 47ea
	defb 003h,000h,003h	; 47ed
	defb 00bh,000h,001h	; 47f0
	defb 017h,00ch,05dh	; 47f3
	defb 0ffh	; 47f6
	defb 0cbh,0d2h,069h	; 47f7

; ----------------------------------------------------------------------
; DATOS sala_5f: Sala 0x5F, 0x61: 25 piezas
;   0x47fa..0x4849  (79 bytes)
DATA_sala_5f:
	defb 002h,000h,01fh	; 47fa
	defb 002h,024h,05fh	; 47fd
	defb 003h,02ch,02eh	; 4800
	defb 00bh,000h,01eh	; 4803
	defb 00bh,023h,05eh	; 4806
	defb 00ch,00ch,00bh	; 4809
	defb 00ch,0e0h,05bh	; 480c
	defb 00dh,0e0h,05bh	; 480f
	defb 00eh,0e0h,05bh	; 4812
	defb 010h,000h,021h	; 4815
	defb 00fh,006h,021h	; 4818
	defb 00fh,060h,05bh	; 481b
	defb 017h,000h,01eh	; 481e
	defb 014h,002h,009h	; 4821
	defb 016h,002h,00ch	; 4824
	defb 015h,002h,04eh	; 4827
	defb 016h,008h,020h	; 482a
	defb 01dh,000h,01fh	; 482d
	defb 01ch,005h,021h	; 4830
	defb 01ch,008h,021h	; 4833
	defb 018h,0e0h,05bh	; 4836
	defb 019h,0e0h,05bh	; 4839
	defb 01ah,0e0h,05bh	; 483c
	defb 01bh,0e0h,05bh	; 483f
	defb 01ch,050h,05bh	; 4842
	defb 0ffh	; 4845
	defb 000h,012h,025h	; 4846

; ----------------------------------------------------------------------
; DATOS sobra_4849: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4849..0x4852  (9 bytes)
DATA_sobra_4849:
	defb 090h,05bh,01ch,050h,05bh,0ffh,000h,000h,000h	; 4849  .[.P[....

; ----------------------------------------------------------------------
; DATOS sala_47: Sala 0x47: 10 piezas
;   0x4852..0x4874  (34 bytes)
DATA_sala_47:
	defb 002h,000h,040h	; 4852
	defb 00ah,000h,041h	; 4855
	defb 012h,000h,043h	; 4858
	defb 002h,00ch,01dh	; 485b
	defb 00ch,002h,023h	; 485e
	defb 00ch,0b3h,064h	; 4861
	defb 010h,00ch,045h	; 4864
	defb 010h,00bh,004h	; 4867
	defb 05ch,00dh,0ceh	; 486a
	defb 003h,00bh,01ch	; 486d
	defb 0ffh	; 4870
	defb 0bch,092h,06ah	; 4871

; ----------------------------------------------------------------------
; DATOS sala_60: Sala 0x60: 20 piezas
;   0x4874..0x48b4  (64 bytes)
DATA_sala_60:
	defb 002h,000h,020h	; 4874
	defb 008h,000h,01fh	; 4877
	defb 007h,005h,021h	; 487a
	defb 003h,005h,020h	; 487d
	defb 0c8h,049h,0aeh	; 4880
	defb 01ch,000h,01eh	; 4883
	defb 01ch,005h,020h	; 4886
	defb 00ch,080h,064h	; 4889
	defb 004h,050h,05bh	; 488c
	defb 005h,0b0h,05bh	; 488f
	defb 006h,0b0h,05bh	; 4892
	defb 007h,050h,05bh	; 4895
	defb 01dh,050h,05bh	; 4898
	defb 003h,0ebh,01bh	; 489b
	defb 003h,0ech,01bh	; 489e
	defb 003h,0edh,01bh	; 48a1
	defb 011h,0dbh,01bh	; 48a4
	defb 011h,0dch,01bh	; 48a7
	defb 011h,0ddh,01bh	; 48aa
	defb 002h,005h,01ah	; 48ad
	defb 0ffh	; 48b0
	defb 000h,059h,064h	; 48b1

; ----------------------------------------------------------------------
; DATOS sala_48: Sala 0x48: 15 piezas
;   0x48b4..0x48e5  (49 bytes)
DATA_sala_48:
	defb 004h,000h,003h	; 48b4
	defb 00ch,000h,002h	; 48b7
	defb 010h,000h,001h	; 48ba
	defb 042h,00dh,08eh	; 48bd
	defb 00bh,00ch,01dh	; 48c0
	defb 017h,009h,01eh	; 48c3
	defb 017h,007h,01dh	; 48c6
	defb 018h,069h,01bh	; 48c9
	defb 018h,06ah,01bh	; 48cc
	defb 018h,06bh,01bh	; 48cf
	defb 018h,06ch,01bh	; 48d2
	defb 018h,06dh,01bh	; 48d5
	defb 01dh,008h,01bh	; 48d8
	defb 00ch,00bh,01ch	; 48db
	defb 018h,006h,01ch	; 48de
	defb 0ffh	; 48e1
	defb 0c6h,09ah,069h	; 48e2

; ----------------------------------------------------------------------
; DATOS sobra_48e5: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x48e5..0x48e8  (3 bytes)
DATA_sobra_48e5:
	defb 0c6h,092h,03ah	; 48e5

; ----------------------------------------------------------------------
; DATOS sala_49: Sala 0x49: 22 piezas
;   0x48e8..0x492e  (70 bytes)
DATA_sala_49:
	defb 002h,007h,01dh	; 48e8
	defb 008h,009h,013h	; 48eb
	defb 018h,000h,01ch	; 48ee
	defb 017h,001h,01dh	; 48f1
	defb 017h,003h,01eh	; 48f4
	defb 01dh,003h,01fh	; 48f7
	defb 017h,008h,020h	; 48fa
	defb 01ch,008h,021h	; 48fd
	defb 002h,069h,01bh	; 4900
	defb 002h,06ah,01bh	; 4903
	defb 002h,06bh,01bh	; 4906
	defb 002h,06ch,01bh	; 4909
	defb 002h,06dh,01bh	; 490c
	defb 018h,053h,05bh	; 490f
	defb 019h,0b3h,05bh	; 4912
	defb 01ah,0b3h,05bh	; 4915
	defb 01bh,0b3h,05bh	; 4918
	defb 01ch,053h,05bh	; 491b
	defb 00ah,02ch,02eh	; 491e
	defb 012h,00ch,02eh	; 4921
	defb 00eh,009h,005h	; 4924
	defb 00eh,008h,004h	; 4927
	defb 0ffh	; 492a
	defb 060h,0a9h,051h	; 492b

; ----------------------------------------------------------------------
; DATOS sala_e3: Sala 0xE3: 9 piezas
;   0x492e..0x494d  (31 bytes)
DATA_sala_e3:
	defb 00ah,000h,050h	; 492e
	defb 00ah,005h,051h	; 4931
	defb 00dh,020h,003h	; 4934
	defb 00eh,008h,009h	; 4937
	defb 00ah,05bh,008h	; 493a
	defb 00ch,038h,00ch	; 493d
	defb 00ch,008h,04eh	; 4940
	defb 017h,008h,00eh	; 4943
	defb 01ch,008h,04eh	; 4946
	defb 0ffh	; 4949
	defb 000h,04eh,0ffh	; 494a

; ----------------------------------------------------------------------
; DATOS sala_e4: Sala 0xE4: 8 piezas
;   0x494d..0x4969  (28 bytes)
DATA_sala_e4:
	defb 002h,000h,003h	; 494d
	defb 00ah,000h,001h	; 4950
	defb 010h,000h,000h	; 4953
	defb 016h,000h,001h	; 4956
	defb 00eh,008h,00ah	; 4959
	defb 002h,078h,00ch	; 495c
	defb 002h,07bh,008h	; 495f
	defb 01ah,007h,004h	; 4962
	defb 0ffh	; 4965
	defb 099h,000h,000h	; 4966

; ----------------------------------------------------------------------
; DATOS sala_e5: Sala 0xE5: 9 piezas
;   0x4969..0x4988  (31 bytes)
DATA_sala_e5:
	defb 002h,000h,003h	; 4969
	defb 00ah,000h,000h	; 496c
	defb 010h,000h,001h	; 496f
	defb 016h,000h,003h	; 4972
	defb 003h,008h,009h	; 4975
	defb 018h,009h,014h	; 4978
	defb 002h,078h,00ch	; 497b
	defb 002h,07bh,008h	; 497e
	defb 002h,007h,035h	; 4981
	defb 0ffh	; 4984
	defb 099h,000h,000h	; 4985

; ----------------------------------------------------------------------
; DATOS sala_e6: Sala 0xE6: 7 piezas
;   0x4988..0x49a1  (25 bytes)
DATA_sala_e6:
	defb 002h,000h,000h	; 4988
	defb 008h,000h,001h	; 498b
	defb 00eh,020h,003h	; 498e
	defb 00eh,009h,04ah	; 4991
	defb 002h,07bh,008h	; 4994
	defb 002h,078h,00ch	; 4997
	defb 01ah,007h,035h	; 499a
	defb 0ffh	; 499d
	defb 099h,000h,000h	; 499e

; ----------------------------------------------------------------------
; DATOS sala_e7: Sala 0xE7: 13 piezas
;   0x49a1..0x49cc  (43 bytes)
DATA_sala_e7:
	defb 002h,030h,003h	; 49a1
	defb 007h,000h,003h	; 49a4
	defb 015h,000h,001h	; 49a7
	defb 002h,008h,00ch	; 49aa
	defb 006h,008h,00eh	; 49ad
	defb 003h,009h,014h	; 49b0
	defb 009h,00ah,01dh	; 49b3
	defb 010h,00ah,038h	; 49b6
	defb 012h,009h,038h	; 49b9
	defb 015h,00ah,078h	; 49bc
	defb 002h,07bh,008h	; 49bf
	defb 017h,00ah,044h	; 49c2
	defb 00ah,009h,01ch	; 49c5
	defb 0ffh	; 49c8
	defb 00ah,000h,000h	; 49c9

; ----------------------------------------------------------------------
; DATOS sobra_49cc: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x49cc..0x49cf  (3 bytes)
DATA_sobra_49cc:
	defb 000h,000h,000h	; 49cc

; ----------------------------------------------------------------------
; DATOS sala_e9: Sala 0xE9: 9 piezas
;   0x49cf..0x49ee  (31 bytes)
DATA_sala_e9:
	defb 002h,000h,000h	; 49cf
	defb 00ah,000h,001h	; 49d2
	defb 012h,000h,002h	; 49d5
	defb 016h,000h,003h	; 49d8
	defb 00eh,003h,022h	; 49db
	defb 01bh,009h,038h	; 49de
	defb 018h,00ah,078h	; 49e1
	defb 014h,00ah,004h	; 49e4
	defb 002h,07bh,008h	; 49e7
	defb 0ffh	; 49ea
	defb 0aah,000h,000h	; 49eb

; ----------------------------------------------------------------------
; DATOS sala_ea: Sala 0xEA: 10 piezas
;   0x49ee..0x4a10  (34 bytes)
DATA_sala_ea:
	defb 002h,000h,003h	; 49ee
	defb 00ah,000h,002h	; 49f1
	defb 00eh,000h,001h	; 49f4
	defb 016h,000h,000h	; 49f7
	defb 002h,009h,038h	; 49fa
	defb 005h,00ah,035h	; 49fd
	defb 009h,009h,038h	; 4a00
	defb 00ch,008h,037h	; 4a03
	defb 011h,00ah,004h	; 4a06
	defb 002h,07bh,008h	; 4a09
	defb 0ffh	; 4a0c
	defb 0aah,000h,000h	; 4a0d

; ----------------------------------------------------------------------
; DATOS sala_eb: Sala 0xEB: 10 piezas
;   0x4a10..0x4a32  (34 bytes)
DATA_sala_eb:
	defb 002h,000h,001h	; 4a10
	defb 008h,000h,003h	; 4a13
	defb 010h,000h,000h	; 4a16
	defb 016h,000h,003h	; 4a19
	defb 00eh,003h,022h	; 4a1c
	defb 016h,029h,036h	; 4a1f
	defb 013h,009h,038h	; 4a22
	defb 002h,07bh,008h	; 4a25
	defb 00fh,00ah,035h	; 4a28
	defb 007h,002h,01ah	; 4a2b
	defb 0ffh	; 4a2e
	defb 0a0h,000h,000h	; 4a2f

; ----------------------------------------------------------------------
; DATOS sala_ec: Sala 0xEC: 7 piezas
;   0x4a32..0x4a4b  (25 bytes)
DATA_sala_ec:
	defb 002h,000h,001h	; 4a32
	defb 00ah,000h,003h	; 4a35
	defb 00fh,000h,003h	; 4a38
	defb 012h,000h,000h	; 4a3b
	defb 01ah,000h,002h	; 4a3e
	defb 002h,079h,036h	; 4a41
	defb 002h,07bh,008h	; 4a44
	defb 0ffh	; 4a47
	defb 0aah,000h,000h	; 4a48

; ----------------------------------------------------------------------
; DATOS sala_ed: Sala 0xED: 11 piezas
;   0x4a4b..0x4a70  (37 bytes)
DATA_sala_ed:
	defb 002h,000h,002h	; 4a4b
	defb 006h,000h,003h	; 4a4e
	defb 00eh,000h,001h	; 4a51
	defb 016h,000h,000h	; 4a54
	defb 002h,029h,036h	; 4a57
	defb 00ah,00ah,035h	; 4a5a
	defb 00ch,009h,038h	; 4a5d
	defb 00fh,008h,037h	; 4a60
	defb 012h,008h,077h	; 4a63
	defb 097h,009h,0f8h	; 4a66
	defb 002h,07bh,008h	; 4a69
	defb 0ffh	; 4a6c
	defb 00ah,000h,000h	; 4a6d

; ----------------------------------------------------------------------
; DATOS sala_ee: Sala 0xEE: 10 piezas
;   0x4a70..0x4a92  (34 bytes)
DATA_sala_ee:
	defb 002h,000h,000h	; 4a70
	defb 008h,000h,001h	; 4a73
	defb 00eh,020h,003h	; 4a76
	defb 002h,07bh,008h	; 4a79
	defb 006h,002h,022h	; 4a7c
	defb 00ah,00ah,007h	; 4a7f
	defb 00dh,00ah,004h	; 4a82
	defb 011h,009h,038h	; 4a85
	defb 014h,008h,037h	; 4a88
	defb 019h,009h,078h	; 4a8b
	defb 0ffh	; 4a8e
	defb 0aah,032h,04ah	; 4a8f

; ----------------------------------------------------------------------
; DATOS sala_ef: Sala 0xEF: 13 piezas
;   0x4a92..0x4abd  (43 bytes)
DATA_sala_ef:
	defb 00ah,00ah,01dh	; 4a92
	defb 00bh,009h,01ch	; 4a95
	defb 011h,009h,01dh	; 4a98
	defb 012h,008h,01ch	; 4a9b
	defb 002h,000h,000h	; 4a9e
	defb 00ah,000h,003h	; 4aa1
	defb 002h,00ah,007h	; 4aa4
	defb 005h,009h,038h	; 4aa7
	defb 007h,009h,038h	; 4aaa
	defb 018h,008h,037h	; 4aad
	defb 014h,005h,006h	; 4ab0
	defb 00eh,006h,006h	; 4ab3
	defb 002h,07bh,008h	; 4ab6
	defb 0ffh	; 4ab9
	defb 000h,000h,000h	; 4aba

; ----------------------------------------------------------------------
; DATOS sala_f0: Sala 0xF0: 13 piezas
;   0x4abd..0x4ae8  (43 bytes)
DATA_sala_f0:
	defb 01ah,000h,018h	; 4abd
	defb 01bh,005h,019h	; 4ac0
	defb 01ah,009h,014h	; 4ac3
	defb 00fh,03ah,00dh	; 4ac6
	defb 002h,00ah,035h	; 4ac9
	defb 004h,009h,038h	; 4acc
	defb 007h,008h,006h	; 4acf
	defb 00ah,007h,006h	; 4ad2
	defb 00dh,008h,037h	; 4ad5
	defb 012h,009h,035h	; 4ad8
	defb 014h,008h,038h	; 4adb
	defb 016h,007h,037h	; 4ade
	defb 002h,07bh,008h	; 4ae1
	defb 0ffh	; 4ae4
	defb 000h,000h,000h	; 4ae5

; ----------------------------------------------------------------------
; DATOS sala_00: Sala 0x00: 6 piezas
;   0x4ae8..0x4afe  (22 bytes)
DATA_sala_00:
	defb 002h,077h,036h	; 4ae8
	defb 062h,001h,0c9h	; 4aeb
	defb 006h,060h,01ah	; 4aee
	defb 00ch,0e0h,01ah	; 4af1
	defb 01ah,040h,01ah	; 4af4
	defb 009h,006h,074h	; 4af7
	defb 0ffh	; 4afa
	defb 000h,000h,000h	; 4afb

; ----------------------------------------------------------------------
; DATOS sala_01: Sala 0x01: 6 piezas
;   0x4afe..0x4b14  (22 bytes)
DATA_sala_01:
	defb 002h,007h,00eh	; 4afe
	defb 062h,008h,08fh	; 4b01
	defb 002h,07ch,036h	; 4b04
	defb 002h,080h,01ah	; 4b07
	defb 006h,00ah,038h	; 4b0a
	defb 002h,000h,01ah	; 4b0d
	defb 0ffh	; 4b10
	defb 06bh,021h,061h	; 4b11

; ----------------------------------------------------------------------
; DATOS sala_02: Sala 0x02: 2 piezas
;   0x4b14..0x4b1e  (10 bytes)
DATA_sala_02:
	defb 002h,07ch,036h	; 4b14
	defb 00bh,00ah,00bh	; 4b17
	defb 0ffh	; 4b1a
	defb 0bbh,09ah,062h	; 4b1b

; ----------------------------------------------------------------------
; DATOS sala_03: Sala 0x03: 2 piezas
;   0x4b1e..0x4b28  (10 bytes)
DATA_sala_03:
	defb 002h,02ch,036h	; 4b1e
	defb 003h,00ah,038h	; 4b21
	defb 0ffh	; 4b24
	defb 0b0h,042h,06ch	; 4b25

; ----------------------------------------------------------------------
; DATOS sala_1c: Sala 0x1C: 4 piezas
;   0x4b28..0x4b38  (16 bytes)
DATA_sala_1c:
	defb 082h,020h,0b2h	; 4b28
	defb 063h,001h,0c9h	; 4b2b
	defb 002h,077h,036h	; 4b2e
	defb 06bh,003h,0cah	; 4b31
	defb 0ffh	; 4b34
	defb 006h,000h,000h	; 4b35

; ----------------------------------------------------------------------
; DATOS sala_1d: Sala 0x1D: 5 piezas
;   0x4b38..0x4b4b  (19 bytes)
DATA_sala_1d:
	defb 002h,007h,00eh	; 4b38
	defb 062h,008h,08fh	; 4b3b
	defb 002h,07ch,036h	; 4b3e
	defb 006h,00ah,038h	; 4b41
	defb 011h,000h,01ah	; 4b44
	defb 0ffh	; 4b47
	defb 06bh,021h,062h	; 4b48

; ----------------------------------------------------------------------
; DATOS sala_1e: Sala 0x1E: 2 piezas
;   0x4b4b..0x4b55  (10 bytes)
DATA_sala_1e:
	defb 002h,07ch,036h	; 4b4b
	defb 00dh,00bh,034h	; 4b4e
	defb 0ffh	; 4b51
	defb 0bbh,01ah,062h	; 4b52

; ----------------------------------------------------------------------
; DATOS sala_1f: Sala 0x1F: 2 piezas
;   0x4b55..0x4b5f  (10 bytes)
DATA_sala_1f:
	defb 002h,07ch,036h	; 4b55
	defb 01dh,000h,01ah	; 4b58
	defb 0ffh	; 4b5b
	defb 0bbh,03ah,042h	; 4b5c

; ----------------------------------------------------------------------
; DATOS sala_07: Sala 0x07: 17 piezas
;   0x4b5f..0x4b96  (55 bytes)
DATA_sala_07:
	defb 0cah,000h,080h	; 4b5f
	defb 0d2h,000h,081h	; 4b62
	defb 0dah,000h,082h	; 4b65
	defb 07ah,00dh,08dh	; 4b68
	defb 01ah,00ch,035h	; 4b6b
	defb 0c7h,000h,094h	; 4b6e
	defb 0c7h,005h,095h	; 4b71
	defb 0c9h,00ah,09dh	; 4b74
	defb 0ceh,00ch,09dh	; 4b77
	defb 0c7h,009h,0d6h	; 4b7a
	defb 009h,009h,01ch	; 4b7d
	defb 00ah,009h,01ch	; 4b80
	defb 0cah,05ch,09bh	; 4b83
	defb 0cah,05dh,09bh	; 4b86
	defb 010h,00ah,038h	; 4b89
	defb 017h,003h,023h	; 4b8c
	defb 017h,0a4h,064h	; 4b8f
	defb 0ffh	; 4b92
	defb 00bh,0aah,03ah	; 4b93

; ----------------------------------------------------------------------
; DATOS sala_20: Sala 0x20: 13 piezas
;   0x4b96..0x4bc1  (43 bytes)
DATA_sala_20:
	defb 0c7h,000h,081h	; 4b96
	defb 0cdh,000h,083h	; 4b99
	defb 002h,07ch,036h	; 4b9c
	defb 017h,0a0h,064h	; 4b9f
	defb 017h,009h,025h	; 4ba2
	defb 0dah,000h,09eh	; 4ba5
	defb 07ah,000h,09eh	; 4ba8
	defb 07ah,001h,09eh	; 4bab
	defb 07ah,006h,0a0h	; 4bae
	defb 07bh,060h,0dbh	; 4bb1
	defb 07ch,0c0h,0dbh	; 4bb4
	defb 07dh,0c0h,0dbh	; 4bb7
	defb 018h,00ah,038h	; 4bba
	defb 0ffh	; 4bbd
	defb 0b0h,012h,032h	; 4bbe

; ----------------------------------------------------------------------
; DATOS sala_08: Sala 0x08: 10 piezas
;   0x4bc1..0x4be3  (34 bytes)
DATA_sala_08:
	defb 0c2h,000h,082h	; 4bc1
	defb 0c6h,000h,080h	; 4bc4
	defb 0ceh,000h,081h	; 4bc7
	defb 0d6h,000h,083h	; 4bca
	defb 062h,02dh,08dh	; 4bcd
	defb 002h,00ch,035h	; 4bd0
	defb 072h,03dh,08dh	; 4bd3
	defb 013h,00ch,034h	; 4bd6
	defb 007h,003h,022h	; 4bd9
	defb 016h,003h,022h	; 4bdc
	defb 0ffh	; 4bdf
	defb 0bbh,0b2h,04ah	; 4be0

; ----------------------------------------------------------------------
; DATOS sala_21: Sala 0x21: 17 piezas
;   0x4be3..0x4c1a  (55 bytes)
DATA_sala_21:
	defb 0c2h,000h,080h	; 4be3
	defb 0c2h,02ah,09dh	; 4be6
	defb 0cfh,00bh,0ddh	; 4be9
	defb 0c2h,0ech,09bh	; 4bec
	defb 0ceh,02bh,09bh	; 4bef
	defb 0c2h,0edh,09bh	; 4bf2
	defb 0d0h,06dh,09bh	; 4bf5
	defb 0b6h,00ch,0aeh	; 4bf8
	defb 0d2h,000h,081h	; 4bfb
	defb 0c9h,003h,085h	; 4bfe
	defb 0cch,007h,0c5h	; 4c01
	defb 0ddh,020h,0deh	; 4c04
	defb 0ddh,009h,0dfh	; 4c07
	defb 0b8h,00ch,0eeh	; 4c0a
	defb 0c2h,020h,0dfh	; 4c0d
	defb 003h,009h,01ch	; 4c10
	defb 005h,004h,022h	; 4c13
	defb 0ffh	; 4c16
	defb 000h,06ah,064h	; 4c17

; ----------------------------------------------------------------------
; DATOS sala_09: Sala 0x09: 10 piezas
;   0x4c1a..0x4c3c  (34 bytes)
DATA_sala_09:
	defb 0c2h,000h,080h	; 4c1a
	defb 0cah,000h,081h	; 4c1d
	defb 0d2h,000h,083h	; 4c20
	defb 0dch,000h,0d3h	; 4c23
	defb 0dch,005h,0d2h	; 4c26
	defb 062h,00dh,08dh	; 4c29
	defb 002h,00ch,035h	; 4c2c
	defb 00eh,003h,023h	; 4c2f
	defb 00eh,0a4h,064h	; 4c32
	defb 015h,002h,022h	; 4c35
	defb 0ffh	; 4c38
	defb 0c0h,0e3h,06eh	; 4c39

; ----------------------------------------------------------------------
; DATOS sala_22: Sala 0x22: 9 piezas
;   0x4c3c..0x4c5b  (31 bytes)
DATA_sala_22:
	defb 00eh,0e0h,064h	; 4c3c
	defb 065h,020h,0dfh	; 4c3f
	defb 064h,008h,0a1h	; 4c42
	defb 065h,003h,09fh	; 4c45
	defb 0dch,000h,091h	; 4c48
	defb 0dch,009h,0d3h	; 4c4b
	defb 064h,080h,0dbh	; 4c4e
	defb 062h,0e0h,0dbh	; 4c51
	defb 063h,0e0h,0dbh	; 4c54
	defb 0ffh	; 4c57
	defb 000h,01fh,06ah	; 4c58

; ----------------------------------------------------------------------
; DATOS sala_3b: Sala 0x3B: 6 piezas
;   0x4c5b..0x4c71  (22 bytes)
DATA_sala_3b:
	defb 01ch,000h,010h	; 4c5b
	defb 002h,000h,013h	; 4c5e
	defb 002h,005h,012h	; 4c61
	defb 002h,07dh,00dh	; 4c64
	defb 00eh,0b0h,064h	; 4c67
	defb 00eh,00ah,025h	; 4c6a
	defb 0ffh	; 4c6d
	defb 00ch,012h,069h	; 4c6e

; ----------------------------------------------------------------------
; DATOS sala_3a: Sala 0x3A: 6 piezas
;   0x4c71..0x4c87  (22 bytes)
DATA_sala_3a:
	defb 002h,050h,032h	; 4c71
	defb 014h,000h,000h	; 4c74
	defb 01ch,005h,011h	; 4c77
	defb 01ch,000h,010h	; 4c7a
	defb 002h,07dh,00dh	; 4c7d
	defb 002h,00ch,035h	; 4c80
	defb 0ffh	; 4c83
	defb 0c0h,012h,062h	; 4c84

; ----------------------------------------------------------------------
; DATOS sala_6c: Sala 0x6C: 2 piezas
;   0x4c87..0x4c91  (10 bytes)
DATA_sala_6c:
	defb 002h,07ch,02dh	; 4c87
	defb 01bh,030h,068h	; 4c8a
	defb 0ffh	; 4c8d
	defb 0b0h,021h,05bh	; 4c8e

; ----------------------------------------------------------------------
; DATOS sobra_4c91: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4c91..0x4c94  (3 bytes)
DATA_sobra_4c91:
	defb 000h,001h,094h	; 4c91

; ----------------------------------------------------------------------
; DATOS sala_6d: Sala 0x6D: 6 piezas
;   0x4c94..0x4caa  (22 bytes)
DATA_sala_6d:
	defb 002h,07ch,02dh	; 4c94
	defb 002h,070h,032h	; 4c97
	defb 002h,030h,068h	; 4c9a
	defb 002h,070h,027h	; 4c9d
	defb 006h,002h,022h	; 4ca0
	defb 01ah,002h,022h	; 4ca3
	defb 0ffh	; 4ca6
	defb 00bh,03ah,042h	; 4ca7

; ----------------------------------------------------------------------
; DATOS sala_6e: Sala 0x6E: 7 piezas
;   0x4caa..0x4cc3  (25 bytes)
DATA_sala_6e:
	defb 002h,070h,032h	; 4caa
	defb 002h,070h,027h	; 4cad
	defb 00eh,045h,027h	; 4cb0
	defb 00eh,001h,02bh	; 4cb3
	defb 00eh,007h,02ch	; 4cb6
	defb 00eh,006h,02ch	; 4cb9
	defb 002h,07ch,02dh	; 4cbc
	defb 0ffh	; 4cbf
	defb 0bbh,012h,0a2h	; 4cc0

; ----------------------------------------------------------------------
; DATOS sala_6f: Sala 0x6F: 6 piezas
;   0x4cc3..0x4cd9  (22 bytes)
DATA_sala_6f:
	defb 002h,070h,032h	; 4cc3
	defb 002h,070h,027h	; 4cc6
	defb 002h,075h,027h	; 4cc9
	defb 002h,07ch,02dh	; 4ccc
	defb 007h,001h,02bh	; 4ccf
	defb 016h,001h,02bh	; 4cd2
	defb 0ffh	; 4cd5
	defb 04bh,024h,0e4h	; 4cd6

; ----------------------------------------------------------------------
; DATOS sala_70: Sala 0x70: 7 piezas
;   0x4cd9..0x4cf2  (25 bytes)
DATA_sala_70:
	defb 002h,070h,032h	; 4cd9
	defb 002h,070h,027h	; 4cdc
	defb 002h,075h,027h	; 4cdf
	defb 00fh,001h,02bh	; 4ce2
	defb 00fh,006h,02ch	; 4ce5
	defb 00eh,04bh,027h	; 4ce8
	defb 002h,07ch,02dh	; 4ceb
	defb 0ffh	; 4cee
	defb 04ah,034h,0cch	; 4cef

; ----------------------------------------------------------------------
; DATOS sobra_4cf2: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4cf2..0x4d0e  (28 bytes)
DATA_sobra_4cf2:
	defb 002h,070h,032h,002h,070h,027h,002h,025h,027h,002h,07bh,027h,00eh,007h,032h,0aeh	; 4cf2  .p2.p'.%'.{'..2.
	defb 007h,0a7h,006h,001h,02bh,01ah,002h,022h,0ffh,000h,000h,000h	; 4d02  ....+.."....

; ----------------------------------------------------------------------
; DATOS sala_71: Sala 0x71: 9 piezas
;   0x4d0e..0x4d2d  (31 bytes)
DATA_sala_71:
	defb 002h,070h,032h	; 4d0e
	defb 002h,070h,027h	; 4d11
	defb 002h,07ch,02dh	; 4d14
	defb 002h,07bh,027h	; 4d17
	defb 002h,025h,027h	; 4d1a
	defb 006h,001h,02bh	; 4d1d
	defb 00ch,007h,032h	; 4d20
	defb 0ach,007h,0a7h	; 4d23
	defb 01ah,002h,022h	; 4d26
	defb 0ffh	; 4d29
	defb 0aah,0e2h,0e3h	; 4d2a

; ----------------------------------------------------------------------
; DATOS sala_72: Sala 0x72: 13 piezas
;   0x4d2d..0x4d58  (43 bytes)
DATA_sala_72:
	defb 002h,070h,032h	; 4d2d
	defb 002h,070h,027h	; 4d30
	defb 002h,02bh,027h	; 4d33
	defb 002h,02ch,02dh	; 4d36
	defb 012h,03bh,027h	; 4d39
	defb 012h,03ch,02dh	; 4d3c
	defb 00eh,0d1h,064h	; 4d3f
	defb 012h,007h,028h	; 4d42
	defb 0b7h,007h,0abh	; 4d45
	defb 010h,006h,027h	; 4d48
	defb 012h,036h,027h	; 4d4b
	defb 0b7h,001h,0ach	; 4d4e
	defb 011h,005h,035h	; 4d51
	defb 0ffh	; 4d54
	defb 0a5h,01ah,0dah	; 4d55

; ----------------------------------------------------------------------
; DATOS sala_73: Sala 0x73: 11 piezas
;   0x4d58..0x4d7d  (37 bytes)
DATA_sala_73:
	defb 002h,020h,027h	; 4d58
	defb 016h,030h,068h	; 4d5b
	defb 0f4h,000h,090h	; 4d5e
	defb 0f4h,005h,091h	; 4d61
	defb 002h,05ch,02dh	; 4d64
	defb 015h,00ch,02dh	; 4d67
	defb 002h,05bh,027h	; 4d6a
	defb 002h,026h,027h	; 4d6d
	defb 005h,007h,02bh	; 4d70
	defb 00eh,080h,064h	; 4d73
	defb 00eh,008h,065h	; 4d76
	defb 0ffh	; 4d79
	defb 050h,049h,0cch	; 4d7a

; ----------------------------------------------------------------------
; DATOS sala_5a: Sala 0x5A: 11 piezas
;   0x4d7d..0x4da2  (37 bytes)
DATA_sala_5a:
	defb 002h,050h,027h	; 4d7d
	defb 002h,02dh,027h	; 4d80
	defb 00eh,0d1h,064h	; 4d83
	defb 016h,000h,068h	; 4d86
	defb 016h,004h,068h	; 4d89
	defb 016h,008h,068h	; 4d8c
	defb 016h,00ah,068h	; 4d8f
	defb 0f4h,005h,091h	; 4d92
	defb 019h,050h,01ah	; 4d95
	defb 019h,055h,01ah	; 4d98
	defb 010h,026h,03dh	; 4d9b
	defb 0ffh	; 4d9e
	defb 0c0h,012h,0ceh	; 4d9f

; ----------------------------------------------------------------------
; DATOS sala_5b: Sala 0x5B: 9 piezas
;   0x4da2..0x4dc1  (31 bytes)
DATA_sala_5b:
	defb 002h,0e0h,01ah	; 4da2
	defb 010h,0e0h,01ah	; 4da5
	defb 002h,0e5h,01ah	; 4da8
	defb 010h,0e5h,01ah	; 4dab
	defb 01dh,041h,05ah	; 4dae
	defb 00ah,009h,03eh	; 4db1
	defb 002h,07bh,008h	; 4db4
	defb 013h,008h,03eh	; 4db7
	defb 005h,008h,037h	; 4dba
	defb 0ffh	; 4dbd
	defb 000h,000h,000h	; 4dbe

; ----------------------------------------------------------------------
; DATOS sala_59: Sala 0x59: 18 piezas
;   0x4dc1..0x4dfb  (58 bytes)
DATA_sala_59:
	defb 002h,07dh,027h	; 4dc1
	defb 002h,070h,027h	; 4dc4
	defb 005h,003h,022h	; 4dc7
	defb 018h,003h,022h	; 4dca
	defb 008h,04ch,027h	; 4dcd
	defb 00ah,03bh,027h	; 4dd0
	defb 00ah,02ah,035h	; 4dd3
	defb 00ch,02ah,027h	; 4dd6
	defb 008h,041h,027h	; 4dd9
	defb 00ah,032h,027h	; 4ddc
	defb 00ch,023h,027h	; 4ddf
	defb 00eh,004h,027h	; 4de2
	defb 00ch,024h,027h	; 4de5
	defb 00ch,005h,02ch	; 4de8
	defb 011h,005h,02ch	; 4deb
	defb 002h,022h,027h	; 4dee
	defb 002h,090h,01ah	; 4df1
	defb 004h,00ch,035h	; 4df4
	defb 0ffh	; 4df7
	defb 0cch,0a3h,0dbh	; 4df8

; ----------------------------------------------------------------------
; DATOS sala_58: Sala 0x58: 6 piezas
;   0x4dfb..0x4e11  (22 bytes)
DATA_sala_58:
	defb 00ah,052h,027h	; 4dfb
	defb 0eah,003h,0d1h	; 4dfe
	defb 00ah,05dh,027h	; 4e01
	defb 008h,02ch,027h	; 4e04
	defb 008h,02ch,01ah	; 4e07
	defb 018h,003h,022h	; 4e0a
	defb 0ffh	; 4e0d
	defb 000h,000h,000h	; 4e0e

; ----------------------------------------------------------------------
; DATOS sala_3e: Sala 0x3E: 6 piezas
;   0x4e11..0x4e27  (22 bytes)
DATA_sala_3e:
	defb 002h,000h,002h	; 4e11
	defb 006h,000h,001h	; 4e14
	defb 00eh,000h,003h	; 4e17
	defb 016h,000h,003h	; 4e1a
	defb 002h,07dh,00dh	; 4e1d
	defb 002h,00ch,035h	; 4e20
	defb 0ffh	; 4e23
	defb 0cch,0b2h,06ah	; 4e24

; ----------------------------------------------------------------------
; DATOS sala_3d: Sala 0x3D: 11 piezas
;   0x4e27..0x4e4c  (37 bytes)
DATA_sala_3d:
	defb 002h,07dh,00dh	; 4e27
	defb 004h,007h,009h	; 4e2a
	defb 002h,037h,00ch	; 4e2d
	defb 08ch,007h,08eh	; 4e30
	defb 00ch,00bh,00bh	; 4e33
	defb 08ch,02ah,08ch	; 4e36
	defb 08ch,00ah,0ceh	; 4e39
	defb 093h,00ah,08eh	; 4e3c
	defb 012h,000h,001h	; 4e3f
	defb 01ah,000h,002h	; 4e42
	defb 01ah,00ch,035h	; 4e45
	defb 0ffh	; 4e48
	defb 06ch,0b1h,062h	; 4e49

; ----------------------------------------------------------------------
; DATOS sobra_4e4c: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4e4c..0x4e55  (9 bytes)
DATA_sobra_4e4c:
	defb 0c1h,01ah,012h,000h,01ah,0ffh,06ch,093h,011h	; 4e4c  ......l..

; ----------------------------------------------------------------------
; DATOS sala_3c: Sala 0x3C: 13 piezas
;   0x4e55..0x4e80  (43 bytes)
DATA_sala_3c:
	defb 016h,027h,00ch	; 4e55
	defb 014h,007h,04eh	; 4e58
	defb 016h,008h,00ah	; 4e5b
	defb 015h,00ch,00bh	; 4e5e
	defb 002h,07dh,00dh	; 4e61
	defb 00ch,008h,014h	; 4e64
	defb 00dh,008h,00eh	; 4e67
	defb 00ch,008h,04eh	; 4e6a
	defb 00eh,008h,00eh	; 4e6d
	defb 010h,00ch,034h	; 4e70
	defb 008h,0a0h,064h	; 4e73
	defb 008h,00ah,065h	; 4e76
	defb 0c2h,000h,0d0h	; 4e79
	defb 0ffh	; 4e7c
	defb 0c6h,0c9h,069h	; 4e7d

; ----------------------------------------------------------------------
; DATOS sala_23: Sala 0x23: 7 piezas
;   0x4e80..0x4e99  (25 bytes)
DATA_sala_23:
	defb 0c2h,000h,093h	; 4e80
	defb 0c2h,005h,0d1h	; 4e83
	defb 008h,0e0h,064h	; 4e86
	defb 00eh,04ch,036h	; 4e89
	defb 00eh,0edh,01ah	; 4e8c
	defb 017h,006h,049h	; 4e8f
	defb 017h,060h,05ah	; 4e92
	defb 0ffh	; 4e95
	defb 000h,049h,052h	; 4e96

; ----------------------------------------------------------------------
; DATOS sobra_4e99: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4e99..0x4e9c  (3 bytes)
DATA_sobra_4e99:
	defb 000h,000h,000h	; 4e99

; ----------------------------------------------------------------------
; DATOS sala_0a: Sala 0x0A: 11 piezas
;   0x4e9c..0x4ec1  (37 bytes)
DATA_sala_0a:
	defb 0c2h,000h,093h	; 4e9c
	defb 0c2h,005h,092h	; 4e9f
	defb 0c4h,000h,080h	; 4ea2
	defb 0cah,000h,081h	; 4ea5
	defb 0d2h,000h,082h	; 4ea8
	defb 0d6h,000h,083h	; 4eab
	defb 0dah,009h,082h	; 4eae
	defb 0cah,029h,083h	; 4eb1
	defb 00bh,048h,035h	; 4eb4
	defb 008h,002h,023h	; 4eb7
	defb 008h,0b3h,064h	; 4eba
	defb 0ffh	; 4ebd
	defb 008h,013h,042h	; 4ebe

; ----------------------------------------------------------------------
; DATOS sobra_4ec1: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4ec1..0x4edd  (28 bytes)
DATA_sobra_4ec1:
	defb 000h,000h,000h,0c2h,009h,083h,0cah,009h,081h,002h,028h,035h,0c2h,000h,080h,0cah	; 4ec1  ..........(5....
	defb 000h,082h,0d0h,000h,091h,013h,000h,01ah,0ffh,000h,000h,000h	; 4ed1  ............

; ----------------------------------------------------------------------
; DATOS sala_24: Sala 0x24: 14 piezas
;   0x4edd..0x4f0b  (46 bytes)
DATA_sala_24:
	defb 002h,07ch,036h	; 4edd
	defb 014h,0a0h,064h	; 4ee0
	defb 017h,000h,01eh	; 4ee3
	defb 017h,001h,01eh	; 4ee6
	defb 017h,006h,020h	; 4ee9
	defb 002h,000h,013h	; 4eec
	defb 002h,003h,051h	; 4eef
	defb 018h,060h,05bh	; 4ef2
	defb 019h,0c0h,05bh	; 4ef5
	defb 01ah,0c0h,05bh	; 4ef8
	defb 01bh,0c0h,05bh	; 4efb
	defb 01ch,0c0h,05bh	; 4efe
	defb 01dh,0c0h,05bh	; 4f01
	defb 014h,009h,025h	; 4f04
	defb 0ffh	; 4f07
	defb 000h,01ah,029h	; 4f08

; ----------------------------------------------------------------------
; DATOS sala_0b: Sala 0x0B: 11 piezas
;   0x4f0b..0x4f30  (37 bytes)
DATA_sala_0b:
	defb 0c2h,029h,083h	; 4f0b
	defb 0c2h,000h,081h	; 4f0e
	defb 0cah,000h,080h	; 4f11
	defb 0d0h,000h,091h	; 4f14
	defb 003h,028h,035h	; 4f17
	defb 077h,00ch,09dh	; 4f1a
	defb 014h,002h,023h	; 4f1d
	defb 014h,0b3h,064h	; 4f20
	defb 0d2h,000h,09fh	; 4f23
	defb 0d2h,004h,09fh	; 4f26
	defb 018h,00bh,01ch	; 4f29
	defb 0ffh	; 4f2c
	defb 080h,059h,071h	; 4f2d

; ----------------------------------------------------------------------
; DATOS sala_0c: Sala 0x0C: 3 piezas
;   0x4f30..0x4f3d  (13 bytes)
DATA_sala_0c:
	defb 062h,00ch,09dh	; 4f30
	defb 00bh,002h,023h	; 4f33
	defb 00bh,0b3h,064h	; 4f36
	defb 0ffh	; 4f39
	defb 000h,04ah,064h	; 4f3a

; ----------------------------------------------------------------------
; DATOS sala_25: Sala 0x25: 16 piezas
;   0x4f3d..0x4f71  (52 bytes)
DATA_sala_25:
	defb 008h,000h,01fh	; 4f3d
	defb 008h,001h,01fh	; 4f40
	defb 008h,002h,01fh	; 4f43
	defb 002h,07ch,03ah	; 4f46
	defb 00eh,02ch,03bh	; 4f49
	defb 007h,007h,021h	; 4f4c
	defb 008h,00bh,079h	; 4f4f
	defb 00ah,00ch,074h	; 4f52
	defb 002h,0d0h,05bh	; 4f55
	defb 003h,0d0h,05bh	; 4f58
	defb 004h,0d0h,05bh	; 4f5b
	defb 005h,0d0h,05bh	; 4f5e
	defb 006h,0d0h,05bh	; 4f61
	defb 007h,070h,05bh	; 4f64
	defb 00bh,0b0h,064h	; 4f67
	defb 00bh,00ah,025h	; 4f6a
	defb 0ffh	; 4f6d
	defb 00ch,077h,052h	; 4f6e

; ----------------------------------------------------------------------
; DATOS sobra_4f71: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4f71..0x4f74  (3 bytes)
DATA_sobra_4f71:
	defb 00ch,03ah,063h	; 4f71

; ----------------------------------------------------------------------
; DATOS sala_26: Sala 0x26: 4 piezas
;   0x4f74..0x4f84  (16 bytes)
DATA_sala_26:
	defb 002h,07ch,03ah	; 4f74
	defb 002h,07ch,03ah	; 4f77
	defb 006h,00ch,03bh	; 4f7a
	defb 013h,00ch,07bh	; 4f7d
	defb 0ffh	; 4f80
	defb 0cch,021h,05ah	; 4f81

; ----------------------------------------------------------------------
; DATOS sala_27: Sala 0x27: 2 piezas
;   0x4f84..0x4f8e  (10 bytes)
DATA_sala_27:
	defb 002h,07ch,03ah	; 4f84
	defb 016h,02ch,03bh	; 4f87
	defb 0ffh	; 4f8a
	defb 0cch,017h,06fh	; 4f8b

; ----------------------------------------------------------------------
; DATOS sala_28: Sala 0x28: 2 piezas
;   0x4f8e..0x4f98  (10 bytes)
DATA_sala_28:
	defb 002h,07ch,03ah	; 4f8e
	defb 002h,02ch,03bh	; 4f91
	defb 0ffh	; 4f94
	defb 0cch,01ah,062h	; 4f95

; ----------------------------------------------------------------------
; DATOS sala_29: Sala 0x29: 10 piezas
;   0x4f98..0x4fba  (34 bytes)
DATA_sala_29:
	defb 002h,07ch,03ah	; 4f98
	defb 015h,007h,009h	; 4f9b
	defb 00bh,00bh,00bh	; 4f9e
	defb 00bh,02ah,00ch	; 4fa1
	defb 016h,026h,00ch	; 4fa4
	defb 00bh,00ah,04eh	; 4fa7
	defb 012h,00ah,00eh	; 4faa
	defb 014h,006h,04eh	; 4fad
	defb 01ah,005h,035h	; 4fb0
	defb 010h,0e0h,01ah	; 4fb3
	defb 0ffh	; 4fb6
	defb 0d6h,012h,039h	; 4fb7

; ----------------------------------------------------------------------
; DATOS sala_2a: Sala 0x2A: 10 piezas
;   0x4fba..0x4fdc  (34 bytes)
DATA_sala_2a:
	defb 002h,07ch,03ah	; 4fba
	defb 004h,00bh,00bh	; 4fbd
	defb 005h,007h,00ah	; 4fc0
	defb 002h,026h,00ch	; 4fc3
	defb 00ah,006h,00eh	; 4fc6
	defb 00fh,009h,055h	; 4fc9
	defb 010h,009h,00eh	; 4fcc
	defb 00eh,009h,04eh	; 4fcf
	defb 011h,009h,00eh	; 4fd2
	defb 002h,0e0h,01ah	; 4fd5
	defb 0ffh	; 4fd8
	defb 06dh,039h,06ah	; 4fd9

; ----------------------------------------------------------------------
; DATOS sobra_4fdc: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x4fdc..0x4fdf  (3 bytes)
DATA_sobra_4fdc:
	defb 04ch,061h,06ah	; 4fdc

; ----------------------------------------------------------------------
; DATOS sala_2b: Sala 0x2B: 4 piezas
;   0x4fdf..0x4fef  (16 bytes)
DATA_sala_2b:
	defb 002h,07ch,03ah	; 4fdf
	defb 00ah,05bh,036h	; 4fe2
	defb 00eh,049h,036h	; 4fe5
	defb 016h,027h,036h	; 4fe8
	defb 0ffh	; 4feb
	defb 0d7h,019h,049h	; 4fec

; ----------------------------------------------------------------------
; DATOS sala_2c: Sala 0x2C: 12 piezas
;   0x4fef..0x5017  (40 bytes)
DATA_sala_2c:
	defb 002h,03ch,03ah	; 4fef
	defb 002h,03bh,036h	; 4ff2
	defb 002h,039h,036h	; 4ff5
	defb 002h,037h,036h	; 4ff8
	defb 00eh,04ch,03bh	; 4ffb
	defb 016h,02ch,03ah	; 4ffe
	defb 016h,02bh,036h	; 5001
	defb 016h,029h,036h	; 5004
	defb 016h,027h,036h	; 5007
	defb 0aeh,00bh,0aeh	; 500a
	defb 0b1h,00bh,0aeh	; 500d
	defb 00ah,005h,038h	; 5010
	defb 0ffh	; 5013
	defb 077h,0b9h,051h	; 5014

; ----------------------------------------------------------------------
; DATOS sala_2d: Sala 0x2D: 6 piezas
;   0x5017..0x502d  (22 bytes)
DATA_sala_2d:
	defb 002h,07ch,03ah	; 5017
	defb 009h,02ch,03bh	; 501a
	defb 002h,03bh,036h	; 501d
	defb 002h,029h,036h	; 5020
	defb 002h,017h,036h	; 5023
	defb 0dch,000h,0d2h	; 5026
	defb 0ffh	; 5029
	defb 07dh,031h,062h	; 502a

; ----------------------------------------------------------------------
; DATOS sala_2e: Sala 0x2E: 5 piezas
;   0x502d..0x5040  (19 bytes)
DATA_sala_2e:
	defb 0c2h,000h,092h	; 502d
	defb 0c5h,000h,081h	; 5030
	defb 0cdh,000h,080h	; 5033
	defb 0d6h,000h,083h	; 5036
	defb 002h,07ch,03bh	; 5039
	defb 0ffh	; 503c
	defb 0cch,012h,05ah	; 503d

; ----------------------------------------------------------------------
; DATOS sobra_5040: Ninguna de las 250 direcciones de 0x9C95 lleva aqui:
;   restos de salas corregidas
;   0x5040..0x5046  (6 bytes)
DATA_sobra_5040:
	defb 003h,022h,0ffh,0cch,03ah,0e3h	; 5040

; ----------------------------------------------------------------------
; DATOS sala_2f: Sala 0x2F: 8 piezas
;   0x5046..0x5062  (28 bytes)
DATA_sala_2f:
	defb 0c2h,000h,081h	; 5046
	defb 0cah,000h,0e1h	; 5049
	defb 0cch,000h,0e0h	; 504c
	defb 002h,07ch,03bh	; 504f
	defb 0cch,006h,083h	; 5052
	defb 0d1h,006h,083h	; 5055
	defb 0d6h,006h,080h	; 5058
	defb 00eh,045h,035h	; 505b
	defb 0ffh	; 505e
	defb 0cch,022h,022h	; 505f

; ----------------------------------------------------------------------
; DATOS sala_30: Sala 0x30: 9 piezas
;   0x5062..0x5081  (31 bytes)
DATA_sala_30:
	defb 0dch,000h,090h	; 5062
	defb 0dch,005h,091h	; 5065
	defb 002h,06ch,03ah	; 5068
	defb 01ah,00ch,03bh	; 506b
	defb 0c2h,006h,083h	; 506e
	defb 0c7h,006h,081h	; 5071
	defb 0cdh,006h,0c3h	; 5074
	defb 018h,0b0h,064h	; 5077
	defb 002h,045h,035h	; 507a
	defb 0ffh	; 507d
	defb 0c0h,011h,039h	; 507e

; ----------------------------------------------------------------------
; DATOS sala_17: Sala 0x17: 12 piezas
;   0x5081..0x50a9  (40 bytes)
DATA_sala_17:
	defb 018h,003h,023h	; 5081
	defb 018h,0a4h,064h	; 5084
	defb 0c2h,000h,080h	; 5087
	defb 0cah,000h,081h	; 508a
	defb 0d2h,000h,082h	; 508d
	defb 0d6h,000h,083h	; 5090
	defb 01ch,00dh,04eh	; 5093
	defb 0c2h,009h,080h	; 5096
	defb 0c8h,009h,081h	; 5099
	defb 0ceh,009h,083h	; 509c
	defb 016h,009h,03dh	; 509f
	defb 002h,058h,035h	; 50a2
	defb 0ffh	; 50a5
	defb 08ch,09ah,073h	; 50a6

; ----------------------------------------------------------------------
; DATOS sala_18: Sala 0x18: 14 piezas
;   0x50a9..0x50d7  (46 bytes)
DATA_sala_18:
	defb 0c2h,000h,081h	; 50a9
	defb 0c8h,000h,083h	; 50ac
	defb 0cdh,000h,080h	; 50af
	defb 0d5h,000h,097h	; 50b2
	defb 0d7h,004h,098h	; 50b5
	defb 002h,05dh,00ch	; 50b8
	defb 016h,00ch,032h	; 50bb
	defb 002h,06ch,035h	; 50be
	defb 0d8h,009h,099h	; 50c1
	defb 0d1h,007h,085h	; 50c4
	defb 0d3h,007h,085h	; 50c7
	defb 0cbh,00ah,085h	; 50ca
	defb 00bh,009h,004h	; 50cd
	defb 012h,006h,035h	; 50d0
	defb 0ffh	; 50d3
	defb 0c0h,0a2h,022h	; 50d4

; ----------------------------------------------------------------------
; DATOS sala_16: Sala 0x16: 14 piezas
;   0x50d7..0x5105  (46 bytes)
DATA_sala_16:
	defb 0c2h,000h,081h	; 50d7
	defb 0cah,000h,0c3h	; 50da
	defb 0d2h,000h,082h	; 50dd
	defb 0d6h,000h,080h	; 50e0
	defb 0ceh,029h,083h	; 50e3
	defb 00eh,048h,035h	; 50e6
	defb 0cah,009h,09eh	; 50e9
	defb 0cdh,009h,09fh	; 50ec
	defb 0cbh,059h,0dbh	; 50ef
	defb 0cch,059h,0dbh	; 50f2
	defb 0cah,009h,09dh	; 50f5
	defb 0ceh,009h,083h	; 50f8
	defb 00bh,008h,01ch	; 50fb
	defb 002h,02dh,00ch	; 50fe
	defb 0ffh	; 5101
	defb 0c8h,01ah,00bh	; 5102

; ----------------------------------------------------------------------
; DATOS sala_15: Sala 0x15: 7 piezas
;   0x5105..0x511e  (25 bytes)
DATA_sala_15:
	defb 0c2h,000h,080h	; 5105
	defb 0c8h,000h,081h	; 5108
	defb 0ceh,020h,083h	; 510b
	defb 002h,07dh,00ch	; 510e
	defb 006h,003h,022h	; 5111
	defb 017h,003h,022h	; 5114
	defb 00ah,02ch,035h	; 5117
	defb 0ffh	; 511a
	defb 0cch,032h,04ah	; 511b

; ----------------------------------------------------------------------
; DATOS sala_14: Sala 0x14: 10 piezas
;   0x511e..0x5140  (34 bytes)
DATA_sala_14:
	defb 0d6h,000h,083h	; 511e
	defb 01ah,00dh,00ch	; 5121
	defb 011h,03dh,00ch	; 5124
	defb 0d1h,00bh,08bh	; 5127
	defb 0d4h,006h,099h	; 512a
	defb 013h,00bh,01ah	; 512d
	defb 01ah,00ch,035h	; 5130
	defb 002h,0e0h,05ah	; 5133
	defb 003h,0e0h,01ah	; 5136
	defb 011h,040h,01ah	; 5139
	defb 0ffh	; 513c
	defb 000h,000h,000h	; 513d

; ----------------------------------------------------------------------
; DATOS sala_31: Sala 0x31: 15 piezas
;   0x5140..0x5171  (49 bytes)
DATA_sala_31:
	defb 0c3h,000h,092h	; 5140
	defb 0c5h,000h,083h	; 5143
	defb 0cdh,000h,081h	; 5146
	defb 0d8h,000h,097h	; 5149
	defb 0dah,004h,098h	; 514c
	defb 0dbh,009h,099h	; 514f
	defb 0d7h,003h,0b3h	; 5152
	defb 0d8h,003h,0f3h	; 5155
	defb 0d3h,007h,085h	; 5158
	defb 0c3h,008h,083h	; 515b
	defb 0cdh,009h,085h	; 515e
	defb 00dh,008h,035h	; 5161
	defb 013h,006h,035h	; 5164
	defb 005h,007h,035h	; 5167
	defb 0a2h,05ch,0aeh	; 516a
	defb 0ffh	; 516d
	defb 000h,022h,066h	; 516e

; ----------------------------------------------------------------------
; DATOS sala_8b: Sala 0x8B, 0xA4: 5 piezas
;   0x5171..0x5184  (19 bytes)
DATA_sala_8b:
	defb 00eh,0e0h,064h	; 5171
	defb 007h,030h,068h	; 5174
	defb 007h,00ah,028h	; 5177
	defb 012h,030h,068h	; 517a
	defb 012h,00ah,028h	; 517d
	defb 0ffh	; 5180
	defb 000h,02ah,046h	; 5181

; ----------------------------------------------------------------------
; DATOS sala_bd: Sala 0xBD: 12 piezas
;   0x5184..0x51ac  (40 bytes)
DATA_sala_bd:
	defb 007h,000h,028h	; 5184
	defb 012h,000h,028h	; 5187
	defb 00eh,0a0h,064h	; 518a
	defb 002h,003h,027h	; 518d
	defb 003h,003h,027h	; 5190
	defb 015h,023h,027h	; 5193
	defb 01ah,003h,027h	; 5196
	defb 002h,07dh,027h	; 5199
	defb 0fch,004h,090h	; 519c
	defb 00eh,00ah,065h	; 519f
	defb 004h,004h,022h	; 51a2
	defb 017h,004h,022h	; 51a5
	defb 0ffh	; 51a8
	defb 0cch,0a3h,0dbh	; 51a9

; ----------------------------------------------------------------------
; DATOS sala_bc: Sala 0xBC: 4 piezas
;   0x51ac..0x51bc  (16 bytes)
DATA_sala_bc:
	defb 016h,023h,027h	; 51ac
	defb 012h,003h,027h	; 51af
	defb 0f2h,004h,0d1h	; 51b2
	defb 012h,03dh,027h	; 51b5
	defb 0ffh	; 51b8
	defb 000h,000h,000h	; 51b9

; ----------------------------------------------------------------------
; DATOS sala_be: Sala 0xBE: 4 piezas
;   0x51bc..0x51cc  (16 bytes)
DATA_sala_be:
	defb 002h,073h,027h	; 51bc
	defb 0e2h,004h,093h	; 51bf
	defb 002h,07dh,027h	; 51c2
	defb 007h,004h,022h	; 51c5
	defb 0ffh	; 51c8
	defb 0cch,0bbh,0c3h	; 51c9

; ----------------------------------------------------------------------
; DATOS sala_bf: Sala 0xBF: 6 piezas
;   0x51cc..0x51e2  (22 bytes)
DATA_sala_bf:
	defb 002h,073h,027h	; 51cc
	defb 002h,07dh,027h	; 51cf
	defb 005h,004h,022h	; 51d2
	defb 018h,004h,022h	; 51d5
	defb 010h,03ch,027h	; 51d8
	defb 01ah,00ch,027h	; 51db
	defb 0ffh	; 51de
	defb 0cbh,0abh,0d3h	; 51df

; ----------------------------------------------------------------------
; DATOS sala_c0: Sala 0xC0: 9 piezas
;   0x51e2..0x5201  (31 bytes)
DATA_sala_c0:
	defb 002h,000h,028h	; 51e2
	defb 005h,060h,032h	; 51e5
	defb 005h,060h,027h	; 51e8
	defb 002h,07dh,027h	; 51eb
	defb 002h,00ch,027h	; 51ee
	defb 01ah,00ch,027h	; 51f1
	defb 004h,06ch,027h	; 51f4
	defb 007h,002h,022h	; 51f7
	defb 01ah,000h,027h	; 51fa
	defb 0ffh	; 51fd
	defb 0bbh,0bah,0cah	; 51fe

; ----------------------------------------------------------------------
; DATOS sala_c1: Sala 0xC1: 11 piezas
;   0x5201..0x5226  (37 bytes)
DATA_sala_c1:
	defb 002h,07dh,027h	; 5201
	defb 002h,07ch,027h	; 5204
	defb 004h,06ch,027h	; 5207
	defb 00eh,04bh,027h	; 520a
	defb 002h,070h,032h	; 520d
	defb 002h,070h,027h	; 5210
	defb 01bh,000h,028h	; 5213
	defb 01bh,002h,028h	; 5216
	defb 0f9h,001h,090h	; 5219
	defb 004h,002h,022h	; 521c
	defb 005h,001h,01ah	; 521f
	defb 0ffh	; 5222
	defb 0bah,0dah,0b2h	; 5223

; ----------------------------------------------------------------------
; DATOS sala_c2: Sala 0xC2: 10 piezas
;   0x5226..0x5248  (34 bytes)
DATA_sala_c2:
	defb 002h,070h,032h	; 5226
	defb 002h,070h,027h	; 5229
	defb 002h,07dh,027h	; 522c
	defb 002h,07ch,027h	; 522f
	defb 004h,06ch,027h	; 5232
	defb 0fch,001h,091h	; 5235
	defb 002h,07bh,027h	; 5238
	defb 002h,000h,028h	; 523b
	defb 002h,002h,028h	; 523e
	defb 0e5h,001h,0d0h	; 5241
	defb 0ffh	; 5244
	defb 000h,0ach,07ch	; 5245

; ----------------------------------------------------------------------
; DATOS hueco_salas: Ceros, y tres bytes sueltos que nadie apunta
;   0x5248..0x52a0  (88 bytes)
DATA_hueco_salas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5248  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5258  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5268  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5278  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5288  ................
	defb 000h,000h,000h,000h,000h,000h,000h,045h	; 5298  .......E

; ----------------------------------------------------------------------
; DATOS pieza_00: Pieza 0: 8x3 casillas, solida. Tamano y tipo, 24 lineas de
;   dibujo y 3 de colores
;   0x52a0..0x537a  (218 bytes)
DATA_pieza_00:
	defb 038h,003h	; 52a0
	defb 0ach,027h,054h,03ch,096h,01eh,040h,017h	; 52a2  .'T<..@.
	defb 0ffh,07fh,0e0h,01fh,00fh,03ch,0a8h,02fh	; 52aa  .....<./
	defb 06bh,09ah,040h,002h,083h,05ah,0c0h,007h	; 52b2  k.@..Z..
	defb 0b7h,051h,022h,000h,075h,0b2h,0a2h,00bh	; 52ba  .Q".u...
	defb 06dh,08ah,0d5h,000h,01bh,0e8h,0d4h,006h	; 52c2  m.......
	defb 054h,0c1h,0a3h,000h,00dh,0f0h,0e3h,003h	; 52ca  T.......
	defb 06ah,00ah,0d2h,022h,01fh,0d0h,055h,00ah	; 52d2  j.."..U.
	defb 070h,004h,0e8h,004h,00fh,080h,0e2h,016h	; 52da  p.......
	defb 02ch,00ch,0bah,0a1h,03fh,0c0h,0a8h,00eh	; 52e2  ,...?...
	defb 074h,008h,0deh,043h,02dh,080h,039h,01eh	; 52ea  t..C-.9.
	defb 039h,01ch,093h,035h,07ah,080h,0b4h,03ah	; 52f2  9..5z..:
	defb 072h,038h,082h,0d6h,074h,080h,038h,012h	; 52fa  r8..t.8.
	defb 058h,014h,013h,03eh,0c4h,000h,014h,03ah	; 5302  X..>...:
	defb 010h,05ch,001h,02ch,080h,000h,03ah,070h	; 530a  .\.,..:p
	defb 05ah,034h,001h,021h,000h,000h,02ch,028h	; 5312  Z4.!..,(
	defb 010h,070h,000h,023h,000h,000h,02eh,060h	; 531a  .p.#...`
	defb 018h,030h,000h,000h,000h,000h,005h,060h	; 5322  .0.....`
	defb 00ch,060h,000h,000h,000h,000h,006h,040h	; 532a  .`.....@
	defb 008h,040h,000h,000h,000h,000h,003h,040h	; 5332  .@.....@
	defb 006h,0c0h,000h,000h,000h,000h,002h,040h	; 533a  .......@
	defb 004h,080h,000h,000h,000h,000h,000h,080h	; 5342  ........
	defb 003h,000h,000h,000h,000h,000h,001h,000h	; 534a  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 5352  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 535a  ........
	defb 080h,080h,080h,080h,090h,090h,080h,090h	; 5362  ........
	defb 080h,090h,080h,080h,090h,090h,080h,090h	; 536a  ........
	defb 080h,090h,0f1h,0f1h,0f1h,0f1h,080h,090h	; 5372  ........

; ----------------------------------------------------------------------
; DATOS pieza_01: Pieza 1: 8x3 casillas, solida. Tamano y tipo, 24 lineas de
;   dibujo y 3 de colores
;   0x537a..0x5454  (218 bytes)
DATA_pieza_01:
	defb 038h,003h	; 537a
	defb 008h,040h,0f5h,042h,05dh,055h,028h,07eh	; 537c  .@.B]U(~
	defb 05dh,000h,07fh,0e5h,0feh,0beh,056h,01fh	; 5384  ].....V.
	defb 0a8h,000h,03dh,0f3h,0ffh,03ch,0bdh,00bh	; 538c  ..=..<..
	defb 07eh,0a0h,05bh,0b7h,03eh,054h,0f3h,007h	; 5394  ~.[.>T..
	defb 039h,040h,03dh,0eah,0bah,030h,068h,00bh	; 539c  9@=..0h.
	defb 05eh,0a0h,02ah,0f7h,06ch,0f0h,0f5h,007h	; 53a4  ^.*.l...
	defb 01ch,0c0h,02ch,07fh,0bbh,0d0h,0a8h,00dh	; 53ac  ..,.....
	defb 02fh,0a8h,008h,08fh,0beh,040h,034h,016h	; 53b4  /....@4.
	defb 01fh,0f0h,000h,02fh,0f5h,040h,05eh,00eh	; 53bc  .../.@^.
	defb 00eh,0cah,000h,05bh,0feh,040h,054h,03ch	; 53c4  ...[.@T<
	defb 00fh,0d5h,000h,0beh,074h,000h,01ah,034h	; 53cc  ....t..4
	defb 006h,0fch,000h,07eh,0e4h,000h,00dh,020h	; 53d4  ...~... 
	defb 003h,0eah,040h,0bfh,0f4h,000h,01eh,070h	; 53dc  ..@....p
	defb 002h,0f8h,000h,05bh,0a0h,000h,017h,060h	; 53e4  ...[...`
	defb 003h,06dh,050h,097h,0a0h,000h,002h,040h	; 53ec  .mP....@
	defb 002h,0b2h,020h,03dh,020h,000h,001h,0c0h	; 53f4  .. = ...
	defb 000h,02dh,078h,0b5h,000h,000h,000h,000h	; 53fc  .-x.....
	defb 000h,026h,0d4h,061h,000h,000h,000h,000h	; 5404  .&.a....
	defb 000h,023h,098h,061h,000h,000h,000h,000h	; 540c  .#.a....
	defb 000h,001h,094h,040h,000h,000h,000h,000h	; 5414  ...@....
	defb 000h,001h,00eh,080h,000h,000h,000h,000h	; 541c  ........
	defb 000h,000h,003h,000h,000h,000h,000h,000h	; 5424  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 542c  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 5434  ........
	defb 080h,080h,090h,090h,090h,090h,080h,090h	; 543c  ........
	defb 080h,080h,080h,090h,090h,090h,080h,090h	; 5444  ........
	defb 0f1h,080h,080h,090h,0f1h,0f1h,0f1h,0f1h	; 544c  ........

; ----------------------------------------------------------------------
; DATOS pieza_02: Pieza 2: 4x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5454..0x550a  (182 bytes)
DATA_pieza_02:
	defb 054h,003h	; 5454
	defb 0fah,08eh,0abh,0eah	; 5456
	defb 0ffh,07fh,0f7h,0beh	; 545a
	defb 0aeh,0ffh,066h,0bch	; 545e
	defb 097h,0ffh,0ddh,078h	; 5462
	defb 000h,05dh,0f6h,0f8h	; 5466
	defb 000h,0b3h,07ch,0f0h	; 546a
	defb 040h,055h,0fah,0f0h	; 546e
	defb 040h,002h,077h,060h	; 5472
	defb 060h,005h,05eh,0e0h	; 5476
	defb 068h,000h,09bh,0c0h	; 547a
	defb 054h,000h,00fh,0c0h	; 547e
	defb 062h,000h,03dh,0c0h	; 5482
	defb 068h,000h,00ah,080h	; 5486
	defb 035h,000h,017h,080h	; 548a
	defb 038h,0a0h,003h,080h	; 548e
	defb 034h,040h,017h,080h	; 5492
	defb 039h,068h,00bh,000h	; 5496
	defb 01bh,044h,007h,000h	; 549a
	defb 01eh,088h,00fh,000h	; 549e
	defb 014h,02ch,017h,000h	; 54a2
	defb 01eh,038h,00eh,000h	; 54a6
	defb 00dh,050h,01ah,000h	; 54aa
	defb 00fh,0e0h,02eh,000h	; 54ae
	defb 006h,0c4h,01ch,000h	; 54b2
	defb 005h,0a8h,00ch,000h	; 54b6
	defb 006h,0c0h,01ch,000h	; 54ba
	defb 004h,0e8h,02ch,000h	; 54be
	defb 005h,07ah,038h,000h	; 54c2
	defb 004h,0f4h,018h,000h	; 54c6
	defb 001h,05ah,030h,000h	; 54ca
	defb 005h,0b9h,010h,000h	; 54ce
	defb 001h,054h,050h,000h	; 54d2
	defb 000h,03ah,030h,000h	; 54d6
	defb 000h,05ch,060h,000h	; 54da
	defb 000h,016h,060h,000h	; 54de
	defb 000h,006h,0c0h,000h	; 54e2
	defb 000h,006h,0c0h,000h	; 54e6
	defb 000h,003h,000h,000h	; 54ea
	defb 000h,000h,000h,000h	; 54ee
	defb 000h,000h,000h,000h	; 54f2
	defb 090h,090h,090h,090h	; 54f6
	defb 080h,080h,090h,090h	; 54fa
	defb 080h,080h,090h,0f1h	; 54fe
	defb 080h,080h,090h,0f1h	; 5502
	defb 0f1h,080h,090h,0f1h	; 5506

; ----------------------------------------------------------------------
; DATOS pieza_03: Pieza 3: 8x3 casillas, solida. Tamano y tipo, 24 lineas de
;   dibujo y 3 de colores
;   0x550a..0x55e4  (218 bytes)
DATA_pieza_03:
	defb 038h,003h	; 550a
	defb 0e0h,0aah,0cah,0f8h,01eh,06dh,06fh,011h	; 550c  .....mo.
	defb 074h,071h,0d9h,0d4h,05eh,018h,037h,0bbh	; 5514  tq..^.7.
	defb 01ah,01ah,0b7h,060h,0adh,015h,03dh,0d3h	; 551c  ...`..=.
	defb 00dh,01fh,0deh,010h,07eh,018h,016h,07fh	; 5524  ....~...
	defb 000h,00dh,0bdh,02ah,027h,00eh,003h,07eh	; 552c  ...*'..~
	defb 005h,002h,0feh,020h,017h,005h,006h,0dah	; 5534  ... ....
	defb 006h,001h,07ch,014h,02eh,006h,001h,00ch	; 553c  ..|.....
	defb 002h,001h,05ah,02ah,01eh,002h,000h,0dch	; 5544  ..Z*....
	defb 002h,080h,03ch,01ch,05ah,003h,044h,028h	; 554c  ..<.Z.D(
	defb 001h,0d0h,05ch,014h,03ah,001h,02ah,058h	; 5554  ..\.:.*X
	defb 000h,0c8h,03ch,013h,068h,001h,0b4h,030h	; 555c  ..<.h..0
	defb 000h,0a0h,078h,001h,030h,001h,0e0h,050h	; 5564  ..x.0..P
	defb 000h,0d4h,0b8h,002h,070h,000h,071h,070h	; 556c  ....p.qp
	defb 000h,078h,078h,001h,030h,000h,0aah,060h	; 5574  .xx.0..`
	defb 000h,028h,0b0h,000h,020h,000h,07ch,040h	; 557c  .(.. .|@
	defb 000h,024h,070h,000h,040h,000h,05ah,080h	; 5584  .$p.@.Z.
	defb 000h,019h,020h,000h,000h,000h,035h,000h	; 558c  .. ...5.
	defb 000h,012h,040h,000h,000h,000h,017h,000h	; 5594  ..@.....
	defb 000h,00dh,040h,000h,000h,000h,00eh,000h	; 559c  ..@.....
	defb 000h,006h,080h,000h,000h,000h,000h,000h	; 55a4  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 55ac  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 55b4  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 55bc  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 55c4  ........
	defb 080h,090h,090h,080h,090h,080h,090h,090h	; 55cc  ........
	defb 080h,080h,090h,080h,090h,080h,080h,090h	; 55d4  ........
	defb 0f1h,080h,090h,0f1h,0f1h,0f1h,080h,0f1h	; 55dc  ........

; ----------------------------------------------------------------------
; DATOS pieza_04: Pieza 4: 4x1 casillas, de fondo. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x55e4..0x560a  (38 bytes)
DATA_pieza_04:
	defb 014h,000h	; 55e4
	defb 000h,000h,000h,000h	; 55e6
	defb 000h,000h,000h,000h	; 55ea
	defb 000h,000h,000h,000h	; 55ee
	defb 000h,000h,000h,000h	; 55f2
	defb 000h,002h,011h,008h	; 55f6
	defb 004h,062h,048h,088h	; 55fa
	defb 02ah,02eh,089h,090h	; 55fe
	defb 075h,0d7h,0bdh,06ah	; 5602
	defb 021h,031h,031h,031h	; 5606

; ----------------------------------------------------------------------
; DATOS pieza_05: Pieza 5: 4x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x560a..0x5654  (74 bytes)
DATA_pieza_05:
	defb 024h,003h	; 560a
	defb 07eh,0f5h,00bh,07bh	; 560c
	defb 0e8h,07fh,027h,0d4h	; 5610
	defb 094h,0bbh,0d7h,0a8h	; 5614
	defb 0e0h,07fh,0fdh,018h	; 5618
	defb 0d0h,039h,0ffh,070h	; 561c
	defb 069h,011h,0dfh,0b0h	; 5620
	defb 03ch,000h,0dfh,0e0h	; 5624
	defb 039h,001h,07dh,0a0h	; 5628
	defb 017h,054h,0dfh,040h	; 562c
	defb 019h,0dah,06eh,080h	; 5630
	defb 011h,0bch,076h,000h	; 5634
	defb 000h,0ech,066h,000h	; 5638
	defb 000h,06ah,0e4h,000h	; 563c
	defb 000h,062h,040h,000h	; 5640
	defb 000h,020h,040h,000h	; 5644
	defb 000h,000h,000h,000h	; 5648
	defb 080h,090h,090h,090h	; 564c
	defb 080h,080h,090h,090h	; 5650

; ----------------------------------------------------------------------
; DATOS pieza_06: Pieza 6: 3x4 casillas, de fondo. Tamano y tipo, 32 lineas de
;   dibujo y 4 de colores
;   0x5654..0x56c2  (110 bytes)
DATA_pieza_06:
	defb 043h,000h	; 5654
	defb 000h,000h,000h	; 5656
	defb 018h,000h,030h	; 5659
	defb 02ch,000h,068h	; 565c
	defb 014h,000h,050h	; 565f
	defb 02ch,000h,0a0h	; 5662
	defb 016h,000h,0d0h	; 5665
	defb 00ah,000h,0a0h	; 5668
	defb 004h,000h,040h	; 566b
	defb 002h,001h,000h	; 566e
	defb 003h,003h,000h	; 5671
	defb 001h,082h,000h	; 5674
	defb 000h,0c6h,000h	; 5677
	defb 000h,044h,000h	; 567a
	defb 000h,02ch,000h	; 567d
	defb 000h,058h,000h	; 5680
	defb 000h,028h,000h	; 5683
	defb 000h,018h,000h	; 5686
	defb 000h,014h,000h	; 5689
	defb 010h,008h,040h	; 568c
	defb 008h,014h,020h	; 568f
	defb 00ch,00ah,030h	; 5692
	defb 00ch,011h,030h	; 5695
	defb 04ah,00ah,034h	; 5698
	defb 024h,011h,064h	; 569b
	defb 031h,000h,0ach	; 569e
	defb 095h,002h,048h	; 56a1
	defb 0d1h,08ch,098h	; 56a4
	defb 0c9h,058h,038h	; 56a7
	defb 072h,031h,070h	; 56aa
	defb 029h,02bh,050h	; 56ad
	defb 014h,052h,0a0h	; 56b0
	defb 02ah,025h,040h	; 56b3
	defb 080h,0e0h,080h	; 56b6
	defb 0a0h,0a0h,0a0h	; 56b9
	defb 020h,0a0h,020h	; 56bc
	defb 020h,020h,020h	; 56bf

; ----------------------------------------------------------------------
; DATOS pieza_07: Pieza 7: 3x1 casillas, de fondo. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x56c2..0x56df  (29 bytes)
DATA_pieza_07:
	defb 013h,000h	; 56c2
	defb 000h,000h,000h	; 56c4
	defb 000h,000h,000h	; 56c7
	defb 000h,000h,000h	; 56ca
	defb 000h,000h,000h	; 56cd
	defb 000h,000h,000h	; 56d0
	defb 002h,02ah,040h	; 56d3
	defb 015h,054h,0a8h	; 56d6
	defb 0b7h,07eh,0edh	; 56d9
	defb 020h,020h,020h	; 56dc

; ----------------------------------------------------------------------
; DATOS pieza_08: Pieza 8: 4x3 casillas, solida. Tamano y tipo, 24 lineas de
;   dibujo y 3 de colores
;   0x56df..0x574d  (110 bytes)
DATA_pieza_08:
	defb 034h,003h	; 56df
	defb 0ffh,0ffh,0ffh,0ffh	; 56e1
	defb 0ffh,0ffh,0ffh,0ffh	; 56e5
	defb 0ffh,0ffh,0ffh,0ffh	; 56e9
	defb 0ffh,0ffh,0ffh,0ffh	; 56ed
	defb 0ffh,0ffh,0ffh,0ffh	; 56f1
	defb 0ffh,0ffh,0ffh,0ffh	; 56f5
	defb 0ffh,0ffh,0ffh,0ffh	; 56f9
	defb 0ffh,0ffh,0ffh,0ffh	; 56fd
	defb 0ffh,0ffh,0ffh,0ffh	; 5701
	defb 0ffh,0ffh,0ffh,0ffh	; 5705
	defb 0ffh,0ffh,0ffh,0ffh	; 5709
	defb 0ffh,0ffh,0ffh,0ffh	; 570d
	defb 0ffh,0ffh,0ffh,0ffh	; 5711
	defb 0ffh,0ffh,0ffh,0ffh	; 5715
	defb 0ffh,0ffh,0ffh,0ffh	; 5719
	defb 0ffh,0ffh,0ffh,0ffh	; 571d
	defb 0aah,0aah,0aah,0aah	; 5721
	defb 0ffh,0ffh,0ffh,0ffh	; 5725
	defb 0aah,0aah,0aah,0aah	; 5729
	defb 055h,055h,055h,055h	; 572d
	defb 0aah,0aah,0aah,0aah	; 5731
	defb 000h,000h,000h,000h	; 5735
	defb 0aah,0aah,0aah,0aah	; 5739
	defb 000h,000h,000h,000h	; 573d
	defb 045h,045h,045h,045h	; 5741
	defb 045h,045h,045h,045h	; 5745
	defb 040h,040h,040h,040h	; 5749

; ----------------------------------------------------------------------
; DATOS pieza_09: Pieza 9: 7x6 casillas, solida. Tamano y tipo, 48 lineas de
;   dibujo y 6 de colores
;   0x574d..0x58c9  (380 bytes)
DATA_pieza_09:
	defb 067h,003h	; 574d
	defb 000h,000h,010h,000h,000h,000h,040h	; 574f
	defb 000h,00ah,020h,000h,050h,000h,02ah	; 5756
	defb 000h,005h,000h,000h,028h,020h,040h	; 575d
	defb 000h,002h,0a8h,000h,014h,010h,02ah	; 5764
	defb 000h,001h,050h,000h,00ah,0a8h,094h	; 576b
	defb 000h,000h,028h,000h,00dh,055h,050h	; 5772
	defb 000h,000h,014h,000h,007h,0abh,0f8h	; 5779
	defb 000h,000h,01fh,000h,00fh,0f6h,0f0h	; 5780
	defb 000h,000h,016h,080h,0beh,0dfh,050h	; 5787
	defb 000h,000h,003h,051h,0f5h,095h,010h	; 578e
	defb 000h,000h,003h,0abh,0c3h,014h,000h	; 5795
	defb 000h,000h,002h,0d5h,0a5h,004h,000h	; 579c
	defb 000h,000h,002h,0fbh,044h,000h,000h	; 57a3
	defb 000h,000h,000h,0ffh,088h,000h,000h	; 57aa
	defb 000h,000h,000h,0dfh,008h,000h,000h	; 57b1
	defb 000h,000h,000h,0afh,088h,000h,000h	; 57b8
	defb 000h,000h,000h,09fh,044h,000h,000h	; 57bf
	defb 000h,000h,000h,02fh,0a4h,000h,000h	; 57c6
	defb 000h,000h,000h,017h,0c3h,005h,080h	; 57cd
	defb 000h,000h,000h,00bh,0a0h,0d0h,040h	; 57d4
	defb 000h,000h,000h,017h,0d4h,002h,0a0h	; 57db
	defb 000h,000h,000h,00bh,0fah,067h,0e0h	; 57e2
	defb 000h,000h,000h,001h,0f6h,0fdh,0e0h	; 57e9
	defb 000h,000h,000h,00ah,0ffh,0e8h,0f0h	; 57f0
	defb 000h,000h,000h,001h,0bfh,0d1h,0f0h	; 57f7
	defb 000h,000h,000h,002h,0bfh,0a2h,0d0h	; 57fe
	defb 000h,000h,000h,004h,0bfh,0c5h,0e0h	; 5805
	defb 000h,000h,000h,006h,02fh,0abh,0d0h	; 580c
	defb 000h,000h,000h,006h,007h,045h,0a0h	; 5813
	defb 000h,000h,000h,007h,053h,08bh,0c0h	; 581a
	defb 000h,000h,000h,00ah,0abh,007h,0a0h	; 5821
	defb 000h,000h,000h,007h,057h,00bh,040h	; 5828
	defb 000h,000h,000h,00fh,0aeh,096h,080h	; 582f
	defb 000h,000h,000h,017h,0ddh,02dh,000h	; 5836
	defb 000h,000h,000h,02fh,0f8h,01eh,000h	; 583d
	defb 000h,000h,000h,05dh,0a0h,0b6h,000h	; 5844
	defb 000h,000h,000h,079h,005h,06ah,000h	; 584b
	defb 000h,000h,000h,0f4h,08bh,0f7h,080h	; 5852
	defb 000h,000h,000h,07ah,017h,0ebh,0e0h	; 5859
	defb 000h,000h,000h,0feh,0afh,0f7h,070h	; 5860
	defb 000h,00eh,005h,0ebh,05fh,0fbh,0b0h	; 5867
	defb 000h,07fh,09bh,0a6h,0beh,07dh,0d8h	; 586e
	defb 001h,0f7h,0ffh,0cdh,07eh,0bfh,0ach	; 5875
	defb 00fh,0afh,07fh,054h,0bdh,07bh,0d6h	; 587c
	defb 01dh,05ah,0beh,089h,07ah,0b1h,0eah	; 5883
	defb 03ah,029h,03ah,092h,0b8h,039h,055h	; 588a
	defb 060h,050h,055h,025h,074h,01ah,0a2h	; 5891
	defb 000h,000h,029h,002h,0aah,018h,001h	; 5898
	defb 0e1h,061h,080h,0b0h,080h,080h,080h	; 589f
	defb 0e1h,0e1h,061h,080h,080h,080h,080h	; 58a6
	defb 0e1h,0e1h,0e1h,080h,080h,080h,080h	; 58ad
	defb 0e1h,0e1h,0e1h,080h,080h,080h,080h	; 58b4
	defb 0e1h,0e1h,0e1h,080h,080h,080h,080h	; 58bb
	defb 080h,080h,080h,080h,080h,080h,080h	; 58c2

; ----------------------------------------------------------------------
; DATOS pieza_10: Pieza 10: 5x4 casillas, solida. Tamano y tipo, 32 lineas de
;   dibujo y 4 de colores
;   0x58c9..0x597f  (182 bytes)
DATA_pieza_10:
	defb 045h,003h	; 58c9
	defb 000h,002h,0aah,020h,080h	; 58cb
	defb 000h,000h,004h,000h,040h	; 58d0
	defb 000h,02ah,0aah,0a8h,000h	; 58d5
	defb 000h,001h,054h,050h,080h	; 58da
	defb 000h,0aah,0aah,0a8h,000h	; 58df
	defb 002h,055h,054h,051h,000h	; 58e4
	defb 004h,0efh,078h,0c0h,000h	; 58e9
	defb 007h,02eh,031h,061h,000h	; 58ee
	defb 007h,05fh,038h,0c1h,000h	; 58f3
	defb 003h,09eh,0b1h,0e9h,000h	; 58f8
	defb 007h,0dfh,03ah,0d0h,080h	; 58fd
	defb 003h,07eh,099h,0e8h,080h	; 5902
	defb 002h,0bfh,04fh,0f0h,080h	; 5907
	defb 003h,04eh,085h,0f8h,080h	; 590c
	defb 002h,095h,04eh,0b4h,040h	; 5911
	defb 002h,0cah,0edh,07ah,040h	; 5916
	defb 000h,0a5h,0c6h,0bch,040h	; 591b
	defb 000h,0ebh,0aah,05ah,040h	; 5920
	defb 000h,0b7h,0c6h,034h,040h	; 5925
	defb 000h,0afh,083h,01ah,040h	; 592a
	defb 000h,027h,047h,094h,040h	; 592f
	defb 000h,00fh,083h,0cah,040h	; 5934
	defb 000h,007h,045h,0a5h,040h	; 5939
	defb 000h,00bh,0a3h,0d2h,060h	; 593e
	defb 000h,005h,0d5h,0f5h,020h	; 5943
	defb 000h,003h,0e2h,0fah,020h	; 5948
	defb 000h,005h,0d1h,075h,020h	; 594d
	defb 000h,003h,0eah,02ah,020h	; 5952
	defb 000h,001h,0f1h,055h,010h	; 5957
	defb 000h,002h,0e8h,002h,090h	; 595c
	defb 000h,001h,0f1h,040h,018h	; 5961
	defb 000h,002h,0f8h,002h,088h	; 5966
	defb 061h,080h,080h,080h,080h	; 596b
	defb 061h,080h,080h,080h,080h	; 5970
	defb 0e1h,080h,080h,080h,080h	; 5975
	defb 0e1h,080h,080h,080h,080h	; 597a

; ----------------------------------------------------------------------
; DATOS pieza_11: Pieza 11: 9x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x597f..0x5a23  (164 bytes)
DATA_pieza_11:
	defb 029h,003h	; 597f
	defb 000h,000h,001h,05ah,000h,01ch,000h,000h,000h	; 5981  ...Z.....
	defb 000h,000h,000h,08eh,080h,02ch,000h,000h,000h	; 598a  .....,...
	defb 000h,000h,000h,056h,0c5h,056h,000h,000h,000h	; 5993  ...V.V...
	defb 000h,000h,000h,08fh,0a2h,0afh,000h,000h,000h	; 599c  .........
	defb 000h,000h,000h,047h,0f5h,04fh,000h,000h,000h	; 59a5  ...G.O...
	defb 000h,000h,001h,0e3h,0ebh,01fh,080h,000h,000h	; 59ae  .........
	defb 000h,000h,003h,045h,0f5h,05fh,080h,000h,000h	; 59b7  ...E._...
	defb 000h,000h,00eh,0d3h,0fbh,077h,080h,05ch,000h	; 59c0  .....w.\.
	defb 000h,000h,00eh,0efh,0ffh,0ebh,068h,0afh,0c0h	; 59c9  ......h..
	defb 000h,000h,039h,057h,0ffh,075h,0d5h,05fh,0e0h	; 59d2  ..9W.u._.
	defb 000h,000h,055h,0efh,0fah,02ah,0aah,0f6h,0b0h	; 59db  ..U..*...
	defb 000h,01fh,043h,056h,09dh,031h,045h,0edh,058h	; 59e4  ..CV.1E.X
	defb 000h,037h,0f7h,02dh,0bah,098h,02dh,076h,02ch	; 59ed  .7.-..-v,
	defb 003h,07dh,0eah,054h,02fh,049h,054h,0abh,00ch	; 59f6  .}.T/IT..
	defb 00eh,0eah,084h,008h,04ah,004h,02ah,010h,086h	; 59ff  ....J.*..
	defb 054h,0d1h,000h,011h,055h,050h,085h,000h,000h	; 5a08  T...UP...
	defb 0e1h,0e1h,081h,080h,080h,080h,081h,081h,0e1h	; 5a11  .........
	defb 061h,080h,080h,080h,080h,080h,080h,080h,080h	; 5a1a  a........

; ----------------------------------------------------------------------
; DATOS pieza_12: Pieza 12: 4x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x5a23..0x5a49  (38 bytes)
DATA_pieza_12:
	defb 014h,003h	; 5a23
	defb 0aah,0aah,0aah,0aah	; 5a25
	defb 0ffh,0ffh,0ffh,0ffh	; 5a29
	defb 0aah,0aah,0aah,0aah	; 5a2d
	defb 055h,055h,055h,055h	; 5a31
	defb 002h,02ah,082h,08ah	; 5a35
	defb 000h,004h,000h,000h	; 5a39
	defb 000h,000h,000h,000h	; 5a3d
	defb 000h,000h,000h,000h	; 5a41
	defb 020h,020h,020h,020h	; 5a45

; ----------------------------------------------------------------------
; DATOS pieza_13: Pieza 13: 4x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x5a49..0x5a6f  (38 bytes)
DATA_pieza_13:
	defb 014h,003h	; 5a49
	defb 03ch,078h,0f8h,0fch	; 5a4b
	defb 07eh,0beh,07dh,07eh	; 5a4f
	defb 07fh,01fh,01eh,03eh	; 5a53
	defb 02fh,017h,03eh,0afh	; 5a57
	defb 005h,081h,090h,045h	; 5a5b
	defb 02ah,0aah,0aah,02ah	; 5a5f
	defb 000h,000h,000h,000h	; 5a63
	defb 000h,000h,000h,000h	; 5a67
	defb 080h,080h,080h,080h	; 5a6b

; ----------------------------------------------------------------------
; DATOS pieza_14: Pieza 14: 2x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x5a6f..0x5a83  (20 bytes)
DATA_pieza_14:
	defb 012h,003h	; 5a6f
	defb 055h,000h	; 5a71
	defb 0ffh,0a0h	; 5a73
	defb 0ffh,0e0h	; 5a75
	defb 0dfh,0f0h	; 5a77
	defb 097h,078h	; 5a79
	defb 0cdh,050h	; 5a7b
	defb 0a5h,040h	; 5a7d
	defb 088h,0a0h	; 5a7f
	defb 020h,020h	; 5a81

; ----------------------------------------------------------------------
; DATOS pieza_15: Pieza 15: 2x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5a83..0x5adf  (92 bytes)
DATA_pieza_15:
	defb 052h,003h	; 5a83
	defb 000h,000h	; 5a85
	defb 000h,000h	; 5a87
	defb 000h,000h	; 5a89
	defb 081h,000h	; 5a8b
	defb 052h,0a0h	; 5a8d
	defb 0a8h,050h	; 5a8f
	defb 070h,0ach	; 5a91
	defb 0b8h,056h	; 5a93
	defb 05ch,0abh	; 5a95
	defb 09eh,015h	; 5a97
	defb 0ceh,02bh	; 5a99
	defb 0afh,015h	; 5a9b
	defb 0ceh,0abh	; 5a9d
	defb 0a7h,016h	; 5a9f
	defb 0d3h,0aah	; 5aa1
	defb 0ebh,056h	; 5aa3
	defb 0d7h,08ch	; 5aa5
	defb 0abh,0c4h	; 5aa7
	defb 057h,0a8h	; 5aa9
	defb 0afh,040h	; 5aab
	defb 04fh,0a0h	; 5aad
	defb 097h,040h	; 5aaf
	defb 02eh,080h	; 5ab1
	defb 015h,000h	; 5ab3
	defb 02eh,000h	; 5ab5
	defb 05ch,080h	; 5ab7
	defb 0b9h,000h	; 5ab9
	defb 0fah,000h	; 5abb
	defb 075h,000h	; 5abd
	defb 0fah,000h	; 5abf
	defb 074h,000h	; 5ac1
	defb 0eah,000h	; 5ac3
	defb 074h,000h	; 5ac5
	defb 0a8h,000h	; 5ac7
	defb 050h,000h	; 5ac9
	defb 0a0h,000h	; 5acb
	defb 040h,000h	; 5acd
	defb 080h,000h	; 5acf
	defb 000h,000h	; 5ad1
	defb 000h,000h	; 5ad3
	defb 0a0h,0a0h	; 5ad5
	defb 0a0h,0a0h	; 5ad7
	defb 0a0h,0a0h	; 5ad9
	defb 0a0h,0e0h	; 5adb
	defb 0a0h,0a0h	; 5add

; ----------------------------------------------------------------------
; DATOS pieza_16: Pieza 16: 2x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5adf..0x5b3b  (92 bytes)
DATA_pieza_16:
	defb 052h,003h	; 5adf
	defb 029h,044h	; 5ae1
	defb 055h,0aah	; 5ae3
	defb 0f7h,040h	; 5ae5
	defb 0d7h,0e8h	; 5ae7
	defb 0ffh,053h	; 5ae9
	defb 07fh,0e7h	; 5aeb
	defb 0ffh,0edh	; 5aed
	defb 05fh,0b9h	; 5aef
	defb 0ffh,0e3h	; 5af1
	defb 05bh,0c5h	; 5af3
	defb 05fh,002h	; 5af5
	defb 057h,018h	; 5af7
	defb 002h,028h	; 5af9
	defb 067h,018h	; 5afb
	defb 02fh,081h	; 5afd
	defb 01fh,0a2h	; 5aff
	defb 03fh,0f5h	; 5b01
	defb 03fh,0b6h	; 5b03
	defb 079h,0ddh	; 5b05
	defb 0f8h,0dah	; 5b07
	defb 0f2h,09dh	; 5b09
	defb 0afh,0feh	; 5b0b
	defb 0bfh,0fdh	; 5b0d
	defb 0ach,078h	; 5b0f
	defb 028h,0f5h	; 5b11
	defb 023h,078h	; 5b13
	defb 001h,0f1h	; 5b15
	defb 000h,0fah	; 5b17
	defb 000h,0fdh	; 5b19
	defb 000h,0bah	; 5b1b
	defb 000h,0bdh	; 5b1d
	defb 000h,03eh	; 5b1f
	defb 000h,035h	; 5b21
	defb 000h,016h	; 5b23
	defb 000h,015h	; 5b25
	defb 000h,010h	; 5b27
	defb 000h,005h	; 5b29
	defb 000h,000h	; 5b2b
	defb 000h,001h	; 5b2d
	defb 000h,001h	; 5b2f
	defb 080h,080h	; 5b31
	defb 080h,080h	; 5b33
	defb 080h,080h	; 5b35
	defb 080h,080h	; 5b37
	defb 0e1h,080h	; 5b39

; ----------------------------------------------------------------------
; DATOS pieza_17: Pieza 17: 2x9 casillas, solida. Tamano y tipo, 72 lineas de
;   dibujo y 9 de colores
;   0x5b3b..0x5bdf  (164 bytes)
DATA_pieza_17:
	defb 092h,003h	; 5b3b
	defb 001h,0eah	; 5b3d
	defb 012h,01dh	; 5b3f
	defb 03eh,046h	; 5b41
	defb 049h,007h	; 5b43
	defb 050h,082h	; 5b45
	defb 025h,0a7h	; 5b47
	defb 03fh,0b6h	; 5b49
	defb 07bh,0ffh	; 5b4b
	defb 07ah,0deh	; 5b4d
	defb 06ah,09dh	; 5b4f
	defb 06ah,04eh	; 5b51
	defb 028h,0e6h	; 5b53
	defb 048h,06fh	; 5b55
	defb 04ah,036h	; 5b57
	defb 008h,03fh	; 5b59
	defb 040h,016h	; 5b5b
	defb 040h,01fh	; 5b5d
	defb 000h,016h	; 5b5f
	defb 000h,01eh	; 5b61
	defb 000h,03dh	; 5b63
	defb 000h,03ch	; 5b65
	defb 000h,03ah	; 5b67
	defb 040h,07dh	; 5b69
	defb 040h,07eh	; 5b6b
	defb 0c8h,0f8h	; 5b6d
	defb 0f8h,0fah	; 5b6f
	defb 0fch,0ddh	; 5b71
	defb 0ffh,0eah	; 5b73
	defb 0dfh,0cdh	; 5b75
	defb 0ebh,0feh	; 5b77
	defb 051h,0ffh	; 5b79
	defb 060h,0afh	; 5b7b
	defb 01ch,05bh	; 5b7d
	defb 002h,015h	; 5b7f
	defb 001h,021h	; 5b81
	defb 000h,081h	; 5b83
	defb 000h,041h	; 5b85
	defb 000h,034h	; 5b87
	defb 000h,081h	; 5b89
	defb 000h,01ah	; 5b8b
	defb 002h,035h	; 5b8d
	defb 006h,09ah	; 5b8f
	defb 01eh,041h	; 5b91
	defb 01fh,073h	; 5b93
	defb 077h,021h	; 5b95
	defb 06fh,08ah	; 5b97
	defb 055h,0cfh	; 5b99
	defb 063h,0deh	; 5b9b
	defb 041h,0d7h	; 5b9d
	defb 062h,0f2h	; 5b9f
	defb 041h,066h	; 5ba1
	defb 06ah,0efh	; 5ba3
	defb 010h,04eh	; 5ba5
	defb 03ah,097h	; 5ba7
	defb 02ah,02eh	; 5ba9
	defb 008h,06bh	; 5bab
	defb 003h,0ceh	; 5bad
	defb 003h,09bh	; 5baf
	defb 002h,01eh	; 5bb1
	defb 002h,0dah	; 5bb3
	defb 002h,0fdh	; 5bb5
	defb 000h,09eh	; 5bb7
	defb 001h,0adh	; 5bb9
	defb 001h,0deh	; 5bbb
	defb 003h,096h	; 5bbd
	defb 003h,0bdh	; 5bbf
	defb 007h,076h	; 5bc1
	defb 006h,0bfh	; 5bc3
	defb 00fh,0eah	; 5bc5
	defb 01fh,051h	; 5bc7
	defb 01ah,08ah	; 5bc9
	defb 010h,000h	; 5bcb
	defb 080h,080h	; 5bcd
	defb 080h,080h	; 5bcf
	defb 080h,080h	; 5bd1
	defb 080h,080h	; 5bd3
	defb 080h,080h	; 5bd5
	defb 080h,080h	; 5bd7
	defb 080h,080h	; 5bd9
	defb 080h,080h	; 5bdb
	defb 080h,080h	; 5bdd

; ----------------------------------------------------------------------
; DATOS pieza_18: Pieza 18: 2x9 casillas, solida. Tamano y tipo, 72 lineas de
;   dibujo y 9 de colores
;   0x5bdf..0x5c83  (164 bytes)
DATA_pieza_18:
	defb 092h,003h	; 5bdf
	defb 0aah,0abh	; 5be1
	defb 075h,017h	; 5be3
	defb 0ebh,0beh	; 5be5
	defb 077h,05ch	; 5be7
	defb 0fdh,0d4h	; 5be9
	defb 05fh,090h	; 5beb
	defb 0ach,080h	; 5bed
	defb 07ch,080h	; 5bef
	defb 0e8h,000h	; 5bf1
	defb 0c0h,000h	; 5bf3
	defb 080h,000h	; 5bf5
	defb 094h,000h	; 5bf7
	defb 002h,000h	; 5bf9
	defb 055h,000h	; 5bfb
	defb 083h,000h	; 5bfd
	defb 055h,000h	; 5bff
	defb 0abh,000h	; 5c01
	defb 057h,090h	; 5c03
	defb 0abh,010h	; 5c05
	defb 0f7h,0d2h	; 5c07
	defb 0abh,0f3h	; 5c09
	defb 0f3h,03fh	; 5c0b
	defb 0ebh,0b3h	; 5c0d
	defb 0f5h,067h	; 5c0f
	defb 0bbh,0ebh	; 5c11
	defb 0d5h,0d6h	; 5c13
	defb 0bbh,0beh	; 5c15
	defb 07fh,0deh	; 5c17
	defb 09fh,0fch	; 5c19
	defb 05eh,0f4h	; 5c1b
	defb 0a7h,054h	; 5c1d
	defb 057h,0d4h	; 5c1f
	defb 0eeh,090h	; 5c21
	defb 0fch,090h	; 5c23
	defb 0dah,090h	; 5c25
	defb 0bch,010h	; 5c27
	defb 0f8h,000h	; 5c29
	defb 078h,000h	; 5c2b
	defb 0b8h,000h	; 5c2d
	defb 078h,000h	; 5c2f
	defb 0b8h,000h	; 5c31
	defb 070h,000h	; 5c33
	defb 0f8h,000h	; 5c35
	defb 0fch,000h	; 5c37
	defb 0bch,000h	; 5c39
	defb 06ch,000h	; 5c3b
	defb 0f6h,000h	; 5c3d
	defb 0efh,000h	; 5c3f
	defb 0f7h,020h	; 5c41
	defb 07fh,020h	; 5c43
	defb 0bfh,0a8h	; 5c45
	defb 067h,0f4h	; 5c47
	defb 0cbh,0ech	; 5c49
	defb 047h,0fch	; 5c4b
	defb 08bh,0f8h	; 5c4d
	defb 007h,0e8h	; 5c4f
	defb 02eh,0c8h	; 5c51
	defb 007h,0a0h	; 5c53
	defb 02fh,0c0h	; 5c55
	defb 05bh,0a0h	; 5c57
	defb 02dh,040h	; 5c59
	defb 05fh,000h	; 5c5b
	defb 0bah,000h	; 5c5d
	defb 06ah,000h	; 5c5f
	defb 0aah,000h	; 5c61
	defb 062h,000h	; 5c63
	defb 080h,000h	; 5c65
	defb 080h,000h	; 5c67
	defb 080h,000h	; 5c69
	defb 080h,000h	; 5c6b
	defb 000h,000h	; 5c6d
	defb 000h,000h	; 5c6f
	defb 080h,080h	; 5c71
	defb 080h,0a0h	; 5c73
	defb 080h,080h	; 5c75
	defb 080h,080h	; 5c77
	defb 080h,080h	; 5c79
	defb 080h,080h	; 5c7b
	defb 080h,080h	; 5c7d
	defb 080h,080h	; 5c7f
	defb 080h,020h	; 5c81

; ----------------------------------------------------------------------
; DATOS pieza_19: Pieza 19: 2x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5c83..0x5cdf  (92 bytes)
DATA_pieza_19:
	defb 052h,003h	; 5c83
	defb 0e0h,000h	; 5c85
	defb 05ch,000h	; 5c87
	defb 0a7h,000h	; 5c89
	defb 017h,0c0h	; 5c8b
	defb 0c8h,060h	; 5c8d
	defb 055h,070h	; 5c8f
	defb 0eah,0b0h	; 5c91
	defb 065h,078h	; 5c93
	defb 0b6h,0f8h	; 5c95
	defb 07dh,0b0h	; 5c97
	defb 09fh,078h	; 5c99
	defb 05fh,0f0h	; 5c9b
	defb 0abh,0f0h	; 5c9d
	defb 051h,0d0h	; 5c9f
	defb 08fh,0e0h	; 5ca1
	defb 05dh,0c0h	; 5ca3
	defb 0bah,000h	; 5ca5
	defb 07ch,000h	; 5ca7
	defb 0bch,000h	; 5ca9
	defb 06ch,000h	; 5cab
	defb 0bah,000h	; 5cad
	defb 05eh,000h	; 5caf
	defb 03fh,000h	; 5cb1
	defb 057h,080h	; 5cb3
	defb 00bh,080h	; 5cb5
	defb 057h,000h	; 5cb7
	defb 02ah,000h	; 5cb9
	defb 057h,000h	; 5cbb
	defb 08fh,090h	; 5cbd
	defb 03fh,048h	; 5cbf
	defb 0b3h,08ch	; 5cc1
	defb 075h,0d4h	; 5cc3
	defb 0a3h,0e6h	; 5cc5
	defb 077h,076h	; 5cc7
	defb 0a7h,0beh	; 5cc9
	defb 053h,0edh	; 5ccb
	defb 081h,0feh	; 5ccd
	defb 052h,07fh	; 5ccf
	defb 0a8h,0abh	; 5cd1
	defb 055h,055h	; 5cd3
	defb 080h,080h	; 5cd5
	defb 080h,080h	; 5cd7
	defb 080h,080h	; 5cd9
	defb 080h,080h	; 5cdb
	defb 080h,080h	; 5cdd

; ----------------------------------------------------------------------
; DATOS pieza_20: Pieza 20: 3x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5cdf..0x5d68  (137 bytes)
DATA_pieza_20:
	defb 053h,003h	; 5cdf
	defb 000h,035h,055h	; 5ce1
	defb 000h,038h,0a7h	; 5ce4
	defb 000h,07eh,04eh	; 5ce7
	defb 000h,03ch,0aeh	; 5cea
	defb 000h,05bh,05eh	; 5ced
	defb 000h,03eh,0beh	; 5cf0
	defb 000h,05fh,05ah	; 5cf3
	defb 000h,03eh,0bah	; 5cf6
	defb 000h,057h,06ah	; 5cf9
	defb 000h,03fh,0e0h	; 5cfc
	defb 000h,05eh,0a0h	; 5cff
	defb 000h,03fh,080h	; 5d02
	defb 000h,05eh,080h	; 5d05
	defb 000h,03ah,080h	; 5d08
	defb 000h,07ch,000h	; 5d0b
	defb 000h,038h,000h	; 5d0e
	defb 000h,074h,000h	; 5d11
	defb 000h,038h,000h	; 5d14
	defb 000h,034h,000h	; 5d17
	defb 000h,068h,000h	; 5d1a
	defb 000h,074h,000h	; 5d1d
	defb 000h,068h,000h	; 5d20
	defb 000h,070h,000h	; 5d23
	defb 000h,068h,000h	; 5d26
	defb 000h,070h,000h	; 5d29
	defb 000h,0e8h,000h	; 5d2c
	defb 000h,075h,000h	; 5d2f
	defb 000h,0f9h,000h	; 5d32
	defb 001h,07bh,000h	; 5d35
	defb 002h,0f7h,000h	; 5d38
	defb 001h,0ffh,000h	; 5d3b
	defb 014h,0ffh,040h	; 5d3e
	defb 06bh,0ffh,040h	; 5d41
	defb 056h,0fbh,0c0h	; 5d44
	defb 0a7h,0f7h,0d0h	; 5d47
	defb 0cfh,0fbh,0e8h	; 5d4a
	defb 0afh,0f5h,0e8h	; 5d4d
	defb 05fh,0f2h,0d0h	; 5d50
	defb 0afh,0f8h,0e8h	; 5d53
	defb 0d7h,0fdh,0d8h	; 5d56
	defb 0e1h,080h,080h	; 5d59
	defb 0e1h,080h,080h	; 5d5c
	defb 0e1h,080h,0a0h	; 5d5f
	defb 080h,080h,080h	; 5d62
	defb 080h,080h,080h	; 5d65

; ----------------------------------------------------------------------
; DATOS pieza_21: Pieza 21: 3x4 casillas, solida. Tamano y tipo, 32 lineas de
;   dibujo y 4 de colores
;   0x5d68..0x5dd6  (110 bytes)
DATA_pieza_21:
	defb 043h,003h	; 5d68
	defb 0abh,0fch,0ech	; 5d6a
	defb 0f3h,0feh,0d4h	; 5d6d
	defb 0e7h,0fdh,066h	; 5d70
	defb 0f7h,0fch,0f2h	; 5d73
	defb 06eh,0ffh,06ah	; 5d76
	defb 07dh,0feh,0f6h	; 5d79
	defb 07fh,0ffh,07ah	; 5d7c
	defb 06bh,0ffh,0deh	; 5d7f
	defb 057h,07fh,0bah	; 5d82
	defb 027h,0afh,0feh	; 5d85
	defb 04fh,077h,0feh	; 5d88
	defb 02fh,03fh,0fah	; 5d8b
	defb 05eh,0bdh,0fah	; 5d8e
	defb 03fh,01eh,0fah	; 5d91
	defb 05eh,09ch,0e8h	; 5d94
	defb 03ch,01eh,0e8h	; 5d97
	defb 01eh,0ach,0a0h	; 5d9a
	defb 03dh,05eh,0a0h	; 5d9d
	defb 03fh,08ch,0a0h	; 5da0
	defb 03dh,056h,020h	; 5da3
	defb 03fh,0a4h,020h	; 5da6
	defb 03fh,064h,020h	; 5da9
	defb 03fh,0c4h,020h	; 5dac
	defb 02fh,0c4h,020h	; 5daf
	defb 037h,080h,020h	; 5db2
	defb 067h,080h,020h	; 5db5
	defb 057h,000h,020h	; 5db8
	defb 0afh,000h,000h	; 5dbb
	defb 0cdh,000h,000h	; 5dbe
	defb 0abh,000h,000h	; 5dc1
	defb 0deh,000h,000h	; 5dc4
	defb 0aeh,000h,000h	; 5dc7
	defb 080h,080h,080h	; 5dca
	defb 080h,080h,080h	; 5dcd
	defb 080h,080h,080h	; 5dd0
	defb 080h,080h,080h	; 5dd3

; ----------------------------------------------------------------------
; DATOS pieza_22: Pieza 22: 3x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5dd6..0x5e5f  (137 bytes)
DATA_pieza_22:
	defb 053h,003h	; 5dd6
	defb 000h,000h,0ceh	; 5dd8
	defb 000h,000h,09eh	; 5ddb
	defb 000h,000h,0dch	; 5dde
	defb 000h,000h,0bch	; 5de1
	defb 002h,000h,07ch	; 5de4
	defb 094h,040h,03ch	; 5de7
	defb 059h,080h,078h	; 5dea
	defb 06ah,0c0h,0b8h	; 5ded
	defb 0b7h,001h,068h	; 5df0
	defb 07fh,0c0h,0d8h	; 5df3
	defb 0ffh,0b5h,0ech	; 5df6
	defb 06fh,0ebh,09ch	; 5df9
	defb 0ffh,0ffh,0bch	; 5dfc
	defb 06bh,0ffh,05ch	; 5dff
	defb 0f5h,07eh,0bch	; 5e02
	defb 0ebh,0feh,05ch	; 5e05
	defb 0e5h,09eh,02eh	; 5e08
	defb 0f0h,0ffh,04eh	; 5e0b
	defb 0f5h,07fh,01ah	; 5e0e
	defb 0f0h,09eh,05ch	; 5e11
	defb 0f8h,03eh,0b8h	; 5e14
	defb 079h,07eh,05ch	; 5e17
	defb 0f8h,0eeh,0b8h	; 5e1a
	defb 079h,0deh,074h	; 5e1d
	defb 07ah,0feh,0b8h	; 5e20
	defb 0fdh,0feh,070h	; 5e23
	defb 0fbh,07ch,0f8h	; 5e26
	defb 07dh,0fdh,068h	; 5e29
	defb 0ffh,0f4h,0f0h	; 5e2c
	defb 0ffh,0f9h,0f0h	; 5e2f
	defb 07bh,0ebh,0d0h	; 5e32
	defb 07bh,0c7h,0d0h	; 5e35
	defb 0b7h,0f7h,0a0h	; 5e38
	defb 07fh,0edh,0a0h	; 5e3b
	defb 0bfh,07fh,0c0h	; 5e3e
	defb 07bh,03fh,0c0h	; 5e41
	defb 0bah,0adh,080h	; 5e44
	defb 07eh,00bh,080h	; 5e47
	defb 075h,013h,000h	; 5e4a
	defb 0aah,001h,000h	; 5e4d
	defb 021h,021h,080h	; 5e50
	defb 080h,080h,080h	; 5e53
	defb 080h,080h,080h	; 5e56
	defb 080h,080h,080h	; 5e59
	defb 080h,080h,080h	; 5e5c

; ----------------------------------------------------------------------
; DATOS pieza_23: Pieza 23: 5x4 casillas, solida. Tamano y tipo, 32 lineas de
;   dibujo y 4 de colores
;   0x5e5f..0x5f15  (182 bytes)
DATA_pieza_23:
	defb 045h,003h	; 5e5f
	defb 0aah,0a1h,000h,000h,000h	; 5e61
	defb 045h,0d5h,000h,000h,000h	; 5e66
	defb 0ebh,0f3h,000h,000h,000h	; 5e6b
	defb 071h,0e6h,000h,000h,000h	; 5e70
	defb 0e7h,0eah,000h,000h,000h	; 5e75
	defb 0efh,0f4h,000h,000h,000h	; 5e7a
	defb 03ch,0e8h,000h,000h,000h	; 5e7f
	defb 019h,06eh,000h,000h,000h	; 5e84
	defb 05bh,07eh,000h,000h,000h	; 5e89
	defb 030h,0bfh,000h,000h,000h	; 5e8e
	defb 077h,06fh,000h,000h,000h	; 5e93
	defb 0ffh,01fh,000h,000h,000h	; 5e98
	defb 0bch,05fh,000h,000h,000h	; 5e9d
	defb 07ch,03fh,000h,000h,000h	; 5ea2
	defb 055h,05eh,000h,000h,000h	; 5ea7
	defb 054h,0bch,000h,000h,000h	; 5eac
	defb 011h,07ah,000h,000h,000h	; 5eb1
	defb 010h,0fch,000h,000h,000h	; 5eb6
	defb 000h,07ch,000h,000h,000h	; 5ebb
	defb 000h,0bch,011h,000h,000h	; 5ec0
	defb 000h,05eh,022h,000h,000h	; 5ec5
	defb 000h,03ah,0a3h,000h,000h	; 5eca
	defb 000h,058h,096h,000h,000h	; 5ecf
	defb 000h,038h,0dah,000h,000h	; 5ed4
	defb 000h,01dh,025h,000h,000h	; 5ed9
	defb 000h,03ah,0aah,040h,000h	; 5ede
	defb 000h,03fh,051h,030h,000h	; 5ee3
	defb 000h,03eh,088h,0f8h,000h	; 5ee8
	defb 000h,01fh,0dbh,0f8h,000h	; 5eed
	defb 000h,01fh,0beh,0f4h,000h	; 5ef2
	defb 000h,015h,0ffh,05dh,000h	; 5ef7
	defb 000h,011h,0f5h,03fh,000h	; 5efc
	defb 080h,080h,0e1h,0e1h,0e1h	; 5f01
	defb 080h,080h,0e1h,0e1h,0e1h	; 5f06
	defb 080h,080h,021h,0e1h,0e1h	; 5f0b
	defb 080h,080h,080h,080h,0e1h	; 5f10

; ----------------------------------------------------------------------
; DATOS pieza_24: Pieza 24: 3x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5f15..0x5f9e  (137 bytes)
DATA_pieza_24:
	defb 053h,003h	; 5f15
	defb 0a5h,07fh,040h	; 5f17
	defb 081h,03bh,0c0h	; 5f1a
	defb 080h,077h,0d0h	; 5f1d
	defb 00ah,0fbh,0e8h	; 5f20
	defb 015h,075h,0e8h	; 5f23
	defb 02ah,0f2h,0d0h	; 5f26
	defb 015h,0f8h,0eah	; 5f29
	defb 03ah,0fdh,0dah	; 5f2c
	defb 075h,0fch,0eeh	; 5f2f
	defb 02ah,0feh,0d7h	; 5f32
	defb 075h,07dh,067h	; 5f35
	defb 07ah,0fch,0f3h	; 5f38
	defb 075h,0ffh,06bh	; 5f3b
	defb 07ah,0feh,0f7h	; 5f3e
	defb 07ch,07fh,07bh	; 5f41
	defb 07ah,0ffh,0dfh	; 5f44
	defb 07dh,07fh,0bbh	; 5f47
	defb 07ah,03fh,0ffh	; 5f4a
	defb 07dh,057h,0ffh	; 5f4d
	defb 03eh,0bbh,0ffh	; 5f50
	defb 03dh,05fh,0ffh	; 5f53
	defb 03eh,0bfh,0f3h	; 5f56
	defb 03fh,04fh,0c9h	; 5f59
	defb 02eh,0bfh,0d6h	; 5f5c
	defb 02fh,04fh,0aah	; 5f5f
	defb 00fh,09fh,056h	; 5f62
	defb 02fh,0cfh,0aeh	; 5f65
	defb 00bh,05fh,054h	; 5f68
	defb 003h,0beh,0beh	; 5f6b
	defb 001h,0dfh,05ah	; 5f6e
	defb 001h,0feh,0bah	; 5f71
	defb 000h,0ffh,058h	; 5f74
	defb 000h,07fh,0b8h	; 5f77
	defb 000h,07fh,078h	; 5f7a
	defb 000h,03fh,0a8h	; 5f7d
	defb 000h,03fh,068h	; 5f80
	defb 000h,017h,0a0h	; 5f83
	defb 000h,017h,0a0h	; 5f86
	defb 000h,005h,0a0h	; 5f89
	defb 000h,000h,0c0h	; 5f8c
	defb 080h,080h,080h	; 5f8f
	defb 080h,080h,080h	; 5f92
	defb 080h,080h,080h	; 5f95
	defb 080h,080h,080h	; 5f98
	defb 070h,080h,080h	; 5f9b

; ----------------------------------------------------------------------
; DATOS pieza_25: Pieza 25: 3x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x5f9e..0x6027  (137 bytes)
DATA_pieza_25:
	defb 053h,003h	; 5f9e
	defb 001h,0e0h,000h	; 5fa0
	defb 000h,0d0h,000h	; 5fa3
	defb 001h,0a8h,000h	; 5fa6
	defb 003h,0fch,000h	; 5fa9
	defb 007h,064h,000h	; 5fac
	defb 007h,0f2h,000h	; 5faf
	defb 005h,0ebh,000h	; 5fb2
	defb 00eh,0f5h,000h	; 5fb5
	defb 009h,07ah,080h	; 5fb8
	defb 01ah,0bch,0c0h	; 5fbb
	defb 019h,07eh,060h	; 5fbe
	defb 00ah,09dh,078h	; 5fc1
	defb 01dh,05eh,0b4h	; 5fc4
	defb 02eh,0bfh,0fah	; 5fc7
	defb 03dh,05fh,074h	; 5fca
	defb 03eh,0afh,0eah	; 5fcd
	defb 036h,04fh,0f3h	; 5fd0
	defb 03fh,0a7h,0efh	; 5fd3
	defb 07fh,057h,0d5h	; 5fd6
	defb 07fh,0afh,0efh	; 5fd9
	defb 07bh,09fh,0ddh	; 5fdc
	defb 077h,02fh,0fdh	; 5fdf
	defb 063h,05fh,0bdh	; 5fe2
	defb 057h,0bfh,0dch	; 5fe5
	defb 073h,05fh,0fch	; 5fe8
	defb 03fh,09fh,0f8h	; 5feb
	defb 07fh,03eh,0fch	; 5fee
	defb 03eh,0bdh,0e8h	; 5ff1
	defb 05fh,07dh,0f8h	; 5ff4
	defb 03eh,0fah,0e8h	; 5ff7
	defb 05fh,075h,0e0h	; 5ffa
	defb 03fh,0fbh,0e0h	; 5ffd
	defb 05fh,0f5h,0e0h	; 6000
	defb 03fh,04bh,0e0h	; 6003
	defb 01eh,0d5h,0a0h	; 6006
	defb 037h,0abh,0a0h	; 6009
	defb 01eh,053h,080h	; 600c
	defb 03fh,02fh,080h	; 600f
	defb 01ah,057h,080h	; 6012
	defb 02ch,0efh,000h	; 6015
	defb 080h,080h,0e1h	; 6018
	defb 080h,080h,080h	; 601b
	defb 080h,080h,080h	; 601e
	defb 080h,080h,080h	; 6021
	defb 080h,080h,080h	; 6024

; ----------------------------------------------------------------------
; DATOS pieza_26: Pieza 26: 1x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x6027..0x6032  (11 bytes)
DATA_pieza_26:
	defb 011h,003h	; 6027
	defb 000h	; 6029
	defb 000h	; 602a
	defb 000h	; 602b
	defb 000h	; 602c
	defb 000h	; 602d
	defb 000h	; 602e
	defb 000h	; 602f
	defb 000h	; 6030
	defb 080h	; 6031

; ----------------------------------------------------------------------
; DATOS pieza_27: Pieza 27: 1x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x6032..0x603d  (11 bytes)
DATA_pieza_27:
	defb 011h,003h	; 6032
	defb 0aah	; 6034
	defb 055h	; 6035
	defb 0aah	; 6036
	defb 055h	; 6037
	defb 0aah	; 6038
	defb 055h	; 6039
	defb 0aah	; 603a
	defb 055h	; 603b
	defb 080h	; 603c

; ----------------------------------------------------------------------
; DATOS pieza_28: Pieza 28: 5x1 casillas, de fondo. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x603d..0x606c  (47 bytes)
DATA_pieza_28:
	defb 015h,000h	; 603d
	defb 000h,000h,003h,000h,000h	; 603f
	defb 000h,000h,001h,000h,000h	; 6044
	defb 000h,000h,011h,080h,000h	; 6049
	defb 000h,001h,008h,090h,000h	; 604e
	defb 000h,004h,099h,010h,000h	; 6053
	defb 081h,008h,092h,030h,000h	; 6058
	defb 0c6h,04dh,0adh,055h,008h	; 605d
	defb 0adh,033h,000h,003h,01ah	; 6062
	defb 020h,020h,020h,020h,020h	; 6067

; ----------------------------------------------------------------------
; DATOS pieza_29: Pieza 29: 7x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x606c..0x60ec  (128 bytes)
DATA_pieza_29:
	defb 027h,003h	; 606c
	defb 000h,000h,000h,0ffh,0d8h,000h,000h	; 606e
	defb 000h,07fh,0ffh,0feh,0feh,00eh,000h	; 6075
	defb 003h,0ffh,0ffh,0ffh,0efh,09fh,0c0h	; 607c
	defb 00fh,0dbh,0ffh,0ffh,0a9h,0c3h,0f0h	; 6083
	defb 01dh,02fh,0a3h,0cbh,0d5h,079h,078h	; 608a
	defb 012h,09fh,006h,002h,0ffh,0ffh,0dch	; 6091
	defb 020h,0feh,088h,050h,03fh,0ffh,0eeh	; 6098
	defb 001h,0ffh,002h,0aah,00fh,0cah,0feh	; 609f
	defb 047h,09ah,085h,07dh,07fh,015h,07eh	; 60a6
	defb 04ch,045h,0abh,0ffh,0feh,0aah,09fh	; 60ad
	defb 06ah,0abh,057h,0feh,09eh,055h,04fh	; 60b4
	defb 079h,054h,0bfh,0d5h,027h,02ah,0afh	; 60bb
	defb 06ah,0aah,075h,02ah,00fh,0d5h,05fh	; 60c2
	defb 055h,055h,012h,090h,03dh,06ah,0aeh	; 60c9
	defb 04ah,0aah,0a8h,001h,0eah,0b9h,05eh	; 60d0
	defb 055h,055h,055h,057h,055h,046h,038h	; 60d7
	defb 080h,080h,080h,080h,080h,080h,080h	; 60de
	defb 080h,080h,080h,080h,080h,080h,080h	; 60e5

; ----------------------------------------------------------------------
; DATOS pieza_30: Pieza 30: 1x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x60ec..0x611b  (47 bytes)
DATA_pieza_30:
	defb 051h,003h	; 60ec
	defb 06ah	; 60ee
	defb 055h	; 60ef
	defb 06ah	; 60f0
	defb 075h	; 60f1
	defb 06ah	; 60f2
	defb 065h	; 60f3
	defb 02ah	; 60f4
	defb 035h	; 60f5
	defb 03ah	; 60f6
	defb 03dh	; 60f7
	defb 02ah	; 60f8
	defb 035h	; 60f9
	defb 032h	; 60fa
	defb 025h	; 60fb
	defb 022h	; 60fc
	defb 005h	; 60fd
	defb 032h	; 60fe
	defb 025h	; 60ff
	defb 012h	; 6100
	defb 011h	; 6101
	defb 01ah	; 6102
	defb 00dh	; 6103
	defb 00ah	; 6104
	defb 019h	; 6105
	defb 01ch	; 6106
	defb 03dh	; 6107
	defb 03eh	; 6108
	defb 03dh	; 6109
	defb 01ch	; 610a
	defb 029h	; 610b
	defb 05ah	; 610c
	defb 01dh	; 610d
	defb 072h	; 610e
	defb 015h	; 610f
	defb 07ah	; 6110
	defb 01dh	; 6111
	defb 03ah	; 6112
	defb 00dh	; 6113
	defb 03ah	; 6114
	defb 015h	; 6115
	defb 080h	; 6116
	defb 080h	; 6117
	defb 080h	; 6118
	defb 080h	; 6119
	defb 080h	; 611a

; ----------------------------------------------------------------------
; DATOS pieza_31: Pieza 31: 1x5 casillas, solida. Tamano y tipo, 40 lineas de
;   dibujo y 5 de colores
;   0x611b..0x614a  (47 bytes)
DATA_pieza_31:
	defb 051h,003h	; 611b
	defb 0b4h	; 611d
	defb 078h	; 611e
	defb 0b0h	; 611f
	defb 058h	; 6120
	defb 09ch	; 6121
	defb 03ch	; 6122
	defb 0beh	; 6123
	defb 07ah	; 6124
	defb 0bah	; 6125
	defb 039h	; 6126
	defb 099h	; 6127
	defb 059h	; 6128
	defb 0adh	; 6129
	defb 055h	; 612a
	defb 0aah	; 612b
	defb 05eh	; 612c
	defb 0ach	; 612d
	defb 054h	; 612e
	defb 0a4h	; 612f
	defb 056h	; 6130
	defb 0aeh	; 6131
	defb 056h	; 6132
	defb 0aah	; 6133
	defb 04ah	; 6134
	defb 0b4h	; 6135
	defb 05ah	; 6136
	defb 0aah	; 6137
	defb 04ch	; 6138
	defb 0ach	; 6139
	defb 04ah	; 613a
	defb 09eh	; 613b
	defb 05ch	; 613c
	defb 0aeh	; 613d
	defb 05eh	; 613e
	defb 0bch	; 613f
	defb 05ch	; 6140
	defb 08ch	; 6141
	defb 038h	; 6142
	defb 0a8h	; 6143
	defb 050h	; 6144
	defb 080h	; 6145
	defb 080h	; 6146
	defb 080h	; 6147
	defb 080h	; 6148
	defb 080h	; 6149

; ----------------------------------------------------------------------
; DATOS pieza_32: Pieza 32: 2x6 casillas, solida. Tamano y tipo, 48 lineas de
;   dibujo y 6 de colores
;   0x614a..0x61b8  (110 bytes)
DATA_pieza_32:
	defb 062h,003h	; 614a
	defb 032h,0aah	; 614c
	defb 035h,055h	; 614e
	defb 06ah,0aah	; 6150
	defb 065h,055h	; 6152
	defb 06ah,0aah	; 6154
	defb 075h,055h	; 6156
	defb 06ah,0aah	; 6158
	defb 075h,055h	; 615a
	defb 02ah,08ah	; 615c
	defb 035h,025h	; 615e
	defb 032h,04ah	; 6160
	defb 035h,065h	; 6162
	defb 01ah,0a2h	; 6164
	defb 014h,0d5h	; 6166
	defb 00ah,0e2h	; 6168
	defb 00dh,0b1h	; 616a
	defb 006h,0eah	; 616c
	defb 005h,071h	; 616e
	defb 002h,0d8h	; 6170
	defb 000h,00ch	; 6172
	defb 000h,0bah	; 6174
	defb 001h,07ch	; 6176
	defb 000h,0bch	; 6178
	defb 001h,032h	; 617a
	defb 003h,0fch	; 617c
	defb 002h,07dh	; 617e
	defb 001h,0feh	; 6180
	defb 002h,0fdh	; 6182
	defb 001h,0bch	; 6184
	defb 002h,07dh	; 6186
	defb 001h,07eh	; 6188
	defb 000h,09dh	; 618a
	defb 001h,074h	; 618c
	defb 000h,09dh	; 618e
	defb 000h,06eh	; 6190
	defb 000h,0fdh	; 6192
	defb 000h,07eh	; 6194
	defb 000h,02eh	; 6196
	defb 000h,05ch	; 6198
	defb 000h,039h	; 619a
	defb 000h,03ch	; 619c
	defb 000h,019h	; 619e
	defb 000h,014h	; 61a0
	defb 03eh,019h	; 61a2
	defb 07dh,032h	; 61a4
	defb 0f0h,028h	; 61a6
	defb 0aah,072h	; 61a8
	defb 094h,0a8h	; 61aa
	defb 080h,080h	; 61ac
	defb 080h,080h	; 61ae
	defb 081h,080h	; 61b0
	defb 081h,080h	; 61b2
	defb 081h,080h	; 61b4
	defb 080h,080h	; 61b6

; ----------------------------------------------------------------------
; DATOS pieza_33: Pieza 33: 2x6 casillas, solida. Tamano y tipo, 48 lineas de
;   dibujo y 6 de colores
;   0x61b8..0x6226  (110 bytes)
DATA_pieza_33:
	defb 062h,003h	; 61b8
	defb 0aah,060h	; 61ba
	defb 055h,060h	; 61bc
	defb 0aah,0c0h	; 61be
	defb 055h,0c0h	; 61c0
	defb 0aah,0c0h	; 61c2
	defb 055h,060h	; 61c4
	defb 0aah,060h	; 61c6
	defb 055h,020h	; 61c8
	defb 0abh,010h	; 61ca
	defb 056h,010h	; 61cc
	defb 0aah,038h	; 61ce
	defb 052h,058h	; 61d0
	defb 0aeh,028h	; 61d2
	defb 044h,01ch	; 61d4
	defb 0a8h,02ch	; 61d6
	defb 058h,09eh	; 61d8
	defb 0b2h,06eh	; 61da
	defb 051h,0beh	; 61dc
	defb 0a0h,07eh	; 61de
	defb 055h,096h	; 61e0
	defb 0aah,07eh	; 61e2
	defb 055h,09ch	; 61e4
	defb 0ach,07ch	; 61e6
	defb 056h,0b8h	; 61e8
	defb 0aah,058h	; 61ea
	defb 056h,070h	; 61ec
	defb 0aah,0b0h	; 61ee
	defb 056h,0e0h	; 61f0
	defb 0aah,080h	; 61f2
	defb 056h,000h	; 61f4
	defb 0ach,000h	; 61f6
	defb 054h,000h	; 61f8
	defb 0a8h,000h	; 61fa
	defb 048h,000h	; 61fc
	defb 0b0h,000h	; 61fe
	defb 020h,000h	; 6200
	defb 0a0h,000h	; 6202
	defb 060h,000h	; 6204
	defb 0a0h,000h	; 6206
	defb 060h,000h	; 6208
	defb 0a0h,000h	; 620a
	defb 060h,000h	; 620c
	defb 0c0h,000h	; 620e
	defb 040h,000h	; 6210
	defb 0c0h,000h	; 6212
	defb 060h,000h	; 6214
	defb 0b0h,000h	; 6216
	defb 050h,000h	; 6218
	defb 080h,080h	; 621a
	defb 080h,080h	; 621c
	defb 080h,080h	; 621e
	defb 080h,080h	; 6220
	defb 080h,0f1h	; 6222
	defb 080h,0f1h	; 6224

; ----------------------------------------------------------------------
; DATOS pieza_34: Pieza 34: 3x3 casillas, solida. Tamano y tipo, 24 lineas de
;   dibujo y 3 de colores
;   0x6226..0x6279  (83 bytes)
DATA_pieza_34:
	defb 033h,003h	; 6226
	defb 000h,000h,000h	; 6228
	defb 000h,020h,000h	; 622b
	defb 000h,010h,000h	; 622e
	defb 000h,018h,000h	; 6231
	defb 000h,018h,000h	; 6234
	defb 000h,03ch,000h	; 6237
	defb 000h,07eh,000h	; 623a
	defb 000h,07eh,000h	; 623d
	defb 000h,010h,000h	; 6240
	defb 000h,008h,000h	; 6243
	defb 000h,00ch,000h	; 6246
	defb 001h,00ch,080h	; 6249
	defb 001h,01eh,080h	; 624c
	defb 001h,01eh,080h	; 624f
	defb 000h,03ch,000h	; 6252
	defb 000h,03ch,000h	; 6255
	defb 000h,07eh,000h	; 6258
	defb 000h,02ah,000h	; 625b
	defb 000h,01eh,000h	; 625e
	defb 000h,01ch,000h	; 6261
	defb 000h,038h,000h	; 6264
	defb 000h,034h,000h	; 6267
	defb 000h,038h,000h	; 626a
	defb 000h,018h,000h	; 626d
	defb 081h,080h,081h	; 6270
	defb 081h,0b8h,081h	; 6273
	defb 0e1h,090h,0e1h	; 6276

; ----------------------------------------------------------------------
; DATOS sobra_6279: Lo que sobra de la pieza anterior: era mas alta y le han
;   recortado la cabecera
;   0x6279..0x62af  (54 bytes)
DATA_sobra_6279:
	defb 000h,018h,000h,000h,014h,000h,000h,018h	; 6279  ........
	defb 000h,000h,01ch,000h,000h,018h,000h,000h	; 6281  ........
	defb 01ch,000h,000h,018h,000h,000h,01ch,000h	; 6289  ........
	defb 000h,018h,000h,000h,00ch,000h,000h,000h	; 6291  ........
	defb 000h,000h,000h,000h,000h,000h,000h,042h	; 6299  .......B
	defb 042h,042h,042h,056h,042h,042h,056h,042h	; 62a1  BBBVBBVB
	defb 005h,045h,005h,042h,045h,042h	; 62a9

; ----------------------------------------------------------------------
; DATOS pieza_35: Pieza 35: 1x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x62af..0x62ba  (11 bytes)
DATA_pieza_35:
	defb 011h,003h	; 62af
	defb 03ch	; 62b1
	defb 076h	; 62b2
	defb 0f7h	; 62b3
	defb 0c3h	; 62b4
	defb 0d3h	; 62b5
	defb 062h	; 62b6
	defb 034h	; 62b7
	defb 010h	; 62b8
	defb 090h	; 62b9

; ----------------------------------------------------------------------
; DATOS pieza_36: Pieza 36: 1x1 casillas, escala. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x62ba..0x62c5  (11 bytes)
DATA_pieza_36:
	defb 011h,001h	; 62ba
	defb 010h	; 62bc
	defb 034h	; 62bd
	defb 018h	; 62be
	defb 050h	; 62bf
	defb 028h	; 62c0
	defb 010h	; 62c1
	defb 034h	; 62c2
	defb 018h	; 62c3
	defb 020h	; 62c4

; ----------------------------------------------------------------------
; DATOS pieza_37: Pieza 37: 1x1 casillas, escala. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x62c5..0x62d0  (11 bytes)
DATA_pieza_37:
	defb 011h,001h	; 62c5
	defb 010h	; 62c7
	defb 034h	; 62c8
	defb 018h	; 62c9
	defb 010h	; 62ca
	defb 028h	; 62cb
	defb 018h	; 62cc
	defb 012h	; 62cd
	defb 00ch	; 62ce
	defb 020h	; 62cf

; ----------------------------------------------------------------------
; DATOS pieza_39: Pieza 39: 4x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x62d0..0x62f6  (38 bytes)
DATA_pieza_39:
	defb 014h,003h	; 62d0
	defb 07fh,0ffh,0ffh,0ffh	; 62d2
	defb 02bh,077h,0cfh,0a5h	; 62d6
	defb 05eh,0ffh,0bfh,0deh	; 62da
	defb 03fh,0ffh,0ffh,0ffh	; 62de
	defb 03fh,0bbh,0ffh,0feh	; 62e2
	defb 06ch,01fh,0fdh,07fh	; 62e6
	defb 03ah,0aah,0a0h,08eh	; 62ea
	defb 055h,055h,055h,055h	; 62ee
	defb 0e0h,0f0h,0f0h,0f0h	; 62f2

; ----------------------------------------------------------------------
; DATOS pieza_40: Pieza 40: 3x4 casillas, solida. Tamano y tipo, 32 lineas de
;   dibujo y 4 de colores
;   0x62f6..0x6364  (110 bytes)
DATA_pieza_40:
	defb 043h,003h	; 62f6
	defb 055h,055h,055h	; 62f8
	defb 02ah,08eh,0a8h	; 62fb
	defb 051h,0fbh,0fdh	; 62fe
	defb 074h,0ffh,0f6h	; 6301
	defb 039h,07fh,0fdh	; 6304
	defb 07eh,0ffh,0fah	; 6307
	defb 03fh,07fh,0ffh	; 630a
	defb 07fh,0dfh,0feh	; 630d
	defb 03fh,0ffh,0fdh	; 6310
	defb 07fh,0ffh,0fah	; 6313
	defb 037h,0ffh,0ddh	; 6316
	defb 06fh,0ffh,0beh	; 6319
	defb 02eh,0ffh,0edh	; 631c
	defb 057h,0aah,05ah	; 631f
	defb 04dh,040h,0a5h	; 6322
	defb 000h,000h,002h	; 6325
	defb 055h,055h,055h	; 6328
	defb 02ah,002h,0aah	; 632b
	defb 052h,085h,0f5h	; 632e
	defb 03bh,04ah,0ffh	; 6331
	defb 05fh,095h,0ffh	; 6334
	defb 03fh,08fh,0ffh	; 6337
	defb 07fh,0d7h,0bfh	; 633a
	defb 03fh,08fh,0ffh	; 633d
	defb 07eh,0dfh,0dfh	; 6340
	defb 03fh,0cfh,0afh	; 6343
	defb 05bh,09fh,05fh	; 6346
	defb 03dh,04fh,037h	; 6349
	defb 05ch,09ah,09dh	; 634c
	defb 028h,005h,02ah	; 634f
	defb 000h,000h,001h	; 6352
	defb 02ah,0aah,0aah	; 6355
	defb 0f0h,0f0h,0e0h	; 6358
	defb 0f0h,0f0h,0e0h	; 635b
	defb 0f0h,0e0h,0f0h	; 635e
	defb 0f0h,0e0h,0f0h	; 6361

; ----------------------------------------------------------------------
; DATOS pieza_41: Pieza 41: 3x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x6364..0x639c  (56 bytes)
DATA_pieza_41:
	defb 023h,003h	; 6364
	defb 0ffh,0ffh,0ffh	; 6366
	defb 0aah,0aah,0aah	; 6369
	defb 051h,07bh,075h	; 636c
	defb 0b5h,0ffh,0feh	; 636f
	defb 07bh,0fbh,0fdh	; 6372
	defb 0bdh,0f7h,07eh	; 6375
	defb 07fh,07fh,0f9h	; 6378
	defb 0bbh,0ffh,0fch	; 637b
	defb 07fh,0ffh,0f9h	; 637e
	defb 0bfh,0bfh,0fah	; 6381
	defb 07fh,05fh,0fdh	; 6384
	defb 0bfh,01bh,0dah	; 6387
	defb 05dh,0aeh,0a5h	; 638a
	defb 0beh,055h,018h	; 638d
	defb 055h,000h,001h	; 6390
	defb 0aah,0aah,0aah	; 6393
	defb 0e0h,0f0h,0f0h	; 6396
	defb 0e0h,0f0h,0f0h	; 6399

; ----------------------------------------------------------------------
; DATOS sobra_639c: Lo que sobra de la pieza anterior: era mas alta y le han
;   recortado la cabecera
;   0x639c..0x63c0  (36 bytes)
DATA_sobra_639c:
	defb 023h,003h,07fh,0ffh,0ffh,02ah,0aah,0a6h	; 639c  #....*..
	defb 051h,07bh,06ch,015h,0ffh,0f8h,05bh,0fbh	; 63a4  Q{l...[.
	defb 0b0h,03dh,0f7h,060h,07fh,07fh,0c0h,03bh	; 63ac  .=.`...;
	defb 0fdh,080h,05fh,0fbh,000h,03fh,0a6h,000h	; 63b4  .._..?..
	defb 05fh,04ch,000h,03fh	; 63bc

; ----------------------------------------------------------------------
; DATOS pieza_42: Pieza 42: 8x1 casillas, de fondo. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x63c0..0x640a  (74 bytes)
DATA_pieza_42:
	defb 018h,000h	; 63c0
	defb 06dh,0b0h,000h,01eh,060h,000h,054h,0c0h	; 63c2  m...`.T.
	defb 000h,02ah,080h,000h,0e0h,0f0h,0f0h,0e0h	; 63ca  .*......
	defb 0f0h,0f0h,043h,000h,000h,000h,000h,005h	; 63d2  ..C.....
	defb 055h,000h,00eh,0aeh,080h,00fh,07fh,008h	; 63da  U.......
	defb 00fh,0feh,084h,00fh,0ffh,04ch,00fh,0feh	; 63e2  .....L..
	defb 098h,00fh,0fch,0f0h,00fh,0f7h,0c0h,00fh	; 63ea  ........
	defb 09eh,000h,00eh,0f8h,000h,00fh,0c5h,000h	; 63f2  ........
	defb 007h,01eh,080h,00ch,05fh,040h,019h,07eh	; 63fa  ...._@.~
	defb 080h,035h,07fh,040h,06bh,0feh,080h,047h	; 6402  .5.@k..G

; ----------------------------------------------------------------------
; DATOS pieza_43 (tramo): Pieza 43: 3x4 casillas, de fondo. Tamano y tipo, 32
;   lineas de dibujo y 4 de colores
;   0x640a..0x6442  (56 bytes)  de 0x63d4..0x6442 (110 bytes)
DATA_pieza_43_640A:
	defb 0ffh,008h	; 640a
	defb 02fh,0feh,038h	; 640c
	defb 017h,0fdh,0f0h	; 640f
	defb 00fh,0e7h,0c0h	; 6412
	defb 00fh,09eh,000h	; 6415
	defb 00fh,078h,000h	; 6418
	defb 00dh,0e0h,080h	; 641b
	defb 00bh,0c5h,040h	; 641e
	defb 007h,00ah,080h	; 6421
	defb 00ch,057h,040h	; 6424
	defb 018h,03eh,080h	; 6427
	defb 011h,07fh,000h	; 642a
	defb 00ah,0eah,000h	; 642d
	defb 004h,050h,000h	; 6430
	defb 000h,000h,000h	; 6433
	defb 0e0h,0e0h,0e0h	; 6436
	defb 0e0h,0f0h,0e0h	; 6439
	defb 0e0h,0f0h,0e0h	; 643c
	defb 0e0h,0f0h,0e0h	; 643f

; ----------------------------------------------------------------------
; DATOS pieza_44: Pieza 44: 3x5 casillas, de fondo. Tamano y tipo, 40 lineas
;   de dibujo y 5 de colores
;   0x6442..0x64cb  (137 bytes)
DATA_pieza_44:
	defb 053h,000h	; 6442
	defb 005h,050h,000h	; 6444
	defb 00bh,0eah,000h	; 6447
	defb 007h,0fdh,000h	; 644a
	defb 00fh,0feh,080h	; 644d
	defb 00fh,0fdh,040h	; 6450
	defb 00fh,0feh,088h	; 6453
	defb 00fh,0fdh,018h	; 6456
	defb 00fh,0fch,0f0h	; 6459
	defb 00fh,0f7h,0c0h	; 645c
	defb 00fh,09eh,000h	; 645f
	defb 006h,0f9h,000h	; 6462
	defb 00bh,0c0h,000h	; 6465
	defb 007h,005h,000h	; 6468
	defb 01ch,05eh,088h	; 646b
	defb 038h,0bdh,004h	; 646e
	defb 075h,07eh,082h	; 6471
	defb 06ah,0fdh,04eh	; 6474
	defb 02dh,0feh,09ch	; 6477
	defb 00ah,0ffh,078h	; 647a
	defb 00dh,0fdh,0e0h	; 647d
	defb 00eh,0e7h,0c0h	; 6480
	defb 00fh,09eh,000h	; 6483
	defb 00fh,078h,000h	; 6486
	defb 00dh,0e1h,000h	; 6489
	defb 00bh,0c2h,000h	; 648c
	defb 007h,015h,040h	; 648f
	defb 00ch,02eh,000h	; 6492
	defb 019h,05dh,040h	; 6495
	defb 030h,0feh,080h	; 6498
	defb 065h,0fdh,040h	; 649b
	defb 04bh,0feh,080h	; 649e
	defb 02fh,0fdh,040h	; 64a1
	defb 00fh,0fah,000h	; 64a4
	defb 00fh,075h,040h	; 64a7
	defb 00ah,0b8h,000h	; 64aa
	defb 005h,055h,000h	; 64ad
	defb 00ah,020h,000h	; 64b0
	defb 000h,014h,000h	; 64b3
	defb 000h,000h,000h	; 64b6
	defb 000h,000h,000h	; 64b9
	defb 0e0h,0f0h,0e0h	; 64bc
	defb 0e0h,0f0h,0e0h	; 64bf
	defb 0e0h,0f0h,0e0h	; 64c2
	defb 0e0h,0e0h,0e0h	; 64c5
	defb 0e0h,0e0h,0e0h	; 64c8

; ----------------------------------------------------------------------
; DATOS pieza_45: Pieza 45: 4x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x64cb..0x6515  (74 bytes)
DATA_pieza_45:
	defb 024h,003h	; 64cb
	defb 0ffh,0ffh,0ffh,0ffh	; 64cd
	defb 055h,055h,055h,055h	; 64d1
	defb 0ffh,0ffh,0ffh,0ffh	; 64d5
	defb 0aah,0aah,0aah,0aah	; 64d9
	defb 055h,055h,055h,055h	; 64dd
	defb 000h,000h,000h,000h	; 64e1
	defb 055h,055h,055h,055h	; 64e5
	defb 000h,000h,000h,000h	; 64e9
	defb 0ffh,0ffh,0ffh,0ffh	; 64ed
	defb 055h,055h,055h,055h	; 64f1
	defb 0ffh,0ffh,0ffh,0ffh	; 64f5
	defb 055h,055h,055h,055h	; 64f9
	defb 0aah,0aah,0aah,0aah	; 64fd
	defb 055h,055h,055h,055h	; 6501
	defb 000h,000h,000h,000h	; 6505
	defb 055h,055h,055h,055h	; 6509
	defb 074h,074h,074h,074h	; 650d
	defb 050h,050h,050h,050h	; 6511

; ----------------------------------------------------------------------
; DATOS pieza_46: Pieza 46: 5x2 casillas, mortal. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x6515..0x6571  (92 bytes)
DATA_pieza_46:
	defb 025h,0b0h	; 6515
	defb 000h,000h,000h,000h,000h	; 6517
	defb 004h,000h,008h,000h,000h	; 651c
	defb 004h,000h,008h,020h,000h	; 6521
	defb 00ah,080h,01ch,020h,000h	; 6526
	defb 00ch,040h,014h,030h,040h	; 652b
	defb 018h,0a0h,02ah,030h,040h	; 6530
	defb 015h,078h,036h,018h,0e0h	; 6535
	defb 03ah,09fh,06bh,028h,0a0h	; 653a
	defb 034h,008h,055h,01dh,050h	; 653f
	defb 03ah,08ch,089h,08ch,030h	; 6544
	defb 075h,008h,014h,084h,058h	; 6549
	defb 06ah,054h,028h,0c2h,0a8h	; 654e
	defb 075h,008h,054h,042h,054h	; 6553
	defb 0eah,084h,0aah,0e2h,02ch	; 6558
	defb 051h,02ah,054h,067h,056h	; 655d
	defb 020h,084h,02ah,0a3h,02ah	; 6562
	defb 0b0h,080h,0b0h,0b0h,080h	; 6567
	defb 0b0h,0a0h,0b0h,080h,0b0h	; 656c

; ----------------------------------------------------------------------
; DATOS pieza_50: Pieza 50: 4x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x6571..0x65bb  (74 bytes)
DATA_pieza_50:
	defb 024h,003h	; 6571
	defb 000h,000h,000h,000h	; 6573
	defb 000h,000h,000h,000h	; 6577
	defb 055h,055h,055h,055h	; 657b
	defb 000h,000h,000h,000h	; 657f
	defb 099h,0aeh,073h,0adh	; 6583
	defb 0ddh,0dfh,03dh,0d3h	; 6587
	defb 0bah,0eeh,0ebh,0aeh	; 658b
	defb 055h,055h,055h,055h	; 658f
	defb 0aah,0aah,0aah,0aah	; 6593
	defb 055h,054h,0a5h,055h	; 6597
	defb 051h,012h,089h,044h	; 659b
	defb 088h,080h,040h,022h	; 659f
	defb 000h,000h,000h,000h	; 65a3
	defb 000h,000h,000h,000h	; 65a7
	defb 000h,000h,000h,000h	; 65ab
	defb 000h,000h,000h,000h	; 65af
	defb 080h,080h,080h,080h	; 65b3
	defb 021h,021h,021h,021h	; 65b7

; ----------------------------------------------------------------------
; DATOS pieza_51: Pieza 51: 1x1 casillas, solida. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x65bb..0x65c6  (11 bytes)
DATA_pieza_51:
	defb 011h,003h	; 65bb
	defb 055h	; 65bd
	defb 0ffh	; 65be
	defb 03fh	; 65bf
	defb 009h	; 65c0
	defb 005h	; 65c1
	defb 000h	; 65c2
	defb 000h	; 65c3
	defb 000h	; 65c4
	defb 080h	; 65c5

; ----------------------------------------------------------------------
; DATOS pieza_52: Pieza 52: 5x1 casillas, de fondo. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x65c6..0x65f5  (47 bytes)
DATA_pieza_52:
	defb 015h,000h	; 65c6
	defb 000h,000h,000h,000h,000h	; 65c8
	defb 000h,000h,000h,000h,000h	; 65cd
	defb 000h,000h,000h,007h,000h	; 65d2
	defb 000h,008h,000h,00bh,080h	; 65d7
	defb 000h,090h,007h,017h,0c0h	; 65dc
	defb 012h,091h,02fh,0cbh,0c0h	; 65e1
	defb 00ah,052h,05fh,0e5h,0e0h	; 65e6
	defb 02dh,06ah,0afh,0f2h,060h	; 65eb
	defb 020h,020h,0e0h,0e0h,0e0h	; 65f0

; ----------------------------------------------------------------------
; DATOS pieza_53: Pieza 53: 4x1 casillas, de fondo. Tamano y tipo, 8 lineas de
;   dibujo y 1 de colores
;   0x65f5..0x661b  (38 bytes)
DATA_pieza_53:
	defb 014h,000h	; 65f5
	defb 000h,000h,000h,000h	; 65f7
	defb 000h,000h,000h,000h	; 65fb
	defb 000h,000h,000h,000h	; 65ff
	defb 010h,004h,000h,000h	; 6603
	defb 008h,088h,021h,008h	; 6607
	defb 02bh,019h,045h,022h	; 660b
	defb 06ah,0cdh,069h,0aah	; 660f
	defb 0ddh,0b6h,0dah,0d6h	; 6613
	defb 020h,020h,020h,020h	; 6617

; ----------------------------------------------------------------------
; DATOS pieza_54: Pieza 54: 4x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x661b..0x6665  (74 bytes)
DATA_pieza_54:
	defb 024h,003h	; 661b
	defb 028h,00ah,080h,028h	; 661d
	defb 074h,057h,0d1h,0f4h	; 6621
	defb 0feh,0ffh,0fbh,0feh	; 6625
	defb 0ffh,0ffh,0ffh,0ffh	; 6629
	defb 0efh,0feh,0feh,0efh	; 662d
	defb 0adh,0d6h,056h,0abh	; 6631
	defb 0aah,0dah,094h,0a2h	; 6635
	defb 00ah,048h,004h,002h	; 6639
	defb 000h,000h,020h,000h	; 663d
	defb 0a4h,0a1h,022h,004h	; 6641
	defb 015h,015h,049h,055h	; 6645
	defb 0a2h,0a2h,0aah,026h	; 6649
	defb 0d1h,0f7h,04dh,073h	; 664d
	defb 082h,0a6h,09eh,069h	; 6651
	defb 000h,000h,000h,000h	; 6655
	defb 000h,000h,000h,000h	; 6659
	defb 020h,020h,020h,020h	; 665d
	defb 090h,090h,090h,090h	; 6661

; ----------------------------------------------------------------------
; DATOS pieza_55: Pieza 55: 5x3 casillas, de fondo. Tamano y tipo, 24 lineas
;   de dibujo y 3 de colores
;   0x6665..0x66ee  (137 bytes)
DATA_pieza_55:
	defb 035h,000h	; 6665
	defb 000h,000h,000h,000h,000h	; 6667
	defb 000h,000h,060h,000h,000h	; 666c
	defb 000h,000h,020h,000h,000h	; 6671
	defb 000h,000h,050h,000h,000h	; 6676
	defb 000h,000h,020h,000h,000h	; 667b
	defb 000h,002h,010h,040h,000h	; 6680
	defb 000h,001h,020h,0c0h,000h	; 6685
	defb 000h,001h,000h,080h,000h	; 668a
	defb 004h,000h,091h,00ch,000h	; 668f
	defb 000h,000h,0cbh,032h,000h	; 6694
	defb 022h,000h,09ah,070h,000h	; 6699
	defb 013h,002h,00ch,0e0h,000h	; 669e
	defb 012h,063h,044h,0c8h,000h	; 66a3
	defb 01ah,0e1h,00dh,050h,000h	; 66a8
	defb 018h,0c0h,000h,090h,000h	; 66ad
	defb 00dh,040h,0f4h,030h,048h	; 66b2
	defb 015h,093h,07ah,001h,090h	; 66b7
	defb 007h,016h,0ffh,03ch,0b0h	; 66bc
	defb 04bh,037h,0fch,06fh,020h	; 66c1
	defb 029h,0a2h,080h,095h,084h	; 66c6
	defb 035h,090h,012h,040h,0c8h	; 66cb
	defb 016h,0d4h,0bbh,00ch,009h	; 66d0
	defb 052h,0a9h,079h,096h,05bh	; 66d5
	defb 06bh,05bh,0fdh,02fh,076h	; 66da
	defb 0a0h,020h,080h,030h,0a0h	; 66df
	defb 020h,080h,020h,030h,020h	; 66e4
	defb 020h,030h,070h,020h,020h	; 66e9

; ----------------------------------------------------------------------
; DATOS pieza_56: Pieza 56: 3x2 casillas, de fondo. Tamano y tipo, 16 lineas
;   de dibujo y 2 de colores
;   0x66ee..0x6726  (56 bytes)
DATA_pieza_56:
	defb 023h,000h	; 66ee
	defb 000h,000h,000h	; 66f0
	defb 000h,000h,000h	; 66f3
	defb 000h,000h,000h	; 66f6
	defb 000h,002h,000h	; 66f9
	defb 000h,002h,000h	; 66fc
	defb 000h,006h,020h	; 66ff
	defb 000h,024h,030h	; 6702
	defb 004h,04dh,010h	; 6705
	defb 004h,04ch,080h	; 6708
	defb 006h,088h,0d0h	; 670b
	defb 012h,0a2h,04ah	; 670e
	defb 00ah,092h,048h	; 6711
	defb 04ch,0d6h,009h	; 6714
	defb 092h,06ah,0aah	; 6717
	defb 0dbh,069h,01ah	; 671a
	defb 069h,0ach,0bch	; 671d
	defb 080h,030h,080h	; 6720
	defb 020h,030h,020h	; 6723

; ----------------------------------------------------------------------
; DATOS pieza_57: Pieza 57: 2x2 casillas, suelo por el que se sube. Tamano y
;   tipo, 16 lineas de dibujo y 2 de colores
;   0x6726..0x674c  (38 bytes)
DATA_pieza_57:
	defb 022h,002h	; 6726
	defb 000h,000h	; 6728
	defb 000h,000h	; 672a
	defb 000h,000h	; 672c
	defb 000h,000h	; 672e
	defb 003h,0c0h	; 6730
	defb 007h,0b0h	; 6732
	defb 00fh,0c8h	; 6734
	defb 01fh,0d4h	; 6736
	defb 01fh,0e4h	; 6738
	defb 03fh,0f2h	; 673a
	defb 03fh,0eah	; 673c
	defb 07fh,082h	; 673e
	defb 07eh,0a2h	; 6740
	defb 065h,042h	; 6742
	defb 02ah,004h	; 6744
	defb 015h,058h	; 6746
	defb 0b1h,0b1h	; 6748
	defb 0f0h,0e0h	; 674a

; ----------------------------------------------------------------------
; DATOS pieza_58: Pieza 58: 4x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x674c..0x6796  (74 bytes)
DATA_pieza_58:
	defb 024h,003h	; 674c
	defb 000h,000h,000h,000h	; 674e
	defb 000h,000h,000h,000h	; 6752
	defb 000h,000h,000h,000h	; 6756
	defb 000h,000h,000h,000h	; 675a
	defb 000h,000h,000h,000h	; 675e
	defb 000h,000h,000h,000h	; 6762
	defb 000h,000h,004h,000h	; 6766
	defb 000h,002h,002h,000h	; 676a
	defb 000h,091h,00ch,011h	; 676e
	defb 043h,011h,000h,044h	; 6772
	defb 019h,0c6h,031h,02ah	; 6776
	defb 010h,0a8h,098h,066h	; 677a
	defb 00ah,091h,0a4h,04dh	; 677e
	defb 005h,00ah,000h,010h	; 6782
	defb 000h,000h,000h,080h	; 6786
	defb 000h,000h,000h,000h	; 678a
	defb 031h,031h,031h,031h	; 678e
	defb 020h,020h,020h,020h	; 6792

; ----------------------------------------------------------------------
; DATOS pieza_59: Pieza 59: 4x2 casillas, solida. Tamano y tipo, 16 lineas de
;   dibujo y 2 de colores
;   0x6796..0x67e0  (74 bytes)
DATA_pieza_59:
	defb 024h,003h	; 6796
	defb 000h,000h,000h,000h	; 6798
	defb 000h,000h,000h,000h	; 679c
	defb 000h,000h,000h,000h	; 67a0
	defb 000h,000h,000h,000h	; 67a4
	defb 000h,010h,000h,000h	; 67a8
	defb 000h,020h,000h,000h	; 67ac
	defb 001h,060h,000h,020h	; 67b0
	defb 003h,052h,002h,040h	; 67b4
	defb 096h,054h,0cdh,08ch	; 67b8
	defb 051h,00ch,0a4h,0a5h	; 67bc
	defb 074h,000h,0cdh,010h	; 67c0
	defb 08ah,008h,034h,019h	; 67c4
	defb 003h,014h,052h,029h	; 67c8
	defb 000h,044h,0c1h,004h	; 67cc
	defb 000h,002h,000h,000h	; 67d0
	defb 000h,000h,000h,000h	; 67d4
	defb 031h,031h,031h,031h	; 67d8
	defb 020h,020h,020h,020h	; 67dc

; ----------------------------------------------------------------------
; DATOS pieza_60: Pieza 60 y 61: 1x1 casillas, suelo por el que se sube.
;   Tamano y tipo, 8 lineas de dibujo y 1 de colores
;   0x67e0..0x67eb  (11 bytes)
DATA_pieza_60:
	defb 011h,002h	; 67e0
	defb 000h	; 67e2
	defb 000h	; 67e3
	defb 000h	; 67e4
	defb 000h	; 67e5
	defb 000h	; 67e6
	defb 000h	; 67e7
	defb 000h	; 67e8
	defb 000h	; 67e9
	defb 0e0h	; 67ea

; ----------------------------------------------------------------------
; DATOS pieza_62: Pieza 62: 9x3 casillas, de fondo. Tamano y tipo, 24 lineas
;   de dibujo y 3 de colores
;   0x67eb..0x68e0  (245 bytes)
DATA_pieza_62:
	defb 039h,000h	; 67eb
	defb 000h,000h,000h,000h,01fh,0ffh,000h,000h,000h	; 67ed  .........
	defb 000h,000h,000h,000h,078h,056h,0c0h,000h,000h	; 67f6  ....xV...
	defb 000h,000h,000h,000h,0a0h,0a3h,0f0h,000h,000h	; 67ff  .........
	defb 000h,000h,000h,001h,041h,042h,0dch,000h,000h	; 6808  ....AB...
	defb 000h,000h,000h,007h,08ah,002h,0a7h,000h,000h	; 6811  .........
	defb 000h,000h,000h,00eh,014h,005h,091h,0c0h,01ah	; 681a  .........
	defb 000h,000h,000h,038h,0aah,007h,0a8h,070h,039h	; 6823  ...8...p9
	defb 000h,000h,000h,065h,040h,005h,090h,01ch,0f8h	; 682c  ...e@....
	defb 000h,000h,003h,0d6h,081h,00fh,014h,003h,0f1h	; 6835  .........
	defb 000h,00fh,01fh,02fh,0eah,007h,02ah,01fh,0f2h	; 683e  .../..*..
	defb 000h,030h,0e5h,0a7h,0fdh,00fh,090h,0feh,0f2h	; 6847  .0.......
	defb 000h,040h,018h,001h,07fh,0d5h,087h,0fdh,0e2h	; 6850  .@.......
	defb 000h,080h,004h,016h,00bh,0aah,03fh,0f2h,0e4h	; 6859  ......?..
	defb 003h,083h,0e2h,089h,070h,001h,0c0h,028h,0e0h	; 6862  ....p..(.
	defb 00fh,00eh,019h,002h,0afh,0fah,01fh,010h,0c4h	; 686b  .........
	defb 01fh,019h,044h,085h,0fbh,0f9h,060h,0e1h,0c8h	; 6874  ..D...`..
	defb 0ceh,034h,002h,082h,0ffh,0fah,080h,01ah,0a8h	; 687d  .4.......
	defb 060h,029h,0c2h,049h,05fh,0fah,080h,005h,088h	; 6886  `).I_....
	defb 0beh,052h,0a1h,016h,0aah,0f1h,007h,082h,081h	; 688f  .R.......
	defb 055h,047h,075h,001h,0f5h,029h,01ch,063h,00bh	; 6898  UGu..).c.
	defb 02ah,052h,011h,008h,00fh,0d2h,032h,091h,026h	; 68a1  *R....2.&
	defb 000h,067h,075h,074h,040h,02ah,068h,049h,05dh	; 68aa  .gut@*hI]
	defb 000h,022h,0a9h,00ah,0aah,080h,050h,009h,028h	; 68b3  ."....P.(
	defb 000h,009h,0d2h,001h,081h,000h,003h,0a8h,000h	; 68bc  .........
	defb 070h,090h,070h,0f0h,0f4h,0f4h,0f0h,0f0h,0e0h	; 68c5  p.p......
	defb 0f0h,0f0h,0f0h,0e0h,0f0h,0f4h,0f4h,0f0h,0e0h	; 68ce  .........
	defb 0f0h,0e0h,0e0h,0e0h,0f0h,0f0h,0e0h,0e0h,0e0h	; 68d7  .........

; ----------------------------------------------------------------------
; DATOS pieza_63: Una pieza de 0x0: nada
;   0x68e0..0x68e2  (2 bytes)
DATA_pieza_63:
	defb 000h,000h	; 68e0

; ----------------------------------------------------------------------
; DATOS hueco_piezas: Ceros
;   0x68e2..0x6a0f  (301 bytes)
DATA_hueco_piezas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6902  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6912  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6922  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6932  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6942  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6952  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6962  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6972  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6982  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6992  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a02  .............

; ----------------------------------------------------------------------
; DATOS fuente_1: Lineas 5930 a 6980, del teclado a los letreros. El juego lo
;   tapa con lo que guarda de debajo de cada figura (0x6A10), los colores de
;   la sala (0x6C80) y los tipos de casilla (0x6E40)
;   0x6a0f..0x7090  (1665 bytes)

; ----------------------------------------------------------------------
; ===== LA FUENTE DE LOS AUTORES =====
; Aqui, en 0x7110-0x752F, en 0x768A-0x7917 y en 0x7F60-0x7FFF hay trozos del texto del programa, tal como lo escribian: dos bytes con
; el numero de linea, la linea y un 13. Es memoria que el juego usa de bufer o de variables, y al grabar la cinta llevaba lo de antes.
; LETECL (linea 8310) lee el teclado por los puertos 0xF4, 0xF6 y 0xF7 del Amstrad CPC: tools/fuente.py los saca con sus lineas.
; ----------------------------------------------------------------------
DATA_fuente_1:
	defb 04dh,045h,054h,030h,035h,00dh,02ah,017h,04ah,050h,009h,04dh,045h,030h,00dh,034h	; 6a0f  MET05.*.JP.ME0.4
	defb 017h,04dh,045h,054h,030h,035h,03ah,043h,050h,009h,033h,032h,00dh,03eh,017h,04ah	; 6a1f  .MET05:CP.32.>.J
	defb 050h,009h,04eh,05ah,02ch,04dh,045h,054h,030h,036h,00dh,048h,017h,04ah,050h,009h	; 6a2f  P.NZ,MET06.H.JP.
	defb 04dh,045h,030h,00dh,052h,017h,04dh,045h,054h,030h,036h,03ah,043h,050h,009h,036h	; 6a3f  ME0.R.MET06:CP.6
	defb 034h,00dh,05ch,017h,04ah,050h,009h,04eh,05ah,02ch,04dh,045h,054h,030h,037h,00dh	; 6a4f  4.\.JP.NZ,MET07.
	defb 066h,017h,04ah,050h,009h,04dh,045h,030h,00dh,070h,017h,04dh,045h,054h,030h,037h	; 6a5f  f.JP.ME0.p.MET07
	defb 03ah,043h,050h,009h,031h,032h,038h,00dh,07ah,017h,04ah,050h,009h,04eh,05ah,02ch	; 6a6f  :CP.128.z.JP.NZ,
	defb 04dh,045h,054h,031h,00dh,084h,017h,04dh,045h,030h,03ah,058h,04fh,052h,009h,041h	; 6a7f  MET1...ME0:XOR.A
	defb 00dh,08eh,017h,052h,045h,054h,00dh,098h,017h,04dh,045h,054h,031h,03ah,04ch,044h	; 6a8f  ...RET...MET1:LD
	defb 009h,041h,02ch,031h,00dh,0a2h,017h,052h,045h,054h,00dh,0ach,017h,00dh,0b6h,017h	; 6a9f  .A,1...RET......
	defb 043h,054h,045h,043h,030h,03ah,04ch,044h,009h,048h,04ch,02ch,046h,049h,04ch,041h	; 6aaf  CTEC0:LD.HL,FILA
	defb 031h,00dh,0c0h,017h,050h,055h,053h,048h,009h,042h,043h,00dh,0cah,017h,04ch,044h	; 6abf  1...PUSH.BC...LD
	defb 009h,041h,02ch,043h,00dh,0d4h,017h,053h,055h,042h,009h,023h,034h,030h,00dh,0deh	; 6acf  .A,C...SUB.#40..
	defb 017h,053h,04ch,041h,009h,041h,00dh,0e8h,017h,053h,04ch,041h,009h,041h,00dh,0f2h	; 6adf  .SLA.A...SLA.A..
	defb 017h,053h,04ch,041h,009h,041h,00dh,0fch,017h,053h,04ch,041h,009h,041h,00dh,006h	; 6aef  .SLA.A...SLA.A..
	defb 018h,04ch,044h,009h,043h,02ch,041h,00dh,010h,018h,04ch,044h,009h,042h,02ch,030h	; 6aff  .LD.C,A...LD.B,0
	defb 00dh,01ah,018h,041h,044h,044h,009h,048h,04ch,02ch,042h,043h,00dh,024h,018h,050h	; 6b0f  ...ADD.HL,BC.$.P
	defb 04fh,050h,009h,042h,043h,00dh,02eh,018h,04ch,044h,009h,041h,02ch,042h,00dh,038h	; 6b1f  OP.BC...LD.A,B.8
	defb 018h,043h,050h,04ch,00dh,042h,018h,04ch,044h,009h,045h,02ch,030h,00dh,04ch,018h	; 6b2f  .CPL.B.LD.E,0.L.
	defb 043h,054h,045h,043h,031h,03ah,052h,04ch,043h,009h,041h,00dh,056h,018h,04ah,050h	; 6b3f  CTEC1:RLC.A.V.JP
	defb 009h,04eh,043h,02ch,043h,054h,045h,043h,032h,00dh,060h,018h,049h,04eh,043h,009h	; 6b4f  .NC,CTEC2.`.INC.
	defb 045h,00dh,06ah,018h,049h,04eh,043h,009h,045h,00dh,074h,018h,04ah,050h,009h,043h	; 6b5f  E.j.INC.E.t.JP.C
	defb 054h,045h,043h,031h,00dh,07eh,018h,043h,054h,045h,043h,032h,03ah,04ch,044h,009h	; 6b6f  TEC1.~.CTEC2:LD.
	defb 044h,02ch,030h,00dh,088h,018h,041h,044h,044h,009h,048h,04ch,02ch,044h,045h,00dh	; 6b7f  D,0...ADD.HL,DE.
	defb 092h,018h,04ch,044h,009h,043h,02ch,028h,048h,04ch,029h,00dh,09ch,018h,049h,04eh	; 6b8f  ..LD.C,(HL)...IN
	defb 043h,009h,048h,04ch,00dh,0a6h,018h,04ch,044h,009h,042h,02ch,028h,048h,04ch,029h	; 6b9f  C.HL...LD.B,(HL)
	defb 00dh,0b0h,018h,052h,045h,054h,00dh,0bah,018h,045h,053h,050h,052h,055h,054h,03ah	; 6baf  ...RET...ESPRUT:
	defb 044h,045h,046h,04dh,009h,022h,041h,041h,022h,00dh,0c4h,018h,044h,045h,046h,042h	; 6bbf  DEFM."AA"...DEFB
	defb 009h,031h,033h,00dh,0ceh,018h,00dh,0d8h,018h,046h,049h,04ch,041h,031h,03ah,044h	; 6bcf  .13......FILA1:D
	defb 045h,046h,042h,009h,035h,035h,02ch,033h,032h,02ch,035h,034h,02ch,033h,032h,02ch	; 6bdf  EFB.55,32,54,32,
	defb 035h,033h,02ch,033h,032h,02ch,035h,032h,02ch,033h,032h,02ch,035h,031h,02ch,033h	; 6bef  53,32,52,32,51,3
	defb 032h,02ch,035h,030h,02ch,033h,032h,02ch,034h,039h,02ch,033h,032h,02ch,034h,038h	; 6bff  2,50,32,49,32,48
	defb 02ch,033h,032h,00dh,0e2h,018h,046h,049h,04ch,041h,032h,03ah,044h,045h,046h,042h	; 6c0f  ,32...FILA2:DEFB
	defb 009h,034h,033h,02ch,033h,032h,02ch,034h,030h,02ch,033h,032h,02ch,038h,033h,02ch	; 6c1f  .43,32,40,32,83,
	defb 038h,030h,02ch,033h,038h,02ch,033h,032h,02ch,034h,035h,02ch,033h,032h,02ch,036h	; 6c2f  80,38,32,45,32,6
	defb 031h,02ch,033h,032h,02ch,035h,037h,02ch,033h,032h,02ch,035h,038h,02ch,033h,032h	; 6c3f  1,32,57,32,58,32
	defb 00dh,0ech,018h,046h,049h,04ch,041h,033h,03ah,044h,045h,046h,042h,009h,036h,036h	; 6c4f  ...FILA3:DEFB.66
	defb 02ch,033h,032h,02ch,036h,035h,02ch,033h,032h,02ch,034h,035h,02ch,033h,032h,02ch	; 6c5f  ,32,65,32,45,32,
	defb 034h,037h,02ch,033h,032h,02ch,036h,032h,02ch,033h,032h,02ch,036h,030h,02ch,033h	; 6c6f  47,32,62,32,60,3
	defb 032h,02ch,034h,031h,02ch,033h,032h,02ch,034h,032h,02ch,033h,032h,00dh,0f6h,018h	; 6c7f  2,41,32,42,32...
	defb 046h,049h,04ch,041h,034h,03ah,044h,045h,046h,042h,009h,037h,034h,02ch,033h,032h	; 6c8f  FILA4:DEFB.74,32
	defb 02ch,037h,033h,02ch,033h,032h,02ch,037h,032h,02ch,033h,032h,02ch,037h,031h,02ch	; 6c9f  ,73,32,72,32,71,
	defb 033h,032h,02ch,037h,030h,02ch,033h,032h,02ch,036h,039h,02ch,033h,032h,02ch,036h	; 6caf  32,70,32,69,32,6
	defb 038h,02ch,033h,032h,02ch,036h,037h,02ch,033h,032h,00dh,000h,019h,046h,049h,04ch	; 6cbf  8,32,67,32...FIL
	defb 041h,035h,03ah,044h,045h,046h,042h,009h,038h,032h,02ch,033h,032h,02ch,038h,031h	; 6ccf  A5:DEFB.82,32,81
	defb 02ch,033h,032h,02ch,038h,030h,02ch,033h,032h,02ch,037h,039h,02ch,033h,032h,02ch	; 6cdf  ,32,80,32,79,32,
	defb 037h,038h,02ch,033h,032h,02ch,037h,037h,02ch,033h,032h,02ch,037h,036h,02ch,033h	; 6cef  78,32,77,32,76,3
	defb 032h,02ch,037h,035h,02ch,033h,032h,00dh,00ah,019h,046h,049h,04ch,041h,036h,03ah	; 6cff  2,75,32...FILA6:
	defb 044h,045h,046h,042h,009h,039h,030h,02ch,033h,032h,02ch,038h,039h,02ch,033h,032h	; 6d0f  DEFB.90,32,89,32
	defb 02ch,038h,038h,02ch,033h,032h,02ch,038h,037h,02ch,033h,032h,02ch,038h,036h,02ch	; 6d1f  ,88,32,87,32,86,
	defb 033h,032h,02ch,038h,035h,02ch,033h,032h,02ch,038h,034h,02ch,033h,032h,02ch,038h	; 6d2f  32,85,32,84,32,8
	defb 033h,02ch,033h,032h,00dh,014h,019h,046h,049h,04ch,041h,037h,03ah,044h,045h,046h	; 6d3f  3,32...FILA7:DEF
	defb 042h,009h,037h,030h,02ch,035h,031h,02ch,037h,030h,02ch,035h,030h,02ch,037h,030h	; 6d4f  B.70,51,70,50,70
	defb 02ch,034h,039h,02ch,036h,037h,02ch,037h,039h,02ch,036h,037h,02ch,036h,035h,02ch	; 6d5f  ,49,67,79,67,65,
	defb 037h,031h,02ch,038h,032h,02ch,036h,037h,02ch,038h,034h,02ch,038h,033h,02ch,037h	; 6d6f  71,82,67,84,83,7
	defb 032h,00dh,01eh,019h,046h,049h,04ch,041h,038h,03ah,044h,045h,046h,042h,009h,038h	; 6d7f  2...FILA8:DEFB.8
	defb 032h,02ch,036h,039h,02ch,038h,033h,02ch,036h,039h,02ch,036h,036h,02ch,038h,033h	; 6d8f  2,69,83,69,66,83
	defb 02ch,038h,033h,02ch,038h,034h,02ch,038h,034h,02ch,036h,035h,02ch,036h,039h,02ch	; 6d9f  ,83,84,84,65,69,
	defb 038h,033h,02ch,037h,030h,02ch,035h,033h,02ch,037h,030h,02ch,035h,032h,00dh,028h	; 6daf  83,70,53,70,52.(
	defb 019h,046h,049h,04ch,041h,039h,03ah,044h,045h,046h,042h,009h,033h,035h,02ch,033h	; 6dbf  .FILA9:DEFB.35,3
	defb 032h,02ch,033h,036h,02ch,033h,032h,02ch,033h,037h,02ch,033h,032h,02ch,033h,038h	; 6dcf  2,36,32,37,32,38
	defb 02ch,033h,032h,02ch,036h,038h,02ch,036h,039h,02ch,037h,033h,02ch,037h,038h,02ch	; 6ddf  ,32,68,69,73,78,
	defb 037h,032h,02ch,037h,039h,02ch,038h,033h,02ch,038h,030h,00dh,032h,019h,00dh,03ch	; 6def  72,79,83,80.2..<
	defb 019h,04dh,045h,04eh,053h,041h,031h,03ah,044h,045h,046h,042h,009h,031h,031h,02ch	; 6dff  .MENSA1:DEFB.11,
	defb 035h,02ch,031h,00dh,046h,019h,044h,045h,046h,04dh,009h,022h,031h,02dh,04bh,045h	; 6e0f  5,1.F.DEFM."1-KE
	defb 059h,042h,04fh,041h,052h,044h,022h,00dh,050h,019h,044h,045h,046h,042h,009h,031h	; 6e1f  YBOARD".P.DEFB.1
	defb 033h,00dh,05ah,019h,04dh,045h,04eh,053h,041h,032h,03ah,044h,045h,046h,042h,009h	; 6e2f  3.Z.MENSA2:DEFB.
	defb 031h,031h,02ch,037h,02ch,031h,00dh,064h,019h,044h,045h,046h,04dh,009h,022h,032h	; 6e3f  11,7,1.d.DEFM."2
	defb 02dh,04ah,04fh,059h,053h,054h,049h,043h,04bh,022h,00dh,06eh,019h,044h,045h,046h	; 6e4f  -JOYSTICK".n.DEF
	defb 042h,009h,031h,033h,00dh,078h,019h,04dh,045h,04eh,053h,033h,03ah,044h,045h,046h	; 6e5f  B.13.x.MENS3:DEF
	defb 042h,009h,031h,032h,02ch,032h,02ch,032h,00dh,082h,019h,044h,045h,046h,04dh,009h	; 6e6f  B.12,2,2...DEFM.
	defb 022h,03ah,03ah,03ah,03ah,03ah,03ah,03ah,03ah,022h,00dh,08ch,019h,044h,045h,046h	; 6e7f  "::::::::"...DEF
	defb 042h,009h,031h,033h,00dh,096h,019h,04dh,045h,04eh,053h,033h,031h,03ah,044h,045h	; 6e8f  B.13...MENS31:DE
	defb 046h,042h,009h,031h,033h,02ch,032h,02ch,033h,00dh,0a0h,019h,044h,045h,046h,04dh	; 6e9f  FB.13,2,3...DEFM
	defb 009h,022h,04dh,041h,047h,04eh,055h,04dh,022h,00dh,0aah,019h,044h,045h,046h,042h	; 6eaf  ."MAGNUM"...DEFB
	defb 009h,031h,033h,00dh,0b4h,019h,04dh,045h,04eh,053h,033h,032h,03ah,044h,045h,046h	; 6ebf  .13...MENS32:DEF
	defb 042h,009h,031h,031h,02ch,039h,02ch,031h,00dh,0beh,019h,044h,045h,046h,04dh,009h	; 6ecf  B.11,9,1...DEFM.
	defb 022h,033h,02dh,052h,045h,044h,045h,046h,049h,04eh,045h,022h,00dh,0c8h,019h,044h	; 6edf  "3-REDEFINE"...D
	defb 045h,046h,042h,009h,031h,033h,00dh,0d2h,019h,04dh,045h,04eh,053h,041h,034h,03ah	; 6eef  EFB.13...MENSA4:
	defb 044h,045h,046h,042h,009h,031h,032h,02ch,031h,032h,02ch,032h,00dh,0dch,019h,044h	; 6eff  DEFB.12,12,2...D
	defb 045h,046h,04dh,009h,022h,030h,02dh,04ah,055h,047h,041h,052h,022h,00dh,0e6h,019h	; 6f0f  EFM."0-JUGAR"...
	defb 044h,045h,046h,042h,009h,031h,033h,00dh,0f0h,019h,00dh,0fah,019h,04dh,045h,054h	; 6f1f  DEFB.13......MET
	defb 045h,052h,03ah,04ch,044h,009h,043h,02ch,028h,048h,04ch,029h,00dh,004h,01ah,049h	; 6f2f  ER:LD.C,(HL)...I
	defb 04eh,043h,009h,048h,04ch,00dh,00eh,01ah,04ch,044h,009h,042h,02ch,028h,048h,04ch	; 6f3f  NC.HL...LD.B,(HL
	defb 029h,00dh,018h,01ah,049h,04eh,043h,009h,048h,04ch,00dh,022h,01ah,04ch,044h,009h	; 6f4f  )...INC.HL.".LD.
	defb 045h,02ch,028h,048h,04ch,029h,00dh,02ch,01ah,044h,045h,043h,009h,045h,00dh,036h	; 6f5f  E,(HL).,.DEC.E.6
	defb 01ah,053h,04ch,041h,009h,045h,00dh,040h,01ah,053h,04ch,041h,009h,045h,00dh,04ah	; 6f6f  .SLA.E.@.SLA.E.J
	defb 01ah,053h,04ch,041h,009h,045h,00dh,054h,01ah,049h,04eh,043h,009h,048h,04ch,00dh	; 6f7f  .SLA.E.T.INC.HL.
	defb 05eh,01ah,04ch,044h,009h,044h,02ch,030h,00dh,068h,01ah,00dh,072h,01ah,049h,04dh	; 6f8f  ^.LD.D,0.h..r.IM
	defb 050h,031h,03ah,050h,055h,053h,048h,009h,048h,04ch,00dh,07ch,01ah,04ch,044h,009h	; 6f9f  P1:PUSH.HL.|.LD.
	defb 048h,04ch,02ch,054h,049h,050h,04fh,031h,00dh,086h,01ah,041h,044h,044h,009h,048h	; 6faf  HL,TIPO1...ADD.H
	defb 04ch,02ch,044h,045h,00dh,090h,01ah,045h,058h,009h,044h,045h,02ch,048h,04ch,00dh	; 6fbf  L,DE...EX.DE,HL.
	defb 09ah,01ah,043h,041h,04ch,04ch,009h,050h,041h,04eh,044h,049h,052h,00dh,0a4h,01ah	; 6fcf  ..CALL.PANDIR...
	defb 050h,04fh,050h,009h,042h,043h,00dh,0aeh,01ah,00dh,0b8h,01ah,049h,04dh,050h,031h	; 6fdf  POP.BC......IMP1
	defb 032h,03ah,050h,055h,053h,048h,009h,048h,04ch,00dh,0c2h,01ah,050h,055h,053h,048h	; 6fef  2:PUSH.HL...PUSH
	defb 009h,042h,043h,00dh,0cch,01ah,050h,055h,053h,048h,009h,044h,045h,00dh,0d6h,01ah	; 6fff  .BC...PUSH.DE...
	defb 04ch,044h,009h,041h,02ch,028h,042h,043h,029h,00dh,0e0h,01ah,043h,041h,04ch,04ch	; 700f  LD.A,(BC)...CALL
	defb 009h,044h,049h,052h,043h,041h,052h,00dh,0eah,01ah,043h,041h,04ch,04ch,009h,049h	; 701f  .DIRCAR...CALL.I
	defb 04dh,050h,052h,049h,00dh,0f4h,01ah,04ch,044h,009h,042h,043h,02ch,038h,031h,039h	; 702f  MPRI...LD.BC,819
	defb 032h,00dh,0feh,01ah,041h,044h,044h,009h,048h,04ch,02ch,042h,043h,00dh,008h,01bh	; 703f  2...ADD.HL,BC...
	defb 050h,04fh,050h,009h,044h,045h,00dh,012h,01bh,043h,041h,04ch,04ch,009h,049h,04dh	; 704f  POP.DE...CALL.IM
	defb 050h,052h,049h,00dh,01ch,01bh,050h,04fh,050h,009h,042h,043h,00dh,026h,01bh,050h	; 705f  PRI...POP.BC.&.P
	defb 04fh,050h,009h,048h,04ch,00dh,030h,01bh,04ch,044h,009h,041h,02ch,038h,00dh,03ah	; 706f  OP.HL.0.LD.A,8.:
	defb 01bh,041h,044h,044h,009h,041h,02ch,04ch,00dh,044h,01bh,04ch,044h,009h,04ch,02ch	; 707f  .ADD.A,L.D.LD.L,
	defb 041h	; 708f

; ----------------------------------------------------------------------
; DATOS filas_sin_usar: Cuatro parejas como las de detras, para otro sitio:
;   nadie las lee
;   0x7090..0x70a0  (16 bytes)
DATA_filas_sin_usar:
	defw 01a02h,00210h	; 7090
	defw 01b02h,00310h	; 7094
	defw 01c02h,00410h	; 7098
	defw 01d02h,00510h	; 709c

; ----------------------------------------------------------------------
; DATOS filas_dibujo: Para volcar el cuadro: de donde sale cada fila de
;   casillas (bufer de 0xDE00) y a donde va en la VRAM. 0x9B8C lleva la
;   primera en los registros y saca las demas con pop desde 0x70A4
;   0x70a0..0x70d8  (56 bytes)
DATA_filas_dibujo:
	defw 0e101h,00210h	; 70a0
	defw 0e201h,00310h	; 70a4
	defw 0e301h,00410h	; 70a8
	defw 0e401h,00510h	; 70ac
	defw 0e501h,00610h	; 70b0
	defw 0e601h,00710h	; 70b4
	defw 0e701h,00810h	; 70b8
	defw 0e801h,00910h	; 70bc
	defw 0e901h,00a10h	; 70c0
	defw 0ea01h,00b10h	; 70c4
	defw 0eb01h,00c10h	; 70c8
	defw 0ec01h,00d10h	; 70cc
	defw 0ed01h,00e10h	; 70d0
	defw 0ee01h,00f10h	; 70d4

; ----------------------------------------------------------------------
; DATOS filas_color: Lo mismo para los colores: del bufer de 0x6C80 a la VRAM
;   0x70d8..0x7110  (56 bytes)
DATA_filas_color:
	defw 06c82h,02210h	; 70d8
	defw 06ca2h,02310h	; 70dc
	defw 06cc2h,02410h	; 70e0
	defw 06ce2h,02510h	; 70e4
	defw 06d02h,02610h	; 70e8
	defw 06d22h,02710h	; 70ec
	defw 06d42h,02810h	; 70f0
	defw 06d62h,02910h	; 70f4
	defw 06d82h,02a10h	; 70f8
	defw 06da2h,02b10h	; 70fc
	defw 06dc2h,02c10h	; 7100
	defw 06de2h,02d10h	; 7104
	defw 06e02h,02e10h	; 7108
	defw 06e22h,02f10h	; 710c

; ----------------------------------------------------------------------
; DATOS fuente_2: Lineas 7130 a 7970: imprimir una letra y el bucle de la
;   partida. Despues son las variables del juego (0x717D-0x751B)
;   0x7110..0x7530  (1056 bytes)
DATA_fuente_2:
	defb 028h,023h,039h,039h,029h,02ch,041h,00dh,0dah,01bh,049h,04dh,031h,03ah,04ch,044h	; 7110  (#99),A...IM1:LD
	defb 009h,041h,02ch,028h,044h,045h,029h,00dh,0e4h,01bh,04fh,055h,054h,009h,028h,023h	; 7120  .A,(DE)...OUT.(#
	defb 039h,038h,029h,02ch,041h,00dh,0eeh,01bh,049h,04eh,043h,009h,044h,045h,00dh,0f8h	; 7130  98),A...INC.DE..
	defb 01bh,044h,045h,043h,009h,043h,00dh,002h,01ch,04ah,050h,009h,04eh,05ah,02ch,049h	; 7140  .DEC.C...JP.NZ,I
	defb 04dh,031h,00dh,00ch,01ch,045h,049h,00dh,016h,01ch,050h,04fh,050h,009h,044h,045h	; 7150  M1...EI...POP.DE
	defb 00dh,020h,01ch,052h,045h,054h,00dh,02ah,01ch,00dh,034h,01ch,044h,049h,052h,043h	; 7160  . .RET.*..4.DIRC
	defb 041h,052h,03ah,050h,055h,053h,048h,009h,042h,043h,00dh,03eh,01ch,050h,055h,053h	; 7170  AR:PUSH.BC.>.PUS
	defb 048h,009h,048h,04ch,00dh,048h,01ch,053h,055h,042h,009h,033h,032h,00dh,052h,01ch	; 7180  H.HL.H.SUB.32.R.
	defb 04ch,044h,009h,048h,04ch,02ch,031h,036h,033h,038h,034h,009h,03bh,050h,055h,04eh	; 7190  LD.HL,16384.;PUN
	defb 054h,045h,052h,04fh,020h,04ah,055h,045h,047h,04fh,020h,043h,041h,052h,041h,043h	; 71a0  TERO JUEGO CARAC
	defb 054h,045h,052h,045h,053h,00dh,05ch,01ch,04ch,044h,009h,042h,043h,02ch,038h,00dh	; 71b0  TERES.\.LD.BC,8.
	defb 066h,01ch,041h,04eh,044h,009h,041h,00dh,070h,01ch,04ah,050h,009h,05ah,02ch,044h	; 71c0  f.AND.A.p.JP.Z,D
	defb 043h,041h,032h,00dh,07ah,01ch,044h,043h,041h,031h,03ah,041h,044h,044h,009h,048h	; 71d0  CA2.z.DCA1:ADD.H
	defb 04ch,02ch,042h,043h,00dh,084h,01ch,044h,045h,043h,009h,041h,00dh,08eh,01ch,04ah	; 71e0  L,BC...DEC.A...J
	defb 050h,009h,04eh,05ah,02ch,044h,043h,041h,031h,00dh,098h,01ch,044h,043h,041h,032h	; 71f0  P.NZ,DCA1...DCA2
	defb 03ah,045h,058h,009h,044h,045h,02ch,048h,04ch,00dh,0a2h,01ch,050h,04fh,050h,009h	; 7200  :EX.DE,HL...POP.
	defb 048h,04ch,00dh,0ach,01ch,050h,04fh,050h,009h,042h,043h,00dh,0b6h,01ch,052h,045h	; 7210  HL...POP.BC...RE
	defb 054h,00dh,0c0h,01ch,00dh,0cah,01ch,054h,045h,043h,04ch,045h,031h,03ah,043h,041h	; 7220  T......TECLE1:CA
	defb 04ch,04ch,009h,049h,04eh,049h,043h,049h,041h,00dh,0d4h,01ch,054h,045h,043h,04ch	; 7230  LL.INICIA...TECL
	defb 031h,03ah,048h,041h,04ch,054h,00dh,0deh,01ch,058h,04fh,052h,009h,041h,00dh,0e8h	; 7240  1:HALT...XOR.A..
	defb 01ch,04ch,044h,009h,028h,032h,039h,036h,037h,039h,029h,02ch,041h,00dh,0f2h,01ch	; 7250  .LD.(29679),A...
	defb 04ch,044h,009h,028h,032h,039h,036h,038h,030h,029h,02ch,041h,00dh,0fch,01ch,04ch	; 7260  LD.(29680),A...L
	defb 044h,009h,028h,032h,039h,036h,038h,031h,029h,02ch,041h,00dh,006h,01dh,058h,04fh	; 7270  D.(29681),A...XO
	defb 052h,009h,041h,00dh,010h,01dh,04ch,044h,009h,028h,034h,039h,031h,035h,032h,029h	; 7280  R.A...LD.(49152)
	defb 02ch,041h,00dh,01ah,01dh,04ch,044h,009h,028h,034h,039h,031h,035h,034h,029h,02ch	; 7290  ,A...LD.(49154),
	defb 041h,00dh,024h,01dh,04ch,044h,009h,041h,02ch,028h,032h,039h,037h,031h,031h,029h	; 72a0  A.$.LD.A,(29711)
	defb 00dh,02eh,01dh,04ch,044h,009h,028h,034h,039h,031h,036h,030h,029h,02ch,041h,00dh	; 72b0  ...LD.(49160),A.
	defb 038h,01dh,04ch,044h,009h,048h,04ch,02ch,032h,039h,039h,036h,036h,00dh,042h,01dh	; 72c0  8.LD.HL,29966.B.
	defb 043h,041h,04ch,04ch,009h,04ch,045h,054h,045h,043h,04ch,00dh,04ch,01dh,041h,04eh	; 72d0  CALL.LETECL.L.AN
	defb 044h,009h,041h,00dh,056h,01dh,04ah,050h,009h,05ah,02ch,054h,045h,043h,032h,00dh	; 72e0  D.A.V.JP.Z,TEC2.
	defb 060h,01dh,04ch,044h,009h,041h,02ch,031h,00dh,06ah,01dh,04ch,044h,009h,028h,032h	; 72f0  `.LD.A,1.j.LD.(2
	defb 039h,036h,038h,032h,029h,02ch,041h,00dh,074h,01dh,058h,04fh,052h,009h,041h,00dh	; 7300  9682),A.t.XOR.A.
	defb 07eh,01dh,04ch,044h,009h,028h,032h,039h,036h,038h,033h,029h,02ch,041h,00dh,088h	; 7310  ~.LD.(29683),A..
	defb 01dh,04ch,044h,009h,041h,02ch,032h,033h,038h,00dh,092h,01dh,04ch,044h,009h,028h	; 7320  .LD.A,238...LD.(
	defb 034h,039h,031h,035h,032h,029h,02ch,041h,00dh,09ch,01dh,054h,045h,043h,032h,03ah	; 7330  49152),A...TEC2:
	defb 04ch,044h,009h,048h,04ch,02ch,032h,039h,039h,036h,038h,00dh,0a6h,01dh,043h,041h	; 7340  LD.HL,29968...CA
	defb 04ch,04ch,009h,04ch,045h,054h,045h,043h,04ch,00dh,0b0h,01dh,041h,04eh,044h,009h	; 7350  LL.LETECL...AND.
	defb 041h,00dh,0bah,01dh,04ah,050h,009h,05ah,02ch,054h,045h,043h,033h,00dh,0c4h,01dh	; 7360  A...JP.Z,TEC3...
	defb 04ch,044h,009h,041h,02ch,032h,00dh,0ceh,01dh,04ch,044h,009h,028h,032h,039h,036h	; 7370  LD.A,2...LD.(296
	defb 038h,032h,029h,02ch,041h,00dh,0d8h,01dh,058h,04fh,052h,009h,041h,00dh,0e2h,01dh	; 7380  82),A...XOR.A...
	defb 04ch,044h,009h,028h,032h,039h,036h,038h,033h,029h,02ch,041h,00dh,0ech,01dh,04ch	; 7390  LD.(29683),A...L
	defb 044h,009h,041h,02ch,032h,032h,031h,00dh,0f6h,01dh,04ch,044h,009h,028h,034h,039h	; 73a0  D.A,221...LD.(49
	defb 031h,035h,034h,029h,02ch,041h,00dh,000h,01eh,054h,045h,043h,033h,03ah,04ch,044h	; 73b0  154),A...TEC3:LD
	defb 009h,048h,04ch,02ch,032h,039h,039h,037h,030h,00dh,00ah,01eh,043h,041h,04ch,04ch	; 73c0  .HL,29970...CALL
	defb 009h,04ch,045h,054h,045h,043h,04ch,00dh,014h,01eh,041h,04eh,044h,009h,041h,00dh	; 73d0  .LETECL...AND.A.
	defb 01eh,01eh,04ah,050h,009h,05ah,02ch,054h,045h,043h,033h,031h,00dh,028h,01eh,04ch	; 73e0  ..JP.Z,TEC31.(.L
	defb 044h,009h,041h,02ch,034h,00dh,032h,01eh,04ch,044h,009h,028h,032h,039h,036h,038h	; 73f0  D.A,4.2.LD.(2968
	defb 034h,029h,02ch,041h,00dh,03ch,01eh,058h,04fh,052h,009h,041h,00dh,046h,01eh,04ch	; 7400  4),A.<.XOR.A.F.L
	defb 044h,009h,028h,032h,039h,036h,038h,033h,029h,02ch,041h,00dh,050h,01eh,054h,045h	; 7410  D.(29683),A.P.TE
	defb 043h,033h,031h,03ah,04ch,044h,009h,048h,04ch,02ch,032h,039h,039h,037h,038h,00dh	; 7420  C31:LD.HL,29978.
	defb 05ah,01eh,043h,041h,04ch,04ch,009h,04ch,045h,054h,045h,043h,04ch,00dh,064h,01eh	; 7430  Z.CALL.LETECL.d.
	defb 041h,04eh,044h,009h,041h,00dh,06eh,01eh,04ah,050h,009h,05ah,02ch,054h,045h,043h	; 7440  AND.A.n.JP.Z,TEC
	defb 034h,00dh,078h,01eh,04ch,044h,009h,041h,02ch,038h,00dh,082h,01eh,04ch,044h,009h	; 7450  4.x.LD.A,8...LD.
	defb 028h,032h,039h,036h,038h,035h,029h,02ch,041h,00dh,08ch,01eh,058h,04fh,052h,009h	; 7460  (29685),A...XOR.
	defb 041h,00dh,096h,01eh,04ch,044h,009h,028h,032h,039h,036h,038h,033h,029h,02ch,041h	; 7470  A...LD.(29683),A
	defb 00dh,0a0h,01eh,054h,045h,043h,034h,03ah,04ch,044h,009h,048h,04ch,02ch,032h,039h	; 7480  ...TEC4:LD.HL,29
	defb 039h,037h,032h,00dh,0aah,01eh,043h,041h,04ch,04ch,009h,04ch,045h,054h,045h,043h	; 7490  972...CALL.LETEC
	defb 04ch,00dh,0b4h,01eh,041h,04eh,044h,009h,041h,00dh,0beh,01eh,04ah,050h,009h,05ah	; 74a0  L...AND.A...JP.Z
	defb 02ch,054h,045h,043h,035h,00dh,0c8h,01eh,04ch,044h,009h,041h,02ch,031h,036h,00dh	; 74b0  ,TEC5...LD.A,16.
	defb 0d2h,01eh,04ch,044h,009h,028h,032h,039h,036h,037h,039h,029h,02ch,041h,00dh,0dch	; 74c0  ..LD.(29679),A..
	defb 01eh,058h,04fh,052h,009h,041h,00dh,0e6h,01eh,04ch,044h,009h,028h,032h,039h,036h	; 74d0  .XOR.A...LD.(296
	defb 038h,033h,029h,02ch,041h,00dh,0f0h,01eh,054h,045h,043h,035h,03ah,043h,041h,04ch	; 74e0  83),A...TEC5:CAL
	defb 04ch,009h,043h,04fh,04eh,054h,045h,043h,00dh,0fah,01eh,04ch,044h,009h,041h,02ch	; 74f0  L.CONTEC...LD.A,
	defb 028h,032h,039h,036h,038h,033h,029h,00dh,004h,01fh,041h,04eh,044h,009h,041h,00dh	; 7500  (29683)...AND.A.
	defb 00eh,01fh,04ah,050h,009h,05ah,02ch,054h,045h,043h,036h,00dh,018h,01fh,04ah,050h	; 7510  ..JP.Z,TEC6...JP
	defb 009h,054h,045h,043h,04ch,031h,00dh,022h,01fh,054h,045h,043h,036h,03ah,04ch,044h	; 7520  .TECL1.".TEC6:LD

; ----------------------------------------------------------------------
; DATOS sonido_disparo_1: El disparo de la primera arma; tambien suena al
;   coger cosas, al morir y al contar los puntos. Dos bytes por paso: volumen
;   y banderas, y el periodo; 0xFF, el final
;   0x7530..0x754b  (27 bytes)
DATA_sonido_disparo_1:
	defb 0f4h,014h	; 7530
	defb 0c4h,019h	; 7532
	defb 0a4h,01eh	; 7534
	defb 084h,023h	; 7536
	defb 064h,028h	; 7538
	defb 054h,02dh	; 753a
	defb 044h,032h	; 753c
	defb 034h,037h	; 753e
	defb 024h,03ch	; 7540
	defb 024h,041h	; 7542
	defb 014h,046h	; 7544
	defb 014h,04bh	; 7546
	defb 014h,050h	; 7548
	defb 0ffh	; 754a

; ----------------------------------------------------------------------
; DATOS sonido_disparo_2: El disparo de la segunda arma. Dos bytes por paso:
;   volumen y banderas, y el periodo; 0xFF, el final
;   0x754b..0x7564  (25 bytes)
DATA_sonido_disparo_2:
	defb 0f4h,01eh	; 754b
	defb 0c4h,023h	; 754d
	defb 0a4h,028h	; 754f
	defb 084h,02dh	; 7551
	defb 064h,032h	; 7553
	defb 054h,037h	; 7555
	defb 044h,03ch	; 7557
	defb 034h,041h	; 7559
	defb 024h,046h	; 755b
	defb 024h,04bh	; 755d
	defb 014h,050h	; 755f
	defb 014h,055h	; 7561
	defb 0ffh	; 7563

; ----------------------------------------------------------------------
; DATOS sonido_disparo_3: El de la tercera. Dos bytes por paso: volumen y
;   banderas, y el periodo; 0xFF, el final
;   0x7564..0x757d  (25 bytes)
DATA_sonido_disparo_3:
	defb 0f4h,028h	; 7564
	defb 0c4h,02dh	; 7566
	defb 0a4h,032h	; 7568
	defb 084h,037h	; 756a
	defb 064h,03ch	; 756c
	defb 054h,041h	; 756e
	defb 044h,046h	; 7570
	defb 034h,04bh	; 7572
	defb 024h,050h	; 7574
	defb 024h,055h	; 7576
	defb 014h,05ah	; 7578
	defb 014h,05fh	; 757a
	defb 0ffh	; 757c

; ----------------------------------------------------------------------
; DATOS sonido_disparo_4: El de la cuarta y el de la MAGNUM. Dos bytes por
;   paso: volumen y banderas, y el periodo; 0xFF, el final
;   0x757d..0x7596  (25 bytes)
DATA_sonido_disparo_4:
	defb 0f4h,032h	; 757d
	defb 0c4h,037h	; 757f
	defb 0a4h,03ch	; 7581
	defb 084h,041h	; 7583
	defb 064h,046h	; 7585
	defb 054h,04bh	; 7587
	defb 044h,050h	; 7589
	defb 034h,055h	; 758b
	defb 024h,05ah	; 758d
	defb 024h,05fh	; 758f
	defb 014h,064h	; 7591
	defb 014h,069h	; 7593
	defb 0ffh	; 7595

; ----------------------------------------------------------------------
; DATOS sonido_bala_enemiga: Un enemigo dispara (canal B); tambien al salir el
;   menu (canal A). Dos bytes por paso: volumen y banderas, y el periodo;
;   0xFF, el final
;   0x7596..0x75b7  (33 bytes)
DATA_sonido_bala_enemiga:
	defb 0f4h,03ch	; 7596
	defb 0e4h,041h	; 7598
	defb 0c4h,046h	; 759a
	defb 0a4h,04bh	; 759c
	defb 084h,050h	; 759e
	defb 074h,055h	; 75a0
	defb 064h,05ah	; 75a2
	defb 054h,05fh	; 75a4
	defb 044h,064h	; 75a6
	defb 034h,069h	; 75a8
	defb 034h,06eh	; 75aa
	defb 024h,073h	; 75ac
	defb 024h,078h	; 75ae
	defb 014h,07dh	; 75b0
	defb 014h,082h	; 75b2
	defb 014h,087h	; 75b4
	defb 0ffh	; 75b6

; ----------------------------------------------------------------------
; DATOS sonido_aviso: En los letreros de entre sectores (canal B). Dos bytes
;   por paso: volumen y banderas, y el periodo; 0xFF, el final
;   0x75b7..0x75cc  (21 bytes)
DATA_sonido_aviso:
	defb 0e4h,096h	; 75b7
	defb 0f4h,0afh	; 75b9
	defb 0f4h,0c8h	; 75bb
	defb 0e4h,0afh	; 75bd
	defb 0d4h,096h	; 75bf
	defb 0c4h,08ch	; 75c1
	defb 0a4h,082h	; 75c3
	defb 084h,078h	; 75c5
	defb 054h,05ah	; 75c7
	defb 024h,046h	; 75c9
	defb 0ffh	; 75cb

; ----------------------------------------------------------------------
; DATOS sonido_tecla: Cada tecla que se elige al redefinir. Dos bytes por
;   paso: volumen y banderas, y el periodo; 0xFF, el final
;   0x75cc..0x75dd  (17 bytes)
DATA_sonido_tecla:
	defb 0d0h,01eh	; 75cc
	defb 0e0h,028h	; 75ce
	defb 0f4h,046h	; 75d0
	defb 0b4h,03ch	; 75d2
	defb 074h,032h	; 75d4
	defb 034h,028h	; 75d6
	defb 024h,023h	; 75d8
	defb 014h,01eh	; 75da
	defb 0ffh	; 75dc

; ----------------------------------------------------------------------
; DATOS sonido_jefe_grave: Cae un jefe: lo que suena por el canal B. Dos bytes
;   por paso: volumen y banderas, y el periodo; 0xFF, el final
;   0x75dd..0x761a  (61 bytes)
DATA_sonido_jefe_grave:
	defb 0e4h,0c8h	; 75dd
	defb 0f4h,0cdh	; 75df
	defb 0f4h,0d2h	; 75e1
	defb 0e4h,0d7h	; 75e3
	defb 0d4h,0dch	; 75e5
	defb 0c4h,0e1h	; 75e7
	defb 0d4h,0e6h	; 75e9
	defb 0d4h,0ebh	; 75eb
	defb 0c4h,0f0h	; 75ed
	defb 0a4h,0f5h	; 75ef
	defb 084h,0fah	; 75f1
	defb 074h,0ffh	; 75f3
	defb 085h,004h	; 75f5
	defb 095h,009h	; 75f7
	defb 0a5h,013h	; 75f9
	defb 095h,018h	; 75fb
	defb 085h,01dh	; 75fd
	defb 085h,022h	; 75ff
	defb 095h,027h	; 7601
	defb 075h,031h	; 7603
	defb 055h,036h	; 7605
	defb 045h,03bh	; 7607
	defb 045h,040h	; 7609
	defb 055h,045h	; 760b
	defb 055h,04ah	; 760d
	defb 045h,04fh	; 760f
	defb 035h,054h	; 7611
	defb 025h,059h	; 7613
	defb 015h,05eh	; 7615
	defb 015h,063h	; 7617
	defb 0ffh	; 7619

; ----------------------------------------------------------------------
; DATOS sonido_jefe_agudo: Cae un jefe: lo que suena por el canal C. Dos bytes
;   por paso: volumen y banderas, y el periodo; 0xFF, el final
;   0x761a..0x7658  (62 bytes)
DATA_sonido_jefe_agudo:
	defb 0c4h,064h	; 761a
	defb 0c4h,069h	; 761c
	defb 0d4h,06eh	; 761e
	defb 0e4h,073h	; 7620
	defb 0f4h,078h	; 7622
	defb 0f4h,07dh	; 7624
	defb 0d4h,082h	; 7626
	defb 0b4h,087h	; 7628
	defb 0a4h,08ch	; 762a
	defb 094h,091h	; 762c
	defb 0a4h,096h	; 762e
	defb 0b4h,09bh	; 7630
	defb 0c4h,0a0h	; 7632
	defb 0c4h,0a5h	; 7634
	defb 0c4h,0afh	; 7636
	defb 0d4h,0b4h	; 7638
	defb 0d4h,0b9h	; 763a
	defb 0c4h,0beh	; 763c
	defb 0a4h,0c3h	; 763e
	defb 084h,0c8h	; 7640
	defb 064h,0cdh	; 7642
	defb 044h,0d2h	; 7644
	defb 034h,0d7h	; 7646
	defb 044h,0dch	; 7648
	defb 064h,0e1h	; 764a
	defb 074h,0e6h	; 764c
	defb 084h,0ebh	; 764e
	defb 084h,0f0h	; 7650
	defb 064h,0f5h	; 7652
	defb 044h,0fah	; 7654
	defb 024h,0ffh	; 7656

; ----------------------------------------------------------------------
; DATOS sonido_cola: La ultima nota de la tabla anterior y su final: solo lo
;   apunta 0xC9FC, que nadie llama. Dos bytes por paso: volumen y banderas, y
;   el periodo; 0xFF, el final
;   0x7658..0x765b  (3 bytes)
DATA_sonido_cola:
	defb 015h,004h	; 7658
	defb 0ffh	; 765a

; ----------------------------------------------------------------------
; DATOS sonido_golpe_al_jefe: Un disparo le da al jefe (canal C) o se elige
;   algo en el menu (canal A). Dos bytes por paso: volumen y banderas, y el
;   periodo; 0xFF, el final
;   0x765b..0x7664  (9 bytes)
DATA_sonido_golpe_al_jefe:
	defb 0f0h,014h	; 765b
	defb 0d0h,019h	; 765d
	defb 0b0h,01dh	; 765f
	defb 090h,018h	; 7661
	defb 0ffh	; 7663

; ----------------------------------------------------------------------
; DATOS sonido_cae_volador: Cae un volador; tambien con cada pieza de la
;   MAGNUM (canal B). Dos bytes por paso: volumen y banderas, y el periodo;
;   0xFF, el final
;   0x7664..0x7677  (19 bytes)
DATA_sonido_cae_volador:
	defb 0f4h,032h	; 7664
	defb 0e4h,032h	; 7666
	defb 0d4h,032h	; 7668
	defb 0b4h,032h	; 766a
	defb 084h,032h	; 766c
	defb 054h,031h	; 766e
	defb 034h,030h	; 7670
	defb 024h,02fh	; 7672
	defb 014h,02eh	; 7674
	defb 0ffh	; 7676

; ----------------------------------------------------------------------
; DATOS sonido_cae_andante: Cae un andante (canal B) o un disparo le da a uno
;   (canal C). Dos bytes por paso: volumen y banderas, y el periodo; 0xFF, el
;   final
;   0x7677..0x768a  (19 bytes)
DATA_sonido_cae_andante:
	defb 0f4h,096h	; 7677
	defb 0e4h,096h	; 7679
	defb 0d4h,096h	; 767b
	defb 0b4h,096h	; 767d
	defb 084h,096h	; 767f
	defb 054h,094h	; 7681
	defb 034h,092h	; 7683
	defb 024h,090h	; 7685
	defb 014h,08dh	; 7687
	defb 0ffh	; 7689

; ----------------------------------------------------------------------
; DATOS fuente_3: Lineas 8270 a 8780: leer una tecla en el Amstrad y poner las
;   variables de salida
;   0x768a..0x7918  (654 bytes)
DATA_fuente_3:
	defb 02ch,031h,00dh,04eh,020h,04ch,044h,009h,028h,032h,039h,036h,038h,036h,029h,02ch	; 768a  ,1.N LD.(29686),
	defb 041h,00dh,058h,020h,052h,045h,054h,00dh,062h,020h,00dh,06ch,020h,00dh,076h,020h	; 769a  A.X RET.b .l .v 
	defb 04ch,045h,054h,045h,043h,04ch,03ah,04ch,044h,009h,042h,043h,02ch,023h,046h,037h	; 76aa  LETECL:LD.BC,#F7
	defb 038h,032h,00dh,080h,020h,04fh,055h,054h,009h,028h,043h,029h,02ch,043h,00dh,08ah	; 76ba  82.. OUT.(C),C..
	defb 020h,04ch,044h,009h,042h,043h,02ch,023h,046h,036h,043h,030h,00dh,094h,020h,04fh	; 76ca   LD.BC,#F6C0.. O
	defb 055h,054h,009h,028h,043h,029h,02ch,043h,00dh,09eh,020h,04ch,044h,009h,042h,043h	; 76da  UT.(C),C.. LD.BC
	defb 02ch,023h,046h,034h,030h,045h,00dh,0a8h,020h,04fh,055h,054h,009h,028h,043h,029h	; 76ea  ,#F40E.. OUT.(C)
	defb 02ch,043h,00dh,0b2h,020h,04ch,044h,009h,042h,043h,02ch,023h,046h,037h,039h,032h	; 76fa  ,C.. LD.BC,#F792
	defb 00dh,0bch,020h,04fh,055h,054h,009h,028h,043h,029h,02ch,043h,00dh,0c6h,020h,04ch	; 770a  .. OUT.(C),C.. L
	defb 044h,009h,043h,02ch,028h,048h,04ch,029h,00dh,0d0h,020h,049h,04eh,043h,009h,048h	; 771a  D.C,(HL).. INC.H
	defb 04ch,00dh,0dah,020h,04ch,044h,009h,042h,02ch,023h,046h,036h,00dh,0e4h,020h,04fh	; 772a  L.. LD.B,#F6.. O
	defb 055h,054h,009h,028h,043h,029h,02ch,043h,00dh,0eeh,020h,04ch,044h,009h,042h,02ch	; 773a  UT.(C),C.. LD.B,
	defb 023h,046h,034h,00dh,0f8h,020h,049h,04eh,009h,041h,02ch,028h,043h,029h,00dh,002h	; 774a  #F4.. IN.A,(C)..
	defb 021h,043h,050h,04ch,00dh,00ch,021h,04ch,044h,009h,043h,02ch,028h,048h,04ch,029h	; 775a  !CPL..!LD.C,(HL)
	defb 00dh,016h,021h,041h,04eh,044h,009h,043h,00dh,020h,021h,04ah,050h,009h,04eh,05ah	; 776a  ..!AND.C. !JP.NZ
	defb 02ch,04dh,045h,054h,045h,031h,00dh,02ah,021h,058h,04fh,052h,009h,041h,00dh,034h	; 777a  ,METE1.*!XOR.A.4
	defb 021h,052h,045h,054h,00dh,03eh,021h,04dh,045h,054h,045h,031h,03ah,04ch,044h,009h	; 778a  !RET.>!METE1:LD.
	defb 041h,02ch,031h,00dh,048h,021h,052h,045h,054h,00dh,052h,021h,00dh,05ch,021h,049h	; 779a  A,1.H!RET.R!.\!I
	defb 04eh,049h,043h,049h,041h,03ah,04ch,044h,009h,048h,04ch,02ch,032h,039h,030h,035h	; 77aa  NICIA:LD.HL,2905
	defb 033h,00dh,066h,021h,04ch,044h,009h,044h,045h,02ch,032h,039h,030h,035h,034h,00dh	; 77ba  3.f!LD.DE,29054.
	defb 070h,021h,04ch,044h,009h,042h,043h,02ch,038h,035h,032h,00dh,07ah,021h,04ch,044h	; 77ca  p!LD.BC,852.z!LD
	defb 009h,028h,048h,04ch,029h,02ch,030h,00dh,084h,021h,04ch,044h,049h,052h,00dh,08eh	; 77da  .(HL),0..!LDIR..
	defb 021h,04ch,044h,009h,048h,04ch,02ch,044h,041h,054h,043h,041h,045h,009h,03bh,044h	; 77ea  !LD.HL,DATCAE.;D
	defb 041h,054h,04fh,053h,020h,044h,045h,020h,043h,041h,049h,044h,041h,00dh,098h,021h	; 77fa  ATOS DE CAIDA..!
	defb 04ch,044h,009h,028h,032h,039h,036h,039h,032h,029h,02ch,048h,04ch,00dh,0a2h,021h	; 780a  LD.(29692),HL..!
	defb 04ch,044h,009h,041h,02ch,031h,00dh,0ach,021h,04ch,044h,009h,028h,032h,039h,031h	; 781a  LD.A,1..!LD.(291
	defb 031h,031h,029h,02ch,041h,00dh,0b6h,021h,04ch,044h,009h,041h,02ch,039h,036h,00dh	; 782a  11),A..!LD.A,96.
	defb 0c0h,021h,04ch,044h,009h,028h,032h,039h,031h,030h,030h,029h,02ch,041h,00dh,0cah	; 783a  .!LD.(29100),A..
	defb 021h,04ch,044h,009h,041h,02ch,032h,034h,00dh,0d4h,021h,04ch,044h,009h,028h,032h	; 784a  !LD.A,24..!LD.(2
	defb 039h,031h,030h,031h,029h,02ch,041h,00dh,0deh,021h,04ch,044h,009h,041h,02ch,033h	; 785a  9101),A..!LD.A,3
	defb 00dh,0e8h,021h,04ch,044h,009h,028h,032h,039h,031h,030h,032h,029h,02ch,041h,00dh	; 786a  ..!LD.(29102),A.
	defb 0f2h,021h,04ch,044h,009h,041h,02ch,032h,034h,00dh,0fch,021h,04ch,044h,009h,028h	; 787a  .!LD.A,24..!LD.(
	defb 032h,039h,031h,030h,033h,029h,02ch,041h,00dh,006h,022h,04ch,044h,009h,041h,02ch	; 788a  29103),A.."LD.A,
	defb 035h,00dh,010h,022h,04ch,044h,009h,028h,032h,039h,031h,030h,038h,029h,02ch,041h	; 789a  5.."LD.(29108),A
	defb 00dh,01ah,022h,04ch,044h,009h,048h,04ch,02ch,032h,030h,030h,030h,009h,03bh,044h	; 78aa  .."LD.HL,2000.;D
	defb 049h,052h,020h,044h,045h,052h,045h,043h,048h,041h,00dh,024h,022h,04ch,044h,009h	; 78ba  IR DERECHA.$"LD.
	defb 028h,032h,039h,031h,030h,034h,029h,02ch,048h,04ch,00dh,02eh,022h,04ch,044h,009h	; 78ca  (29104),HL.."LD.
	defb 028h,032h,039h,036h,039h,037h,029h,02ch,048h,04ch,00dh,038h,022h,04ch,044h,009h	; 78da  (29697),HL.8"LD.
	defb 048h,04ch,02ch,032h,035h,037h,036h,009h,03bh,044h,049h,052h,020h,049h,05ah,051h	; 78ea  HL,2576.;DIR IZQ
	defb 055h,049h,045h,052h,044h,041h,00dh,042h,022h,04ch,044h,009h,028h,032h,039h,037h	; 78fa  UIERDA.B"LD.(297
	defb 030h,030h,029h,02ch,048h,04ch,00dh,04ch,022h,04ch,044h,009h,048h,04ch	; 790a  00),HL.L"LD.HL

; ----------------------------------------------------------------------
; DATOS guerrero_00: El guerrero parado, a la izquierda: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7918..0x7978  (96 bytes)
DATA_guerrero_00:
	defb 007h,0e0h,000h,07fh	; 7918
	defb 018h,0c0h,080h,03fh	; 791c
	defb 020h,080h,040h,01fh	; 7920
	defb 00dh,0c0h,020h,00fh	; 7924
	defb 03fh,080h,020h,00fh	; 7928
	defb 01fh,0c0h,080h,007h	; 792c
	defb 003h,0e0h,038h,003h	; 7930
	defb 017h,0c0h,07ch,001h	; 7934
	defb 02eh,080h,03ch,001h	; 7938
	defb 02ch,080h,04eh,000h	; 793c
	defb 010h,000h,006h,000h	; 7940
	defb 0ffh,000h,0eeh,000h	; 7944
	defb 0aah,000h,0adh,000h	; 7948
	defb 060h,000h,05ch,000h	; 794c
	defb 007h,080h,038h,003h	; 7950
	defb 00eh,0e0h,040h,007h	; 7954
	defb 00eh,0e0h,070h,007h	; 7958
	defb 00ch,0e1h,030h,087h	; 795c
	defb 010h,0c3h,030h,087h	; 7960
	defb 01ch,0c1h,008h,0c3h	; 7964
	defb 018h,0c3h,038h,083h	; 7968
	defb 018h,0c3h,018h,0c3h	; 796c
	defb 03ch,081h,01ch,0c1h	; 7970
	defb 078h,003h,03ch,081h	; 7974

; ----------------------------------------------------------------------
; DATOS guerrero_01: El guerrero andando a la izquierda, 1: 16x24, por linea
;   dos parejas de dibujo y mascara
;   0x7978..0x79d8  (96 bytes)
DATA_guerrero_01:
	defb 007h,0e0h,000h,07fh	; 7978
	defb 018h,0c0h,080h,03fh	; 797c
	defb 020h,080h,040h,01fh	; 7980
	defb 00dh,0c0h,020h,00fh	; 7984
	defb 03fh,080h,020h,00fh	; 7988
	defb 01fh,0c0h,080h,007h	; 798c
	defb 003h,0e0h,038h,003h	; 7990
	defb 017h,0c0h,07ch,001h	; 7994
	defb 02eh,080h,03ch,001h	; 7998
	defb 02ch,080h,04eh,000h	; 799c
	defb 010h,000h,006h,000h	; 79a0
	defb 0ffh,000h,0eeh,000h	; 79a4
	defb 0aah,000h,0adh,000h	; 79a8
	defb 060h,000h,05ch,000h	; 79ac
	defb 01ch,080h,038h,003h	; 79b0
	defb 03eh,080h,0c0h,007h	; 79b4
	defb 038h,081h,070h,007h	; 79b8
	defb 020h,087h,078h,003h	; 79bc
	defb 018h,0c3h,038h,083h	; 79c0
	defb 018h,0c3h,004h,0c1h	; 79c4
	defb 03ch,081h,01ch,0c1h	; 79c8
	defb 078h,003h,00eh,0e0h	; 79cc
	defb 060h,007h,00eh,0e0h	; 79d0
	defb 000h,09fh,01eh,0c0h	; 79d4

; ----------------------------------------------------------------------
; DATOS guerrero_02: El guerrero andando a la izquierda, 2: 16x24, por linea
;   dos parejas de dibujo y mascara
;   0x79d8..0x7a38  (96 bytes)
DATA_guerrero_02:
	defb 000h,0f8h,000h,0ffh	; 79d8
	defb 007h,0e0h,000h,07fh	; 79dc
	defb 018h,0c0h,080h,03fh	; 79e0
	defb 020h,080h,040h,01fh	; 79e4
	defb 00dh,0c0h,020h,00fh	; 79e8
	defb 03fh,080h,020h,00fh	; 79ec
	defb 01fh,0c0h,080h,007h	; 79f0
	defb 003h,0e0h,038h,003h	; 79f4
	defb 017h,0c0h,07ch,001h	; 79f8
	defb 02eh,080h,03ch,001h	; 79fc
	defb 02ch,080h,04eh,000h	; 7a00
	defb 010h,000h,006h,000h	; 7a04
	defb 0ffh,000h,0eeh,000h	; 7a08
	defb 0aah,000h,0adh,000h	; 7a0c
	defb 060h,000h,05ch,000h	; 7a10
	defb 004h,080h,038h,003h	; 7a14
	defb 006h,0f0h,040h,003h	; 7a18
	defb 00eh,0e0h,070h,007h	; 7a1c
	defb 00eh,0e0h,070h,003h	; 7a20
	defb 008h,0e1h,02ch,081h	; 7a24
	defb 006h,0f0h,01eh,000h	; 7a28
	defb 00ch,0e1h,007h,0e0h	; 7a2c
	defb 01ch,0c1h,007h,0f0h	; 7a30
	defb 03ch,081h,00eh,0e0h	; 7a34

; ----------------------------------------------------------------------
; DATOS guerrero_03: El guerrero andando a la izquierda, 3: 16x24, por linea
;   dos parejas de dibujo y mascara
;   0x7a38..0x7a98  (96 bytes)
DATA_guerrero_03:
	defb 007h,0e0h,000h,07fh	; 7a38
	defb 018h,0c0h,080h,03fh	; 7a3c
	defb 020h,080h,040h,01fh	; 7a40
	defb 00dh,0c0h,020h,00fh	; 7a44
	defb 03fh,080h,020h,00fh	; 7a48
	defb 01fh,0c0h,080h,007h	; 7a4c
	defb 003h,0e0h,038h,003h	; 7a50
	defb 017h,0c0h,07ch,001h	; 7a54
	defb 02eh,080h,03ch,001h	; 7a58
	defb 02ch,080h,04eh,000h	; 7a5c
	defb 010h,000h,006h,000h	; 7a60
	defb 0ffh,000h,0eeh,000h	; 7a64
	defb 0aah,000h,0adh,000h	; 7a68
	defb 060h,000h,05ch,000h	; 7a6c
	defb 007h,080h,038h,003h	; 7a70
	defb 00fh,0e0h,080h,007h	; 7a74
	defb 00fh,0e0h,0e0h,007h	; 7a78
	defb 006h,0f0h,0d8h,003h	; 7a7c
	defb 007h,0f0h,03ch,001h	; 7a80
	defb 007h,0f0h,00ch,041h	; 7a84
	defb 002h,0f8h,08ch,021h	; 7a88
	defb 001h,0fch,084h,031h	; 7a8c
	defb 001h,0f8h,0c0h,01bh	; 7a90
	defb 007h,0f0h,0c0h,01fh	; 7a94

; ----------------------------------------------------------------------
; DATOS guerrero_04: El guerrero andando a la izquierda, 4: 16x24, por linea
;   dos parejas de dibujo y mascara
;   0x7a98..0x7af8  (96 bytes)
DATA_guerrero_04:
	defb 007h,0e0h,000h,07fh	; 7a98
	defb 018h,0c0h,080h,03fh	; 7a9c
	defb 020h,080h,040h,01fh	; 7aa0
	defb 00dh,0c0h,020h,00fh	; 7aa4
	defb 03fh,080h,020h,00fh	; 7aa8
	defb 01fh,0c0h,080h,007h	; 7aac
	defb 003h,0e0h,038h,003h	; 7ab0
	defb 017h,0c0h,07ch,001h	; 7ab4
	defb 02eh,080h,03ch,001h	; 7ab8
	defb 02ch,080h,04eh,000h	; 7abc
	defb 010h,000h,006h,000h	; 7ac0
	defb 0ffh,000h,0eeh,000h	; 7ac4
	defb 0aah,000h,0adh,000h	; 7ac8
	defb 060h,000h,05ch,000h	; 7acc
	defb 007h,080h,038h,003h	; 7ad0
	defb 00eh,0e0h,040h,007h	; 7ad4
	defb 00fh,0e0h,080h,03fh	; 7ad8
	defb 01fh,0c0h,0c0h,01fh	; 7adc
	defb 00fh,0e0h,0e0h,00fh	; 7ae0
	defb 001h,0f0h,060h,00fh	; 7ae4
	defb 001h,0fch,0a0h,00fh	; 7ae8
	defb 001h,0fch,080h,01fh	; 7aec
	defb 003h,0f8h,080h,03fh	; 7af0
	defb 007h,0f0h,0c0h,01fh	; 7af4

; ----------------------------------------------------------------------
; DATOS guerrero_05: El guerrero parado, a la derecha: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7af8..0x7b58  (96 bytes)
DATA_guerrero_05:
	defb 000h,0feh,0e0h,007h	; 7af8
	defb 001h,0fch,018h,003h	; 7afc
	defb 002h,0f8h,004h,001h	; 7b00
	defb 004h,0f0h,0b0h,003h	; 7b04
	defb 004h,0f0h,0fch,001h	; 7b08
	defb 001h,0e0h,0f8h,003h	; 7b0c
	defb 01ch,0c0h,0c0h,007h	; 7b10
	defb 03eh,080h,0e8h,003h	; 7b14
	defb 03ch,080h,074h,001h	; 7b18
	defb 072h,000h,034h,001h	; 7b1c
	defb 060h,000h,008h,000h	; 7b20
	defb 077h,000h,0ffh,000h	; 7b24
	defb 0b5h,000h,055h,000h	; 7b28
	defb 03ah,000h,006h,000h	; 7b2c
	defb 01ch,0c0h,0e0h,001h	; 7b30
	defb 002h,0e0h,070h,007h	; 7b34
	defb 00eh,0e0h,070h,007h	; 7b38
	defb 00ch,0e1h,030h,087h	; 7b3c
	defb 00ch,0e1h,008h,0c3h	; 7b40
	defb 010h,0c3h,038h,083h	; 7b44
	defb 01ch,0c1h,018h,0c3h	; 7b48
	defb 018h,0c3h,018h,0c3h	; 7b4c
	defb 038h,083h,03ch,081h	; 7b50
	defb 03ch,081h,01eh,0c0h	; 7b54

; ----------------------------------------------------------------------
; DATOS guerrero_06: El guerrero andando a la derecha, 1: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7b58..0x7bb8  (96 bytes)
DATA_guerrero_06:
	defb 000h,0feh,0e0h,007h	; 7b58
	defb 001h,0fch,018h,003h	; 7b5c
	defb 002h,0f8h,004h,001h	; 7b60
	defb 004h,0f0h,0b0h,003h	; 7b64
	defb 004h,0f0h,0fch,001h	; 7b68
	defb 001h,0e0h,0f8h,003h	; 7b6c
	defb 01ch,0c0h,0c0h,007h	; 7b70
	defb 03eh,080h,0e8h,003h	; 7b74
	defb 03ch,080h,074h,001h	; 7b78
	defb 072h,000h,034h,001h	; 7b7c
	defb 060h,000h,008h,000h	; 7b80
	defb 077h,000h,0ffh,000h	; 7b84
	defb 0b5h,000h,055h,000h	; 7b88
	defb 03ah,000h,006h,000h	; 7b8c
	defb 01ch,0c0h,038h,001h	; 7b90
	defb 003h,0e0h,07ch,001h	; 7b94
	defb 00eh,0e0h,01ch,081h	; 7b98
	defb 01eh,0c0h,004h,0e1h	; 7b9c
	defb 01ch,0c1h,018h,0c3h	; 7ba0
	defb 020h,083h,018h,0c3h	; 7ba4
	defb 038h,083h,03ch,081h	; 7ba8
	defb 070h,007h,01eh,0c0h	; 7bac
	defb 070h,007h,006h,0e0h	; 7bb0
	defb 078h,003h,000h,0f9h	; 7bb4

; ----------------------------------------------------------------------
; DATOS guerrero_07: El guerrero andando a la derecha, 2: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7bb8..0x7c18  (96 bytes)
DATA_guerrero_07:
	defb 000h,0ffh,000h,01fh	; 7bb8
	defb 000h,0feh,0e0h,007h	; 7bbc
	defb 001h,0fch,018h,003h	; 7bc0
	defb 002h,0f8h,004h,001h	; 7bc4
	defb 004h,0f0h,0b0h,003h	; 7bc8
	defb 004h,0f0h,0fch,001h	; 7bcc
	defb 001h,0e0h,0f8h,003h	; 7bd0
	defb 01ch,0c0h,0c0h,007h	; 7bd4
	defb 03eh,080h,0e8h,003h	; 7bd8
	defb 03ch,080h,074h,001h	; 7bdc
	defb 072h,000h,034h,001h	; 7be0
	defb 060h,000h,008h,000h	; 7be4
	defb 077h,000h,0ffh,000h	; 7be8
	defb 0b5h,000h,055h,000h	; 7bec
	defb 03ah,000h,006h,000h	; 7bf0
	defb 01ch,0c0h,020h,001h	; 7bf4
	defb 002h,0c0h,060h,00fh	; 7bf8
	defb 00eh,0e0h,070h,007h	; 7bfc
	defb 00eh,0c0h,070h,007h	; 7c00
	defb 034h,081h,010h,087h	; 7c04
	defb 078h,003h,060h,00fh	; 7c08
	defb 0e0h,007h,030h,087h	; 7c0c
	defb 0e0h,00fh,038h,083h	; 7c10
	defb 070h,007h,03ch,081h	; 7c14

; ----------------------------------------------------------------------
; DATOS guerrero_08: El guerrero andando a la derecha, 3: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7c18..0x7c78  (96 bytes)
DATA_guerrero_08:
	defb 000h,0feh,0e0h,007h	; 7c18
	defb 001h,0fch,018h,003h	; 7c1c
	defb 002h,0f8h,004h,001h	; 7c20
	defb 004h,0f0h,0b0h,003h	; 7c24
	defb 004h,0f0h,0fch,001h	; 7c28
	defb 001h,0e0h,0f8h,003h	; 7c2c
	defb 01ch,0c0h,0c0h,007h	; 7c30
	defb 03eh,080h,0e8h,003h	; 7c34
	defb 03ch,080h,074h,001h	; 7c38
	defb 072h,000h,034h,001h	; 7c3c
	defb 060h,000h,008h,000h	; 7c40
	defb 077h,000h,0ffh,000h	; 7c44
	defb 0b5h,000h,055h,000h	; 7c48
	defb 03ah,000h,006h,000h	; 7c4c
	defb 01ch,0c0h,0e0h,001h	; 7c50
	defb 001h,0e0h,0f0h,007h	; 7c54
	defb 007h,0e0h,0f0h,007h	; 7c58
	defb 01bh,0c0h,060h,00fh	; 7c5c
	defb 03ch,080h,0e0h,00fh	; 7c60
	defb 030h,082h,0e0h,00fh	; 7c64
	defb 031h,084h,040h,01fh	; 7c68
	defb 021h,08ch,080h,03fh	; 7c6c
	defb 003h,0d8h,080h,01fh	; 7c70
	defb 003h,0f8h,0e0h,00fh	; 7c74

; ----------------------------------------------------------------------
; DATOS guerrero_09: El guerrero andando a la derecha, 4: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7c78..0x7cd8  (96 bytes)
DATA_guerrero_09:
	defb 000h,0feh,0e0h,007h	; 7c78
	defb 001h,0fch,018h,003h	; 7c7c
	defb 002h,0f8h,004h,001h	; 7c80
	defb 004h,0f0h,0b0h,003h	; 7c84
	defb 004h,0f0h,0fch,001h	; 7c88
	defb 001h,0e0h,0f8h,003h	; 7c8c
	defb 01ch,0c0h,0c0h,007h	; 7c90
	defb 03eh,080h,0e8h,003h	; 7c94
	defb 03ch,080h,074h,001h	; 7c98
	defb 072h,000h,034h,001h	; 7c9c
	defb 060h,000h,008h,000h	; 7ca0
	defb 077h,000h,0ffh,000h	; 7ca4
	defb 0b5h,000h,055h,000h	; 7ca8
	defb 03ah,000h,006h,000h	; 7cac
	defb 01ch,0c0h,0e0h,001h	; 7cb0
	defb 002h,0e0h,070h,007h	; 7cb4
	defb 001h,0fch,0f0h,007h	; 7cb8
	defb 003h,0f8h,0f8h,003h	; 7cbc
	defb 007h,0f0h,0f0h,007h	; 7cc0
	defb 006h,0f0h,080h,00fh	; 7cc4
	defb 005h,0f0h,080h,03fh	; 7cc8
	defb 001h,0f8h,080h,03fh	; 7ccc
	defb 001h,0fch,0c0h,01fh	; 7cd0
	defb 003h,0f8h,0e0h,00fh	; 7cd4

; ----------------------------------------------------------------------
; DATOS guerrero_10: El guerrero en la escala, una mano: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7cd8..0x7d38  (96 bytes)
DATA_guerrero_10:
	defb 00eh,0e0h,038h,003h	; 7cd8
	defb 019h,0c0h,0dch,001h	; 7cdc
	defb 03ah,080h,02ch,001h	; 7ce0
	defb 074h,000h,016h,000h	; 7ce4
	defb 064h,000h,016h,000h	; 7ce8
	defb 0e4h,000h,017h,000h	; 7cec
	defb 072h,000h,02eh,000h	; 7cf0
	defb 079h,000h,0deh,000h	; 7cf4
	defb 032h,080h,02ch,001h	; 7cf8
	defb 031h,080h,0c8h,003h	; 7cfc
	defb 010h,0c0h,010h,007h	; 7d00
	defb 008h,0e0h,000h,00fh	; 7d04
	defb 008h,0e0h,020h,00fh	; 7d08
	defb 010h,0c0h,010h,007h	; 7d0c
	defb 01ch,0c0h,070h,007h	; 7d10
	defb 037h,080h,0d8h,003h	; 7d14
	defb 03bh,080h,0b8h,003h	; 7d18
	defb 038h,080h,038h,003h	; 7d1c
	defb 010h,0c7h,01ch,0c1h	; 7d20
	defb 020h,08fh,014h,0c1h	; 7d24
	defb 030h,087h,008h,0c1h	; 7d28
	defb 078h,003h,03ch,081h	; 7d2c
	defb 078h,003h,01ch,0c1h	; 7d30
	defb 030h,087h,018h,0c3h	; 7d34

; ----------------------------------------------------------------------
; DATOS guerrero_11: El guerrero en la escala, la otra: 16x24, por linea dos
;   parejas de dibujo y mascara
;   0x7d38..0x7d98  (96 bytes)
DATA_guerrero_11:
	defb 002h,0f0h,020h,007h	; 7d38
	defb 00dh,0e0h,0d8h,003h	; 7d3c
	defb 00ah,0e0h,028h,003h	; 7d40
	defb 014h,0c0h,014h,001h	; 7d44
	defb 014h,0c0h,014h,001h	; 7d48
	defb 034h,080h,014h,001h	; 7d4c
	defb 03ah,080h,02ch,001h	; 7d50
	defb 01dh,0c0h,0d8h,003h	; 7d54
	defb 018h,0c0h,038h,003h	; 7d58
	defb 008h,0e0h,010h,007h	; 7d5c
	defb 000h,0f0h,020h,00fh	; 7d60
	defb 004h,0f0h,000h,00fh	; 7d64
	defb 000h,0e0h,020h,00fh	; 7d68
	defb 016h,0c0h,060h,00fh	; 7d6c
	defb 03bh,080h,0d0h,007h	; 7d70
	defb 039h,080h,0b8h,003h	; 7d74
	defb 010h,0c2h,030h,007h	; 7d78
	defb 008h,0c3h,020h,087h	; 7d7c
	defb 018h,0c3h,010h,087h	; 7d80
	defb 03ch,081h,078h,003h	; 7d84
	defb 03ch,081h,030h,087h	; 7d88
	defb 018h,0c3h,000h,0cfh	; 7d8c
	defb 000h,0e7h,000h,0ffh	; 7d90
	defb 000h,0ffh,000h,000h	; 7d94

; ----------------------------------------------------------------------
; DATOS objeto_01: Objeto: una vida. 16x16 puntos y cuatro colores
;   0x7d98..0x7dbc  (36 bytes)
DATA_objeto_01:
	defb 005h,040h	; 7d98
	defb 002h,080h	; 7d9a
	defb 005h,000h	; 7d9c
	defb 003h,0c0h	; 7d9e
	defb 01ah,000h	; 7da0
	defb 03dh,0a0h	; 7da2
	defb 070h,020h	; 7da4
	defb 060h,040h	; 7da6
	defb 037h,0f0h	; 7da8
	defb 018h,060h	; 7daa
	defb 005h,080h	; 7dac
	defb 01ch,0c0h	; 7dae
	defb 008h,040h	; 7db0
	defb 010h,080h	; 7db2
	defb 018h,0c0h	; 7db4
	defb 01ch,0e0h	; 7db6
	defb 0e0h,0f0h	; 7db8
	defb 0f1h,0e0h	; 7dba

; ----------------------------------------------------------------------
; DATOS objeto_02: Objeto: el arma. 16x16 puntos y cuatro colores
;   0x7dbc..0x7de0  (36 bytes)
DATA_objeto_02:
	defb 010h,000h	; 7dbc
	defb 057h,0e7h	; 7dbe
	defb 0dah,0afh	; 7dc0
	defb 015h,040h	; 7dc2
	defb 002h,004h	; 7dc4
	defb 030h,0c4h	; 7dc6
	defb 06ah,09ch	; 7dc8
	defb 0d4h,020h	; 7dca
	defb 06ah,040h	; 7dcc
	defb 035h,000h	; 7dce
	defb 01ah,080h	; 7dd0
	defb 00fh,0c0h	; 7dd2
	defb 000h,000h	; 7dd4
	defb 005h,050h	; 7dd6
	defb 0aah,0aah	; 7dd8
	defb 015h,040h	; 7dda
	defb 0b0h,0f0h	; 7ddc
	defb 050h,0a0h	; 7dde

; ----------------------------------------------------------------------
; DATOS objeto_03: Objeto: proteccion contra los voladores. 16x16 puntos y
;   cuatro colores
;   0x7de0..0x7e04  (36 bytes)
DATA_objeto_03:
	defb 020h,002h	; 7de0
	defb 018h,047h	; 7de2
	defb 06ch,02eh	; 7de4
	defb 084h,03ch	; 7de6
	defb 056h,0bch	; 7de8
	defb 022h,0f4h	; 7dea
	defb 075h,0e2h	; 7dec
	defb 019h,0a0h	; 7dee
	defb 041h,040h	; 7df0
	defb 033h,030h	; 7df2
	defb 00ah,05ch	; 7df4
	defb 006h,0e6h	; 7df6
	defb 00ch,05ah	; 7df8
	defb 00ah,009h	; 7dfa
	defb 012h,024h	; 7dfc
	defb 021h,018h	; 7dfe
	defb 050h,0f0h	; 7e00
	defb 0f0h,050h	; 7e02

; ----------------------------------------------------------------------
; DATOS objeto_04: Objeto: pieza de la MAGNUM, sector 3. 16x16 puntos y cuatro
;   colores
;   0x7e04..0x7e28  (36 bytes)
DATA_objeto_04:
	defb 000h,000h	; 7e04
	defb 000h,000h	; 7e06
	defb 000h,007h	; 7e08
	defb 0f0h,000h	; 7e0a
	defb 0f5h,057h	; 7e0c
	defb 0f5h,057h	; 7e0e
	defb 0a7h,0f7h	; 7e10
	defb 005h,050h	; 7e12
	defb 0f0h,007h	; 7e14
	defb 000h,000h	; 7e16
	defb 0a4h,000h	; 7e18
	defb 052h,000h	; 7e1a
	defb 029h,000h	; 7e1c
	defb 01eh,000h	; 7e1e
	defb 000h,000h	; 7e20
	defb 000h,000h	; 7e22
	defb 0b0h,0f0h	; 7e24
	defb 020h,050h	; 7e26

; ----------------------------------------------------------------------
; DATOS objeto_05: Objeto: llave del sector 3. 16x16 puntos y cuatro colores
;   0x7e28..0x7e4c  (36 bytes)
DATA_objeto_05:
	defb 060h,006h	; 7e28
	defb 0d0h,00dh	; 7e2a
	defb 0a0h,0cah	; 7e2c
	defb 040h,004h	; 7e2e
	defb 008h,000h	; 7e30
	defb 004h,000h	; 7e32
	defb 002h,004h	; 7e34
	defb 001h,000h	; 7e36
	defb 000h,09eh	; 7e38
	defb 000h,039h	; 7e3a
	defb 070h,034h	; 7e3c
	defb 0e9h,029h	; 7e3e
	defb 0d0h,012h	; 7e40
	defb 0a0h,000h	; 7e42
	defb 040h,000h	; 7e44
	defb 000h,000h	; 7e46
	defb 0f0h,0b0h	; 7e48
	defb 020h,050h	; 7e4a

; ----------------------------------------------------------------------
; DATOS objeto_06: Objeto: pieza de la MAGNUM, sector 2. 16x16 puntos y cuatro
;   colores
;   0x7e4c..0x7e70  (36 bytes)
DATA_objeto_06:
	defb 000h,000h	; 7e4c
	defb 000h,000h	; 7e4e
	defb 0f4h,004h	; 7e50
	defb 060h,005h	; 7e52
	defb 03fh,0f7h	; 7e54
	defb 095h,055h	; 7e56
	defb 0c0h,004h	; 7e58
	defb 06dh,0b4h	; 7e5a
	defb 000h,007h	; 7e5c
	defb 091h,0a4h	; 7e5e
	defb 021h,0a0h	; 7e60
	defb 04fh,034h	; 7e62
	defb 098h,000h	; 7e64
	defb 020h,000h	; 7e66
	defb 000h,000h	; 7e68
	defb 000h,000h	; 7e6a
	defb 050h,050h	; 7e6c
	defb 020h,020h	; 7e6e

; ----------------------------------------------------------------------
; DATOS objeto_07: Objeto: llave del sector 2. 16x16 puntos y cuatro colores
;   0x7e70..0x7e94  (36 bytes)
DATA_objeto_07:
	defb 060h,006h	; 7e70
	defb 0d0h,00dh	; 7e72
	defb 0a0h,0cah	; 7e74
	defb 040h,004h	; 7e76
	defb 008h,000h	; 7e78
	defb 004h,000h	; 7e7a
	defb 002h,004h	; 7e7c
	defb 001h,000h	; 7e7e
	defb 000h,09eh	; 7e80
	defb 000h,039h	; 7e82
	defb 070h,034h	; 7e84
	defb 0e9h,029h	; 7e86
	defb 0d0h,012h	; 7e88
	defb 0a0h,000h	; 7e8a
	defb 040h,000h	; 7e8c
	defb 000h,000h	; 7e8e
	defb 0f0h,0b0h	; 7e90
	defb 020h,050h	; 7e92

; ----------------------------------------------------------------------
; DATOS objeto_08: Objeto: pieza de la MAGNUM, sector 1. 16x16 puntos y cuatro
;   colores
;   0x7e94..0x7eb8  (36 bytes)
DATA_objeto_08:
	defb 000h,000h	; 7e94
	defb 07fh,080h	; 7e96
	defb 005h,0e3h	; 7e98
	defb 00fh,0f8h	; 7e9a
	defb 001h,03eh	; 7e9c
	defb 000h,027h	; 7e9e
	defb 000h,003h	; 7ea0
	defb 000h,008h	; 7ea2
	defb 000h,055h	; 7ea4
	defb 000h,0aah	; 7ea6
	defb 001h,055h	; 7ea8
	defb 002h,0aah	; 7eaa
	defb 005h,050h	; 7eac
	defb 00ah,083h	; 7eae
	defb 010h,00ch	; 7eb0
	defb 00fh,0f0h	; 7eb2
	defb 050h,050h	; 7eb4
	defb 0c0h,020h	; 7eb6

; ----------------------------------------------------------------------
; DATOS objeto_09: Objeto: llave del sector 1. 16x16 puntos y cuatro colores
;   0x7eb8..0x7edc  (36 bytes)
DATA_objeto_09:
	defb 060h,006h	; 7eb8
	defb 0d0h,00dh	; 7eba
	defb 0a0h,0cah	; 7ebc
	defb 040h,004h	; 7ebe
	defb 008h,000h	; 7ec0
	defb 004h,000h	; 7ec2
	defb 002h,004h	; 7ec4
	defb 001h,000h	; 7ec6
	defb 000h,09eh	; 7ec8
	defb 000h,039h	; 7eca
	defb 070h,034h	; 7ecc
	defb 0e9h,029h	; 7ece
	defb 0d0h,012h	; 7ed0
	defb 0a0h,000h	; 7ed2
	defb 040h,000h	; 7ed4
	defb 000h,000h	; 7ed6
	defb 0f0h,0b0h	; 7ed8
	defb 0f0h,0b0h	; 7eda

; ----------------------------------------------------------------------
; DATOS objeto_10: Objeto: proteccion contra todo. 16x16 puntos y cuatro
;   colores
;   0x7edc..0x7f00  (36 bytes)
DATA_objeto_10:
	defb 020h,002h	; 7edc
	defb 070h,047h	; 7ede
	defb 0f3h,02eh	; 7ee0
	defb 076h,03ch	; 7ee2
	defb 03ch,0bch	; 7ee4
	defb 01ch,0f4h	; 7ee6
	defb 03eh,0e2h	; 7ee8
	defb 006h,020h	; 7eea
	defb 043h,080h	; 7eec
	defb 030h,0e0h	; 7eee
	defb 00ah,079h	; 7ef0
	defb 006h,034h	; 7ef2
	defb 004h,060h	; 7ef4
	defb 00ah,030h	; 7ef6
	defb 000h,010h	; 7ef8
	defb 021h,008h	; 7efa
	defb 0b0h,0f0h	; 7efc
	defb 0f0h,0b0h	; 7efe

; ----------------------------------------------------------------------
; DATOS guerrero_huesos: El guerrero al tocar algo mortal: el esqueleto. Como
;   los demas
;   0x7f00..0x7f60  (96 bytes)
DATA_guerrero_huesos:
	defb 000h,0ffh,000h,0ffh	; 7f00
	defb 000h,0c6h,000h,00ch	; 7f04
	defb 039h,080h,0f3h,000h	; 7f08
	defb 072h,000h,00bh,000h	; 7f0c
	defb 044h,000h,005h,000h	; 7f10
	defb 065h,000h,014h,000h	; 7f14
	defb 0e5h,000h,0f5h,000h	; 7f18
	defb 0e1h,000h,0f3h,000h	; 7f1c
	defb 0dch,000h,043h,000h	; 7f20
	defb 076h,000h,0f6h,000h	; 7f24
	defb 00ah,080h,066h,000h	; 7f28
	defb 002h,0f0h,004h,001h	; 7f2c
	defb 004h,0f0h,002h,000h	; 7f30
	defb 004h,0f0h,002h,000h	; 7f34
	defb 004h,0f0h,002h,000h	; 7f38
	defb 002h,0e0h,004h,001h	; 7f3c
	defb 01ch,0c0h,000h,013h	; 7f40
	defb 017h,0c1h,0c4h,001h	; 7f44
	defb 005h,0e0h,078h,088h	; 7f48
	defb 000h,0f2h,02fh,022h	; 7f4c
	defb 002h,0fdh,005h,055h	; 7f50
	defb 000h,0feh,0b0h,0aah	; 7f54
	defb 001h,0fdh,028h,055h	; 7f58
	defb 003h,0fah,042h,0aah	; 7f5c

; ----------------------------------------------------------------------
; DATOS fuente_4: Lineas 10070 a 10180, esta ya para el MSX: es la rutina que
;   en el juego quedo en 0x9259
;   0x7f60..0x8000  (160 bytes)
DATA_fuente_4:
	defb 049h,052h,020h,044h,045h,020h,041h,054h,052h,049h,042h,055h,054h,04fh,053h,00dh	; 7f60  IR DE ATRIBUTOS.
	defb 056h,027h,04ch,044h,009h,042h,02ch,031h,032h,038h,00dh,060h,027h,04ch,044h,009h	; 7f70  V'LD.B,128.`'LD.
	defb 041h,02ch,04ch,00dh,06ah,027h,04fh,055h,054h,009h,028h,023h,039h,039h,029h,02ch	; 7f80  A,L.j'OUT.(#99),
	defb 041h,00dh,074h,027h,04ch,044h,009h,041h,02ch,048h,00dh,07eh,027h,04fh,052h,009h	; 7f90  A.t'LD.A,H.~'OR.
	defb 036h,034h,00dh,088h,027h,04fh,055h,054h,009h,028h,023h,039h,039h,029h,02ch,041h	; 7fa0  64..'OUT.(#99),A
	defb 00dh,092h,027h,058h,04fh,052h,009h,041h,00dh,09ch,027h,050h,04fh,041h,054h,031h	; 7fb0  ..'XOR.A..'POAT1
	defb 031h,03ah,04fh,055h,054h,009h,028h,023h,039h,038h,029h,02ch,041h,00dh,0a6h,027h	; 7fc0  1:OUT.(#98),A..'
	defb 044h,04ah,04eh,05ah,009h,050h,04fh,041h,054h,031h,031h,00dh,0b0h,027h,00dh,0bah	; 7fd0  DJNZ.POAT11..'..
	defb 027h,04ch,044h,009h,048h,04ch,02ch,031h,033h,030h,035h,036h,009h,03bh,044h,049h	; 7fe0  'LD.HL,13056.;DI
	defb 052h,020h,044h,045h,020h,041h,054h,052h,049h,042h,055h,054h,04fh,053h,00dh,0c4h	; 7ff0  R DE ATRIBUTOS..
