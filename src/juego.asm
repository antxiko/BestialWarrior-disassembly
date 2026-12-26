; ==========================================================================
; BESTIAL WARRIOR - MSX (Dinamic) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x084d0


; ======================================================================
; CODIGO 0x84d0..0x85d2  (258 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BESTIAL WARRIOR =====
; El programa entero va aqui (0x84D0-0xCB51); las salas, las piezas y los sonidos estan en src/mapas.asm (0x4000-0x7FFF) y los dibujos de los
; enemigos en src/enemigos.asm (0x1800-0x3FFF). La pagina 0 es RAM con una copia de la BIOS delante. La partida se arma en tres bufers de 32
; casillas de ancho: el dibujo (0xDE00), los colores (0x6C80) y el tipo de cada casilla (0x6E40), que es con lo que se choca.
; ----------------------------------------------------------------------
vram_casilla:		; De casilla a direccion de la VRAM: B la fila, C la columna. PANDIR, en la fuente de los autores
	push de			;84d0
	push bc			;84d1
	sla b		;84d2   ; de casillas a puntos
	sla b		;84d4
	sla b		;84d6
	sla c		;84d8
	sla c		;84da
	sla c		;84dc   ; pasa a puntos
	jp vram_punto_1		;84de   ; sigue abajo
vram_punto:		; De puntos a VRAM: B la Y, C la X
	push de			;84e1
	push bc			;84e2
vram_punto_1:
	ld hl,00000h		;84e3   ; la tabla de dibujos
	ld a,b			;84e6
	srl a		;84e7   ; entre ocho
	srl a		;84e9
	srl a		;84eb
	and 01fh		;84ed   ; la fila, al byte alto
	or h			;84ef
	ld h,a			;84f0
	ld a,0f8h		;84f1
	and c			;84f3   ; la columna, por ocho
	ld c,a			;84f4
	ld a,b			;84f5
	and 007h		;84f6
	or l			;84f8   ; la linea dentro de la casilla
	or c			;84f9
	ld l,a			;84fa
	pop bc			;84fb
	pop de			;84fc
	ret			;84fd

; ----------------------------------------------------------------------
; ===== LOS BUFERS =====
; ----------------------------------------------------------------------
rellena_colores:		; Los colores del cuadro (28x14 casillas) con el valor A
	ld hl,06c82h		;84fe   ; fila 0, columna 2
	ld de,00004h		;8501   ; se salta las cuatro de fuera
	ld b,00eh		;8504   ; catorce filas
rellena_colores_1:
	call catorce_bytes		;8506   ; catorce bytes
	call catorce_bytes		;8509   ; y otros catorce
	add hl,de			;850c
	djnz rellena_colores_1		;850d
	ret			;850f
rellena_tipos:		; Los tipos de casilla del cuadro con el valor A
	ld hl,06e82h		;8510   ; fila 0 del cuadro, columna 2
	ld de,00004h		;8513
	ld b,00eh		;8516
rellena_tipos_1:
	call catorce_bytes		;8518   ; catorce bytes
	call catorce_bytes		;851b   ; catorce bytes
	add hl,de			;851e
	djnz rellena_tipos_1		;851f
	ret			;8521
rellena_dibujo:		; Las 112 lineas del cuadro con el valor A
	ld hl,0e002h		;8522   ; linea 16, columna 2
	ld de,00004h		;8525
	ld b,070h		;8528   ; 112 lineas
rellena_dibujo_1:
	call catorce_bytes		;852a   ; catorce bytes
	call catorce_bytes		;852d   ; catorce bytes
	add hl,de			;8530
	djnz rellena_dibujo_1		;8531
	ret			;8533
catorce_bytes:
	ld (hl),a			;8534
	inc l			;8535
	ld (hl),a			;8536
	inc l			;8537
	ld (hl),a			;8538
	inc l			;8539
	ld (hl),a			;853a
	inc l			;853b
	ld (hl),a			;853c
	inc l			;853d
	ld (hl),a			;853e
	inc l			;853f
	ld (hl),a			;8540
	inc l			;8541
	ld (hl),a			;8542
	inc l			;8543
	ld (hl),a			;8544
	inc l			;8545
	ld (hl),a			;8546
	inc l			;8547
	ld (hl),a			;8548
	inc l			;8549
	ld (hl),a			;854a
	inc l			;854b
	ld (hl),a			;854c
	inc l			;854d
	ld (hl),a			;854e
	inc l			;854f
	ret			;8550
color_de_punto:		; Direccion del color que le toca al punto B (Y), C (X), sin contar la fila de arriba. Solo lo usan las estrellas
	push bc			;8551
	srl c		;8552
	srl c		;8554
	srl c		;8556
	srl b		;8558
	srl b		;855a
	srl b		;855c
	jp color_de_casilla_1		;855e
color_de_casilla:		; Direccion en el bufer de colores de la fila B y la columna C
	push bc			;8561
color_de_casilla_1:
	ld hl,06c80h		;8562   ; el bufer de colores
	ld a,b			;8565
	rrca			;8566   ; la fila por 32
	rrca			;8567
	rrca			;8568
	ld b,a			;8569
	and 0e0h		;856a
	or c			;856c
	add a,l			;856d
	ld l,a			;856e
	jp nc,color_de_casilla_2		;856f   ; si se pasa de 256
	inc h			;8572
color_de_casilla_2:
	ld a,b			;8573
	and 003h		;8574   ; los dos bits altos
	add a,h			;8576
	ld h,a			;8577
	pop bc			;8578
	ret			;8579
tipo_de_punto:		; Direccion en el bufer de tipos de lo que hay en el punto B (Y), C (X)
	push bc			;857a
	srl c		;857b   ; de puntos a casillas
	srl c		;857d
	srl c		;857f
	srl b		;8581   ; y la fila
	srl b		;8583
	srl b		;8585
	jp tipo_de_casilla_1		;8587
tipo_de_casilla:		; Lo mismo con casillas. Nadie entra por aqui: el jp de 0x8587 se la salta
	push bc			;858a
tipo_de_casilla_1:
	ld hl,06e40h		;858b   ; el bufer de tipos: dos filas antes que lo que se ve
	ld a,b			;858e
	rrca			;858f   ; la fila por 32
	rrca			;8590
	rrca			;8591
	ld b,a			;8592
	and 0e0h		;8593
	or c			;8595
	add a,l			;8596
	ld l,a			;8597
	jp nc,tipo_de_casilla_2		;8598
	inc h			;859b
tipo_de_casilla_2:
	ld a,b			;859c
	and 003h		;859d
	add a,h			;859f
	ld h,a			;85a0
	pop bc			;85a1
	ret			;85a2
azar:		; A = un numero al azar. La cuenta va sobre su propia semilla, no sobre el registro R
	push hl			;85a3
	push de			;85a4
	push bc			;85a5
	ld bc,(085d2h)		;85a6   ; la semilla
	ld h,b			;85aa
	ld l,c			;85ab
	sla l		;85ac
	rl h		;85ae   ; por 3
	add hl,bc			;85b0   ; BC, tres veces la semilla
	ld b,h			;85b1
	ld c,l			;85b2
	sla l		;85b3
	rl h		;85b5
	ld d,l			;85b7
	sla l		;85b8
	rl h		;85ba
	sla l		;85bc
	rl h		;85be
	add hl,bc			;85c0   ; por cinco
	ld b,h			;85c1
	ld c,l			;85c2
	ld h,d			;85c3
	ld l,029h		;85c4
	and a			;85c6
	sbc hl,bc		;85c7   ; y se lo resta
	ld (085d2h),hl		;85c9   ; la nueva
	ld a,l			;85cc   ; mezcla sus dos bytes
	xor h			;85cd
	pop bc			;85ce
	pop de			;85cf
	pop hl			;85d0
	ret			;85d1

; ----------------------------------------------------------------------
; DATOS semilla: La semilla del azar. Empieza en 0 y la pisa 0x9AFE con la de
;   cada sala que tiene estrellas
;   0x85d2..0x85d4  (2 bytes)
DATA_semilla:
	defb 000h,000h	; 85d2

; ======================================================================
; CODIGO 0x85d4..0x86ae  (218 bytes)
; ======================================================================


baja_una_linea:		; HL, a la linea de debajo en la VRAM. No la llama nadie
	ld a,l			;85d4
	and 007h		;85d5   ; la linea de la casilla
	cp 007h		;85d7   ; la ultima?
	jp nz,baja_una_linea_1		;85d9
	ld a,l			;85dc
	and 0f8h		;85dd   ; vuelve a la primera
	ld l,a			;85df
	inc h			;85e0   ; de la fila de casillas siguiente
	ret			;85e1
baja_una_linea_1:
	inc hl			;85e2
	ret			;85e3
bufer_casilla:		; De casilla a direccion del bufer de dibujo: B la fila, C la columna
	push de			;85e4
	push bc			;85e5
	sla b		;85e6
	sla b		;85e8
	sla b		;85ea
	sla c		;85ec
	sla c		;85ee
	sla c		;85f0
	jp bufer_punto_1		;85f2
bufer_punto:		; De puntos a direccion del bufer de dibujo: B la Y, C la X
	push de			;85f5
	push bc			;85f6
bufer_punto_1:
	ld hl,0de00h		;85f7   ; treinta y dos bytes por linea
	ld a,c			;85fa
	srl a		;85fb
	srl a		;85fd
	srl a		;85ff   ; la columna
	and 01fh		;8601   ; 0 a 31
	ld c,a			;8603
	ld a,b			;8604
	rrca			;8605   ; la Y por 32
	rrca			;8606
	rrca			;8607
	ld b,a			;8608
	and 01fh		;8609
	add a,h			;860b
	ld h,a			;860c
	ld a,b			;860d
	and 0e0h		;860e
	or l			;8610
	or c			;8611
	ld l,a			;8612
	pop bc			;8613
	pop de			;8614
	ret			;8615
toca_en_columna:		; Junta con OR los tipos de una columna de casillas, desde HL y tan alta como lo que se mueve
	push bc			;8616
	ld a,(07180h)		;8617   ; su alto
	srl a		;861a
	srl a		;861c   ; el alto, en casillas
	srl a		;861e
	ld b,a			;8620
	ld a,(0717eh)		;8621   ; la Y de lo que se mueve
	and 007h		;8624
	ld de,00020h		;8626
	jp z,toca_en_columna_1		;8629   ; si esta a caballo de dos, una mas
	inc b			;862c   ; la fila siguiente
toca_en_columna_1:
	ld a,(hl)			;862d   ; el tipo de la primera
	add hl,de			;862e
	dec b			;862f
	jp z,toca_en_columna_3		;8630
toca_en_columna_2:
	or (hl)			;8633   ; junta el de la siguiente
	add hl,de			;8634
	djnz toca_en_columna_2		;8635
toca_en_columna_3:
	pop bc			;8637
	ret			;8638
toca_en_fila:		; Junta con OR los tipos de una fila de casillas, desde HL y tan ancha como lo que se mueve
	push bc			;8639
	ld a,(0717fh)		;863a   ; su ancho en columnas y su alto
	ld b,a			;863d
	dec b			;863e
	ld a,(0717dh)		;863f   ; la X de lo que se mueve
	and 007h		;8642
	jp z,toca_en_fila_1		;8644
	inc b			;8647   ; si esta a caballo de dos, una mas
toca_en_fila_1:
	ld a,(hl)			;8648   ; el de la primera
	dec b			;8649
	jp z,toca_en_fila_3		;864a
	inc hl			;864d
toca_en_fila_2:
	or (hl)			;864e   ; y los demas
	inc hl			;864f
	djnz toca_en_fila_2		;8650
toca_en_fila_3:
	pop bc			;8652
	ret			;8653

; ----------------------------------------------------------------------
; El choque se mira con las X y las Y de los dos dibujos y sus tamanos, sin mirar los puntos: dos rectangulos.
; ----------------------------------------------------------------------
se_tocan:		; Lo que se mueve (0x717D) contra 0x741D: A = 1 si se tapan
	ld a,(0741fh)		;8654   ; el tamano del que puede chocar
	dec a			;8657
	sla a		;8658
	sla a		;865a   ; los puntos de ancho del otro
	sla a		;865c
	dec a			;865e
	ld e,a			;865f
	ld a,(0717fh)		;8660   ; su ancho en columnas y su alto
	dec a			;8663
	sla a		;8664
	sla a		;8666   ; los suyos
	sla a		;8668
	dec a			;866a
	add a,e			;866b   ; hasta donde puede llegar
	ld e,a			;866c
	ld a,(07420h)		;866d   ; el alto del que puede chocar
	dec a			;8670
	ld d,a			;8671
	ld a,(07180h)		;8672   ; su alto
	dec a			;8675
	add a,d			;8676   ; los dos altos
	ld d,a			;8677
	ld a,(0717dh)		;8678   ; la X de lo que se mueve
	ld c,a			;867b
	ld a,(0741dh)		;867c   ; la X y la Y del que puede chocar
	ld b,a			;867f
	ld a,(0741fh)		;8680   ; el tamano del que puede chocar
	dec a			;8683
	sla a		;8684
	sla a		;8686
	sla a		;8688
	dec a			;868a   ; la distancia en X
	add a,b			;868b
	sub c			;868c
	jp c,se_tocan_1		;868d   ; esta a la izquierda
	cp e			;8690
	jp nc,se_tocan_1		;8691   ; o demasiado a la derecha
	ld a,(0717eh)		;8694   ; la Y de lo que se mueve
	ld c,a			;8697
	ld a,(0741eh)		;8698   ; la Y del que puede chocar
	ld b,a			;869b
	ld a,(07420h)		;869c   ; el alto del que puede chocar
	dec a			;869f
	add a,b			;86a0
	sub c			;86a1   ; la distancia en Y
	jp c,se_tocan_1		;86a2   ; esta por encima
	cp d			;86a5
	jp nc,se_tocan_1		;86a6   ; o demasiado por debajo
	ld a,001h		;86a9   ; se tapan
	ret			;86ab
se_tocan_1:
	xor a			;86ac   ; no se tapan
	ret			;86ad

; ----------------------------------------------------------------------
; DATOS vacio_86ae: Ceros
;   0x86ae..0x88b8  (522 bytes)
DATA_vacio_86ae:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 870e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 871e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 872e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 873e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 874e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 875e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 876e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 877e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 878e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 879e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 880e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 881e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 882e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 883e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 884e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 885e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 886e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 887e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 888e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 889e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88ae  ..........

; ======================================================================
; CODIGO 0x88b8..0x894a  (146 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE =====
; ----------------------------------------------------------------------
arranca:		; DEFUSR1=35000 en la linea 130 del cargador
	di			;88b8
	xor a			;88b9
	ld (0894ah),a		;88ba   ; la pagina 0
	call busca_ram		;88bd   ; busca donde hay RAM y la deja puesta
	ld a,(0f934h)		;88c0   ; la ranura de RAM encontrada
	ld (0f932h),a		;88c3   ; para nada: 0xF932 no la lee nadie despues
	ld a,040h		;88c6
	ld (0894ah),a		;88c8   ; la pagina 1
	call busca_ram		;88cb   ; la misma busqueda: el BASIC deja de verse
	jp prepara		;88ce
busca_ram:		; RAM en la pagina de 0x894A. Es la misma rutina que la de la pantalla de carga (0xD76A), pero sin volver a poner lo de antes
	ld a,003h		;88d1   ; empieza por la ranura 3
busca_ram_1:
	ld (0894bh),a		;88d3   ; guarda la ranura primaria que se prueba
	ld e,a			;88d6
	ld d,000h		;88d7
	ld hl,0fcc1h		;88d9   ; EXPTBL
	add hl,de			;88dc
	bit 7,(hl)		;88dd   ; ampliada?
	jp nz,busca_ram_ampliada		;88df
	ld a,(0894ah)		;88e2   ; la pagina donde se busca RAM
	ld h,a			;88e5
	ld l,000h		;88e6
	ld a,(0894bh)		;88e8   ; la ranura que se prueba
	ld (0f934h),a		;88eb   ; guarda la ranura de RAM encontrada
	call pon_ranura		;88ee   ; la pone
	call es_ram		;88f1   ; es RAM?
	ret z			;88f4
busca_ram_otra:
	ld a,(0894bh)		;88f5   ; la siguiente
	sub 001h		;88f8
	jp nc,busca_ram_1		;88fa
	ld (0f934h),a		;88fd   ; guarda la ranura de RAM encontrada
	ret			;8900
busca_ram_ampliada:
	xor a			;8901   ; la secundaria 0
busca_ram_ampliada_1:
	ld (0894ch),a		;8902   ; guarda la secundaria que se prueba
	rlca			;8905
	rlca			;8906
	and 00ch		;8907
	set 7,a		;8909   ; bit 7: ranura ampliada
	ld e,a			;890b
	ld a,(0894bh)		;890c   ; la ranura primaria que se prueba
	or e			;890f
	ld e,a			;8910
	ld a,(0894ah)		;8911   ; la pagina donde se busca RAM
	ld h,a			;8914
	ld l,000h		;8915
	ld a,e			;8917
	ld (0f934h),a		;8918   ; guarda la ranura de RAM encontrada
	call pon_ranura		;891b
	call es_ram		;891e
	ret z			;8921
	ld a,(0894ch)		;8922   ; la secundaria que se prueba
	inc a			;8925
	cp 004h		;8926
	jp c,busca_ram_ampliada_1		;8928
	jp busca_ram_otra		;892b
es_ram:		; Z si lo que se escribe ahi se queda. No repone lo que habia: en 0x4000 pisa las letras 32 y 33 (el espacio y la !)
	ld a,(0894ah)		;892e   ; la pagina donde se busca RAM
	ld d,a			;8931
	ld e,000h		;8932
	ld hl,busca_ram		;8934   ; copia 16 bytes del programa
	ld bc,00010h		;8937
	push hl			;893a
	push de			;893b
	ldir		;893c
	pop de			;893e
	pop hl			;893f
	ld b,010h		;8940
es_ram_1:
	ld a,(de)			;8942   ; los compara
	cp (hl)			;8943
	ret nz			;8944
	inc hl			;8945
	inc de			;8946
	djnz es_ram_1		;8947
	ret			;8949

; ----------------------------------------------------------------------
; DATOS pagina_buscada: El byte alto de la pagina donde se busca RAM
;   0x894a..0x894b  (1 bytes)
DATA_pagina_buscada:
	defb 000h	; 894a

; ----------------------------------------------------------------------
; DATOS primaria: La ranura primaria que se prueba
;   0x894b..0x894c  (1 bytes)
DATA_primaria:
	defb 000h	; 894b

; ----------------------------------------------------------------------
; DATOS secundaria: La secundaria
;   0x894c..0x894d  (1 bytes)
DATA_secundaria:
	defb 000h	; 894c

; ======================================================================
; CODIGO 0x894d..0x8b1e  (465 bytes)
; ======================================================================


pon_ranura:		; A, la ranura; HL, la pagina. La pone con codigo propio, sin la BIOS
	call mascaras		;894d   ; separa la ranura en mascaras
	jp m,pon_ampliada		;8950   ; es ampliada
	in a,(0a8h)		;8953   ; los selectores de ahora
	and c			;8955   ; los de las otras paginas
	or b			;8956
	out (0a8h),a		;8957   ; pone la ranura
	ret			;8959
pon_ampliada:
	push hl			;895a
	call pon_secundaria		;895b   ; pone la secundaria
	ld c,a			;895e
	ld b,000h		;895f
	ld a,l			;8961
	and h			;8962
	or d			;8963
	ld hl,0fcc5h		;8964   ; SLTTBL
	add hl,bc			;8967
	ld (hl),a			;8968
	pop hl			;8969
	ld a,c			;896a
	jp pon_ranura		;896b   ; luego, la primaria
mascaras:		; De la pagina y la ranura: E, los bits de la pagina; C, los demas; B, la primaria repetida
	di			;896e
	push af			;896f
	ld a,h			;8970   ; la pagina, 0 a 3
	rlca			;8971
	rlca			;8972
	and 003h		;8973
	ld e,a			;8975
	ld a,0c0h		;8976
mascaras_1:
	rlca			;8978
	rlca			;8979
	dec e			;897a
	jp p,mascaras_1		;897b
	ld e,a			;897e
	cpl			;897f
	ld c,a			;8980
	pop af			;8981
	push af			;8982
	and 003h		;8983   ; la primaria
	inc a			;8985
	ld b,a			;8986
	ld a,0abh		;8987
mascaras_2:
	add a,055h		;8989   ; 0x55 por ranura: repetida en las cuatro paginas
	djnz mascaras_2		;898b
	ld d,a			;898d
	and e			;898e
	ld b,a			;898f
	pop af			;8990
	and a			;8991
	ret			;8992   ; M si es ampliada
pon_secundaria:
	push af			;8993
	ld a,d			;8994
	and 0c0h		;8995
	ld c,a			;8997
	pop af			;8998
	push af			;8999
	ld d,a			;899a
	in a,(0a8h)		;899b
	ld b,a			;899d
	and 03fh		;899e
	or c			;89a0
	out (0a8h),a		;89a1   ; esa ranura en la pagina 3
	ld a,d			;89a3   ; la secundaria
	rrca			;89a4
	rrca			;89a5
	and 003h		;89a6
	ld d,a			;89a8
	ld a,0abh		;89a9
pon_secundaria_1:
	add a,055h		;89ab
	dec d			;89ad
	jp p,pon_secundaria_1		;89ae
	and e			;89b1
	ld d,a			;89b2
	ld a,e			;89b3
	cpl			;89b4
	ld h,a			;89b5
	ld a,(0ffffh)		;89b6   ; el selector se lee al reves
	cpl			;89b9
	ld l,a			;89ba
	and h			;89bb
	or d			;89bc
	ld (0ffffh),a		;89bd   ; escribe el nuevo
	ld a,b			;89c0   ; deja la pagina 3 como estaba
	out (0a8h),a		;89c1
	pop af			;89c3
	and 003h		;89c4
	ret			;89c6
prepara:
	ld hl,04000h		;89c7   ; el espacio de las letras
	ld b,008h		;89ca   ; sus ocho bytes
prepara_1:
	ld (hl),000h		;89cc
	inc hl			;89ce
	djnz prepara_1		;89cf
	ld a,000h		;89d1
	ld (07458h),a		;89d3   ; el contador de interrupciones
	ld hl,06e40h		;89d6   ; la segunda mitad del bufer de colores y los tipos
	ld bc,00260h		;89d9   ; 608 bytes: ahi venia la fuente de los autores
prepara_2:
	ld (hl),000h		;89dc
	inc hl			;89de
	dec bc			;89df
	ld a,b			;89e0
	or c			;89e1
	jp nz,prepara_2		;89e2
	ld hl,093cbh		;89e5   ; la interrupcion
	ld (00039h),hl		;89e8   ; en el jp de 0x0038
	im 1		;89eb
	ei			;89ed
	call teclas_de_salida		;89ee   ; las teclas de salida
	call creditos		;89f1   ; los creditos

; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
menu:
	call cierra_cuadro		;89f4   ; borra la pantalla
	call suena_menu		;89f7   ; un sonido en el canal A
	ld hl,08e36h		;89fa   ; 1 KEYBOARD
	call letrero		;89fd   ; lo escribe
	ld hl,08e44h		;8a00   ; 2 JOYSTICK
	call letrero		;8a03   ; lo escribe
	ld de,0d2f0h		;8a06   ; el rotulo
	call pinta_rotulo		;8a09   ; lo pinta
	ld hl,08e6bh		;8a0c   ; el copyright
	call letrero		;8a0f   ; lo escribe
	ld hl,08e52h		;8a12   ; 3 REDEFINE
	call letrero		;8a15   ; lo escribe
	ld hl,08e60h		;8a18   ; 0 JUGAR
	call letrero		;8a1b   ; lo escribe
mira_menu:		; Las opciones estan en las cifras: la fila 0 del teclado
	call mira_tecla		;8a1e   ; una tecla: C la fila, B sus bits
	ld a,c			;8a21
	sub 040h		;8a22
	cp 000h		;8a24
	jp nz,mira_menu_2_1		;8a26   ; solo la fila 0
	ld a,b			;8a29
	cp 001h		;8a2a   ; el 0
	jp z,juega		;8a2c   ; juega
	ld a,b			;8a2f
	cp 008h		;8a30
	jp nz,mira_menu_1		;8a32   ; el 3
	jp redefine		;8a35
mira_menu_1:
	ld a,b			;8a38
	cp 002h		;8a39   ; el 1
	jp nz,mira_menu_2		;8a3b
	call elige_teclado		;8a3e   ; con el teclado
	jp mira_menu_2_1		;8a41
mira_menu_2:
	cp 004h		;8a44   ; el 2
	jp nz,mira_menu_2_1		;8a46
	call elige_palanca		;8a49   ; con la palanca
	jp mira_menu_2_1		;8a4c
mira_menu_2_1:
	jp mira_menu		;8a4f
teclas_de_salida:		; DERECHA y las demas: C, la fila mas 0x40; B, su bit
	ld c,044h		;8a52   ; fila 4, bit 5
	ld b,020h		;8a54   ; la P
	ld (0750eh),bc		;8a56   ; guarda la tecla de DERECHA: fila mas 0x40 y bit
	ld c,044h		;8a5a   ; fila 4, bit 4
	ld b,010h		;8a5c   ; la O
	ld (07510h),bc		;8a5e   ; guarda la tecla de IZQUIERDA
	ld c,044h		;8a62   ; fila 4, bit 6
	ld b,040h		;8a64   ; la Q
	ld (07512h),bc		;8a66   ; guarda la tecla de ARRIBA
	ld c,048h		;8a6a   ; fila 8, bit 0
	ld b,001h		;8a6c   ; el espacio
	ld (07514h),bc		;8a6e   ; guarda la tecla de DISPARO
	ld c,040h		;8a72   ; fila 0, bit 0
	ld b,001h		;8a74   ; el 0
	ld (07516h),bc		;8a76   ; guarda la tecla de PAUSA
	ld c,041h		;8a7a   ; fila 1, bit 1
	ld b,002h		;8a7c   ; el 9
	ld (07518h),bc		;8a7e   ; guarda la tecla de ABORTAR
	ld c,042h		;8a82   ; fila 2, bit 6
	ld b,040h		;8a84   ; la A
	ld (0751ah),bc		;8a86   ; guarda la tecla de ABAJO
	ld hl,08ee8h		;8a8a   ; donde empieza la partida
	ld (0750ch),hl		;8a8d   ; guarda a donde salta JUGAR
	ld a,001h		;8a90   ; con el teclado
	ld (074d1h),a		;8a92   ; guarda con que se juega: 1, teclado; 2, palanca
	ret			;8a95
elige_teclado:
	call suena_opcion		;8a96   ; suena
	ld a,(074d1h)		;8a99   ; con que se juega: 1, teclado; 2, palanca
	cp 001h		;8a9c
	jp z,elige_teclado_1		;8a9e   ; ya estaba
	ld hl,074feh		;8aa1   ; las que habia guardadas
	ld de,0750eh		;8aa4   ; la tecla de DERECHA: fila mas 0x40 y bit
	ld bc,0000eh		;8aa7   ; siete teclas
	ldir		;8aaa
	ld a,001h		;8aac
	ld (074d1h),a		;8aae   ; guarda con que se juega: 1, teclado; 2, palanca
elige_teclado_1:
	ret			;8ab1
elige_palanca:
	call suena_opcion		;8ab2   ; suena
	ld a,(074d1h)		;8ab5   ; con que se juega: 1, teclado; 2, palanca
	cp 002h		;8ab8
	jp z,elige_palanca_1		;8aba   ; ya estaba
	ld hl,0750eh		;8abd   ; guarda las teclas
	ld de,074feh		;8ac0   ; las siete teclas, guardadas mientras se juega con la palanca
	ld bc,0000eh		;8ac3
	ldir		;8ac6
	ld c,040h		;8ac8
	ld b,001h		;8aca   ; con la palanca, PAUSA es el 0
	ld (07516h),bc		;8acc   ; guarda la tecla de PAUSA
	ld b,002h		;8ad0   ; y ABORTAR el 9
	ld (07518h),bc		;8ad2   ; guarda la tecla de ABORTAR
	ld a,002h		;8ad6
	ld (074d1h),a		;8ad8   ; guarda con que se juega: 1, teclado; 2, palanca
elige_palanca_1:
	ret			;8adb

; ----------------------------------------------------------------------
; ===== REDEFINIR =====
; ----------------------------------------------------------------------
redefine:
	call suena_opcion		;8adc   ; suena
	ld hl,01b00h		;8adf   ; los sprites
	ld a,l			;8ae2
	out (099h),a		;8ae3   ; el byte bajo de la direccion de la VRAM
	ld a,h			;8ae5
	or 040h		;8ae6   ; bit 6: para escribir
	out (099h),a		;8ae8   ; el byte alto de la direccion
	ld a,0d0h		;8aea   ; una Y de 0xD0: ninguno
	out (098h),a		;8aec   ; a la VRAM
	call cierra_cuadro		;8aee   ; borra la pantalla
	ld hl,08b1eh		;8af1   ; DERECHA
	call letrero		;8af4   ; lo escribe
	ld hl,08b2dh		;8af7   ; IZQUIERDA
	call letrero		;8afa   ; lo escribe
	ld hl,08b3ch		;8afd   ; ARRIBA
	call letrero		;8b00   ; lo escribe
	ld hl,08b4bh		;8b03   ; ABAJO
	call letrero		;8b06   ; lo escribe
	ld hl,08b5ah		;8b09   ; DISPARO
	call letrero		;8b0c   ; lo escribe
	ld hl,08b69h		;8b0f   ; PAUSA
	call letrero		;8b12   ; lo escribe
	ld hl,08b78h		;8b15   ; ABORTAR
	call letrero		;8b18   ; lo escribe
	jp pide_derecha		;8b1b   ; y a pedirlas

; ----------------------------------------------------------------------
; DATOS txt_derecha: Columna, fila, color y texto: DERECHA....
;   0x8b1e..0x8b2d  (15 bytes)
DATA_txt_derecha:
	defb 00ah,005h,001h	; 8b1e
	defb 044h,045h,052h,045h,043h,048h,041h,02eh,02eh,02eh,02eh,00dh	; 8b21  DERECHA.....

; ----------------------------------------------------------------------
; DATOS txt_izquierda: IZQUIERDA..
;   0x8b2d..0x8b3c  (15 bytes)
DATA_txt_izquierda:
	defb 00ah,006h,001h	; 8b2d
	defb 049h,05ah,051h,055h,049h,045h,052h,044h,041h,02eh,02eh,00dh	; 8b30  IZQUIERDA...

; ----------------------------------------------------------------------
; DATOS txt_arriba: ARRIBA.....
;   0x8b3c..0x8b4b  (15 bytes)
DATA_txt_arriba:
	defb 00ah,007h,001h	; 8b3c
	defb 041h,052h,052h,049h,042h,041h,02eh,02eh,02eh,02eh,02eh,00dh	; 8b3f  ARRIBA......

; ----------------------------------------------------------------------
; DATOS txt_abajo: ABAJO......
;   0x8b4b..0x8b5a  (15 bytes)
DATA_txt_abajo:
	defb 00ah,008h,001h	; 8b4b
	defb 041h,042h,041h,04ah,04fh,02eh,02eh,02eh,02eh,02eh,02eh,00dh	; 8b4e  ABAJO.......

; ----------------------------------------------------------------------
; DATOS txt_disparo: DISPARO....
;   0x8b5a..0x8b69  (15 bytes)
DATA_txt_disparo:
	defb 00ah,009h,001h	; 8b5a
	defb 044h,049h,053h,050h,041h,052h,04fh,02eh,02eh,02eh,02eh,00dh	; 8b5d  DISPARO.....

; ----------------------------------------------------------------------
; DATOS txt_pausa: PAUSA......
;   0x8b69..0x8b78  (15 bytes)
DATA_txt_pausa:
	defb 00ah,00ah,002h	; 8b69
	defb 050h,041h,055h,053h,041h,02eh,02eh,02eh,02eh,02eh,02eh,00dh	; 8b6c  PAUSA.......

; ----------------------------------------------------------------------
; DATOS txt_abortar: ABORTAR....
;   0x8b78..0x8b87  (15 bytes)
DATA_txt_abortar:
	defb 00ah,00bh,002h	; 8b78
	defb 041h,042h,04fh,052h,054h,041h,052h,02eh,02eh,02eh,02eh,00dh	; 8b7b  ABORTAR.....

; ======================================================================
; CODIGO 0x8b87..0x8da3  (540 bytes)
; ======================================================================


espera_tecla:		; Hasta que haya una apretada: C, la fila mas 0x40; B, sus bits
	ld c,000h		;8b87
espera_tecla_1:
	push bc			;8b89
	ld a,c			;8b8a
	call 00141h		;8b8b   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	pop bc			;8b8e
	cpl			;8b8f   ; un 1 por tecla apretada
	ld e,a			;8b90
	and a			;8b91
	jp nz,espera_tecla_ya		;8b92
	inc c			;8b95
	ld a,c			;8b96
	cp 00ah		;8b97   ; diez filas
	jp nz,espera_tecla_1		;8b99
	jp espera_tecla		;8b9c
espera_tecla_ya:
	ld a,c			;8b9f
	add a,040h		;8ba0   ; como las guarda la tabla de teclas
	ld c,a			;8ba2
	ld a,e			;8ba3
	ld b,a			;8ba4
	ret			;8ba5
mira_tecla:		; Una sola pasada: si no hay ninguna, B vale 0
	ld c,000h		;8ba6
mira_tecla_1:
	push bc			;8ba8
	ld a,c			;8ba9
	call 00141h		;8baa   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	pop bc			;8bad
	cpl			;8bae
	ld e,a			;8baf
	and a			;8bb0
	jp nz,mira_tecla_2		;8bb1
	inc c			;8bb4
	ld a,c			;8bb5
	cp 00ah		;8bb6
	jp nz,mira_tecla_1		;8bb8
mira_tecla_2:
	ld a,c			;8bbb
	add a,040h		;8bbc
	ld c,a			;8bbe
	ld a,e			;8bbf
	ld b,a			;8bc0
	ret			;8bc1
juega:
	ld hl,(0750ch)		;8bc2   ; vale siempre 0x8EE8
	jp (hl)			;8bc5   ; la partida
pide_derecha:
	call espera_tecla		;8bc6   ; espera una tecla
	call una_sola		;8bc9   ; una sola tecla?
	and a			;8bcc   ; 1: mas de una
	jp nz,pide_derecha		;8bcd   ; pide otra
	ld (0750eh),bc		;8bd0   ; guarda la tecla de DERECHA: fila mas 0x40 y bit
	call nombre_de_tecla		;8bd4   ; su nombre
	ld hl,08da3h		;8bd7   ; su nombre, dos letras
	ld (hl),c			;8bda   ; donde se compone el letrero
	inc hl			;8bdb
	ld (hl),b			;8bdc
	dec hl			;8bdd
	ld de,00000h		;8bde   ; con los primeros colores
	ld bc,00515h		;8be1   ; fila 5, columna 21
	call letrero_en		;8be4   ; lo escribe
	call suena_tecla		;8be7   ; suena
pide_izquierda:
	call espera_tecla		;8bea   ; espera una tecla
	call repetida_derecha		;8bed   ; distinta de las de antes y una sola
	and a			;8bf0
	jp nz,pide_izquierda		;8bf1   ; repetida: pide otra
	ld (07510h),bc		;8bf4   ; guarda la tecla de IZQUIERDA
	call nombre_de_tecla		;8bf8
	ld hl,08da3h		;8bfb   ; su nombre, dos letras
	ld (hl),c			;8bfe   ; donde se compone el letrero
	inc hl			;8bff
	ld (hl),b			;8c00
	dec hl			;8c01
	ld bc,00615h		;8c02   ; fila 6
	ld de,00000h		;8c05
	call letrero_en		;8c08   ; lo escribe
	call suena_tecla		;8c0b   ; suena
pide_arriba:
	call espera_tecla		;8c0e   ; espera una tecla
	call repetida_izquierda		;8c11   ; distinta de las de antes y una sola
	and a			;8c14
	jp nz,pide_arriba		;8c15   ; repetida: pide otra
	ld (07512h),bc		;8c18   ; guarda la tecla de ARRIBA
	call nombre_de_tecla		;8c1c
	ld hl,08da3h		;8c1f   ; su nombre, dos letras
	ld (hl),c			;8c22   ; donde se compone el letrero
	inc hl			;8c23
	ld (hl),b			;8c24
	dec hl			;8c25
	ld bc,00715h		;8c26   ; fila 7
	ld de,00000h		;8c29
	call letrero_en		;8c2c   ; lo escribe
	call suena_tecla		;8c2f   ; suena
pide_abajo:
	call espera_tecla		;8c32   ; espera una tecla
	call repetida_arriba		;8c35   ; distinta de las de antes y una sola
	and a			;8c38
	jp nz,pide_abajo		;8c39   ; repetida: pide otra
	ld (0751ah),bc		;8c3c   ; guarda la tecla de ABAJO
	call nombre_de_tecla		;8c40
	ld hl,08da3h		;8c43   ; su nombre, dos letras
	ld (hl),c			;8c46   ; donde se compone el letrero
	inc hl			;8c47
	ld (hl),b			;8c48
	dec hl			;8c49
	ld bc,00815h		;8c4a   ; fila 8
	ld de,00000h		;8c4d
	call letrero_en		;8c50   ; lo escribe
	call suena_tecla		;8c53   ; suena
pide_disparo:
	call espera_tecla		;8c56   ; espera una tecla
	call repetida_abajo		;8c59   ; distinta de las de antes y una sola
	and a			;8c5c
	jp nz,pide_disparo		;8c5d   ; repetida: pide otra
	ld (07514h),bc		;8c60   ; guarda la tecla de DISPARO
	call nombre_de_tecla		;8c64
	ld hl,08da3h		;8c67   ; su nombre, dos letras
	ld (hl),c			;8c6a   ; donde se compone el letrero
	inc hl			;8c6b
	ld (hl),b			;8c6c
	dec hl			;8c6d
	ld bc,00915h		;8c6e   ; fila 9
	ld de,00000h		;8c71
	call letrero_en		;8c74   ; lo escribe
	call suena_tecla		;8c77   ; suena
pide_pausa:
	call espera_tecla		;8c7a   ; espera una tecla
	call repetida_disparo		;8c7d   ; distinta de las de antes y una sola
	and a			;8c80
	jp nz,pide_pausa		;8c81   ; repetida: pide otra
	ld (07516h),bc		;8c84   ; guarda la tecla de PAUSA
	call nombre_de_tecla		;8c88
	ld hl,08da3h		;8c8b   ; su nombre, dos letras
	ld (hl),c			;8c8e   ; donde se compone el letrero
	inc hl			;8c8f
	ld (hl),b			;8c90
	dec hl			;8c91
	ld bc,00a15h		;8c92   ; fila 10
	ld de,00010h		;8c95   ; con los terceros colores
	call letrero_en		;8c98   ; lo escribe
	call suena_tecla		;8c9b   ; suena
pide_abortar:
	call espera_tecla		;8c9e   ; espera una tecla
	call repetida_pausa		;8ca1   ; distinta de las de antes y una sola
	and a			;8ca4
	jp nz,pide_abortar		;8ca5   ; repetida: pide otra
	ld (07518h),bc		;8ca8   ; guarda la tecla de ABORTAR
	call nombre_de_tecla		;8cac
	ld hl,08da3h		;8caf   ; su nombre, dos letras
	ld (hl),c			;8cb2   ; donde se compone el letrero
	inc hl			;8cb3
	ld (hl),b			;8cb4
	dec hl			;8cb5
	ld bc,00b15h		;8cb6   ; fila 11
	ld de,00010h		;8cb9
	call letrero_en		;8cbc   ; lo escribe
	call suena_tecla		;8cbf   ; suena
	ld hl,08ee8h		;8cc2   ; donde empieza la partida
	ld (0750ch),hl		;8cc5   ; guarda a donde salta JUGAR
	call espera_medio		;8cc8   ; espera medio segundo
	call espera_medio		;8ccb   ; y otro
	jp menu		;8cce   ; al menu
repetida_pausa:		; Mira si la tecla C, B es la de PAUSA y sigue con las demas. A = 1: esta repetida
	ld a,(07516h)		;8cd1   ; la tecla de PAUSA
	cp c			;8cd4
	jp nz,repetida_disparo		;8cd5   ; otra: la siguiente
	ld a,(07517h)		;8cd8   ; la tecla de PAUSA, su bit
	cp b			;8cdb
	jp nz,repetida_disparo		;8cdc
	jp no_vale		;8cdf   ; la misma tecla
repetida_disparo:		; Desde la de DISPARO
	ld a,(07514h)		;8ce2   ; la tecla de DISPARO
	cp c			;8ce5
	jp nz,repetida_abajo		;8ce6   ; otra: la siguiente
	ld a,(07515h)		;8ce9   ; la tecla de DISPARO, su bit
	cp b			;8cec
	jp nz,repetida_abajo		;8ced
	jp no_vale		;8cf0   ; la misma tecla
repetida_abajo:		; Desde la de ABAJO
	ld a,(0751ah)		;8cf3   ; la tecla de ABAJO
	cp c			;8cf6
	jp nz,repetida_arriba		;8cf7   ; otra: la siguiente
	ld a,(0751bh)		;8cfa   ; la tecla de ABAJO, su bit
	cp b			;8cfd
	jp nz,repetida_arriba		;8cfe
	jp no_vale		;8d01   ; la misma tecla
repetida_arriba:		; Desde la de ARRIBA
	ld a,(07512h)		;8d04   ; la tecla de ARRIBA
	cp c			;8d07
	jp nz,repetida_izquierda		;8d08   ; otra: la siguiente
	ld a,(07513h)		;8d0b   ; la tecla de ARRIBA, su bit
	cp b			;8d0e
	jp nz,repetida_izquierda		;8d0f
	jp no_vale		;8d12   ; la misma tecla
repetida_izquierda:		; Desde la de IZQUIERDA
	ld a,(07510h)		;8d15   ; la tecla de IZQUIERDA
	cp c			;8d18
	jp nz,repetida_derecha		;8d19   ; otra: la siguiente
	ld a,(07511h)		;8d1c   ; la tecla de IZQUIERDA, su bit
	cp b			;8d1f
	jp nz,repetida_derecha		;8d20
	jp no_vale		;8d23   ; la misma tecla
repetida_derecha:		; Desde la de DERECHA
	ld a,(0750eh)		;8d26   ; la tecla de DERECHA: fila mas 0x40 y bit
	cp c			;8d29
	jp nz,una_sola		;8d2a   ; otra: la siguiente
	ld a,(0750fh)		;8d2d   ; la tecla de DERECHA, su bit
	cp b			;8d30
	jp nz,una_sola		;8d31
	jp no_vale		;8d34   ; la misma tecla
una_sola:		; A = 0 si B tiene un solo bit: una tecla y no dos a la vez
	ld a,b			;8d37
	cp 001h		;8d38   ; bit 0
	jp nz,una_sola_1		;8d3a
	jp vale		;8d3d   ; solo ese
una_sola_1:
	cp 002h		;8d40   ; bit 1
	jp nz,una_sola_2		;8d42
	jp vale		;8d45   ; solo ese
una_sola_2:
	cp 004h		;8d48   ; bit 2
	jp nz,una_sola_3		;8d4a
	jp vale		;8d4d   ; solo ese
una_sola_3:
	cp 008h		;8d50   ; bit 3
	jp nz,una_sola_4		;8d52
	jp vale		;8d55   ; solo ese
una_sola_4:
	cp 010h		;8d58   ; bit 4
	jp nz,una_sola_5		;8d5a
	jp vale		;8d5d   ; solo ese
una_sola_5:
	cp 020h		;8d60   ; bit 5
	jp nz,una_sola_6		;8d62
	jp vale		;8d65   ; solo ese
una_sola_6:
	cp 040h		;8d68   ; bit 6
	jp nz,una_sola_7		;8d6a
	jp vale		;8d6d   ; solo ese
una_sola_7:
	cp 080h		;8d70   ; bit 7
	jp nz,no_vale		;8d72
vale:		; ME0, en la fuente de los autores
	xor a			;8d75
	ret			;8d76
no_vale:		; MET1, en la fuente de los autores
	ld a,001h		;8d77
	ret			;8d79
nombre_de_tecla:		; De fila y bit a las dos letras de su nombre, en C y B. CTEC0, en la fuente de los autores
	ld hl,08da6h		;8d7a   ; los nombres
	push bc			;8d7d
	ld a,c			;8d7e
	sub 040h		;8d7f
	sla a		;8d81   ; dieciseis bytes por fila
	sla a		;8d83
	sla a		;8d85
	sla a		;8d87
	ld c,a			;8d89
	ld b,000h		;8d8a
	add hl,bc			;8d8c
	pop bc			;8d8d
	ld a,b			;8d8e
	cpl			;8d8f   ; cual es su bit
	ld e,000h		;8d90
nombre_de_tecla_1:
	rlc a		;8d92   ; busca el unico bit apagado
	jp nc,nombre_de_tecla_2		;8d94
	inc e			;8d97
	inc e			;8d98   ; dos letras por tecla
	jp nombre_de_tecla_1		;8d99
nombre_de_tecla_2:
	ld d,000h		;8d9c
	add hl,de			;8d9e
	ld c,(hl)			;8d9f   ; la primera letra
	inc hl			;8da0
	ld b,(hl)			;8da1   ; y la segunda
	ret			;8da2

; ----------------------------------------------------------------------
; DATOS letrero_tecla: Las dos letras de la tecla recien elegida y el 13 del
;   final. ESPRUT, en la fuente de los autores
;   0x8da3..0x8da6  (3 bytes)
DATA_letrero_tecla:
	defb 041h,041h,00dh	; 8da3

; ----------------------------------------------------------------------
; DATOS nombres_de_teclas: Los nombres, dos letras por tecla y ocho por fila,
;   del bit 7 al 0. FILA1 a FILA9, en la fuente de los autores. Falta la fila
;   9 del teclado, el numerico: sus nombres se leen de los letreros de detras
;   0x8da6..0x8e36  (144 bytes)
DATA_nombres_de_teclas:
	defb 037h,020h,036h,020h,035h,020h,034h,020h,033h,020h,032h,020h,031h,020h,030h,020h	; 8da6  7 6 5 4 3 2 1 0 
	defb 02bh,020h,028h,020h,053h,050h,026h,020h,02dh,020h,03dh,020h,039h,020h,038h,020h	; 8db6  + ( SP& - = 9 8 
	defb 042h,020h,041h,020h,02dh,020h,02fh,020h,03eh,020h,03ch,020h,029h,020h,02ah,020h	; 8dc6  B A - / > < ) * 
	defb 04ah,020h,049h,020h,048h,020h,047h,020h,046h,020h,045h,020h,044h,020h,043h,020h	; 8dd6  J I H G F E D C 
	defb 052h,020h,051h,020h,050h,020h,04fh,020h,04eh,020h,04dh,020h,04ch,020h,04bh,020h	; 8de6  R Q P O N M L K 
	defb 05ah,020h,059h,020h,058h,020h,057h,020h,056h,020h,055h,020h,054h,020h,053h,020h	; 8df6  Z Y X W V U T S 
	defb 046h,033h,046h,032h,046h,031h,043h,04fh,043h,041h,047h,052h,043h,054h,053h,048h	; 8e06  F3F2F1COCAGRCTSH
	defb 052h,045h,053h,045h,042h,053h,053h,054h,054h,041h,045h,053h,046h,035h,046h,034h	; 8e16  RESEBSSTTAESF5F4
	defb 023h,020h,024h,020h,025h,020h,026h,020h,044h,045h,049h,04eh,048h,04fh,053h,050h	; 8e26  # $ % & DEINHOSP

; ----------------------------------------------------------------------
; DATOS txt_teclado: 1 KEYBOARD
;   0x8e36..0x8e44  (14 bytes)
DATA_txt_teclado:
	defb 00bh,007h,001h	; 8e36
	defb 031h,020h,04bh,045h,059h,042h,04fh,041h,052h,044h,00dh	; 8e39  1 KEYBOARD.

; ----------------------------------------------------------------------
; DATOS txt_palanca: 2 JOYSTICK
;   0x8e44..0x8e52  (14 bytes)
DATA_txt_palanca:
	defb 00bh,008h,001h	; 8e44
	defb 032h,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,00dh	; 8e47  2 JOYSTICK.

; ----------------------------------------------------------------------
; DATOS txt_redefine: 3 REDEFINE
;   0x8e52..0x8e60  (14 bytes)
DATA_txt_redefine:
	defb 00bh,009h,001h	; 8e52
	defb 033h,020h,052h,045h,044h,045h,046h,049h,04eh,045h,00dh	; 8e55  3 REDEFINE.

; ----------------------------------------------------------------------
; DATOS txt_jugar: 0 JUGAR
;   0x8e60..0x8e6b  (11 bytes)
DATA_txt_jugar:
	defb 00bh,00bh,002h	; 8e60
	defb 030h,020h,04ah,055h,047h,041h,052h,00dh	; 8e63  0 JUGAR.

; ----------------------------------------------------------------------
; DATOS txt_copyright: <C> 1989 ZEUS SOFT
;   0x8e6b..0x8e81  (22 bytes)
DATA_txt_copyright:
	defb 007h,00eh,003h	; 8e6b
	defb 03ch,043h,03eh,020h,031h,039h,038h,039h,020h,05ah,045h,055h,053h,020h,053h,04fh,046h,054h,00dh	; 8e6e  <C> 1989 ZEUS SOFT.

; ======================================================================
; CODIGO 0x8e81..0x8f7b  (250 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS LETREROS =====
; ----------------------------------------------------------------------
letrero:		; HL: columna, fila, color (1 a 3) y texto hasta un 13. METER, en la fuente de los autores
	ld c,(hl)			;8e81   ; la columna
	inc hl			;8e82
	ld b,(hl)			;8e83   ; la fila
	inc hl			;8e84
	ld e,(hl)			;8e85   ; los colores
	dec e			;8e86   ; de 1 a 3 a 0 a 2
	sla e		;8e87   ; ocho bytes por juego
	sla e		;8e89
	sla e		;8e8b
	inc hl			;8e8d
	ld d,000h		;8e8e
letrero_en:		; Con la fila en B, la columna en C y los colores en DE
	push hl			;8e90
	ld hl,09464h		;8e91   ; los tres juegos de colores: uno por linea de letra
	add hl,de			;8e94
	ex de,hl			;8e95
	call vram_casilla		;8e96   ; a la VRAM
	pop bc			;8e99   ; el texto
letrero_letra:		; IMP12, en la fuente de los autores
	push hl			;8e9a
	push bc			;8e9b
	push de			;8e9c
	ld a,(bc)			;8e9d
	call dibujo_de_letra		;8e9e   ; donde esta su dibujo
	call ocho_bytes		;8ea1   ; lo pinta
	ld bc,02000h		;8ea4   ; la tabla de colores
	add hl,bc			;8ea7
	pop de			;8ea8
	call ocho_bytes		;8ea9   ; y sus ocho colores
	pop bc			;8eac
	pop hl			;8ead
	ld a,008h		;8eae
	add a,l			;8eb0   ; la casilla siguiente
	ld l,a			;8eb1
	inc bc			;8eb2
	ld a,(bc)			;8eb3
	cp 00dh		;8eb4
	ret z			;8eb6   ; un 13: se acabo
	jp letrero_letra		;8eb7
ocho_bytes:		; De DE a la VRAM en HL. IMPRI, en la fuente de los autores
	push de			;8eba
	di			;8ebb
	ld c,008h		;8ebc   ; ocho lineas
	ld a,l			;8ebe   ; la direccion, para escribir
	out (099h),a		;8ebf   ; el byte bajo de la direccion de la VRAM
	ld a,h			;8ec1
	or 040h		;8ec2   ; bit 6: para escribir
	out (099h),a		;8ec4   ; el byte alto de la direccion
ocho_bytes_1:
	ld a,(de)			;8ec6   ; un byte cada 43 ciclos
	out (098h),a		;8ec7   ; a la VRAM
	inc de			;8ec9
	dec c			;8eca
	jp nz,ocho_bytes_1		;8ecb
	ei			;8ece
	pop de			;8ecf
	ret			;8ed0
dibujo_de_letra:		; DE = el dibujo de la letra A. DIRCAR, en la fuente de los autores
	push bc			;8ed1
	push hl			;8ed2
	sub 020h		;8ed3   ; la primera es el espacio
	ld hl,04000h		;8ed5   ; las letras
	ld bc,00008h		;8ed8
	and a			;8edb
	jp z,dibujo_de_letra_2		;8edc
dibujo_de_letra_1:
	add hl,bc			;8edf   ; la busca sumando de ocho en ocho
	dec a			;8ee0
	jp nz,dibujo_de_letra_1		;8ee1
dibujo_de_letra_2:
	ex de,hl			;8ee4
	pop hl			;8ee5
	pop bc			;8ee6
	ret			;8ee7

; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; Cada vuelta espera a la tercera interrupcion desde la anterior: 16,7 vueltas por segundo a 50 Hz. A 60 Hz no le da tiempo y espera a la
; cuarta: 15 (medido, tools/secretos.py).
; ----------------------------------------------------------------------
partida:		; TECLE1, en la fuente de los autores
	call empieza_partida		;8ee8   ; las variables, el marco y la primera sala
	halt			;8eeb   ; espera una interrupcion
	ld a,(074d1h)		;8eec   ; con que se juega: 1, teclado; 2, palanca
	cp 001h		;8eef
	jp nz,bucle_palanca		;8ef1
bucle_teclado:		; TECL1, en la fuente de los autores
	ld a,(07458h)		;8ef4   ; las interrupciones desde la ultima vuelta: 0, 1 o 2
	and a			;8ef7
	jr nz,bucle_teclado		;8ef8   ; espera a que lleguen tres
	xor a			;8efa
	ld (073efh),a		;8efb   ; guarda 0x10: el boton de disparo
	ld (073f0h),a		;8efe   ; guarda 1: lo esta tocando un enemigo
	ld (073f1h),a		;8f01   ; guarda 1: lo esta tocando un volador
	ld (0742ah),a		;8f04   ; guarda 1: le ha dado una bala
	ld hl,0750eh		;8f07   ; DERECHA
	call esta_apretada		;8f0a   ; apretada?
	and a			;8f0d
	jr z,bucle_teclado_1		;8f0e   ; no
	ld a,001h		;8f10   ; a la derecha
	ld (073f2h),a		;8f12   ; guarda 1: derecha; 2: izquierda
	xor a			;8f15   ; cualquier tecla quita la pausa
	ld (073f3h),a		;8f16   ; guarda 1: el juego esta en pausa
bucle_teclado_1:
	ld hl,07510h		;8f19   ; IZQUIERDA
	call esta_apretada		;8f1c
	and a			;8f1f   ; no
	jp z,bucle_teclado_2		;8f20
	ld a,002h		;8f23   ; a la izquierda
	ld (073f2h),a		;8f25   ; guarda 1: derecha; 2: izquierda
	xor a			;8f28
	ld (073f3h),a		;8f29   ; guarda 1: el juego esta en pausa
bucle_teclado_2:
	ld hl,07512h		;8f2c   ; ARRIBA
	call esta_apretada		;8f2f
	and a			;8f32   ; no
	jr z,bucle_teclado_3		;8f33
	ld a,004h		;8f35   ; arriba
	ld (073f4h),a		;8f37   ; guarda 4: arriba, o en pleno salto
	xor a			;8f3a
	ld (073f3h),a		;8f3b   ; quita la pausa
bucle_teclado_3:
	ld hl,0751ah		;8f3e   ; ABAJO
	call esta_apretada		;8f41
	and a			;8f44   ; no
	jp z,bucle_teclado_4		;8f45
	ld a,008h		;8f48   ; abajo
	ld (073f5h),a		;8f4a   ; guarda 8: abajo
	xor a			;8f4d
	ld (073f3h),a		;8f4e   ; guarda 1: el juego esta en pausa
bucle_teclado_4:
	ld hl,07514h		;8f51   ; DISPARO
	call esta_apretada		;8f54
	and a			;8f57   ; no
	jp z,bucle_teclado_5		;8f58
	ld a,010h		;8f5b   ; el disparo
	ld (073efh),a		;8f5d   ; guarda 0x10: el boton de disparo
	xor a			;8f60
	ld (073f3h),a		;8f61   ; guarda 1: el juego esta en pausa
bucle_teclado_5:
	call pausa_y_abortar		;8f64   ; PAUSA y ABORTAR
	ld a,(073f3h)		;8f67   ; 1: el juego esta en pausa
	and a			;8f6a
	jp z,bucle_teclado_6		;8f6b
	jp bucle_teclado		;8f6e   ; en pausa, solo se leen las teclas
bucle_teclado_6:
	ld a,(073f6h)		;8f71   ; 1: se ha pulsado ABORTAR
	and a			;8f74
	jp z,mueve_teclado		;8f75
	jp menu		;8f78   ; abortar: al menu

; ----------------------------------------------------------------------
; DATOS byte_8f7b: Un byte suelto a cero
;   0x8f7b..0x8f7c  (1 bytes)
DATA_byte_8f7b:
	defb 000h	; 8f7b

; ======================================================================
; CODIGO 0x8f7c..0x908b  (271 bytes)
; ======================================================================


ret_suelto:		; Detras de un jp: no llega nadie
	ret			;8f7c
mueve_teclado:
	call vuelta		;8f7d   ; enemigos, disparos, el guerrero y pintarlo todo
	call que_le_pasa		;8f80   ; lo que le pasa
	ld a,(073f8h)		;8f83   ; ha salido del ultimo sector?
	and a			;8f86
	jp nz,gana		;8f87   ; al final
	ld a,(073f7h)		;8f8a   ; 1: se acabaron las vidas
	and a			;8f8d   ; sin vidas?
	jp nz,sin_vidas		;8f8e   ; al letrero de la mision fracasada
	jp bucle_teclado		;8f91   ; la vuelta siguiente
bucle_palanca:		; Lo mismo, pero con lo que diga la palanca del puerto 1
	ld a,(07458h)		;8f94   ; las interrupciones desde la ultima vuelta: 0, 1 o 2
	and a			;8f97
	jr nz,bucle_palanca		;8f98   ; espera a que lleguen tres
	xor a			;8f9a
	ld (073efh),a		;8f9b   ; guarda 0x10: el boton de disparo
	ld (073f0h),a		;8f9e   ; guarda 1: lo esta tocando un enemigo
	ld (073f1h),a		;8fa1   ; guarda 1: lo esta tocando un volador
	ld (0742ah),a		;8fa4   ; guarda 1: le ha dado una bala
	call lee_palanca		;8fa7   ; la palanca del puerto 1
	ld a,(0908bh)		;8faa   ; lo que dice la palanca
	and 001h		;8fad   ; derecha
	jr z,bucle_palanca_1		;8faf   ; no
	ld (073f2h),a		;8fb1   ; guarda 1: derecha; 2: izquierda
	xor a			;8fb4
	ld (073f3h),a		;8fb5   ; guarda 1: el juego esta en pausa
bucle_palanca_1:
	ld a,(0908bh)		;8fb8   ; izquierda
	and 002h		;8fbb
	jr z,bucle_palanca_2		;8fbd   ; no
	ld (073f2h),a		;8fbf   ; guarda 1: derecha; 2: izquierda
	xor a			;8fc2   ; quita la pausa
	ld (073f3h),a		;8fc3   ; guarda 1: el juego esta en pausa
bucle_palanca_2:
	ld a,(0908bh)		;8fc6   ; arriba
	and 004h		;8fc9
	jp z,bucle_palanca_3		;8fcb   ; no
	ld (073f4h),a		;8fce   ; guarda 4: arriba, o en pleno salto
	xor a			;8fd1
	ld (073f3h),a		;8fd2   ; guarda 1: el juego esta en pausa
bucle_palanca_3:
	ld a,(0908bh)		;8fd5   ; abajo
	and 008h		;8fd8
	jp z,bucle_palanca_4		;8fda   ; no
	ld a,008h		;8fdd
	ld (073f5h),a		;8fdf   ; guarda 8: abajo
	xor a			;8fe2
	ld (073f3h),a		;8fe3   ; guarda 1: el juego esta en pausa
bucle_palanca_4:
	ld a,(0908bh)		;8fe6   ; el boton
	and 010h		;8fe9
	jp z,bucle_palanca_5		;8feb   ; no
	ld (073efh),a		;8fee   ; guarda 0x10: el boton de disparo
	xor a			;8ff1
	ld (073f3h),a		;8ff2   ; guarda 1: el juego esta en pausa
bucle_palanca_5:
	call pausa_y_abortar		;8ff5   ; PAUSA y ABORTAR siguen en el teclado
	ld a,(073f3h)		;8ff8   ; 1: el juego esta en pausa
	and a			;8ffb
	jp z,bucle_palanca_6		;8ffc
	jp bucle_palanca		;8fff
bucle_palanca_6:
	ld a,(073f6h)		;9002   ; 1: se ha pulsado ABORTAR
	and a			;9005
	jp z,mueve_palanca		;9006
	jp menu		;9009   ; abortar: al menu
ret_suelto_2:		; Detras de un jp: no llega nadie
	ret			;900c
mueve_palanca:
	call vuelta		;900d   ; enemigos, disparos, el guerrero y pintarlo todo
	call que_le_pasa		;9010   ; lo que le pasa
	ld a,(073f8h)		;9013   ; ha salido del ultimo sector?
	and a			;9016
	jp nz,gana		;9017   ; al final
	ld a,(073f7h)		;901a   ; 1: se acabaron las vidas
	and a			;901d   ; sin vidas?
	jp nz,sin_vidas		;901e   ; al letrero de la mision fracasada
	jp bucle_palanca		;9021   ; la vuelta siguiente
lee_palanca:		; Las ocho direcciones de la BIOS, a un bit por direccion: 1 derecha, 2 izquierda, 4 arriba, 8 abajo
	ld a,001h		;9024   ; la palanca 1
	call 000d5h		;9026   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	and a			;9029
	jp z,lee_palanca_8		;902a   ; quieta
	bit 0,a		;902d   ; las diagonales son pares
	jp z,lee_palanca_4		;902f
	cp 003h		;9032   ; derecha
	jp nz,lee_palanca_1		;9034
	ld a,001h		;9037
	jp lee_palanca_8		;9039
lee_palanca_1:
	cp 007h		;903c   ; izquierda
	jp nz,lee_palanca_2		;903e
	ld a,002h		;9041
	jp lee_palanca_8		;9043
lee_palanca_2:
	cp 001h		;9046   ; arriba
	jp nz,lee_palanca_3		;9048
	ld a,004h		;904b
	jp lee_palanca_8		;904d
lee_palanca_3:
	ld a,008h		;9050   ; abajo
	jp lee_palanca_8		;9052
lee_palanca_4:
	cp 002h		;9055   ; arriba y derecha
	jp nz,lee_palanca_5		;9057
	ld a,005h		;905a
	jp lee_palanca_8		;905c
lee_palanca_5:
	cp 008h		;905f   ; arriba e izquierda
	jp nz,lee_palanca_6		;9061
	ld a,006h		;9064
	jp lee_palanca_8		;9066
lee_palanca_6:
	cp 006h		;9069   ; abajo e izquierda
	jp nz,lee_palanca_7		;906b
	ld a,00ah		;906e
	jp lee_palanca_8		;9070
lee_palanca_7:
	ld a,009h		;9073   ; abajo y derecha
lee_palanca_8:
	ld (0908bh),a		;9075   ; guarda lo que dice la palanca
	ld c,a			;9078
	ld a,001h		;9079   ; el boton 1
	push bc			;907b
	call 000d8h		;907c   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	pop bc			;907f
	and a			;9080
	jp z,lee_palanca_9		;9081
	ld a,010h		;9084   ; el boton: 0x10
lee_palanca_9:
	or c			;9086   ; el bit del disparo
	ld (0908bh),a		;9087   ; guarda lo que dice la palanca
	ret			;908a

; ----------------------------------------------------------------------
; DATOS palanca: Lo que dice la palanca
;   0x908b..0x908c  (1 bytes)
DATA_palanca:
	defb 000h	; 908b

; ======================================================================
; CODIGO 0x908c..0x9242  (438 bytes)
; ======================================================================


pausa_y_abortar:		; CONTEC, en la fuente de los autores
	ld hl,07516h		;908c   ; PAUSA
	call esta_apretada		;908f
	and a			;9092
	jp z,pausa_y_abortar_1		;9093
	ld a,001h		;9096   ; 1: en pausa
	ld (073f3h),a		;9098   ; guarda 1: el juego esta en pausa
pausa_y_abortar_1:
	ld a,(073f3h)		;909b   ; 1: el juego esta en pausa
	cp 001h		;909e
	ret z			;90a0
	ld hl,07518h		;90a1   ; en pausa ABORTAR no se mira
	call esta_apretada		;90a4
	and a			;90a7
	ret z			;90a8
	ld a,001h		;90a9   ; 1: abortar
	ld (073f6h),a		;90ab   ; guarda 1: se ha pulsado ABORTAR
	ret			;90ae
esta_apretada:		; HL, una tecla de la tabla: A = 1 si lo esta. LETECL, en la fuente de los autores
	ld a,(hl)			;90af
	sub 040h		;90b0   ; la fila
	call 00141h		;90b2   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	cpl			;90b5
	inc hl			;90b6
	and (hl)			;90b7   ; su bit
	jp z,esta_apretada_1		;90b8
	ld a,001h		;90bb   ; apretada
	ret			;90bd
esta_apretada_1:
	xor a			;90be   ; suelta
	ret			;90bf
devuelve_un_1:		; Detras de un ret: no llega nadie
	ld a,001h		;90c0
	ret			;90c2
empieza_partida:		; Todas las variables a cero y las que no empiezan en cero. INICIA, en la fuente de los autores
	ld hl,0717dh		;90c3   ; desde 0x717D
	ld de,0717eh		;90c6   ; la Y de lo que se mueve
	ld bc,00320h		;90c9   ; 801 bytes: tambien los records, que se pierden en cada partida
	ld (hl),000h		;90cc
	ldir		;90ce   ; a cero
	ld hl,0b6feh		;90d0   ; la caida: DATCAE, en la fuente de los autores
	ld (073fch),hl		;90d3   ; guarda por donde va la tabla de la caida
	ld a,000h		;90d6   ; un 0 que nadie lee
	ld (071b7h),a		;90d8   ; guarda un byte que nadie lee el guerrero
	ld a,060h		;90db   ; X 96
	ld (071ach),a		;90dd   ; guarda la X y la Y del guerrero
	ld a,030h		;90e0   ; Y 48
	ld (071adh),a		;90e2   ; guarda la Y del guerrero
	ld a,002h		;90e5   ; dos columnas
	ld (071aeh),a		;90e7   ; guarda el tamano del guerrero: 2 columnas por 24 lineas
	ld a,018h		;90ea   ; 24 lineas
	ld (071afh),a		;90ec   ; guarda el alto del guerrero
	ld a,005h		;90ef   ; estado 5
	ld (071b4h),a		;90f1   ; guarda el estado del guerrero
	ld hl,07af8h		;90f4   ; parado, a la derecha
	ld (071b0h),hl		;90f7   ; guarda el dibujo del guerrero
	ld (07401h),hl		;90fa   ; guarda una direccion que nadie lee
	ld hl,07918h		;90fd
	ld (07404h),hl		;9100   ; la primera pose de ir a la izquierda
	ld hl,07c78h		;9103
	ld (07406h),hl		;9106   ; la ultima de ir a la derecha
	ld hl,07a98h		;9109
	ld (07408h),hl		;910c   ; la ultima de ir a la izquierda
	ld a,002h		;910f
	ld (0740ah),a		;9111   ; guarda el tamano de las balas enemigas
	ld a,008h		;9114
	ld (0740bh),a		;9116   ; guarda el alto de las balas enemigas
	ld a,003h		;9119   ; tres vidas
	ld (07417h),a		;911b   ; guarda las vidas
	ld a,07fh		;911e   ; 0x7F de energia; 0x92C1 la vuelve a contar de 0 a 88
	ld (07418h),a		;9120   ; guarda la energia: 88 puntos, uno por cada punto de la barra
	ld a,002h		;9123   ; mira a la izquierda
	ld (07403h),a		;9125   ; guarda hacia donde mira: 1, derecha; 2, izquierda
	ld a,00ch		;9128
	ld (0740eh),a		;912a   ; guarda a que altura del enemigo sale su bala
	ld a,00ch		;912d
	ld (0740fh),a		;912f   ; guarda hasta donde llega el disparo, en pasos de 8 puntos
	ld a,001h		;9132   ; un disparo a la vez
	ld (07410h),a		;9134   ; guarda cuantos disparos puede haber a la vez
	ld (07415h),a		;9137   ; guarda un byte que nadie lee
	ld hl,04048h		;913a   ; el dibujo del primer disparo: la letra )
	ld (07411h),hl		;913d   ; guarda el dibujo del disparo
	ld a,002h		;9140   ; dos columnas
	ld (0740ch),a		;9142   ; guarda el tamano de los disparos
	ld a,008h		;9145   ; ocho lineas
	ld (0740dh),a		;9147   ; guarda el alto de los disparos
	ld hl,00024h		;914a   ; la sala 0x24
	ld (073b4h),hl		;914d   ; guarda la sala
	ld a,001h		;9150   ; el arma 1
	ld (0745dh),a		;9152   ; guarda el arma: 1 a 4; 5, la MAGNUM
	ld hl,06a10h		;9155   ; donde se guarda lo que tapa cada uno
	ld (071b2h),hl		;9158   ; guarda el bufer de lo que tapa el guerrero
	ld hl,06a70h		;915b
	ld (071e1h),hl		;915e   ; guarda el bufer de lo que tapa el enemigo 1
	ld hl,06ad0h		;9161
	ld (07210h),hl		;9164   ; guarda el bufer de lo que tapa el enemigo 2
	ld hl,06b30h		;9167
	ld (0723fh),hl		;916a   ; guarda el bufer de lo que tapa el enemigo 3
	ld hl,06b90h		;916d
	ld (0726eh),hl		;9170   ; guarda el bufer de lo que tapa el enemigo 4
	ld hl,06bf0h		;9173
	ld (0729dh),hl		;9176   ; guarda el bufer de lo que tapa el disparo 1
	ld hl,06bf8h		;9179
	ld (072cch),hl		;917c   ; guarda el bufer de lo que tapa el disparo 2
	ld hl,06c00h		;917f
	ld (072fbh),hl		;9182   ; guarda el bufer de lo que tapa el disparo 3
	ld hl,06c08h		;9185
	ld (0732ah),hl		;9188   ; guarda el bufer de lo que tapa el disparo 4
	ld hl,06c10h		;918b
	ld (07359h),hl		;918e   ; guarda el bufer de lo que tapa la bala enemiga 1
	ld hl,06c18h		;9191
	ld (07388h),hl		;9194   ; guarda el bufer de lo que tapa la bala enemiga 2
	ld hl,01b00h		;9197   ; los sprites del VDP
	ld a,l			;919a
	out (099h),a		;919b   ; el byte bajo de la direccion de la VRAM
	ld a,h			;919d
	or 040h		;919e   ; bit 6: para escribir
	out (099h),a		;91a0   ; el byte alto de la direccion
	ld a,0d0h		;91a2   ; una Y de 0xD0: ninguno
	out (098h),a		;91a4   ; a la VRAM
	call pinta_vidas		;91a6   ; pinta las vidas
	call apaga_armas		;91a9   ; los adornos del arma
	call llena_barra		;91ac   ; llena la barra
	call monta_sala		;91af   ; la primera sala
	call rotulo_sector_1		;91b2   ; el rotulo: SECTOR 1
	call monta_sala		;91b5   ; y la sala otra vez
	ret			;91b8

; ----------------------------------------------------------------------
; ===== CERRAR LA PANTALLA =====
; ----------------------------------------------------------------------
cierra_cuadro:		; Borra el cuadro de fuera adentro, con una linea de cada color por paso
	ld a,010h		;91b9
	ld (09244h),a		;91bb   ; 0x9244 y 0x9245 solo las escribe
	ld a,010h		;91be
	ld (09245h),a		;91c0
	ld c,010h		;91c3   ; la X
	ld b,010h		;91c5   ; la Y
cierra_cuadro_1:
	push bc			;91c7
	call cierra_paso		;91c8   ; una fila y una columna
	pop bc			;91cb
	ld a,008h		;91cc
	add a,c			;91ce   ; ocho puntos a la derecha
	ld c,a			;91cf
	ld a,004h		;91d0
	add a,b			;91d2   ; cuatro lineas mas abajo
	ld b,a			;91d3
	cp 080h		;91d4
	jp nz,cierra_cuadro_1		;91d6   ; catorce pasos
	ret			;91d9   ; cuadro cerrado
cierra_paso:
	halt			;91da   ; dos interrupciones por paso
	halt			;91db
	call cierra_lineas		;91dc
	ret			;91df
cierra_lineas:		; Una fila y una columna, enteras
	push bc			;91e0
	ld c,010h		;91e1   ; desde el borde izquierdo
	call vram_punto		;91e3   ; la fila
	ld e,000h		;91e6   ; sin dibujo
	call borra_fila		;91e8
	ld bc,02000h		;91eb   ; la tabla de colores
	add hl,bc			;91ee
	ld e,011h		;91ef   ; en negro
	call borra_fila		;91f1
	pop bc			;91f4
	ld b,010h		;91f5   ; desde arriba
	call vram_punto		;91f7   ; la columna
	ld e,000h		;91fa   ; sin dibujo
	call borra_columna		;91fc
	ld bc,02000h		;91ff   ; la tabla de colores
	add hl,bc			;9202
	ld e,011h		;9203   ; en negro
	call borra_columna		;9205
	ret			;9208
borra_fila:		; Cuatro lineas de 28 casillas con el valor E
	push hl			;9209
	ld b,01ch		;920a   ; 28 casillas
	di			;920c
borra_fila_1:
	ld a,l			;920d
	out (099h),a		;920e   ; el byte bajo de la direccion de la VRAM
	ld a,h			;9210
	or 040h		;9211   ; bit 6: para escribir
	out (099h),a		;9213   ; el byte alto de la direccion
	ld a,e			;9215
	ld c,004h		;9216   ; media casilla
borra_fila_2:
	out (098h),a		;9218   ; a la VRAM
	dec c			;921a
	jp nz,borra_fila_2		;921b
	ld a,008h		;921e   ; la casilla siguiente
	add a,l			;9220
	ld l,a			;9221
	djnz borra_fila_1		;9222
	ei			;9224
	pop hl			;9225
	ret			;9226
borra_columna:		; Catorce casillas hacia abajo con el valor E
	push hl			;9227
	ld c,00eh		;9228   ; 14 casillas
	di			;922a
borra_columna_1:
	ld b,008h		;922b
	ld a,l			;922d
	out (099h),a		;922e   ; el byte bajo de la direccion de la VRAM
	ld a,h			;9230
	or 040h		;9231   ; bit 6: para escribir
	out (099h),a		;9233   ; el byte alto de la direccion
	ld a,e			;9235
borra_columna_2:
	out (098h),a		;9236   ; a la VRAM
	djnz borra_columna_2		;9238
	inc h			;923a   ; una fila de casillas mas abajo: 256 bytes
	dec c			;923b
	jp nz,borra_columna_1		;923c
	ei			;923f
	pop hl			;9240
	ret			;9241

; ----------------------------------------------------------------------
; DATOS sobras_9242: 0x9244 y 0x9245 los escribe 0x91B9 y no los lee nadie;
;   los demas, ni eso
;   0x9242..0x924f  (13 bytes)
DATA_sobras_9242:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0fch,0fch,0ffh,000h	; 9242  .............

; ======================================================================
; CODIGO 0x924f..0x9416  (455 bytes)
; ======================================================================


espera_medio:		; 65.535 vueltas de 28 ciclos: 0,51 segundos
	ld bc,0ffffh		;924f
espera_medio_1:
	dec bc			;9252   ; 0xFFFF vueltas
	ld a,b			;9253
	or c			;9254
	jp nz,espera_medio_1		;9255
	ret			;9258

; ----------------------------------------------------------------------
; ===== LAS ARMAS, LA BARRA Y LAS VIDAS EN EL MARCO =====
; ----------------------------------------------------------------------
apaga_armas:		; Borra los colores de los adornos del arma y enciende la primera. POAT, en la fuente de los autores: DIR DE ATRIBUTOS, 13056 = 0x3300
	ld hl,03248h		;9259   ; fila 18, columna 9
	ld b,080h		;925c   ; 16 casillas
	ld a,l			;925e
	out (099h),a		;925f   ; el byte bajo de la direccion de la VRAM
	ld a,h			;9261
	or 040h		;9262   ; bit 6: para escribir
	out (099h),a		;9264   ; el byte alto de la direccion
	xor a			;9266   ; negro
apaga_armas_1:
	out (098h),a		;9267   ; a la VRAM
	djnz apaga_armas_1		;9269
	ld hl,03348h		;926b   ; fila 19
	ld b,080h		;926e
	ld a,l			;9270
	out (099h),a		;9271   ; el byte bajo de la direccion de la VRAM
	ld a,h			;9273
	or 040h		;9274   ; bit 6: para escribir
	out (099h),a		;9276   ; el byte alto de la direccion
	xor a			;9278   ; negro
apaga_armas_2:
	out (098h),a		;9279   ; a la VRAM
	djnz apaga_armas_2		;927b
	ld hl,03248h		;927d   ; tres casillas en amarillos y verde
	ld a,0a1h		;9280
	call casilla_de_color		;9282   ; la primera, amarilla
	ld hl,03250h		;9285
	ld a,0b1h		;9288   ; la segunda
	call casilla_de_color		;928a   ; una casilla
	ld hl,03258h		;928d
	ld a,0c1h		;9290   ; la tercera
	call casilla_de_color		;9292   ; una casilla
	ld hl,03348h		;9295   ; y otras tres debajo
	ld a,0d1h		;9298
	call casilla_de_color		;929a   ; la primera de abajo
	ld hl,03350h		;929d
	ld a,0e1h		;92a0
	call casilla_de_color		;92a2   ; la segunda
	ld hl,03358h		;92a5
	ld a,0f1h		;92a8
	call casilla_de_color		;92aa   ; la tercera
	ret			;92ad
casilla_de_color:		; Ocho lineas del color A
	ex af,af'			;92ae   ; el color, a salvo
	di			;92af
	ld a,l			;92b0
	out (099h),a		;92b1   ; el byte bajo de la direccion de la VRAM
	ld a,h			;92b3
	or 040h		;92b4   ; bit 6: para escribir
	out (099h),a		;92b6   ; el byte alto de la direccion
	ex af,af'			;92b8
	ld b,008h		;92b9
casilla_de_color_1:
	out (098h),a		;92bb   ; a la VRAM
	djnz casilla_de_color_1		;92bd
	ei			;92bf
	ret			;92c0
llena_barra:		; La barra de energia, de 0 a 88, un punto por interrupcion
	ld a,000h		;92c1   ; desde cero
	ld (07418h),a		;92c3   ; guarda la energia: 88 puntos, uno por cada punto de la barra
	call suena_barra		;92c6   ; suena
llena_barra_1:
	halt			;92c9   ; una interrupcion por punto
	call barra_mas		;92ca
	ld a,(07418h)		;92cd   ; la energia: 88 puntos, uno por cada punto de la barra
	cp 057h		;92d0   ; 87?
	jp z,llena_barra_2		;92d2   ; llena
	inc a			;92d5
	ld (07418h),a		;92d6   ; guarda la energia: 88 puntos, uno por cada punto de la barra
	jp llena_barra_1		;92d9
llena_barra_2:
	ld a,058h		;92dc
	ld (07418h),a		;92de   ; guarda la energia: 88 puntos, uno por cada punto de la barra
	ret			;92e1
barra_mas:		; Enciende un punto de la barra, cuatro lineas de alto
	ld hl,01558h		;92e2   ; fila 21, columna 11
	ld a,(07418h)		;92e5   ; la energia: 88 puntos, uno por cada punto de la barra
	and 0f8h		;92e8
	ld c,a			;92ea   ; la casilla
	ld b,000h		;92eb
	add hl,bc			;92ed
	ld a,(07418h)		;92ee   ; la energia: 88 puntos, uno por cada punto de la barra
	and 007h		;92f1   ; el punto dentro de ella
	inc a			;92f3
	ld b,a			;92f4
	ld a,080h		;92f5
	dec b			;92f7
	jp z,barra_mas_2		;92f8
barra_mas_1:
	sra a		;92fb   ; repite el bit de arriba hacia la derecha
	djnz barra_mas_1		;92fd
barra_mas_2:
	ex af,af'			;92ff
	inc l			;9300   ; la tercera linea de la casilla
	inc l			;9301
	ld b,004h		;9302   ; cuatro lineas
	ld a,l			;9304
	out (099h),a		;9305   ; el byte bajo de la direccion de la VRAM
	ld a,h			;9307
	or 040h		;9308   ; bit 6: para escribir
	out (099h),a		;930a   ; el byte alto de la direccion
	ex af,af'			;930c
barra_mas_3:
	out (098h),a		;930d   ; a la VRAM
	djnz barra_mas_3		;930f
	ret			;9311

; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; Tres canales, cada uno con su lista (src/mapas.asm, 0x7530): un paso cada tres interrupciones, 16,7 por segundo a 50 Hz. Primer byte: los cuatro
; bits de arriba, el volumen; el bit 2, con ruido; los bits 0 y 1, lo alto del periodo. Segundo: lo bajo. Un 0xFF, el final. No hay musica.
; ----------------------------------------------------------------------
suena:
	ld ix,09429h		;9312   ; los registros del chip, en memoria
	ld c,03fh		;9316   ; el mezclador: todo cerrado
	ld hl,(09437h)		;9318   ; el canal A
	call lee_paso		;931b   ; lee un paso
	ld (ix+008h),e		;931e   ; su volumen
	jp z,suena_1		;9321   ; Z: el primer byte era solo ruido o nada
	res 0,c		;9324   ; abre el tono de A
suena_1:
	jp nc,suena_2		;9326
	res 3,c		;9329   ; abre el ruido de A
suena_2:
	ld (09437h),hl		;932b   ; guarda por donde va el canal A
	inc ix		;932e   ; los registros 2 y 3
	inc ix		;9330
	ld hl,(09439h)		;9332   ; el canal B
	call lee_paso		;9335
	ld (ix+007h),e		;9338   ; el registro 9
	jp nz,suena_3		;933b   ; AL REVES que en los otros dos: con volumen, el tono de B se queda cerrado
	res 1,c		;933e   ; solo se abre en silencio
suena_3:
	jp nc,suena_4		;9340
	res 4,c		;9343   ; abre el ruido de B
suena_4:
	ld (09439h),hl		;9345   ; guarda por donde va el canal B
	inc ix		;9348   ; los registros 4 y 5
	inc ix		;934a
	ld hl,(0943bh)		;934c   ; el canal C
	call lee_paso		;934f
	ld (ix+006h),e		;9352   ; el registro 10
	jp z,suena_5		;9355
	res 2,c		;9358   ; abre el tono de C
suena_5:
	jp nc,suena_6		;935a
	res 5,c		;935d   ; abre el ruido de C
suena_6:
	ld (0943bh),hl		;935f   ; guarda por donde va el canal C
	ld (ix+003h),c		;9362   ; el registro 7, el mezclador
	jp al_chip		;9365
lee_paso:		; Dos bytes de la lista: E, el volumen; el periodo, a los registros; acarreo, con ruido; Z, si no hay volumen
	ld e,000h		;9368
	ld a,(hl)			;936a
	inc a			;936b   ; el final?
	jp z,paso_vacio		;936c
	dec a			;936f
	srl a		;9370
	srl a		;9372
	srl a		;9374
	srl a		;9376
	ld e,a			;9378   ; el volumen
	ld a,(hl)			;9379
	ld b,a			;937a
	and 003h		;937b
	ld (ix+001h),a		;937d   ; los dos bits altos del periodo
	inc hl			;9380
	ld a,(hl)			;9381
	ld (ix+000h),a		;9382   ; los ocho bajos
	inc hl			;9385
	ld a,001h		;9386
	rr b		;9388   ; los tres bits de abajo salen por el acarreo
	rr b		;938a
	rr b		;938c
	ret			;938e   ; el bit 2: ruido
paso_vacio:		; La lista se ha acabado: no avanza. La espera iguala lo que tarda
	ld b,00ah		;938f
paso_vacio_1:
	djnz paso_vacio_1		;9391   ; y nada mas: gasta el tiempo
	nop			;9393
	nop			;9394
	ret			;9395
al_chip:		; Los catorce registros, del 13 al 0
	ld a,00dh		;9396
	ld hl,09436h		;9398
al_chip_1:
	ld e,(hl)			;939b
	call 00093h		;939c   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	dec hl			;939f
	dec a			;93a0
	jp p,al_chip_1		;93a1
	ei			;93a4
	ret			;93a5
al_chip_del_cpc:		; C, el registro; A, el valor. Los puertos 0xF4 y 0xF6 son los del Amstrad CPC. Nadie la llama
	push bc			;93a6
	ld bc,0f782h		;93a7   ; el puerto de control, para escribir
	out (c),c		;93aa
	pop bc			;93ac
	ld b,0f4h		;93ad
	out (c),a		;93af   ; el dato que va al chip
	ld b,0f6h		;93b1
	in a,(c)		;93b3
	or 0c0h		;93b5
	out (c),a		;93b7   ; elige el registro
	and 03fh		;93b9
	out (c),a		;93bb
	ld b,0f4h		;93bd
	out (c),c		;93bf
	ld b,0f6h		;93c1
	ld c,a			;93c3
	or 080h		;93c4
	out (c),a		;93c6   ; lo escribe
	out (c),c		;93c8
	ret			;93ca

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION =====
; ----------------------------------------------------------------------
interrupcion:		; En 0x0038, en vez de la de la BIOS
	di			;93cb
	push af			;93cc
	push bc			;93cd
	push de			;93ce
	push hl			;93cf
	push ix		;93d0
	push iy		;93d2
	in a,(099h)		;93d4   ; la apaga y mira de quien es
	and a			;93d6
	jp p,interrupcion_2		;93d7   ; no es del VDP
	ld a,(07458h)		;93da   ; las interrupciones desde la ultima vuelta: 0, 1 o 2
	inc a			;93dd
	cp 003h		;93de
	jp nz,interrupcion_1		;93e0   ; una de cada tres
	ld a,000h		;93e3
interrupcion_1:
	ld (07458h),a		;93e5   ; guarda las interrupciones desde la ultima vuelta: 0, 1 o 2
	cp 002h		;93e8   ; la segunda de cada tres
	call z,suena		;93ea   ; en la segunda, el sonido
	nop			;93ed   ; de aqui a 0x9401, 21 nop: el sitio de otra llamada, quitada
	nop			;93ee
	nop			;93ef
	nop			;93f0
	nop			;93f1
	nop			;93f2
	nop			;93f3
	nop			;93f4
	nop			;93f5
	nop			;93f6
	nop			;93f7
	nop			;93f8
	nop			;93f9
	nop			;93fa
	nop			;93fb
	nop			;93fc
	nop			;93fd
	nop			;93fe
	nop			;93ff
	nop			;9400
	nop			;9401
interrupcion_2:
	pop iy		;9402
	pop ix		;9404
	pop hl			;9406
	pop de			;9407
	pop bc			;9408
	pop af			;9409
	ei			;940a
	ret			;940b
rotulo_sector_1:
	ld hl,09416h		;940c   ; SECTOR 1
	call letrero		;940f   ; lo escribe
	call espera_uno		;9412   ; y un segundo
	ret			;9415

; ----------------------------------------------------------------------
; DATOS txt_sector_1: SECTOR 1
;   0x9416..0x9422  (12 bytes)
DATA_txt_sector_1:
	defb 00ch,006h,003h	; 9416
	defb 053h,045h,043h,054h,04fh,052h,020h,031h,00dh	; 9419  SECTOR 1.

; ======================================================================
; CODIGO 0x9422..0x9429  (7 bytes)
; ======================================================================


espera_uno:		; Dos veces 0,51 segundos
	call espera_medio		;9422
	call espera_medio		;9425
	ret			;9428

; ----------------------------------------------------------------------
; DATOS registros_del_chip: Lo que va a los registros 0 a 13 del chip de
;   sonido. El 6, el periodo del ruido, vale siempre 0x10
;   0x9429..0x9437  (14 bytes)
DATA_registros_del_chip:
	defb 000h,000h,000h,000h,000h,000h,010h,03fh,000h,000h,000h,000h,000h,004h	; 9429  .......?......

; ----------------------------------------------------------------------
; DATOS lista_a: Por donde va el canal A
;   0x9437..0x9439  (2 bytes)
DATA_lista_a:
	defw 0943dh	; 9437  -> DATA_lista_vacia

; ----------------------------------------------------------------------
; DATOS lista_b: Por donde va el canal B
;   0x9439..0x943b  (2 bytes)
DATA_lista_b:
	defw 0943dh	; 9439  -> DATA_lista_vacia

; ----------------------------------------------------------------------
; DATOS lista_c: Por donde va el canal C
;   0x943b..0x943d  (2 bytes)
DATA_lista_c:
	defw 0943dh	; 943b  -> DATA_lista_vacia

; ----------------------------------------------------------------------
; DATOS lista_vacia: Una lista que ya se ha acabado: el 0xFF
;   0x943d..0x9440  (3 bytes)
DATA_lista_vacia:
	defb 0ffh,000h,000h	; 943d

; ======================================================================
; CODIGO 0x9440..0x9464  (36 bytes)
; ======================================================================


suena_barra:
	ld hl,07530h		;9440   ; el del primer disparo, en el canal A
	ld (09437h),hl		;9443   ; guarda por donde va el canal A
	ret			;9446
suena_opcion:		; Solo si el canal A ha terminado
	ld hl,(09437h)		;9447   ; por donde va el canal A
	ld a,(hl)			;944a
	inc a			;944b
	jp nz,suena_opcion_1		;944c   ; 0xFF: callado
	ld hl,0765bh		;944f
	ld (09437h),hl		;9452   ; guarda por donde va el canal A
suena_opcion_1:
	ret			;9455
suena_tecla:
	ld hl,075cch		;9456
	ld (09437h),hl		;9459   ; guarda por donde va el canal A
	ret			;945c
suena_menu:
	ld hl,07596h		;945d
	ld (09437h),hl		;9460   ; guarda por donde va el canal A
	ret			;9463

; ----------------------------------------------------------------------
; DATOS colores_letras: Tres juegos de ocho colores, uno por linea de la letra
;   0x9464..0x947c  (24 bytes)
DATA_colores_letras:
	defb 051h,051h,071h,0f1h,071h,051h,051h,051h	; 9464  QQq.qQQQ
	defb 021h,021h,031h,0f1h,031h,021h,021h,021h	; 946c  !!1.1!!!
	defb 0a1h,0a1h,0b0h,0f1h,0b0h,0a1h,0a1h,0a1h	; 9474  ........

; ----------------------------------------------------------------------
; DATOS vacio_947c: Ceros
;   0x947c..0x9664  (488 bytes)
DATA_vacio_947c:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 947c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 948c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 949c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 950c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 951c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 952c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 953c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 954c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 955c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 956c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 957c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 958c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 959c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 960c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 961c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 962c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 963c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 964c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 965c  ........

; ======================================================================
; CODIGO 0x9664..0x979f  (315 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MONTAR UNA SALA =====
; Hay 250 salas en un mapa de 25 de ancho: a la derecha se suma 1 y hacia abajo 25. Cada sala es una lista de piezas de tres bytes:
; byte 1, bits 0-4 la columna y 5-7 el color nuevo; byte 2, bits 0-3 la fila y 4-7 las repeticiones; byte 3, bits 0-5 la pieza,
; bit 6 en columna si se repite, o del reves si no, y bit 7 con el color nuevo. 0xFF, el final; detras, tres bytes de por donde sale lo que sale.
; ----------------------------------------------------------------------
monta_sala:
	di			;9664
	push hl			;9665
	push bc			;9666
	push de			;9667
	xor a			;9668   ; nadie lee estos once
	ld (071c9h),a		;9669   ; guarda un byte que nadie lee el guerrero
	ld (071f8h),a		;966c   ; los once de seguido
	ld (07227h),a		;966f   ; guarda un byte que nadie lee el enemigo 2
	ld (07256h),a		;9672   ; guarda un byte que nadie lee el enemigo 3
	ld (07285h),a		;9675   ; guarda un byte que nadie lee el enemigo 4
	ld (072b4h),a		;9678   ; guarda un byte que nadie lee el disparo 1
	ld (072e3h),a		;967b   ; guarda un byte que nadie lee el disparo 2
	ld (07312h),a		;967e   ; guarda un byte que nadie lee el disparo 3
	ld (07341h),a		;9681   ; guarda un byte que nadie lee el disparo 4
	ld (07370h),a		;9684   ; guarda un byte que nadie lee la bala enemiga 1
	ld (0739fh),a		;9687   ; guarda un byte que nadie lee la bala enemiga 2
	ld (071e6h),a		;968a   ; fuera los cuatro enemigos
	ld (07215h),a		;968d   ; guarda los golpes que le quedan del enemigo 2
	ld (07244h),a		;9690   ; guarda los golpes que le quedan del enemigo 3
	ld (07273h),a		;9693   ; guarda los golpes que le quedan del enemigo 4
	ld (072a2h),a		;9696   ; los cuatro disparos
	ld (072d1h),a		;9699   ; guarda los golpes que le quedan del disparo 2
	ld (07300h),a		;969c   ; guarda los golpes que le quedan del disparo 3
	ld (0732fh),a		;969f   ; guarda los golpes que le quedan del disparo 4
	ld (0735eh),a		;96a2   ; y las dos balas
	ld (0738dh),a		;96a5   ; guarda los golpes que le quedan de la bala enemiga 2
	ld hl,(073b4h)		;96a8   ; la sala
	add hl,hl			;96ab   ; dos bytes por sala
	ex de,hl			;96ac
	ld hl,09c95h		;96ad   ; las direcciones
	add hl,de			;96b0
	ld e,(hl)			;96b1
	inc hl			;96b2
	ld d,(hl)			;96b3
	ld bc,08050h		;96b4   ; 0x8050 de mas: la direccion que tenian donde se hizo el juego
	ex de,hl			;96b7
	and a			;96b8
	sbc hl,bc		;96b9   ; quita lo que sobra
	ex de,hl			;96bb
	push de			;96bc
	call borra_bufers		;96bd   ; borra los tres bufers
	pop de			;96c0
	ld a,(de)			;96c1   ; 0xFF: la sala no existe
	cp 0ffh		;96c2
	jp z,fin_de_sala		;96c4
monta_piezas:
	push de			;96c7
	call monta_pieza		;96c8   ; una pieza
	pop de			;96cb
	inc de			;96cc   ; tres bytes
	inc de			;96cd
	inc de			;96ce
	ld a,(de)			;96cf
	cp 0ffh		;96d0
	jp nz,monta_piezas		;96d2   ; hasta el 0xFF
	inc de			;96d5
	jp lee_salidas		;96d6   ; los tres bytes de despues
monta_pieza:
	ld a,(de)			;96d9
	and 01fh		;96da   ; la columna
	ld c,a			;96dc
	ld a,(de)			;96dd
	rlca			;96de
	rlca			;96df   ; los tres bits altos: el color nuevo
	rlca			;96e0
	and 007h		;96e1
	or 008h		;96e3   ; los colores 8 a 15
	call color_nuevo		;96e5
	ld (0a1bbh),a		;96e8   ; guarda el color que se le da a la pieza
	inc de			;96eb
	ld a,(de)			;96ec
	and 00fh		;96ed   ; la fila
	ld b,a			;96ef
	ld a,(de)			;96f0
	rlca			;96f1
	rlca			;96f2
	rlca			;96f3
	rlca			;96f4
	and 00fh		;96f5   ; las repeticiones
	ld l,a			;96f7
	push hl			;96f8
	call color_de_casilla		;96f9
	ld (0a1c3h),hl		;96fc   ; donde van sus colores
	inc b			;96ff   ; el bufer de dibujo empieza dos filas antes
	inc b			;9700   ; su sitio en el bufer de colores
	call bufer_casilla		;9701   ; y su dibujo
	inc de			;9704
	ld a,(de)			;9705
	and 03fh		;9706   ; el numero de la pieza
	call dibujo_de_pieza		;9708   ; donde esta
	ld a,(bc)			;970b   ; el primer byte de la pieza
	and 00fh		;970c   ; el ancho
	ld (0a1bah),a		;970e   ; guarda el ancho de la pieza, en casillas
	ld a,(bc)			;9711
	srl a		;9712
	srl a		;9714
	srl a		;9716
	srl a		;9718
	ld (0a1bch),a		;971a   ; el alto
	inc bc			;971d
	ld a,(bc)			;971e   ; que clase de casilla es
	ld (0a1beh),a		;971f   ; guarda que clase de casilla es
	inc bc			;9722
	ld a,(de)			;9723
	ld (0a1bdh),a		;9724   ; guarda banderas de la pieza: bit 7, con otro color; bit 6, del reves o en columna
	pop de			;9727
	ld a,e			;9728   ; las repeticiones, en E
	and a			;9729   ; las repeticiones
	jp z,una_pieza		;972a   ; 0: una sola
	ld a,(0a1bdh)		;972d   ; banderas de la pieza: bit 7, con otro color; bit 6, del reves o en columna
	bit 6,a		;9730
	jp z,pieza_en_fila		;9732   ; bit 6: repetida en columna
	jp pieza_en_columna		;9735
una_pieza:
	ld a,(0a1bdh)		;9738   ; banderas de la pieza: bit 7, con otro color; bit 6, del reves o en columna
	bit 6,a		;973b   ; bit 6: del reves
	jp nz,una_pieza_1		;973d
	call pinta_pieza		;9740
	ret			;9743
una_pieza_1:
	call pinta_al_reves		;9744
	ret			;9747
pieza_en_fila:		; Repetida hacia la derecha
	ld d,e			;9748
pieza_en_fila_1:
	ld a,(0a1bah)		;9749   ; el ancho de la pieza, en casillas
	ld e,a			;974c
	push de			;974d
	call pinta_pieza		;974e   ; la pinta
	ld d,000h		;9751
	add hl,de			;9753   ; avanza su ancho
	push hl			;9754
	ld hl,(0a1c3h)		;9755   ; en los dos bufers
	add hl,de			;9758
	ld (0a1c3h),hl		;9759   ; guarda su sitio en el bufer de colores
	pop hl			;975c
	pop de			;975d
	dec d			;975e
	jp nz,pieza_en_fila_1		;975f
	ret			;9762
pieza_en_columna:		; Repetida hacia abajo
	ld d,e			;9763
pieza_en_columna_1:
	ld a,(0a1bch)		;9764   ; el alto
	ld e,a			;9767
	call pinta_pieza		;9768   ; la pinta: vuelve con HL en la misma columna, y 0x97AF la baja
	push ix		;976b
	push bc			;976d
	ld bc,00020h		;976e   ; HL, una fila de casillas mas abajo
	ld ix,(0a1c3h)		;9771   ; su sitio en el bufer de colores
pieza_en_columna_2:
	call baja_casilla		;9775
	add ix,bc		;9778   ; y el de colores, 32
	dec e			;977a
	jp nz,pieza_en_columna_2		;977b
	ld (0a1c3h),ix		;977e   ; su sitio en el bufer de colores
	pop bc			;9782
	pop ix		;9783
	dec d			;9785
	jp nz,pieza_en_columna_1		;9786
	ret			;9789
color_nuevo:		; A = el color de la tabla de debajo, en los bits altos
	push hl			;978a
	push bc			;978b
	ld hl,0979fh		;978c
	ld c,a			;978f
	ld b,000h		;9790
	add hl,bc			;9792
	ld a,(hl)			;9793
	sla a		;9794
	sla a		;9796
	sla a		;9798
	sla a		;979a
	pop bc			;979c
	pop hl			;979d
	ret			;979e

; ----------------------------------------------------------------------
; DATOS colores_del_cpc: Dieciseis colores; aqui solo se usan los ocho
;   ultimos: 0, 5, 8, 9, 3, 7, 11 y 15
;   0x979f..0x97af  (16 bytes)
DATA_colores_del_cpc:
	defb 000h,004h,006h,00dh,002h,007h,00ah,00eh,000h,005h,008h,009h,003h,007h,00bh,00fh	; 979f  ................

; ======================================================================
; CODIGO 0x97af..0x9c15  (1126 bytes)
; ======================================================================


baja_casilla:		; Ocho lineas: 256 bytes
	inc h			;97af   ; HL, 256 mas alla: una fila de casillas
	ret			;97b0

; ----------------------------------------------------------------------
; Detras de las piezas, tres bytes: 1, bits 0-3 la Y de la puerta derecha y 4-7 la de la izquierda; 2 y 3, los dos huecos por los que entran los
; voladores (bits 3-6 la X y 0-2 la Y) y en el bit 7, si los andantes saltan y si disparan.
; ----------------------------------------------------------------------
lee_salidas:
	ld a,(de)			;97b1
	and 00fh		;97b2
	call por_ocho		;97b4   ; por 8: la Y de la puerta derecha
	ld (073dfh),a		;97b7   ; guarda la Y de la puerta derecha; 0, no la hay
	ld a,0e0h		;97ba   ; el borde derecho
	ld (073deh),a		;97bc   ; guarda la X de la puerta derecha
	ld a,(de)			;97bf
	and 0f0h		;97c0   ; los cuatro bits altos
	srl a		;97c2   ; por ocho: la mitad
	ld (073ddh),a		;97c4   ; guarda la Y de la puerta izquierda; 0, no la hay
	ld a,008h		;97c7   ; el borde izquierdo
	ld (073dch),a		;97c9   ; guarda la X de la puerta izquierda
	inc de			;97cc
	ld a,(de)			;97cd
	and 007h		;97ce   ; los tres bits de abajo
	sla a		;97d0   ; por 16
	call por_ocho		;97d2
	ld (073e1h),a		;97d5   ; guarda la Y del primer hueco del aire
	ld a,(de)			;97d8
	and 078h		;97d9   ; los cuatro de en medio
	sla a		;97db   ; por 2: de 16 en 16
	ld (073e0h),a		;97dd   ; guarda la X del primer hueco del aire
	inc de			;97e0
	ld a,(de)			;97e1
	and 007h		;97e2   ; los tres bits de abajo
	sla a		;97e4
	call por_ocho		;97e6
	ld (073e3h),a		;97e9   ; guarda la Y del segundo hueco
	ld a,(de)			;97ec
	and 078h		;97ed   ; los cuatro de en medio
	sla a		;97ef
	ld (073e2h),a		;97f1   ; guarda la X del segundo hueco
	dec de			;97f4
	ld a,(de)			;97f5
	and 080h		;97f6   ; bit 7: los que andan, saltan
	rlca			;97f8
	ld (073edh),a		;97f9   ; guarda 1: los andantes de la sala saltan
	inc de			;97fc
	ld a,(de)			;97fd
	and 080h		;97fe   ; los que disparan
	rlca			;9800
	ld (073eeh),a		;9801   ; guarda 1: los enemigos de la sala disparan
	ld a,(073b4h)		;9804   ; las dos fichas de la sala
	ld l,a			;9807
	ld h,000h		;9808   ; dos bytes por sala
	add hl,hl			;980a
	push hl			;980b
	pop bc			;980c
	ld hl,09e89h		;980d
	add hl,bc			;9810
	ld a,(hl)			;9811
	and 007h		;9812   ; los tres bits de abajo
	ld (073ech),a		;9814   ; como se portan
	ld a,(hl)			;9817
	and 008h		;9818   ; el enemigo 1
	jp nz,lee_salidas_1		;981a
	ld (073e4h),a		;981d   ; guarda si la sala usa el enemigo 1
	jp lee_salidas_2		;9820
lee_salidas_1:
	ld a,001h		;9823
	ld (073e4h),a		;9825   ; guarda si la sala usa el enemigo 1
lee_salidas_2:
	ld a,(hl)			;9828
	and 010h		;9829   ; el enemigo 2
	jp nz,lee_salidas_3		;982b
	ld (073e5h),a		;982e   ; guarda si la sala usa el enemigo 2
	jp lee_salidas_4		;9831
lee_salidas_3:
	ld a,001h		;9834
	ld (073e5h),a		;9836   ; guarda si la sala usa el enemigo 2
lee_salidas_4:
	ld a,(hl)			;9839
	and 020h		;983a   ; el enemigo 3
	jp nz,lee_salidas_5		;983c
	ld (073e6h),a		;983f   ; guarda si la sala usa el enemigo 3
	jp lee_salidas_6		;9842
lee_salidas_5:
	ld a,001h		;9845
	ld (073e6h),a		;9847   ; guarda si la sala usa el enemigo 3
lee_salidas_6:
	ld a,(hl)			;984a
	and 0c0h		;984b   ; el enemigo 4
	jp nz,lee_salidas_7		;984d
	ld (073e7h),a		;9850   ; guarda si la sala usa el enemigo 4
	jp lee_salidas_8		;9853
lee_salidas_7:
	ld a,001h		;9856
	ld (073e7h),a		;9858   ; guarda si la sala usa el enemigo 4
lee_salidas_8:
	inc hl			;985b   ; la segunda ficha
	ld a,(hl)			;985c
	and 007h		;985d   ; que volador
	ld (073e9h),a		;985f   ; guarda que volador sale en la sala
	ld a,(hl)			;9862
	and 078h		;9863   ; que andante
	srl a		;9865
	srl a		;9867
	srl a		;9869
	ld (073eah),a		;986b   ; guarda que andante sale en la sala
	ld a,(hl)			;986e
	and 080h		;986f   ; las estrellas
	call nz,estrellas		;9871   ; las pinta
	call pon_objeto		;9874   ; el objeto, si no esta cogido
	call cartel_de_salida		;9877   ; el cartel de la salida
	ld a,00eh		;987a
	call vuelca_dibujo		;987c   ; manda el dibujo a la pantalla
	call vuelca_colores		;987f   ; y los colores
fin_de_sala:
	pop de			;9882
	pop bc			;9883
	pop hl			;9884
	ei			;9885
	ret			;9886
por_ocho:
	sla a		;9887
	sla a		;9889
	sla a		;988b
	ret			;988d

; ----------------------------------------------------------------------
; ===== LOS OBJETOS =====
; ----------------------------------------------------------------------
pon_objeto:		; Si hay uno en esta sala y no se ha cogido, lo pone
	ld hl,0a0d9h		;988e   ; sala, columna, fila, tipo y dibujo
	ld b,000h		;9891
	ld a,(073b4h)		;9893   ; la sala
	ld c,a			;9896
	ld de,00005h		;9897
pon_objeto_1:
	ld a,(hl)			;989a
	cp 0ffh		;989b   ; 0xFF: no hay mas
	jp z,pinta_objeto_1		;989d
	cp c			;98a0   ; es de esta sala
	jp z,pon_objeto_2		;98a1
	inc b			;98a4   ; cuenta los objetos
	add hl,de			;98a5   ; cinco bytes por objeto
	jp pon_objeto_1		;98a6
pon_objeto_2:
	push hl			;98a9
	ld hl,073b6h		;98aa   ; los objetos ya cogidos: un byte por cada uno de los 39
	ld c,b			;98ad
	ld b,000h		;98ae
	add hl,bc			;98b0
	ld a,(hl)			;98b1
	and a			;98b2   ; ya cogido?
	pop hl			;98b3
	ret nz			;98b4   ; si: no se pone
pinta_objeto:		; HL, su linea de la tabla
	ld a,002h		;98b5   ; de 2x2 casillas
	ld (0a1bah),a		;98b7   ; guarda el ancho de la pieza, en casillas
	ld (0a1bch),a		;98ba   ; guarda el alto de la pieza, en casillas
	inc hl			;98bd
	ld c,(hl)			;98be   ; la columna
	inc hl			;98bf
	ld b,(hl)			;98c0   ; la fila
	inc hl			;98c1
	ld a,(hl)			;98c2   ; el tipo, por el que se sabe que se ha cogido
	ld (0a1beh),a		;98c3   ; guarda que clase de casilla es
	inc hl			;98c6
	ld a,(hl)			;98c7   ; el dibujo
	push af			;98c8
	dec b			;98c9
	dec b			;98ca
	call color_de_casilla		;98cb   ; donde van sus colores
	inc b			;98ce
	inc b			;98cf
	ld (0a1c3h),hl		;98d0   ; guarda su sitio en el bufer de colores
	call bufer_casilla		;98d3   ; y su dibujo
	pop af			;98d6
	push hl			;98d7
	call dibujo_de_objeto		;98d8   ; el dibujo, en BC
	pop hl			;98db
	xor a			;98dc
	ld (0a1bdh),a		;98dd   ; con sus colores
	call pinta_pieza		;98e0   ; lo pinta en los dos bufers
pinta_objeto_1:
	ret			;98e3
dibujo_de_objeto:		; BC = el dibujo A, de 1 a 11
	ld de,00002h		;98e4
	ld hl,0a19dh		;98e7
	dec a			;98ea
	jp z,dibujo_de_objeto_2		;98eb   ; el primero
dibujo_de_objeto_1:
	add hl,de			;98ee   ; dos bytes por dibujo
	dec a			;98ef
	jp nz,dibujo_de_objeto_1		;98f0
dibujo_de_objeto_2:
	ld c,(hl)			;98f3
	inc hl			;98f4
	ld b,(hl)			;98f5
	ret			;98f6

; ----------------------------------------------------------------------
; ===== PINTAR UNA PIEZA =====
; ----------------------------------------------------------------------
pinta_pieza:		; BC, el dibujo; HL, el bufer: el dibujo por lineas, los colores y los tipos
	push hl			;98f7
	push bc			;98f8
	push de			;98f9
	ld a,(0a1bah)		;98fa   ; el ancho de la pieza, en casillas
	ld e,a			;98fd
	ld a,(0a1bch)		;98fe   ; el alto de la pieza, en casillas
	ld d,a			;9901
	push de			;9902
	sla a		;9903
	sla a		;9905   ; ocho lineas por casilla
	sla a		;9907
	ld d,a			;9909
pinta_pieza_1:
	push de			;990a
	push hl			;990b
pinta_pieza_2:
	ld a,(bc)			;990c   ; las lineas, seguidas en la cinta y separadas en el bufer
	ld (hl),a			;990d
	inc l			;990e
	inc bc			;990f
	dec e			;9910
	jp nz,pinta_pieza_2		;9911
	pop hl			;9914
	ld de,00020h		;9915   ; la linea de debajo
	add hl,de			;9918
	pop de			;9919
	dec d			;991a
	jp nz,pinta_pieza_1		;991b
	pop de			;991e
	ld a,(0a1bdh)		;991f   ; banderas de la pieza: bit 7, con otro color; bit 6, del reves o en columna
	and 080h		;9922
	jp nz,pinta_con_otro_color		;9924   ; bit 7: con otro color
	ld hl,(0a1c3h)		;9927   ; su sitio en el bufer de colores
pinta_colores:		; El bit 0 del color dice si la casilla tiene tipo
	push hl			;992a
	push de			;992b
pinta_colores_1:
	ld a,(bc)			;992c
	and 0feh		;992d   ; el bit 0 no es del color
	ld (hl),a			;992f
	ld a,(bc)			;9930
	and 001h		;9931   ; con el bit 0, la casilla no estorba
	jp nz,pinta_colores_2		;9933
	push hl			;9936
	push de			;9937
	ld de,00200h		;9938   ; 0x200 mas alla estan los tipos
	add hl,de			;993b
	ld a,(0a1beh)		;993c   ; que clase de casilla es
	ld (hl),a			;993f
	pop de			;9940
	pop hl			;9941
pinta_colores_2:
	inc hl			;9942
	inc bc			;9943
	dec e			;9944
	jp nz,pinta_colores_1		;9945
	pop de			;9948
	pop hl			;9949
	dec d			;994a
	jp z,pinta_pieza_ya		;994b
	push bc			;994e
	ld bc,00020h		;994f   ; la fila de debajo del bufer de colores
	add hl,bc			;9952
	pop bc			;9953   ; la fila de casillas de debajo
	jp pinta_colores		;9954
pinta_con_otro_color:
	ld hl,(0a1c3h)		;9957   ; su sitio en el bufer de colores
pinta_con_otro_color_1:
	push hl			;995a
	push de			;995b
pinta_con_otro_color_2:
	ld a,(0a1bbh)		;995c   ; la tinta, la nueva
	push de			;995f
	and 0f0h		;9960
	ld e,a			;9962
	ld a,(bc)			;9963
	and 00eh		;9964   ; el fondo, el suyo
	or e			;9966
	pop de			;9967
	ld (hl),a			;9968
	ld a,(bc)			;9969
	and 001h		;996a   ; con el bit 0, la casilla no estorba
	jp nz,pinta_con_otro_color_3		;996c
	push hl			;996f
	push de			;9970
	ld de,00200h		;9971   ; 0x200 mas alla estan los tipos
	add hl,de			;9974
	ld a,(0a1beh)		;9975   ; que clase de casilla es
	ld (hl),a			;9978
	pop de			;9979
	pop hl			;997a
pinta_con_otro_color_3:
	inc hl			;997b
	inc bc			;997c
	dec e			;997d
	jp nz,pinta_con_otro_color_2		;997e
	pop de			;9981
	pop hl			;9982
	dec d			;9983
	jp z,pinta_pieza_ya		;9984
	push bc			;9987
	ld bc,00020h		;9988
	add hl,bc			;998b
	pop bc			;998c
	jp pinta_con_otro_color_1		;998d
pinta_pieza_ya:
	pop de			;9990
	pop bc			;9991
	pop hl			;9992
	ret			;9993
pinta_al_reves:		; La misma pieza vista en un espejo: de atras adelante y cada byte con los bits dados la vuelta
	push hl			;9994
	push de			;9995
	push bc			;9996
	push bc			;9997
	pop de			;9998
	ld a,(0a1bah)		;9999   ; el ancho de la pieza, en casillas
	ld c,a			;999c
	ld a,(0a1bch)		;999d   ; el alto de la pieza, en casillas
	ld b,a			;99a0
	push bc			;99a1
	ld a,h			;99a2   ; la ultima linea
	add a,b			;99a3
	ld h,a			;99a4
	ld bc,00020h		;99a5
	sbc hl,bc		;99a8
	push hl			;99aa
	ld hl,(0a1c3h)		;99ab   ; la ultima columna
	ld a,(0a1bah)		;99ae   ; el ancho de la pieza, en casillas
	dec a			;99b1
	add a,l			;99b2
	ld l,a			;99b3
	ld (0a1c3h),hl		;99b4   ; guarda su sitio en el bufer de colores
	pop hl			;99b7
	pop bc			;99b8
	push hl			;99b9
	push bc			;99ba
	ex de,hl			;99bb
	sla c		;99bc   ; la pieza por lineas, hasta su final
	sla c		;99be
	sla c		;99c0
	ld e,c			;99c2
	ld d,000h		;99c3
pinta_al_reves_1:
	add hl,de			;99c5
	djnz pinta_al_reves_1		;99c6
	dec hl			;99c8
	ex de,hl			;99c9
	pop bc			;99ca
	pop hl			;99cb
	push bc			;99cc
	sla b		;99cd
	sla b		;99cf   ; ocho lineas por casilla
	sla b		;99d1
	push de			;99d3
pinta_al_reves_2:
	push bc			;99d4
	push hl			;99d5
pinta_al_reves_3:
	ex de,hl			;99d6   ; un byte del dibujo
	ld b,(hl)			;99d7
	ex de,hl			;99d8
	rr b		;99d9   ; los bits, de derecha a izquierda
	rl a		;99db   ; los bits salen por abajo y entran por arriba
	rr b		;99dd
	rl a		;99df
	rr b		;99e1
	rl a		;99e3
	rr b		;99e5
	rl a		;99e7
	rr b		;99e9
	rl a		;99eb
	rr b		;99ed
	rl a		;99ef
	rr b		;99f1
	rl a		;99f3
	rr b		;99f5
	rl a		;99f7
	ld (hl),a			;99f9
	dec de			;99fa
	inc hl			;99fb
	dec c			;99fc
	jp nz,pinta_al_reves_3		;99fd
	and a			;9a00
	pop hl			;9a01
	ld bc,00020h		;9a02   ; la linea de encima
	sbc hl,bc		;9a05
	pop bc			;9a07
	djnz pinta_al_reves_2		;9a08
	pop de			;9a0a
	pop bc			;9a0b
	ld a,(0a1bdh)		;9a0c   ; banderas de la pieza: bit 7, con otro color; bit 6, del reves o en columna
	and 080h		;9a0f   ; bit 7: con otro color
	jp nz,pinta_al_reves_7		;9a11
	ld hl,(0a1c3h)		;9a14   ; los colores, de atras adelante
	inc de			;9a17
pinta_al_reves_4:
	push bc			;9a18
	push hl			;9a19
pinta_al_reves_5:
	ld a,(de)			;9a1a   ; un color
	and 0feh		;9a1b
	ld (hl),a			;9a1d
	ld a,(de)			;9a1e
	and 001h		;9a1f
	jp nz,pinta_al_reves_6		;9a21
	push hl			;9a24
	push de			;9a25
	ld de,00200h		;9a26   ; los tipos
	add hl,de			;9a29
	ld a,(0a1beh)		;9a2a   ; que clase de casilla es
	ld (hl),a			;9a2d
	pop de			;9a2e
	pop hl			;9a2f
pinta_al_reves_6:
	inc de			;9a30
	dec hl			;9a31
	dec c			;9a32
	jp nz,pinta_al_reves_5		;9a33
	pop hl			;9a36
	ld bc,00020h		;9a37
	add hl,bc			;9a3a
	pop bc			;9a3b
	djnz pinta_al_reves_4		;9a3c
	pop bc			;9a3e
	pop de			;9a3f
	pop hl			;9a40
	ret			;9a41
pinta_al_reves_7:
	ld hl,(0a1c3h)		;9a42   ; con otro color
	inc de			;9a45
pinta_al_reves_8:
	push bc			;9a46
	push hl			;9a47
pinta_al_reves_9:
	ld a,(0a1bbh)		;9a48   ; la tinta, la nueva
	push bc			;9a4b
	and 0f0h		;9a4c
	ld c,a			;9a4e
	ld a,(de)			;9a4f
	and 00eh		;9a50   ; el fondo, el suyo
	or c			;9a52
	pop bc			;9a53
	ld (hl),a			;9a54
	ld a,(de)			;9a55
	and 001h		;9a56
	jp nz,pinta_al_reves_10		;9a58
	push hl			;9a5b
	push de			;9a5c
	ld de,00200h		;9a5d
	add hl,de			;9a60
	ld a,(0a1beh)		;9a61   ; que clase de casilla es
	ld (hl),a			;9a64
	pop de			;9a65
	pop hl			;9a66
pinta_al_reves_10:
	inc de			;9a67
	dec hl			;9a68
	dec c			;9a69
	jp nz,pinta_al_reves_9		;9a6a
	pop hl			;9a6d
	ld bc,00020h		;9a6e
	add hl,bc			;9a71
	pop bc			;9a72
	djnz pinta_al_reves_8		;9a73
	pop bc			;9a75
	pop de			;9a76
	pop hl			;9a77
	ret			;9a78

; ----------------------------------------------------------------------
; ===== EL FONDO Y LAS ESTRELLAS =====
; ----------------------------------------------------------------------
borra_bufers:		; Escoge un color al azar segun la sala, pero los cuatro caminos acaban en 0xF1: blanco sobre negro
	ld a,(073b4h)		;9a79   ; la sala
	cp 02eh		;9a7c   ; desde la sala 0x2E
	jp nc,borra_bufers_1		;9a7e
	cp 024h		;9a81   ; desde la 0x24
	jp nc,borra_bufers_4		;9a83
	cp 021h		;9a86   ; desde la 0x21
	jp nc,borra_bufers_1		;9a88
	cp 019h		;9a8b   ; desde la 0x19
	jp nc,borra_bufers_4		;9a8d
	cp 015h		;9a90   ; desde la 0x15
	jp nc,borra_bufers_1		;9a92
	cp 00bh		;9a95   ; desde la 0x0B
	jp nc,borra_bufers_4		;9a97
	cp 008h		;9a9a   ; desde la 0x08
	jp nc,borra_bufers_1		;9a9c
	jp borra_bufers_4		;9a9f
borra_bufers_1:
	ld a,r		;9aa2   ; el registro R
	and 003h		;9aa4
	jp z,borra_bufers_4		;9aa6
	cp 001h		;9aa9
	jp nz,borra_bufers_2		;9aab
	ld a,0f1h		;9aae   ; los cuatro casos llevan el mismo color
	jp borra_bufers_5		;9ab0
borra_bufers_2:
	cp 002h		;9ab3
	jp nz,borra_bufers_3		;9ab5
	ld a,0f1h		;9ab8   ; blanco sobre negro
	jp borra_bufers_5		;9aba
borra_bufers_3:
	ld a,0f1h		;9abd   ; blanco sobre negro
	jp borra_bufers_5		;9abf
borra_bufers_4:
	ld a,0f1h		;9ac2   ; blanco sobre negro
borra_bufers_5:
	call rellena_colores		;9ac4   ; los colores
	xor a			;9ac7
	call rellena_tipos		;9ac8   ; los tipos
	xor a			;9acb
	call rellena_dibujo		;9acc   ; y el dibujo
	ret			;9acf
dibujo_de_pieza:		; BC = donde esta la pieza A
	push hl			;9ad0
	push de			;9ad1
	ld b,a			;9ad2
	ld hl,09c15h		;9ad3   ; las direcciones de las piezas
	ld de,00002h		;9ad6
	and a			;9ad9
	jp z,dibujo_de_pieza_2		;9ada
dibujo_de_pieza_1:
	add hl,de			;9add   ; dos bytes por pieza
	djnz dibujo_de_pieza_1		;9ade
dibujo_de_pieza_2:
	ld e,(hl)			;9ae0
	inc hl			;9ae1
	ld d,(hl)			;9ae2
	ex de,hl			;9ae3
	ld bc,00f08h		;9ae4   ; 0x0F08 de mas, por lo mismo que 0x96B4
	and a			;9ae7
	sbc hl,bc		;9ae8
	push hl			;9aea
	pop bc			;9aeb
	pop de			;9aec
	pop hl			;9aed
	ret			;9aee
estrellas:		; Cada sala con cielo lleva dos bytes: cuantas y la semilla. Con la misma semilla salen siempre en el mismo sitio
	ld a,(073b4h)		;9aef   ; la sala
	sla a		;9af2
	ld c,a			;9af4
	ld b,000h		;9af5
	ld hl,0a07dh		;9af7
	add hl,bc			;9afa
	ld e,(hl)			;9afb   ; cuantas
	inc hl			;9afc
	ld a,(hl)			;9afd
	ld (085d3h),a		;9afe   ; el byte alto de la semilla
	xor a			;9b01
	ld (085d2h),a		;9b02   ; y el bajo, a cero
estrellas_1:
	ld d,003h		;9b05   ; tres intentos para la X
estrellas_2:
	call azar		;9b07   ; un numero al azar
	cp 0e0h		;9b0a
	jp c,estrellas_3		;9b0c   ; menor de 224
	dec d			;9b0f
	jp nz,estrellas_2		;9b10
	jp estrellas_8		;9b13   ; no ha salido: esta se pierde
estrellas_3:
	add a,010h		;9b16   ; la X, desde el borde del cuadro
	ld c,a			;9b18
	ld d,00ah		;9b19   ; diez intentos para la Y
	call azar		;9b1b   ; un numero al azar
estrellas_4:
	srl a		;9b1e
	cp 060h		;9b20   ; menor de 96
	jp c,estrellas_5		;9b22   ; menor de 96
	dec d			;9b25
	jp nz,estrellas_4		;9b26
	jp estrellas_8		;9b29
estrellas_5:
	add a,010h		;9b2c   ; la Y
	ld b,a			;9b2e
	push bc			;9b2f
	ld a,b			;9b30
	sub 010h		;9b31
	ld b,a			;9b33
	call color_de_punto		;9b34   ; el color de esa casilla
	pop bc			;9b37
	ld a,(hl)			;9b38   ; lo que hay ahi
	cp 0f1h		;9b39   ; blanco sobre negro: el cielo
	jp nz,estrellas_8		;9b3b   ; hay algo delante: esta no se pinta
	call azar		;9b3e   ; un numero al azar
	cp 0c8h		;9b41   ; que clase de estrella
	jp nc,estrella_doble		;9b43   ; 200 o mas: doble o en cruz
	call bufer_punto		;9b46   ; su byte del dibujo
	ld a,c			;9b49   ; un punto
	and 007h		;9b4a
	ld c,080h		;9b4c
	jp z,estrellas_7		;9b4e
estrellas_6:
	rrc c		;9b51   ; el punto dentro del byte
	dec a			;9b53
	jp nz,estrellas_6		;9b54
estrellas_7:
	ld (hl),c			;9b57
estrellas_8:
	dec e			;9b58   ; la siguiente
	jp nz,estrellas_1		;9b59
	ret			;9b5c
estrella_doble:
	cp 0f5h		;9b5d
	jp nc,estrella_cruz		;9b5f   ; mas de 244, una cruz
	call bufer_punto		;9b62   ; su sitio en el bufer de dibujo
	call azar		;9b65   ; cuanto correrlos
	and 006h		;9b68
	ld a,0c0h		;9b6a
	and a			;9b6c   ; la cuenta que acaba de sacar se pierde: aqui A vale siempre 0xC0
	jp z,estrella_doble_2		;9b6d
	ld b,a			;9b70   ; 192 giros: se queda como estaba, dos puntos pegados a la izquierda
estrella_doble_1:
	rrca			;9b71
	djnz estrella_doble_1		;9b72
estrella_doble_2:
	ld (hl),a			;9b74
	jp estrellas_8		;9b75
estrella_cruz:
	call bufer_punto		;9b78   ; su sitio en el bufer de dibujo
	ld a,008h		;9b7b   ; la linea de arriba
	ld (hl),a			;9b7d
	ld bc,00020h		;9b7e
	add hl,bc			;9b81
	ld a,01ch		;9b82   ; tres puntos
	ld (hl),a			;9b84
	add hl,bc			;9b85
	ld a,008h		;9b86   ; y la de abajo
	ld (hl),a			;9b88
	jp estrellas_8		;9b89

; ----------------------------------------------------------------------
; ===== EL BUFER A LA PANTALLA =====
; ----------------------------------------------------------------------
vuelca_dibujo:		; El cuadro, casilla a casilla: ocho outi separados por add hl,de. Un byte cada 30 ciclos: le da tiempo al VDP
	di			;9b8c
	ld (0a1c1h),sp		;9b8d   ; guarda la pila, guardada
	ld hl,00210h		;9b91   ; la fila 2, columna 2
	ld de,0e101h		;9b94   ; su sitio en el bufer
	ld sp,070a4h		;9b97   ; las de las otras trece filas, con pop: la tabla empieza en 0x70A0
vuelca_dibujo_1:
	ld c,099h		;9b9a
	out (c),l		;9b9c   ; la direccion de la VRAM, el byte bajo
	set 6,h		;9b9e   ; bit 6: para escribir
	out (c),h		;9ba0   ; el byte alto
	ex de,hl			;9ba2
	ld de,0001fh		;9ba3   ; 31 mas el que suma outi: la linea siguiente
	ld c,098h		;9ba6
	ld b,0e0h		;9ba8   ; 28 casillas por ocho
vuelca_dibujo_2:
	dec h			;9baa   ; vuelve arriba
	inc l			;9bab   ; a la columna de al lado
	outi		;9bac   ; un byte a la VRAM
	add hl,de			;9bae
	outi		;9baf   ; la linea siguiente
	add hl,de			;9bb1
	outi		;9bb2
	add hl,de			;9bb4
	outi		;9bb5
	add hl,de			;9bb7
	outi		;9bb8
	add hl,de			;9bba
	outi		;9bbb
	add hl,de			;9bbd
	outi		;9bbe
	add hl,de			;9bc0
	outi		;9bc1
	add hl,de			;9bc3
	jp nz,vuelca_dibujo_2		;9bc4   ; 224 bytes por fila de casillas
	pop de			;9bc7
	pop hl			;9bc8
	dec a			;9bc9   ; una fila menos
	jp nz,vuelca_dibujo_1		;9bca
	ld sp,(0a1c1h)		;9bcd   ; la pila, a su sitio
	ei			;9bd1
	ret			;9bd2

; ----------------------------------------------------------------------
; Los colores solo se mandan al entrar en una sala: el mismo byte ocho veces, uno cada 20 ciclos. Con la pantalla encendida, el VDP de un
; MSX1 necesita unos 29 entre byte y byte: pierde algunos, y los colores quedan corridos hasta la sala siguiente. Es el fallo del que avisa la TSX.
; ----------------------------------------------------------------------
vuelca_colores:
	di			;9bd3
	ld (0a1c1h),sp		;9bd4   ; guarda la pila, guardada
	ld hl,02210h		;9bd8   ; los colores de la fila 2
	ld de,06c82h		;9bdb
	ld c,00eh		;9bde   ; 14 filas
	ld sp,070dch		;9be0   ; las otras trece: la tabla empieza en 0x70D8
vuelca_colores_1:
	ld a,l			;9be3
	out (099h),a		;9be4   ; el byte bajo de la direccion de la VRAM
	ld a,h			;9be6
	or 040h		;9be7   ; bit 6: para escribir
	out (099h),a		;9be9   ; el byte alto de la direccion
	ex de,hl			;9beb
	ld b,01ch		;9bec
vuelca_colores_2:
	ld a,(hl)			;9bee   ; ocho lineas: ld a,(hl) y out, 20 ciclos por byte
	out (098h),a		;9bef   ; a la VRAM
	ld a,(hl)			;9bf1
	out (098h),a		;9bf2   ; a la VRAM
	ld a,(hl)			;9bf4
	out (098h),a		;9bf5   ; a la VRAM
	ld a,(hl)			;9bf7
	out (098h),a		;9bf8   ; a la VRAM
	ld a,(hl)			;9bfa
	out (098h),a		;9bfb   ; a la VRAM
	ld a,(hl)			;9bfd
	out (098h),a		;9bfe   ; a la VRAM
	ld a,(hl)			;9c00
	out (098h),a		;9c01   ; a la VRAM
	ld a,(hl)			;9c03
	out (098h),a		;9c04   ; a la VRAM
	inc l			;9c06
	djnz vuelca_colores_2		;9c07   ; la casilla siguiente
	pop de			;9c09
	pop hl			;9c0a
	dec c			;9c0b
	jp nz,vuelca_colores_1		;9c0c   ; 14 filas
	ld sp,(0a1c1h)		;9c0f   ; la pila, guardada
	ei			;9c13
	ret			;9c14

; ----------------------------------------------------------------------
; DATOS piezas_direcciones: Donde esta cada una de las 64 piezas, mas 0x0F08.
;   Hay huecos a cero
;   0x9c15..0x9c95  (128 bytes)
DATA_piezas_direcciones:
	defw 061a8h,06282h,0635ch,06412h,064ech,06512h,0655ch,065cah	; 9c15
	defw 065e7h,06655h,067d1h,06887h,0692bh,06951h,06977h,0698bh	; 9c25
	defw 069e7h,06a43h,06ae7h,06b8bh,06be7h,06c70h,06cdeh,06d67h	; 9c35
	defw 06e1dh,06ea6h,06f2fh,06f3ah,06f45h,06f74h,06ff4h,07023h	; 9c45
	defw 07052h,070c0h,0712eh,071b7h,071c2h,071cdh,00000h,071d8h	; 9c55
	defw 071feh,0726ch,072c8h,072dch,0734ah,073d3h,0741dh,00000h	; 9c65
	defw 00000h,00000h,07479h,074c3h,074ceh,074fdh,07523h,0756dh	; 9c75
	defw 075f6h,0762eh,07654h,0769eh,076e8h,076e8h,076f3h,077e8h	; 9c85

; ----------------------------------------------------------------------
; DATOS salas_direcciones: Donde estan las piezas de cada una de las 250
;   salas, mas 0x8050: 10 filas de 25. Las que valen 0xC371 no existen; la 5
;   es la del final y esta en 0xA1B3
;   0x9c95..0x9e89  (500 bytes)
DATA_salas_direcciones:
	defw 0cb38h,0cb4eh,0cb64h,0cb6eh,0c371h,02203h,0c371h,0cbafh,0cc11h,0cc6ah,0ceech,0cf5bh,0cf80h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0d16eh,0d155h,0d127h,0d0d1h,0d0f9h	; 9c95
	defw 0c371h,0c371h,0c371h,0cb78h,0cb88h,0cb9bh,0cba5h,0cbe6h,0cc33h,0cc8ch,0ced0h,0cf2dh,0cf8dh,0cfc4h,0cfd4h,0cfdeh,0cfe8h,0d00ah,0d02fh,0d03fh,0d067h,0d07dh,0d096h,0d0b2h,0d190h	; 9cc7
	defw 0c350h,0c3d1h,0c3e4h,0c3f4h,0c3e4h,0c3f4h,0c3e4h,0c613h,0ccc1h,0ccabh,0cea5h,0ce77h,0ce61h,0c6bah,0c6dfh,0c701h,0c726h,0c742h,0c80eh,0c821h,0c834h,0c8a2h,0c904h,0c938h,0c371h	; 9cf9
	defw 0c375h,0c404h,0c492h,0c4a8h,0c4bbh,0c4e7h,0c371h,0c62ch,0c371h,0c371h,0c371h,0c371h,0c371h,0ce4bh,0ce11h,0cdcdh,0cdf2h,0c770h,0c371h,0c371h,0c84ah,0c8c4h,0c84ah,0c371h,0c371h	; 9d2b
	defw 0c394h,0c42ch,0c538h,0c51ch,0c4d4h,0c506h,0c371h,0c645h,0ccd7h,0cce4h,0ccfah,0cd13h,0cd29h,0cd5eh,0cd7dh,0cda8h,0c371h,0c78ch,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h	; 9d5d
	defw 0c371h,0c44eh,0c557h,0c371h,0c371h,0c371h,0c371h,0c658h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0d1c1h,0c371h,0c371h,0c7a8h,0c7d3h,0c7e6h,0c371h,0c371h,0c371h,0c371h,0c371h	; 9d8f
	defw 0c371h,0c467h,0c582h,0c371h,0c371h,0c371h,0c371h,0c66bh,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0d1c1h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h	; 9dc1
	defw 0c371h,0c371h,0c5adh,0c5e1h,0c5fdh,0c371h,0c371h,0c67eh,0c371h,0c371h,0c371h,0c371h,0c371h,0d1fch,0d1d4h,0d20ch,0d21ch,0d232h,0d251h,0d276h,0c371h,0c371h,0c371h,0c371h,0c371h	; 9df3
	defw 0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c694h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h	; 9e25
	defw 0c371h,0c371h,0c97eh,0c99dh,0c9b9h,0c9d8h,0c9f1h,0c6a7h,0ca1fh,0ca3eh,0ca60h,0ca82h,0ca9bh,0cac0h,0cae2h,0cb0dh,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h,0c371h	; 9e57

; ----------------------------------------------------------------------
; DATOS fichas_de_sala: Dos bytes por sala. 1: bits 0-2 que sale, 3-6 que
;   enemigos de los cuatro. 2: bits 0-2 que volador, 3-6 que andante, 7 con
;   estrellas
;   0x9e89..0xa07d  (500 bytes)
DATA_fichas_de_sala:
	defb 000h,080h,03ah,080h,03ah,080h,008h,080h,000h,000h,000h,080h,000h,000h,028h,081h,038h,001h,038h,001h,009h,000h,000h,080h,008h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,03ah,050h,028h,000h,028h,000h,028h,000h	; 9e89  ..:.:.........(.8.8.......................:P(.(.(.
	defb 000h,000h,000h,000h,000h,000h,009h,080h,03ah,081h,03ah,081h,03ah,081h,03ah,081h,038h,001h,078h,001h,028h,000h,000h,080h,07ah,080h,03ah,080h,03ah,080h,03ah,080h,03ah,0d0h,03ah,0d0h,03ah,0d0h,029h,0d0h,03ah,0d0h,03ah,048h,029h,048h,0a9h,000h,008h,001h	; 9ebb  ........:.:.:.:.8.x.(...z.:.:.:.:.:.:.).:.:H)H....
	defb 028h,000h,03ah,058h,03ah,058h,03ah,058h,03ah,058h,03ah,058h,03ah,058h,038h,000h,000h,000h,03ah,019h,029h,018h,029h,018h,03ah,058h,03ah,019h,03ah,058h,03ah,019h,03ah,058h,038h,001h,039h,018h,039h,018h,029h,000h,028h,000h,028h,000h,028h,000h,000h,000h	; 9eed  (.:X:X:X:X:X:X8...:.).).:X:.:X:.:X8.9.9.).(.(.(...
	defb 02ah,060h,02ah,060h,02ah,060h,02ah,060h,02ah,060h,038h,060h,000h,000h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,030h,009h,040h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h	; 9f1f  *`*`*`*`*`8`..(..............0.@..................
	defb 008h,000h,028h,000h,038h,000h,029h,060h,02ah,060h,02ah,060h,000h,000h,028h,000h,029h,010h,000h,000h,0a9h,040h,0a9h,038h,029h,040h,029h,038h,029h,030h,009h,040h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f51  ..(.8.)`*`*`..(.)....@.8)@)8)0.@..................
	defb 000h,000h,028h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,028h,000h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f83  ..(.x.........8...................(...............
	defb 000h,000h,008h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fb5  ....x.........8...................................
	defb 000h,000h,000h,000h,03ah,000h,00bh,000h,000h,000h,000h,000h,000h,000h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,030h,029h,038h,029h,040h,029h,030h,029h,038h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fe7  ....:.........8..............0)8)@)0)8............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a019  ..............8...................................
	defb 000h,000h,000h,000h,000h,000h,009h,028h,009h,028h,009h,028h,029h,008h,029h,008h,029h,008h,029h,008h,009h,008h,009h,028h,009h,008h,029h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a04b  .......(.(.().).).)....(..).......................

; ----------------------------------------------------------------------
; DATOS cielos: Dos bytes por sala, las 46 primeras: cuantas estrellas y la
;   semilla
;   0xa07d..0xa0d9  (92 bytes)
DATA_cielos:
	defb 00ah,0bah	; a07d
	defb 01eh,047h	; a07f
	defb 01eh,002h	; a081
	defb 01eh,003h	; a083
	defb 000h,000h	; a085
	defb 028h,002h	; a087
	defb 000h,000h	; a089
	defb 005h,050h	; a08b
	defb 000h,000h	; a08d
	defb 000h,000h	; a08f
	defb 000h,000h	; a091
	defb 00ah,055h	; a093
	defb 01eh,001h	; a095
	defb 000h,000h	; a097
	defb 000h,000h	; a099
	defb 000h,000h	; a09b
	defb 000h,000h	; a09d
	defb 000h,000h	; a09f
	defb 000h,000h	; a0a1
	defb 000h,000h	; a0a3
	defb 01eh,040h	; a0a5
	defb 000h,000h	; a0a7
	defb 000h,000h	; a0a9
	defb 000h,000h	; a0ab
	defb 000h,000h	; a0ad
	defb 000h,000h	; a0af
	defb 000h,000h	; a0b1
	defb 000h,000h	; a0b3
	defb 00ah,0b7h	; a0b5
	defb 01eh,084h	; a0b7
	defb 01eh,005h	; a0b9
	defb 01eh,01fh	; a0bb
	defb 01eh,019h	; a0bd
	defb 000h,000h	; a0bf
	defb 000h,000h	; a0c1
	defb 000h,000h	; a0c3
	defb 01eh,01ah	; a0c5
	defb 01eh,006h	; a0c7
	defb 023h,012h	; a0c9
	defb 023h,05ch	; a0cb
	defb 023h,09ch	; a0cd
	defb 01eh,07ah	; a0cf
	defb 01eh,039h	; a0d1
	defb 023h,02ch	; a0d3
	defb 01eh,017h	; a0d5
	defb 023h,012h	; a0d7

; ----------------------------------------------------------------------
; DATOS objetos: Cinco bytes cada uno: sala, columna, fila, tipo y dibujo. Los
;   cinco de la sala 0xFE se quedaron fuera. 0xFF, el final
;   0xa0d9..0xa19d  (196 bytes)
DATA_objetos:
	defb 001h,00dh,00ch,020h,002h	; a0d9
	defb 00bh,00ah,008h,010h,001h	; a0de
	defb 007h,00ah,008h,020h,002h	; a0e3
	defb 021h,019h,006h,040h,004h	; a0e8
	defb 02fh,00fh,004h,010h,001h	; a0ed
	defb 031h,005h,007h,020h,002h	; a0f2
	defb 035h,00fh,00dh,030h,003h	; a0f7
	defb 023h,012h,00bh,020h,002h	; a0fc
	defb 049h,014h,005h,050h,005h	; a101
	defb 050h,00ah,006h,020h,002h	; a106
	defb 02ah,00bh,00bh,090h,009h	; a10b
	defb 05fh,012h,00ah,010h,001h	; a110
	defb 061h,012h,00ah,030h,003h	; a115
	defb 064h,016h,006h,010h,001h	; a11a
	defb 06eh,012h,005h,010h,001h	; a11f
	defb 03ch,013h,00ch,0a0h,00ah	; a124
	defb 097h,00ah,008h,070h,007h	; a129
	defb 037h,00fh,00ch,020h,002h	; a12e
	defb 0bch,014h,00dh,010h,001h	; a133
	defb 066h,010h,00ah,020h,002h	; a138
	defb 0e3h,00eh,008h,010h,001h	; a13d
	defb 0f0h,018h,007h,060h,006h	; a142
	defb 0feh,01ah,009h,020h,002h	; a147
	defb 027h,010h,00ch,020h,002h	; a14c
	defb 060h,00dh,00ah,020h,002h	; a151
	defb 06ch,018h,00ch,010h,001h	; a156
	defb 065h,005h,006h,020h,002h	; a15b
	defb 0e5h,010h,008h,020h,002h	; a160
	defb 08eh,008h,005h,020h,002h	; a165
	defb 0e4h,008h,00bh,0a0h,00ah	; a16a
	defb 00ch,012h,00eh,020h,002h	; a16f
	defb 018h,014h,006h,080h,008h	; a174
	defb 0feh,00fh,00ch,010h,001h	; a179
	defb 058h,00ch,00ch,010h,001h	; a17e
	defb 05bh,01ah,005h,010h,001h	; a183
	defb 072h,015h,00bh,0a0h,00ah	; a188
	defb 0feh,00fh,00ah,010h,001h	; a18d
	defb 0feh,010h,008h,020h,002h	; a192
	defb 0feh,011h,00bh,010h,001h	; a197
	defb 0ffh	; a19c

; ----------------------------------------------------------------------
; DATOS dibujos_de_objetos: Donde esta cada dibujo de objeto; el que hace once
;   es el esqueleto del guerrero
;   0xa19d..0xa1b3  (22 bytes)
DATA_dibujos_de_objetos:
	defw 07d98h	; a19d
	defw 07dbch	; a19f
	defw 07de0h	; a1a1
	defw 07e04h	; a1a3
	defw 07e28h	; a1a5
	defw 07e4ch	; a1a7
	defw 07e70h	; a1a9
	defw 07e94h	; a1ab
	defw 07eb8h	; a1ad
	defw 07edch	; a1af
	defw 07f00h	; a1b1

; ----------------------------------------------------------------------
; DATOS sala_del_final: La sala 5: una pieza de 0x0, el final y tres bytes a
;   cero. Encima van los letreros del final
;   0xa1b3..0xa1ba  (7 bytes)
DATA_sala_del_final:
	defb 002h,000h,03dh,0ffh,000h,000h,000h	; a1b3

; ----------------------------------------------------------------------
; DATOS pieza_ancho: El ancho de la pieza
;   0xa1ba..0xa1bb  (1 bytes)
DATA_pieza_ancho:
	defb 000h	; a1ba

; ----------------------------------------------------------------------
; DATOS pieza_color: El color nuevo
;   0xa1bb..0xa1bc  (1 bytes)
DATA_pieza_color:
	defb 000h	; a1bb

; ----------------------------------------------------------------------
; DATOS pieza_alto: El alto
;   0xa1bc..0xa1bd  (1 bytes)
DATA_pieza_alto:
	defb 000h	; a1bc

; ----------------------------------------------------------------------
; DATOS pieza_banderas: Las banderas
;   0xa1bd..0xa1be  (1 bytes)
DATA_pieza_banderas:
	defb 000h	; a1bd

; ----------------------------------------------------------------------
; DATOS pieza_tipo: El tipo
;   0xa1be..0xa1bf  (1 bytes)
DATA_pieza_tipo:
	defb 000h	; a1be

; ----------------------------------------------------------------------
; DATOS sin_usar_a1bf: Dos bytes que nadie lee
;   0xa1bf..0xa1c1  (2 bytes)
DATA_sin_usar_a1bf:
	defb 000h,000h	; a1bf

; ----------------------------------------------------------------------
; DATOS pila_guardada: La pila mientras se vuelca el cuadro
;   0xa1c1..0xa1c3  (2 bytes)
DATA_pila_guardada:
	defb 000h,000h	; a1c1

; ----------------------------------------------------------------------
; DATOS sitio_en_colores: El sitio en el bufer de colores
;   0xa1c3..0xa1c5  (2 bytes)
DATA_sitio_en_colores:
	defb 000h,000h	; a1c3

; ----------------------------------------------------------------------
; DATOS vacio_a1c5: Ceros
;   0xa1c5..0xa21c  (87 bytes)
DATA_vacio_a1c5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a205  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; a215

; ======================================================================
; CODIGO 0xa21c..0xa426  (522 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO QUE SALE =====
; ----------------------------------------------------------------------
vuelta:		; Todo lo que se mueve en una vuelta
	ld a,(07453h)		;a21c   ; vueltas sin que salga ningun enemigo, despues de morir
	and a			;a21f
	jp z,vuelta_salen		;a220   ; despues de morir, 30 vueltas sin que salga nadie
	dec a			;a223
	ld (07453h),a		;a224   ; guarda vueltas sin que salga ningun enemigo, despues de morir
	jp vuelta_mueve		;a227
vuelta_salen:
	call salen_enemigos		;a22a   ; los que tengan que salir
vuelta_mueve:
	call mueve_todo		;a22d   ; mueve y pinta
	call pinta_puntos		;a230   ; los puntos
	ret			;a233
salen_enemigos:		; El primer sitio libre de los que usa la sala; como mucho uno por vuelta
	ld a,(073e4h)		;a234   ; si la sala usa el enemigo 1
	and a			;a237
	jp z,salen_enemigos_1		;a238   ; la sala no lo usa
	ld a,(071e6h)		;a23b   ; los golpes que le quedan del enemigo 1
	and a			;a23e
	jp nz,salen_enemigos_1		;a23f   ; ya hay uno
	ld ix,071dbh		;a242   ; su ficha
	call sale_enemigo		;a246
	jp salen_enemigos_4		;a249   ; uno por vuelta
salen_enemigos_1:
	ld a,(073e5h)		;a24c   ; si la sala usa el enemigo 2
	and a			;a24f
	jp z,salen_enemigos_2		;a250   ; la sala no lo usa
	ld a,(07215h)		;a253   ; los golpes que le quedan del enemigo 2
	and a			;a256
	jp nz,salen_enemigos_2		;a257   ; ya hay uno
	ld ix,0720ah		;a25a   ; su ficha
	call sale_enemigo		;a25e
	jp salen_enemigos_4		;a261   ; uno por vuelta
salen_enemigos_2:
	ld a,(073e6h)		;a264   ; si la sala usa el enemigo 3
	and a			;a267
	jp z,salen_enemigos_3		;a268   ; la sala no lo usa
	ld a,(07244h)		;a26b   ; los golpes que le quedan del enemigo 3
	and a			;a26e
	jp nz,salen_enemigos_3		;a26f   ; ya hay uno
	ld ix,07239h		;a272   ; su ficha
	call sale_enemigo		;a276
	jp salen_enemigos_4		;a279   ; uno por vuelta
salen_enemigos_3:
	ld a,(073e7h)		;a27c   ; si la sala usa el enemigo 4
	and a			;a27f
	jp z,salen_enemigos_4		;a280   ; la sala no lo usa
	ld a,(07273h)		;a283   ; los golpes que le quedan del enemigo 4
	and a			;a286
	jp nz,salen_enemigos_4		;a287   ; ya hay uno
	ld ix,07268h		;a28a   ; su ficha
	call sale_enemigo		;a28e
	jp salen_enemigos_4		;a291   ; uno por vuelta
salen_enemigos_4:
	ret			;a294
sale_enemigo:		; IX, su ficha
	ld a,(073ech)		;a295   ; que sale: 0, voladores; 1, andantes; 2, de los dos; 3, el jefe; 0xFF, nada
	and a			;a298
	jp z,sale_volador		;a299   ; voladores
	cp 001h		;a29c
	jp z,sale_andante		;a29e   ; andantes
	cp 002h		;a2a1
	jp z,sale_de_los_dos		;a2a3   ; de los dos
	cp 003h		;a2a6
	jp z,sale_jefe		;a2a8   ; el jefe
	ret			;a2ab   ; 0xFF: ninguno
sale_volador:
	call azar		;a2ac   ; un numero al azar
	cp 080h		;a2af   ; por uno de los dos huecos, al azar
	jp nc,sale_volador_1		;a2b1
	ld a,(073e0h)		;a2b4   ; el primer hueco
	ld (ix+000h),a		;a2b7   ; su X
	ld a,(073e1h)		;a2ba   ; la Y del primer hueco del aire
	ld (ix+001h),a		;a2bd   ; su Y
	jp sale_volador_2		;a2c0
sale_volador_1:
	ld a,(073e2h)		;a2c3   ; el segundo hueco
	ld (ix+000h),a		;a2c6   ; su X
	ld a,(073e3h)		;a2c9   ; la Y del segundo hueco
	ld (ix+001h),a		;a2cc   ; su Y
sale_volador_2:
	ld a,004h		;a2cf   ; estado 4: persigue
	ld (ix+008h),a		;a2d1   ; su estado
	ld hl,0a441h		;a2d4
	ld a,(073e9h)		;a2d7   ; que volador
	ld b,a			;a2da
	ld e,009h		;a2db   ; nueve bytes por linea de la tabla
	ld d,000h		;a2dd
	and a			;a2df
	jp z,sale_volador_4		;a2e0   ; el primero
sale_volador_3:
	add hl,de			;a2e3
	djnz sale_volador_3		;a2e4
sale_volador_4:
	call lee_enemigo		;a2e6   ; lo demas, de su tabla
	ret			;a2e9
sale_andante:
	call azar		;a2ea   ; un numero al azar
	cp 080h		;a2ed   ; por una de las dos puertas, al azar
	jp nc,sale_por_la_derecha		;a2ef
	ld a,(073ddh)		;a2f2   ; la Y de la puerta izquierda; 0, no la hay
	and a			;a2f5
	ret z			;a2f6   ; esa puerta no existe
	ld a,(071e6h)		;a2f7   ; los golpes que le quedan del enemigo 1
	and a			;a2fa
	jp z,sale_andante_1		;a2fb   ; no esta
	ld a,(071dbh)		;a2fe   ; la X y la Y del enemigo 1
	cp 018h		;a301   ; que no haya otro en la misma puerta
	ret c			;a303
sale_andante_1:
	ld a,(07215h)		;a304   ; los golpes que le quedan del enemigo 2
	and a			;a307
	jp z,sale_andante_2		;a308   ; no esta
	ld a,(0720ah)		;a30b   ; la X y la Y del enemigo 2
	cp 018h		;a30e   ; otro en la misma puerta
	ret c			;a310
sale_andante_2:
	ld a,(07244h)		;a311   ; los golpes que le quedan del enemigo 3
	and a			;a314
	jp z,sale_andante_3		;a315   ; no esta
	ld a,(07239h)		;a318   ; la X y la Y del enemigo 3
	cp 018h		;a31b   ; otro en la misma puerta
	ret c			;a31d
sale_andante_3:
	ld a,(07273h)		;a31e   ; los golpes que le quedan del enemigo 4
	and a			;a321
	jp z,sale_andante_4		;a322   ; no esta
	ld a,(07268h)		;a325   ; la X y la Y del enemigo 4
	cp 018h		;a328   ; otro en la misma puerta
	ret c			;a32a
sale_andante_4:
	ld a,(071ach)		;a32b   ; la X y la Y del guerrero
	cp 031h		;a32e
	ret c			;a330   ; ni el guerrero cerca
	ld a,(073dch)		;a331   ; la X de la puerta izquierda
	ld (ix+000h),a		;a334   ; su X
	ld a,(073ddh)		;a337   ; la Y de la puerta izquierda; 0, no la hay
	ld (ix+001h),a		;a33a   ; su Y
	ld a,002h		;a33d   ; estado 2: a la derecha
	ld (ix+008h),a		;a33f   ; su estado
	jp lee_andante		;a342
sale_por_la_derecha:
	ld a,(073dfh)		;a345   ; la Y de la puerta derecha; 0, no la hay
	and a			;a348
	ret z			;a349   ; no hay puerta
	ld a,(071e6h)		;a34a   ; los golpes que le quedan del enemigo 1
	and a			;a34d
	jp z,sale_por_la_derecha_1		;a34e   ; no esta
	ld a,(071dbh)		;a351   ; la X y la Y del enemigo 1
	cp 0d0h		;a354   ; otro en la misma puerta
	ret nc			;a356
sale_por_la_derecha_1:
	ld a,(07215h)		;a357   ; los golpes que le quedan del enemigo 2
	and a			;a35a
	jp z,sale_por_la_derecha_2		;a35b   ; no esta
	ld a,(0720ah)		;a35e   ; la X y la Y del enemigo 2
	cp 0d0h		;a361   ; otro en la misma puerta
	ret nc			;a363
sale_por_la_derecha_2:
	ld a,(07244h)		;a364   ; los golpes que le quedan del enemigo 3
	and a			;a367
	jp z,sale_por_la_derecha_3		;a368   ; no esta
	ld a,(07239h)		;a36b   ; la X y la Y del enemigo 3
	cp 0d0h		;a36e   ; otro en la misma puerta
	ret nc			;a370
sale_por_la_derecha_3:
	ld a,(07273h)		;a371   ; los golpes que le quedan del enemigo 4
	and a			;a374
	jp z,sale_por_la_derecha_4		;a375   ; no esta
	ld a,(07268h)		;a378   ; la X y la Y del enemigo 4
	cp 0d0h		;a37b   ; otro en la misma puerta
	ret nc			;a37d
sale_por_la_derecha_4:
	ld a,(071ach)		;a37e   ; la X y la Y del guerrero
	cp 0bfh		;a381
	ret nc			;a383   ; ni el guerrero cerca
	ld a,(073deh)		;a384   ; la X de la puerta derecha
	ld (ix+000h),a		;a387   ; su X
	ld a,(073dfh)		;a38a   ; la Y de la puerta derecha; 0, no la hay
	ld (ix+001h),a		;a38d   ; su Y
	ld a,003h		;a390   ; estado 3: a la izquierda
	ld (ix+008h),a		;a392   ; su estado
lee_andante:
	ld hl,0a45ch		;a395
	ld a,(073eah)		;a398   ; que andante sale en la sala
	ld b,a			;a39b
	ld e,009h		;a39c   ; nueve bytes por linea
	ld d,000h		;a39e
	and a			;a3a0
	jp z,lee_andante_2		;a3a1   ; el primero
lee_andante_1:
	add hl,de			;a3a4
	djnz lee_andante_1		;a3a5
lee_andante_2:
	call lee_enemigo		;a3a7   ; lo demas, de su tabla
	ld a,c			;a3aa   ; a que altura dispara
	ld (0740eh),a		;a3ab   ; apunta a que altura dispara
	ld a,b			;a3ae
	ld (0741ch),a		;a3af   ; 0: salta; 1: no
	ld (07413h),de		;a3b2   ; guarda el dibujo de las balas enemigas de la sala
	ret			;a3b6
sale_de_los_dos:
	call azar		;a3b7   ; un numero al azar
	cp 0c8h		;a3ba   ; de 200 a 255, volador: 56 de cada 256
	jp nc,sale_volador		;a3bc
	jp sale_andante		;a3bf   ; si no, andante
sale_jefe:
	ld a,(073b4h)		;a3c2   ; la sala
	cp 0b2h		;a3c5
	jp nz,sale_jefe_1		;a3c7
	ld a,(07454h)		;a3ca   ; ya ha caido
	and a			;a3cd
	jp nz,sale_jefe_4		;a3ce
	ld hl,0a426h		;a3d1   ; 40 golpes
	ld c,050h		;a3d4   ; la Y
	jp sale_jefe_3		;a3d6
sale_jefe_1:
	cp 08fh		;a3d9
	jp nz,sale_jefe_2		;a3db
	ld a,(07455h)		;a3de   ; 1: ha caido el jefe del sector 3
	and a			;a3e1
	jp nz,sale_jefe_4		;a3e2   ; ya ha caido
	ld hl,0a42fh		;a3e5   ; 70 golpes
	ld c,048h		;a3e8   ; la Y
	jp sale_jefe_3		;a3ea
sale_jefe_2:
	cp 0c2h		;a3ed
	jp nz,sale_jefe_4		;a3ef
	ld a,(07456h)		;a3f2   ; 1: ha caido el jefe del sector 4
	and a			;a3f5
	jp nz,sale_jefe_4		;a3f6   ; ya ha caido
	ld hl,0a438h		;a3f9   ; 100 golpes
	ld c,040h		;a3fc   ; la Y
sale_jefe_3:
	ld a,(071ach)		;a3fe   ; la X y la Y del guerrero
	cp 070h		;a401   ; solo si el guerrero esta en la mitad izquierda
	ret nc			;a403
	ld a,0a0h		;a404   ; la X 160
	ld (ix+000h),a		;a406   ; su X
	ld (ix+001h),c		;a409   ; su Y
	ld a,00bh		;a40c   ; estado 11
	ld (ix+008h),a		;a40e   ; su estado
	ld a,001h		;a411   ; dispara siempre
	ld (073eeh),a		;a413   ; guarda 1: los enemigos de la sala disparan
	xor a			;a416
	ld (ix+009h),a		;a417   ; su contador
	call lee_enemigo		;a41a   ; copia su linea
	ld (07413h),de		;a41d   ; guarda el dibujo de las balas enemigas de la sala
	ld a,c			;a421
	ld (0740eh),a		;a422   ; guarda a que altura del enemigo sale su bala
sale_jefe_4:
	ret			;a425

; ----------------------------------------------------------------------
; DATOS jefe_sector_2: 40 golpes. Sala 0xB2
;   0xa426..0xa42f  (9 bytes)

; ----------------------------------------------------------------------
; ===== LAS TABLAS DE ENEMIGOS =====
; Nueve bytes: columnas, lineas, dibujo mas 0x7CF8, golpes que aguanta, a que altura sale su bala, el dibujo de la bala y si no salta.
; El dibujo de la bala no lleva suma: 0xA506, 0xA50E y 0xA516 son suyos; 0xFD99, 0xFFE6, 0xBEA8 y 0xFD79, de otra memoria. Da igual: en
; las salas de esos enemigos nadie dispara.
; ----------------------------------------------------------------------
DATA_jefe_sector_2:
	defb 005h,028h,058h,0afh,028h,010h,016h,0a5h,000h	; a426  .(X.(....

; ----------------------------------------------------------------------
; DATOS jefe_sector_3: 70 golpes. Sala 0x8F
;   0xa42f..0xa438  (9 bytes)
DATA_jefe_sector_3:
	defb 005h,028h,058h,0afh,046h,010h,016h,0a5h,000h	; a42f  .(X.F....

; ----------------------------------------------------------------------
; DATOS jefe_sector_4: 100 golpes. Sala 0xC2
;   0xa438..0xa441  (9 bytes)
DATA_jefe_sector_4:
	defb 005h,028h,058h,0afh,064h,010h,016h,0a5h,000h	; a438  .(X.d....

; ----------------------------------------------------------------------
; DATOS voladores: Los tres voladores; el tercero no sale en ninguna sala
;   0xa441..0xa45c  (27 bytes)
DATA_voladores:
	defb 003h,010h,0f8h,0b8h,001h,000h,000h,000h,000h	; a441  .........
	defb 003h,008h,0b8h,0b9h,001h,000h,000h,000h,000h	; a44a  .........
	defb 002h,008h,078h,0afh,001h,000h,000h,000h,000h	; a453  ..x......

; ----------------------------------------------------------------------
; DATOS andantes: Los trece andantes; el cuarto (4) no sale en ninguna sala
;   0xa45c..0xa4d1  (117 bytes)
DATA_andantes:
	defb 004h,018h,0f8h,0a7h,001h,009h,099h,0fdh,000h	; a45c  .........
	defb 004h,018h,078h,0a9h,001h,009h,0e6h,0ffh,001h	; a465  ..x......
	defb 005h,018h,0f8h,0aah,001h,003h,0a8h,0beh,000h	; a46e  .........
	defb 004h,018h,0d8h,0ach,002h,009h,079h,0fdh,000h	; a477  ......y..
	defb 003h,018h,0b8h,0b1h,001h,009h,0e6h,0ffh,000h	; a480  .........
	defb 004h,008h,078h,0b2h,001h,009h,0e6h,0ffh,000h	; a489  ..x......
	defb 004h,018h,0f8h,0b2h,001h,008h,006h,0a5h,000h	; a492  .........
	defb 004h,018h,078h,0b4h,001h,007h,00eh,0a5h,000h	; a49b  ..x......
	defb 004h,018h,0f8h,0b5h,001h,008h,00eh,0a5h,000h	; a4a4  .........
	defb 004h,018h,078h,0b7h,001h,009h,0e6h,0ffh,000h	; a4ad  ..x......
	defb 004h,010h,058h,0aeh,001h,009h,0e6h,0ffh,000h	; a4b6  ..X......
	defb 004h,018h,0d8h,0ach,001h,009h,079h,0fdh,000h	; a4bf  ......y..
	defb 005h,018h,0f8h,0aah,001h,003h,0a8h,0beh,000h	; a4c8  .........

; ======================================================================
; CODIGO 0xa4d1..0xa503  (50 bytes)
; ======================================================================


lee_enemigo:		; Una linea de esas tablas a la ficha IX; devuelve en C la altura de la bala, en DE su dibujo y en B si no salta
	ld a,(hl)			;a4d1
	ld (ix+002h),a		;a4d2   ; su ancho, en columnas
	inc hl			;a4d5
	ld a,(hl)			;a4d6
	ld (ix+003h),a		;a4d7   ; su alto, en lineas
	inc hl			;a4da
	push hl			;a4db
	ld e,(hl)			;a4dc
	inc hl			;a4dd
	ld d,(hl)			;a4de
	ex de,hl			;a4df
	ld de,07cf8h		;a4e0   ; 0x7CF8 de mas, por lo mismo que 0x96B4
	and a			;a4e3
	sbc hl,de		;a4e4   ; su sitio de verdad
	ld (ix+004h),l		;a4e6   ; su dibujo
	ld (ix+005h),h		;a4e9   ; su dibujo
	pop hl			;a4ec
	inc hl			;a4ed
	inc hl			;a4ee
	ld a,(hl)			;a4ef
	ld (ix+00bh),a		;a4f0   ; los golpes que le quedan; 0, no esta
	xor a			;a4f3
	ld (ix+009h),a		;a4f4   ; su contador
	ld (ix+00ah),a		;a4f7   ; su otro contador
	inc hl			;a4fa
	ld c,(hl)			;a4fb   ; la altura de la bala
	inc hl			;a4fc
	ld e,(hl)			;a4fd   ; el dibujo de la bala
	inc hl			;a4fe
	ld d,(hl)			;a4ff   ; su dibujo
	inc hl			;a500
	ld b,(hl)			;a501   ; si no salta
	ret			;a502

; ----------------------------------------------------------------------
; DATOS sin_usar_a503: Ceros
;   0xa503..0xa506  (3 bytes)
DATA_sin_usar_a503:
	defb 000h,000h,000h	; a503

; ----------------------------------------------------------------------
; DATOS bala_a: La bala del andante 6
;   0xa506..0xa50e  (8 bytes)
DATA_bala_a:
	defb 000h	; a506
	defb 000h	; a507
	defb 000h	; a508
	defb 03ch	; a509
	defb 0f6h	; a50a
	defb 078h	; a50b
	defb 000h	; a50c
	defb 000h	; a50d

; ----------------------------------------------------------------------
; DATOS bala_b: La de los andantes 7 y 8
;   0xa50e..0xa516  (8 bytes)
DATA_bala_b:
	defb 000h	; a50e
	defb 000h	; a50f
	defb 038h	; a510
	defb 07ch	; a511
	defb 0beh	; a512
	defb 04ch	; a513
	defb 038h	; a514
	defb 000h	; a515

; ----------------------------------------------------------------------
; DATOS bala_c: La del jefe
;   0xa516..0xa51e  (8 bytes)
DATA_bala_c:
	defb 03ch	; a516
	defb 07eh	; a517
	defb 0fbh	; a518
	defb 0ffh	; a519
	defb 0bfh	; a51a
	defb 0dfh	; a51b
	defb 066h	; a51c
	defb 03ch	; a51d

; ----------------------------------------------------------------------
; DATOS vacio_a51e: Ceros
;   0xa51e..0xa604  (230 bytes)
DATA_vacio_a51e:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a51e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a52e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a53e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a54e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a55e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a56e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a57e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a58e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a59e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5ee  ................
	defb 000h,000h,000h,000h,000h,000h	; a5fe

; ======================================================================
; CODIGO 0xa604..0xab6d  (1385 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MOVER Y PINTAR =====
; Primero se mueven todos (y cada uno guarda lo que tapa y se pinta en el bufer), se manda el cuadro a la pantalla y despues se repone lo tapado,
; en el orden contrario. Los dibujos se suman con OR, sin mascara; solo el guerrero la lleva.
; ----------------------------------------------------------------------
mueve_todo:
	call mueve_guerrero		;a604   ; el guerrero, el primero
	ld a,(071e6h)		;a607   ; el enemigo 1
	and a			;a60a
	call nz,mueve_enemigo_1		;a60b   ; si esta en pantalla
	ld a,(07215h)		;a60e   ; el 2
	and a			;a611
	call nz,mueve_enemigo_2		;a612   ; si esta en pantalla
	ld a,(07244h)		;a615   ; el 3
	and a			;a618
	call nz,mueve_enemigo_3		;a619   ; si esta en pantalla
	ld a,(07273h)		;a61c   ; el 4
	and a			;a61f
	call nz,mueve_enemigo_4		;a620   ; si esta en pantalla
	ld a,(0735eh)		;a623   ; las balas
	and a			;a626
	call nz,mueve_bala_1		;a627   ; si esta en pantalla
	ld a,(0738dh)		;a62a   ; los golpes que le quedan de la bala enemiga 2
	and a			;a62d
	call nz,mueve_bala_2		;a62e   ; si esta en pantalla
mueve_todo_1:
	ld a,(07458h)		;a631   ; las interrupciones desde la ultima vuelta: 0, 1 o 2
	dec a			;a634   ; espera a la primera interrupcion de la vuelta
	jp nz,mueve_todo_1		;a635
	ld a,(072a2h)		;a638   ; los disparos
	and a			;a63b
	jp z,mueve_todo_2		;a63c
	call mueve_disparo_1		;a63f
	jp mueve_todo_3		;a642
mueve_todo_2:
	call espera_disparo		;a645   ; si no hay disparo, una espera parecida a lo que tarda uno
mueve_todo_3:
	ld a,(072d1h)		;a648   ; los golpes que le quedan del disparo 2
	and a			;a64b
	jp z,mueve_todo_4		;a64c
	call mueve_disparo_2		;a64f
	jp mueve_todo_5		;a652
mueve_todo_4:
	call espera_disparo		;a655   ; espera lo mismo
mueve_todo_5:
	ld a,(07300h)		;a658   ; los golpes que le quedan del disparo 3
	and a			;a65b
	jp z,mueve_todo_6		;a65c
	call mueve_disparo_3		;a65f
	jp mueve_todo_7		;a662
mueve_todo_6:
	call espera_disparo		;a665   ; espera lo mismo
mueve_todo_7:
	ld a,(0732fh)		;a668   ; los golpes que le quedan del disparo 4
	and a			;a66b
	jp z,mueve_todo_8		;a66c
	call mueve_disparo_4		;a66f
	jp mueve_todo_9		;a672
mueve_todo_8:
	call espera_disparo		;a675   ; espera lo mismo
mueve_todo_9:
	ld a,00eh		;a678   ; el cuadro, a la pantalla
	call vuelca_dibujo		;a67a
	ld a,(0732fh)		;a67d   ; y se repone lo de debajo, al reves
	and a			;a680
	call nz,quita_disparo_4		;a681   ; si esta en pantalla
	ld a,(07300h)		;a684   ; el disparo 3
	and a			;a687
	call nz,quita_disparo_3		;a688   ; si esta en pantalla
	ld a,(072d1h)		;a68b   ; el disparo 2
	and a			;a68e
	call nz,quita_disparo_2		;a68f   ; si esta en pantalla
	ld a,(072a2h)		;a692   ; el disparo 1
	and a			;a695
	call nz,quita_disparo_1		;a696   ; si esta en pantalla
	ld a,(0738dh)		;a699   ; la bala 2
	and a			;a69c
	call nz,quita_bala_2		;a69d   ; si esta en pantalla
	ld a,(0735eh)		;a6a0   ; la bala 1
	and a			;a6a3
	call nz,quita_bala_1		;a6a4   ; si esta en pantalla
	ld a,(07273h)		;a6a7   ; el enemigo 4
	and a			;a6aa
	call nz,quita_enemigo_4		;a6ab   ; si esta en pantalla
	ld a,(07244h)		;a6ae   ; el 3
	and a			;a6b1
	call nz,quita_enemigo_3		;a6b2   ; si esta en pantalla
	ld a,(07215h)		;a6b5   ; el 2
	and a			;a6b8
	call nz,quita_enemigo_2		;a6b9   ; si esta en pantalla
	ld a,(071e6h)		;a6bc   ; el 1
	and a			;a6bf
	call nz,quita_enemigo_1		;a6c0   ; si esta en pantalla
	call quita_guerrero		;a6c3   ; el guerrero, el ultimo
	ret			;a6c6
mueve_enemigo_1:
	ld ix,071dbh		;a6c7   ; la X y la Y del enemigo 1
	call mueve		;a6cb
	ret			;a6ce
mueve_enemigo_2:
	ld ix,0720ah		;a6cf   ; la X y la Y del enemigo 2
	call mueve		;a6d3
	ret			;a6d6
mueve_enemigo_3:
	ld ix,07239h		;a6d7   ; la X y la Y del enemigo 3
	call mueve		;a6db
	ret			;a6de
mueve_enemigo_4:
	ld ix,07268h		;a6df   ; la X y la Y del enemigo 4
	call mueve		;a6e3
	ret			;a6e6
mueve_guerrero:
	ld ix,071ach		;a6e7   ; la X y la Y del guerrero
	call mueve		;a6eb
	call pinta_guerrero		;a6ee   ; el, con su mascara
	ret			;a6f1
mueve_disparo_1:
	ld ix,07297h		;a6f2   ; la X y la Y del disparo 1
	call mueve		;a6f6
	ret			;a6f9
mueve_disparo_2:
	ld ix,072c6h		;a6fa   ; la X y la Y del disparo 2
	call mueve		;a6fe
	ret			;a701
mueve_disparo_3:
	ld ix,072f5h		;a702   ; la X y la Y del disparo 3
	call mueve		;a706
	ret			;a709
mueve_disparo_4:
	ld ix,07324h		;a70a   ; la X y la Y del disparo 4
	call mueve		;a70e
	ret			;a711
mueve_bala_1:
	ld ix,07353h		;a712   ; la X y la Y de la bala enemiga 1
	call mueve		;a716
	ret			;a719
mueve_bala_2:
	ld ix,07382h		;a71a   ; la X y la Y de la bala enemiga 2
	call mueve		;a71e
	ret			;a721
quita_enemigo_1:
	ld ix,071dbh		;a722   ; la X y la Y del enemigo 1
	call quita		;a726
	ret			;a729
quita_enemigo_2:
	ld ix,0720ah		;a72a   ; la X y la Y del enemigo 2
	call quita		;a72e
	ret			;a731
quita_enemigo_3:
	ld ix,07239h		;a732   ; la X y la Y del enemigo 3
	call quita		;a736
	ret			;a739
quita_enemigo_4:
	ld ix,07268h		;a73a   ; la X y la Y del enemigo 4
	call quita		;a73e
	ret			;a741
quita_guerrero:
	call quita_guerrero_ya		;a742
	ret			;a745
quita_disparo_1:
	ld ix,07297h		;a746   ; la X y la Y del disparo 1
	call quita		;a74a
	ret			;a74d
quita_disparo_2:
	ld ix,072c6h		;a74e   ; la X y la Y del disparo 2
	call quita		;a752
	ret			;a755
quita_disparo_3:
	ld ix,072f5h		;a756   ; la X y la Y del disparo 3
	call quita		;a75a
	ret			;a75d
quita_disparo_4:
	ld ix,07324h		;a75e   ; la X y la Y del disparo 4
	call quita		;a762
	ret			;a765
quita_bala_1:
	ld ix,07353h		;a766   ; la X y la Y de la bala enemiga 1
	call quita		;a76a
	ret			;a76d
quita_bala_2:
	ld ix,07382h		;a76e   ; la X y la Y de la bala enemiga 2
	call quita		;a772
	ret			;a775
mueve:		; IX, una ficha: la copia a las variables, la mueve segun su estado, la guarda y la pinta
	ld l,(ix+000h)		;a776   ; su X
	ld h,(ix+001h)		;a779   ; su Y
	ld c,(ix+002h)		;a77c   ; su ancho, en columnas
	ld b,(ix+003h)		;a77f   ; su alto, en lineas
	ld e,(ix+004h)		;a782   ; su dibujo
	ld d,(ix+005h)		;a785   ; su dibujo
	ld a,(ix+006h)		;a788   ; el bufer de lo que tapa
	ld (0746bh),a		;a78b   ; guarda el bufer de lo que tapa
	ld a,(ix+007h)		;a78e   ; el bufer de lo que tapa
	ld (0746ch),a		;a791   ; guarda el bufer de lo que tapa
	ld a,(ix+008h)		;a794   ; su estado
	ld (07185h),a		;a797   ; guarda su estado
	ld a,(ix+009h)		;a79a   ; su contador
	ld (07186h),a		;a79d   ; guarda su contador
	ld a,(ix+00ah)		;a7a0   ; su otro contador
	ld (07187h),a		;a7a3   ; guarda su otro contador
	ld a,(ix+00bh)		;a7a6   ; los golpes que le quedan; 0, no esta
	ld (07188h),a		;a7a9   ; guarda si sigue en pantalla
	call segun_estado		;a7ac   ; segun su estado
	ld (ix+000h),l		;a7af   ; su X nueva
	ld (ix+001h),h		;a7b2   ; su Y nueva
	ld (ix+002h),c		;a7b5   ; su ancho, en columnas
	ld (ix+003h),b		;a7b8   ; su alto, en lineas
	ld a,(0746bh)		;a7bb   ; el bufer de lo que tapa
	ld (ix+006h),a		;a7be   ; el bufer de lo que tapa
	ld a,(0746ch)		;a7c1   ; el bufer de lo que tapa
	ld (ix+007h),a		;a7c4   ; el bufer de lo que tapa
	ld a,(07185h)		;a7c7   ; su estado
	ld (ix+008h),a		;a7ca   ; su estado
	ld a,(07186h)		;a7cd   ; su contador
	ld (ix+009h),a		;a7d0   ; su contador
	ld a,(07187h)		;a7d3   ; su otro contador
	ld (ix+00ah),a		;a7d6   ; su otro contador
	ld a,(07188h)		;a7d9   ; si sigue en pantalla
	ld (ix+00bh),a		;a7dc   ; los golpes que le quedan; 0, no esta
	and a			;a7df
	ret z			;a7e0   ; ha salido de la pantalla o ha caido
	call pinta		;a7e1   ; lo pinta
	ret			;a7e4
segun_estado:		; HL, la X y la Y; BC, el tamano; DE, el dibujo
	ld a,(07185h)		;a7e5   ; su estado
	cp 00bh		;a7e8
	jp z,jefe		;a7ea   ; el jefe
	cp 002h		;a7ed
	jp z,andante		;a7ef   ; andante a la derecha
	cp 003h		;a7f2
	jp z,andante		;a7f4   ; andante a la izquierda
	cp 004h		;a7f7
	jp z,volador		;a7f9   ; volador
	cp 005h		;a7fc
	jp z,guerrero		;a7fe   ; el guerrero
	cp 006h		;a801
	jp z,disparo		;a803   ; disparo a la derecha
	cp 007h		;a806
	jp z,disparo		;a808   ; disparo a la izquierda
	cp 008h		;a80b
	jp z,estallido		;a80d   ; estallando
	cp 009h		;a810
	jp z,bala		;a812   ; bala a la derecha
	cp 00ah		;a815
	jp z,bala		;a817   ; bala a la izquierda
	cp 00ch		;a81a
	jp z,bala_del_jefe		;a81c   ; bala del jefe
	cp 013h		;a81f
	jp z,bala		;a821   ; bala: ningun camino pone 0x13
	ret			;a824
quita:		; IX, una ficha: repone lo que tapaba
	ld c,(ix+000h)		;a825   ; su X
	ld b,(ix+001h)		;a828   ; su Y
	ld (0717dh),bc		;a82b   ; guarda la X de lo que se mueve
	call bufer_punto		;a82f   ; donde se pinto
	ex de,hl			;a832   ; al reves: ahora el bufer es el destino
	ld c,(ix+002h)		;a833   ; su ancho, en columnas
	ld b,(ix+003h)		;a836   ; su alto, en lineas
	ld l,(ix+006h)		;a839   ; el bufer de lo que tapa
	ld h,(ix+007h)		;a83c   ; el bufer de lo que tapa
	call repone		;a83f
	ret			;a842
repone:		; Tantas columnas como se pintaron: una menos si la X cae justa
	ld a,c			;a843
	cp 002h		;a844
	jp z,repone_2		;a846   ; de 2 columnas
	cp 003h		;a849
	jp z,repone_3		;a84b   ; de 3
	cp 004h		;a84e
	jp z,repone_4		;a850   ; de 4
	cp 005h		;a853
	jp z,repone_5		;a855   ; de 5
	ret			;a858
espera_disparo:		; 250 vueltas
	ld bc,000fah		;a859
espera_disparo_1:
	dec bc			;a85c
	ld a,b			;a85d
	or c			;a85e
	jp nz,espera_disparo_1		;a85f
	ret			;a862
repone_2:
	ld a,(0717dh)		;a863   ; la X de lo que se mueve
	and 007h		;a866   ; los bits bajos de la X
	srl a		;a868   ; 0 o 1: justa
	cp 000h		;a86a   ; justa: una columna menos
	jp z,copia_1		;a86c
	jp copia_2		;a86f
repone_3:
	ld a,(0717dh)		;a872   ; la X de lo que se mueve
	and 007h		;a875   ; los bits bajos de la X
	srl a		;a877
	cp 000h		;a879   ; justa: una columna menos
	jp z,copia_2		;a87b
	jp copia_3		;a87e
repone_4:
	ld a,(0717dh)		;a881   ; la X de lo que se mueve
	and 007h		;a884   ; los bits bajos de la X
	srl a		;a886
	cp 000h		;a888   ; justa: una columna menos
	jp z,copia_3		;a88a
	jp copia_4		;a88d
repone_5:
	ld a,(0717dh)		;a890   ; la X de lo que se mueve
	and 007h		;a893   ; los bits bajos de la X
	srl a		;a895
	cp 000h		;a897   ; justa: una columna menos
	jp z,copia_4		;a899
	jp copia_5		;a89c
copia_1:		; Una columna, B lineas
	ld a,b			;a89f
copia_1_1:
	ldi		;a8a0
	ex de,hl			;a8a2
	ld bc,0001fh		;a8a3   ; la linea siguiente del bufer
	add hl,bc			;a8a6
	ex de,hl			;a8a7
	dec a			;a8a8
	jp nz,copia_1_1		;a8a9   ; todas las lineas
	ret			;a8ac
copia_2:
	ld a,b			;a8ad
copia_2_1:
	ldi		;a8ae
	ldi		;a8b0
	ex de,hl			;a8b2   ; la linea siguiente
	ld bc,0001eh		;a8b3
	add hl,bc			;a8b6
	ex de,hl			;a8b7
	dec a			;a8b8
	jp nz,copia_2_1		;a8b9
	ret			;a8bc
copia_3:
	ld a,b			;a8bd
copia_3_1:
	ldi		;a8be
	ldi		;a8c0
	ldi		;a8c2
	ex de,hl			;a8c4   ; la linea siguiente
	ld bc,0001dh		;a8c5
	add hl,bc			;a8c8
	ex de,hl			;a8c9
	dec a			;a8ca
	jp nz,copia_3_1		;a8cb
	ret			;a8ce
copia_4:
	ld a,b			;a8cf
copia_4_1:
	ldi		;a8d0
	ldi		;a8d2
	ldi		;a8d4
	ldi		;a8d6
	ex de,hl			;a8d8   ; la linea siguiente
	ld bc,0001ch		;a8d9
	add hl,bc			;a8dc
	ex de,hl			;a8dd
	dec a			;a8de
	jp nz,copia_4_1		;a8df
	ret			;a8e2
copia_5:
	ld a,b			;a8e3
copia_5_1:
	ldi		;a8e4
	ldi		;a8e6
	ldi		;a8e8
	ldi		;a8ea
	ldi		;a8ec
	ex de,hl			;a8ee   ; la linea siguiente
	ld bc,0001bh		;a8ef
	add hl,bc			;a8f2
	ex de,hl			;a8f3
	dec a			;a8f4
	jp nz,copia_5_1		;a8f5
	ret			;a8f8
pinta:		; Suma el dibujo al bufer, despues de guardar lo que tapa
	push hl			;a8f9
	push bc			;a8fa
	ld a,c			;a8fb   ; ancho por alto: lo que ocupa cada una de las cuatro copias
	dec b			;a8fc
pinta_1:
	add a,c			;a8fd   ; su ancho por su alto
	djnz pinta_1		;a8fe
	ex de,hl			;a900
	ld b,000h		;a901
	ld c,a			;a903
	ld a,e			;a904
	and 007h		;a905   ; los bits bajos de la X: cual de las cuatro
	srl a		;a907
	cp 000h		;a909
	jp z,pinta_7		;a90b
pinta_6:
	add hl,bc			;a90e   ; suma una copia por cada dos puntos
	dec a			;a90f
	jp nz,pinta_6		;a910
pinta_7:
	ex de,hl			;a913
	pop hl			;a914
	pop bc			;a915
	ld a,h			;a916
	ld (0746ah),a		;a917   ; guarda el alto de lo que se pinta
	ld a,l			;a91a
	cp 002h		;a91b
	jp z,pinta_2		;a91d   ; de 2 columnas
	cp 003h		;a920
	jp z,pinta_3		;a922   ; de 3
	cp 004h		;a925
	jp z,pinta_4		;a927   ; de 4
	cp 005h		;a92a
	jp z,pinta_5		;a92c   ; de 5
	ret			;a92f
pinta_2:
	ld a,c			;a930
	and 007h		;a931
	srl a		;a933
	cp 000h		;a935
	jp z,suma_1		;a937   ; justa: una columna menos
	jp suma_2		;a93a
pinta_3:
	ld a,c			;a93d
	and 007h		;a93e
	srl a		;a940
	cp 000h		;a942   ; justa: una columna menos
	jp z,suma_2		;a944
	jp suma_3		;a947
pinta_4:
	ld a,c			;a94a
	and 007h		;a94b
	srl a		;a94d
	cp 000h		;a94f   ; justa: una columna menos
	jp z,suma_3		;a951
	jp suma_4		;a954
pinta_5:
	ld a,c			;a957
	and 007h		;a958
	srl a		;a95a
	cp 000h		;a95c   ; justa: una columna menos
	jp z,suma_4		;a95e
	jp suma_5		;a961
suma_1:		; Guarda una columna del bufer y le suma el dibujo
	call bufer_punto		;a964   ; su sitio en el bufer de dibujo
	ld a,(0746ah)		;a967   ; el alto de lo que se pinta
	push hl			;a96a
	push de			;a96b
	ld de,(0746bh)		;a96c   ; el bufer de lo que tapa
suma_1_1:
	ldi		;a970   ; donde guarda
	ld bc,0001fh		;a972
	add hl,bc			;a975   ; la linea siguiente
	dec a			;a976
	jp nz,suma_1_1		;a977
	pop de			;a97a
	pop hl			;a97b
	ld bc,00020h		;a97c
	ld a,(0746ah)		;a97f   ; el alto de lo que se pinta
suma_1_2:
	ex af,af'			;a982
	ld a,(de)			;a983
	or (hl)			;a984   ; suma con lo que habia
	ld (hl),a			;a985
	add hl,bc			;a986
	inc de			;a987
	ex af,af'			;a988
	dec a			;a989
	jp nz,suma_1_2		;a98a
	ret			;a98d
suma_2:
	call bufer_punto		;a98e   ; su sitio en el bufer de dibujo
	ld a,(0746ah)		;a991   ; el alto de lo que se pinta
	push hl			;a994
	push de			;a995
	ld de,(0746bh)		;a996   ; el bufer de lo que tapa
suma_2_1:
	ldi		;a99a   ; donde guarda
	ldi		;a99c
	ld bc,0001eh		;a99e
	add hl,bc			;a9a1   ; la linea siguiente
	dec a			;a9a2
	jp nz,suma_2_1		;a9a3
	pop de			;a9a6
	pop hl			;a9a7
	ld bc,0001fh		;a9a8
	ld a,(0746ah)		;a9ab   ; el alto de lo que se pinta
suma_2_2:
	ex af,af'			;a9ae
	ld a,(de)			;a9af
	or (hl)			;a9b0   ; suma
	ld (hl),a			;a9b1
	inc de			;a9b2
	inc l			;a9b3
	ld a,(de)			;a9b4
	or (hl)			;a9b5
	ld (hl),a			;a9b6
	add hl,bc			;a9b7
	inc de			;a9b8
	ex af,af'			;a9b9
	dec a			;a9ba
	jp nz,suma_2_2		;a9bb
	ret			;a9be
suma_3:
	call bufer_punto		;a9bf   ; su sitio en el bufer de dibujo
	ld a,(0746ah)		;a9c2   ; el alto de lo que se pinta
	push hl			;a9c5
	push de			;a9c6
	ld de,(0746bh)		;a9c7   ; el bufer de lo que tapa
suma_3_1:
	ldi		;a9cb   ; donde guarda
	ldi		;a9cd
	ldi		;a9cf
	ld bc,0001dh		;a9d1
	add hl,bc			;a9d4   ; la linea siguiente
	dec a			;a9d5
	jp nz,suma_3_1		;a9d6
	pop de			;a9d9
	pop hl			;a9da
	ld bc,0001eh		;a9db
	ld a,(0746ah)		;a9de   ; el alto de lo que se pinta
suma_3_2:
	ex af,af'			;a9e1
	ld a,(de)			;a9e2
	or (hl)			;a9e3   ; suma
	ld (hl),a			;a9e4
	inc l			;a9e5
	inc de			;a9e6
	ld a,(de)			;a9e7
	or (hl)			;a9e8
	ld (hl),a			;a9e9
	inc l			;a9ea
	inc de			;a9eb
	ld a,(de)			;a9ec
	or (hl)			;a9ed
	ld (hl),a			;a9ee
	inc de			;a9ef
	add hl,bc			;a9f0
	ex af,af'			;a9f1
	dec a			;a9f2
	jp nz,suma_3_2		;a9f3
	ret			;a9f6
suma_4:
	call bufer_punto		;a9f7   ; su sitio en el bufer de dibujo
	ld a,(0746ah)		;a9fa   ; el alto de lo que se pinta
	push hl			;a9fd
	push de			;a9fe
	ld de,(0746bh)		;a9ff   ; el bufer de lo que tapa
suma_4_1:
	ldi		;aa03   ; donde guarda
	ldi		;aa05
	ldi		;aa07
	ldi		;aa09
	ld bc,0001ch		;aa0b
	add hl,bc			;aa0e   ; la linea siguiente
	dec a			;aa0f
	jp nz,suma_4_1		;aa10
	pop de			;aa13
	pop hl			;aa14
	ld bc,0001dh		;aa15
	ld a,(0746ah)		;aa18   ; el alto de lo que se pinta
suma_4_2:
	ex af,af'			;aa1b
	ld a,(de)			;aa1c
	or (hl)			;aa1d   ; suma
	ld (hl),a			;aa1e
	inc l			;aa1f
	inc de			;aa20
	ld a,(de)			;aa21
	or (hl)			;aa22
	ld (hl),a			;aa23
	inc l			;aa24
	inc de			;aa25
	ld a,(de)			;aa26
	or (hl)			;aa27
	ld (hl),a			;aa28
	inc l			;aa29
	inc de			;aa2a
	ld a,(de)			;aa2b
	or (hl)			;aa2c
	ld (hl),a			;aa2d
	inc de			;aa2e
	add hl,bc			;aa2f
	ex af,af'			;aa30
	dec a			;aa31
	jp nz,suma_4_2		;aa32
	ret			;aa35
suma_5:
	call bufer_punto		;aa36   ; su sitio en el bufer de dibujo
	ld a,(0746ah)		;aa39   ; el alto de lo que se pinta
	push hl			;aa3c
	push de			;aa3d
	ld de,(0746bh)		;aa3e   ; el bufer de lo que tapa
suma_5_1:
	ldi		;aa42   ; donde guarda
	ldi		;aa44
	ldi		;aa46
	ldi		;aa48
	ldi		;aa4a
	ld bc,0001bh		;aa4c
	add hl,bc			;aa4f   ; la linea siguiente
	dec a			;aa50
	jp nz,suma_5_1		;aa51
	pop de			;aa54
	pop hl			;aa55
	ld bc,0001ch		;aa56
	ld a,(0746ah)		;aa59   ; el alto de lo que se pinta
suma_5_2:
	ex af,af'			;aa5c
	ld a,(de)			;aa5d
	or (hl)			;aa5e   ; suma
	ld (hl),a			;aa5f
	inc l			;aa60
	inc de			;aa61
	ld a,(de)			;aa62
	or (hl)			;aa63
	ld (hl),a			;aa64
	inc l			;aa65
	inc de			;aa66
	ld a,(de)			;aa67
	or (hl)			;aa68
	ld (hl),a			;aa69
	inc l			;aa6a
	inc de			;aa6b
	ld a,(de)			;aa6c
	or (hl)			;aa6d
	ld (hl),a			;aa6e
	inc l			;aa6f
	inc de			;aa70
	ld a,(de)			;aa71
	or (hl)			;aa72
	ld (hl),a			;aa73
	inc de			;aa74
	add hl,bc			;aa75
	ex af,af'			;aa76
	dec a			;aa77
	jp nz,suma_5_2		;aa78
	ret			;aa7b
pinta_guerrero:		; Con mascara. Su X va de 4 en 4: justa o corrida media casilla, y entonces gira cada byte sobre la marcha
	ld (071b0h),de		;aa7c   ; guarda el dibujo del guerrero
	ld bc,(071ach)		;aa80   ; la X y la Y del guerrero
	call bufer_punto		;aa84   ; su sitio en el bufer
	ld (071bdh),hl		;aa87   ; guarda donde se ha pintado del guerrero
	ld de,(071b2h)		;aa8a   ; el bufer de lo que tapa el guerrero
	ld a,c			;aa8e
	and 007h		;aa8f   ; los bits bajos de la X
	jp z,pinta_guerrero_justo		;aa91   ; justa?
	jp pinta_guerrero_corrido		;aa94
pinta_guerrero_corrido:
	push hl			;aa97
	ld b,018h		;aa98   ; 24 lineas
pinta_guerrero_corrido_1:
	ld a,b			;aa9a
	ldi		;aa9b   ; tres columnas
	ldi		;aa9d
	ldi		;aa9f
	ld bc,0001dh		;aaa1
	add hl,bc			;aaa4
	ld b,a			;aaa5
	djnz pinta_guerrero_corrido_1		;aaa6
	pop hl			;aaa8
	ld de,(071b0h)		;aaa9   ; el dibujo
	ld a,018h		;aaad
pinta_guerrero_corrido_2:
	ex af,af'			;aaaf
	ld a,(de)			;aab0   ; el dibujo
	rrca			;aab1
	rrca			;aab2
	rrca			;aab3
	rrca			;aab4
	ld c,a			;aab5
	inc de			;aab6
	ld a,(de)			;aab7   ; la mascara
	rrca			;aab8
	rrca			;aab9
	rrca			;aaba
	rrca			;aabb
	ld b,a			;aabc
	and 00fh		;aabd   ; deja media casilla del fondo
	or 0f0h		;aabf
	and (hl)			;aac1
	ld (hl),a			;aac2
	ld a,c			;aac3   ; media casilla del dibujo
	and 00fh		;aac4
	or (hl)			;aac6
	ld (hl),a			;aac7
	inc l			;aac8   ; la otra media, en la columna de al lado
	ld a,b			;aac9
	and 0f0h		;aaca
	or 00fh		;aacc
	and (hl)			;aace
	ld b,a			;aacf
	ld a,c			;aad0
	and 0f0h		;aad1
	or b			;aad3
	ld (hl),a			;aad4
	inc de			;aad5
	ld a,(de)			;aad6   ; la otra mitad del dibujo
	rrca			;aad7
	rrca			;aad8
	rrca			;aad9
	rrca			;aada
	ld c,a			;aadb
	inc de			;aadc
	ld a,(de)			;aadd
	rrca			;aade
	rrca			;aadf
	rrca			;aae0
	rrca			;aae1
	ld b,a			;aae2
	and 00fh		;aae3
	or 0f0h		;aae5   ; deja media casilla del fondo
	and (hl)			;aae7
	ld (hl),a			;aae8
	ld a,c			;aae9
	and 00fh		;aaea
	or (hl)			;aaec
	ld (hl),a			;aaed
	inc l			;aaee
	ld a,b			;aaef
	and 0f0h		;aaf0
	or 00fh		;aaf2   ; y la mitad que toca de la otra
	and (hl)			;aaf4
	ld b,a			;aaf5
	ld a,c			;aaf6
	and 0f0h		;aaf7
	or b			;aaf9
	ld (hl),a			;aafa
	inc de			;aafb
	ld bc,0001eh		;aafc
	add hl,bc			;aaff   ; la linea siguiente
	ex af,af'			;ab00
	dec a			;ab01
	jp nz,pinta_guerrero_corrido_2		;ab02   ; las 24 lineas
	ret			;ab05
pinta_guerrero_justo:
	push hl			;ab06
	ld b,018h		;ab07   ; 24 lineas
pinta_guerrero_justo_1:
	ld a,b			;ab09
	ldi		;ab0a   ; dos columnas
	ldi		;ab0c
	ld bc,0001eh		;ab0e
	add hl,bc			;ab11
	ld b,a			;ab12
	djnz pinta_guerrero_justo_1		;ab13   ; dos columnas; la tercera no hace falta
	pop hl			;ab15
	ld de,(071b0h)		;ab16   ; el dibujo del guerrero
	ld a,018h		;ab1a
pinta_guerrero_justo_2:
	ex af,af'			;ab1c
	ld a,(de)			;ab1d   ; el dibujo
	ld c,a			;ab1e
	inc de			;ab1f
	ld a,(de)			;ab20
	ld b,a			;ab21   ; la mascara
	ld a,(hl)			;ab22
	and b			;ab23   ; lo que deja del fondo
	or c			;ab24   ; y el dibujo
	ld (hl),a			;ab25
	inc de			;ab26
	inc l			;ab27
	ld a,(de)			;ab28   ; la segunda columna: el dibujo
	ld c,a			;ab29
	inc de			;ab2a
	ld a,(de)			;ab2b
	ld b,a			;ab2c   ; la mascara
	ld a,(hl)			;ab2d
	and b			;ab2e   ; lo que deja del fondo
	or c			;ab2f   ; y el dibujo
	ld (hl),a			;ab30
	inc de			;ab31
	ld bc,0001fh		;ab32
	add hl,bc			;ab35   ; la linea siguiente
	ex af,af'			;ab36
	dec a			;ab37
	jp nz,pinta_guerrero_justo_2		;ab38   ; las 24 lineas
	ret			;ab3b
quita_guerrero_ya:		; Repone las 24 lineas que tapaba
	ld hl,(071bdh)		;ab3c   ; donde se ha pintado del guerrero
	ld de,(071b2h)		;ab3f   ; el bufer de lo que tapa el guerrero
	ld b,018h		;ab43
	ld a,(071ach)		;ab45   ; la X y la Y del guerrero
	and 007h		;ab48
	jp z,quita_guerrero_ya_2		;ab4a
quita_guerrero_ya_1:
	ld a,b			;ab4d   ; justa: dos columnas
	ex de,hl			;ab4e
	ldi		;ab4f   ; repone tres columnas
	ldi		;ab51
	ldi		;ab53
	ex de,hl			;ab55
	ld bc,0001dh		;ab56
	add hl,bc			;ab59
	ld b,a			;ab5a
	djnz quita_guerrero_ya_1		;ab5b
	ret			;ab5d
quita_guerrero_ya_2:
	ld a,b			;ab5e
	ex de,hl			;ab5f
	ldi		;ab60   ; repone dos columnas
	ldi		;ab62
	ex de,hl			;ab64
	ld bc,0001eh		;ab65
	add hl,bc			;ab68
	ld b,a			;ab69
	djnz quita_guerrero_ya_2		;ab6a
	ret			;ab6c

; ----------------------------------------------------------------------
; DATOS vacio_ab6d: Ceros
;   0xab6d..0xabe0  (115 bytes)
DATA_vacio_ab6d:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab6d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab7d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab8d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab9d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abbd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abcd  ................
	defb 000h,000h,000h	; abdd

; ======================================================================
; CODIGO 0xabe0..0xb413  (2099 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL GUERRERO =====
; ----------------------------------------------------------------------
guerrero:		; Estado 5
	ld (0717dh),hl		;abe0   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;abe3   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;abe7   ; guarda su dibujo
	ld a,(07460h)		;abeb   ; 1: ha tocado algo mortal
	and a			;abee   ; ha tocado algo mortal?
	jp z,guerrero_anda		;abef
	ld hl,07f00h		;abf2   ; el esqueleto
	ld (07181h),hl		;abf5   ; guarda su dibujo
	ld hl,(0717dh)		;abf8   ; la X de lo que se mueve
	ld bc,(0717fh)		;abfb   ; y no se mueve
	ld de,(07181h)		;abff   ; su dibujo
	ret			;ac03
guerrero_anda:
	ld a,(073f9h)		;ac04   ; en la escala: 1 o 2, segun la mano; 0, no
	and a			;ac07
	jp z,guerrero_anda_1		;ac08
	call en_la_escala		;ac0b   ; en la escala, solo sube y baja
	jp guerrero_lados		;ac0e
guerrero_anda_1:
	ld a,(073fah)		;ac11   ; por donde va el salto
	and a			;ac14   ; en el aire por un salto, no cae
	call z,cae		;ac15   ; la caida
	ld a,(073fbh)		;ac18   ; 1: esta cayendo
	cp 001h		;ac1b   ; cayendo no se salta
	jp z,guerrero_lados		;ac1d
	ld a,(073f4h)		;ac20   ; 4: arriba, o en pleno salto
	cp 004h		;ac23   ; arriba?
	call z,salta_o_escala		;ac25   ; salta o se agarra a la escala
guerrero_lados:
	ld a,(073f2h)		;ac28   ; 1: derecha; 2: izquierda
	and a			;ac2b
	jp z,guerrero_quieto		;ac2c
	cp 001h		;ac2f   ; 1: a la derecha
	call z,anda_derecha		;ac31   ; a la derecha
	ld a,(073f2h)		;ac34   ; a la izquierda
	cp 002h		;ac37   ; 2: a la izquierda
	call z,anda_izquierda		;ac39
	ld a,(073f2h)		;ac3c   ; hacia donde mira ahora
	ld (07403h),a		;ac3f   ; guarda hacia donde mira: 1, derecha; 2, izquierda
	xor a			;ac42
	ld (073f2h),a		;ac43   ; guarda 1: derecha; 2: izquierda
	ld a,(0717dh)		;ac46   ; la X de lo que se mueve
	and 007h		;ac49   ; en medio de una casilla no puede haber escala
	jp z,guerrero_lados_1		;ac4b
	ld a,(0717dh)		;ac4e   ; la X de lo que se mueve
	add a,004h		;ac51   ; cuatro puntos a la derecha
	ld c,a			;ac53
	ld a,(0717eh)		;ac54   ; la Y de lo que se mueve
	ld b,a			;ac57
	call tipo_de_punto		;ac58   ; su sitio en el bufer de tipos
	call mira_columna		;ac5b   ; lo que tiene delante de los pies a la cabeza
	and 00fh		;ac5e   ; sin los cuatro bits de lo que se coge
	cp 001h		;ac60   ; 1: una escala
	jp nz,guerrero_lados_1		;ac62
	ld a,001h		;ac65   ; 1: una escala
	ld (073e8h),a		;ac67   ; guarda 1: esta delante de una escala
	jp guerrero_dispara		;ac6a
guerrero_lados_1:
	xor a			;ac6d   ; no hay escala: la suelta
	ld (073e8h),a		;ac6e   ; guarda 1: esta delante de una escala
	ld (073f9h),a		;ac71   ; guarda en la escala: 1 o 2, segun la mano; 0, no
	jp guerrero_dispara		;ac74
guerrero_quieto:
	ld a,(073f4h)		;ac77   ; 4: arriba, o en pleno salto
	and a			;ac7a
	jp nz,guerrero_dispara		;ac7b
	ld a,(073fbh)		;ac7e   ; 1: esta cayendo
	cp 001h		;ac81   ; cayendo no cambia de dibujo
	jp z,guerrero_dispara		;ac83
	ld a,(073e8h)		;ac86   ; 1: esta delante de una escala
	cp 001h		;ac89
	jp z,guerrero_dispara		;ac8b   ; delante de la escala se queda como esta
	ld a,001h		;ac8e   ; el primer paso
	ld (073feh),a		;ac90   ; guarda el paso de andar
	ld a,(07403h)		;ac93   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 001h		;ac96
	jp nz,guerrero_quieto_1		;ac98   ; a la derecha
	ld bc,07af8h		;ac9b   ; parado, a la derecha
	ld (07181h),bc		;ac9e   ; guarda su dibujo
	jp guerrero_dispara		;aca2
guerrero_quieto_1:
	ld bc,07918h		;aca5   ; parado, a la izquierda
	ld (07181h),bc		;aca8   ; guarda su dibujo
guerrero_dispara:
	ld a,(073f9h)		;acac   ; en la escala: 1 o 2, segun la mano; 0, no
	and a			;acaf
	jp nz,guerrero_dispara_5		;acb0   ; en la escala no se dispara
	ld a,(073efh)		;acb3   ; 0x10: el boton de disparo
	cp 010h		;acb6   ; 0x10: el boton
	jp nz,guerrero_dispara_5		;acb8
	ld a,(07403h)		;acbb   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 002h		;acbe   ; a la izquierda
	jp z,guerrero_dispara_1		;acc0
	ld a,006h		;acc3   ; estado 6: a la derecha
	jp guerrero_dispara_2		;acc5
guerrero_dispara_1:
	ld a,007h		;acc8   ; estado 7: a la izquierda
guerrero_dispara_2:
	ex af,af'			;acca   ; hacia donde: estado 6 o 7
	ld a,(0717eh)		;accb   ; la Y de lo que se mueve
	cp 003h		;acce   ; por encima de la linea 3 no se dispara
	jp c,guerrero_dispara_5		;acd0   ; pegado al techo no se dispara
	ld a,(073b4h)		;acd3   ; la sala
	cp 0e1h		;acd6   ; las salas de la ultima fila tienen agua: ahi el limite es menor
	jp c,guerrero_dispara_3		;acd8
	ld a,(0717eh)		;acdb   ; la Y de lo que se mueve
	cp 058h		;acde   ; linea 88
	jp nc,guerrero_dispara_5		;ace0
	jp guerrero_dispara_4		;ace3
guerrero_dispara_3:
	ld a,(0717eh)		;ace6   ; la Y de lo que se mueve
	cp 079h		;ace9   ; linea 121
	jp nc,guerrero_dispara_5		;aceb
guerrero_dispara_4:
	ex af,af'			;acee
	call dispara		;acef   ; suelta el disparo
guerrero_dispara_5:
	ld hl,(0717dh)		;acf2   ; lo que hay que pintar: la X y la Y
	ld bc,(0717fh)		;acf5   ; su ancho en columnas y su alto
	ld de,(07181h)		;acf9   ; su dibujo
	ret			;acfd
dispara:		; A, 6 a la derecha o 7 a la izquierda. El primer sitio libre de los que deja el arma
	ex af,af'			;acfe
	ld a,(072a2h)		;acff   ; los golpes que le quedan del disparo 1
	and a			;ad02
	jp nz,dispara_3		;ad03   ; ya hay uno
	ex af,af'			;ad06
	ld (0729fh),a		;ad07   ; guarda el estado del disparo 1
	cp 006h		;ad0a   ; a la derecha
	jp nz,dispara_1		;ad0c   ; a la izquierda
	ld a,(0717dh)		;ad0f   ; la X de lo que se mueve
	add a,008h		;ad12   ; sale por delante
	and 0f8h		;ad14   ; sale una casilla mas alla
	ld (07297h),a		;ad16   ; guarda la X y la Y del disparo 1
	jp dispara_2		;ad19
dispara_1:
	ld a,(0717dh)		;ad1c   ; la X de lo que se mueve
	add a,004h		;ad1f   ; media casilla
	and 0f8h		;ad21   ; cuadrada con las casillas
	ld (07297h),a		;ad23   ; guarda la X y la Y del disparo 1
dispara_2:
	ld a,(0717eh)		;ad26   ; la Y de lo que se mueve
	add a,009h		;ad29   ; nueve lineas por debajo de la cabeza
	ld (07298h),a		;ad2b   ; guarda la Y del disparo 1
	ld hl,(0740ch)		;ad2e   ; el tamano de los disparos
	ld (07299h),hl		;ad31   ; guarda el tamano del disparo 1
	ld hl,(07411h)		;ad34   ; el dibujo del disparo
	ld (0729bh),hl		;ad37   ; guarda el dibujo del disparo 1
	ld a,001h		;ad3a
	ld (072a1h),a		;ad3c   ; su primer paso
	ld (072a2h),a		;ad3f   ; guarda los golpes que le quedan del disparo 1
	call suena_disparo		;ad42   ; suena
	ret			;ad45
dispara_3:
	ld a,(07410h)		;ad46   ; cuantos disparos puede haber a la vez
	cp 002h		;ad49   ; con un solo disparo a la vez, no hay mas
	ret c			;ad4b   ; con la primera arma, uno a la vez
	ld a,(072a1h)		;ad4c   ; el otro contador del disparo 1
	cp 003h		;ad4f   ; tres pasos por lo menos
	ret c			;ad51
	ld a,(072d1h)		;ad52   ; los golpes que le quedan del disparo 2
	and a			;ad55
	jp nz,dispara_6		;ad56   ; tambien ocupado
	ex af,af'			;ad59
	ld (072ceh),a		;ad5a   ; guarda el estado del disparo 2
	cp 006h		;ad5d   ; a la derecha
	jp nz,dispara_4		;ad5f   ; a la izquierda
	ld a,(0717dh)		;ad62   ; la X de lo que se mueve
	add a,008h		;ad65   ; sale por delante
	and 0f8h		;ad67   ; sale una casilla mas alla
	ld (072c6h),a		;ad69   ; guarda la X y la Y del disparo 2
	jp dispara_5		;ad6c
dispara_4:
	ld a,(0717dh)		;ad6f   ; la X de lo que se mueve
	add a,004h		;ad72   ; media casilla
	and 0f8h		;ad74   ; cuadrada con las casillas
	ld (072c6h),a		;ad76   ; guarda la X y la Y del disparo 2
dispara_5:
	ld a,(0717eh)		;ad79   ; la Y de lo que se mueve
	add a,009h		;ad7c   ; nueve lineas por debajo de la cabeza
	ld (072c7h),a		;ad7e   ; guarda la Y del disparo 2
	ld hl,(0740ch)		;ad81   ; el tamano de los disparos
	ld (072c8h),hl		;ad84   ; guarda el tamano del disparo 2
	ld hl,(07411h)		;ad87   ; el dibujo del disparo
	ld (072cah),hl		;ad8a   ; guarda el dibujo del disparo 2
	ld a,001h		;ad8d   ; su primer paso
	ld (072d0h),a		;ad8f   ; guarda el otro contador del disparo 2
	ld (072d1h),a		;ad92   ; guarda los golpes que le quedan del disparo 2
	call suena_disparo		;ad95   ; suena
	ret			;ad98
dispara_6:
	ld a,(07410h)		;ad99   ; cuantos disparos puede haber a la vez
	cp 003h		;ad9c
	ret c			;ad9e   ; con la segunda, dos
	ld a,(072d0h)		;ad9f   ; el otro contador del disparo 2
	cp 003h		;ada2   ; tres pasos
	ret c			;ada4
	ld a,(07300h)		;ada5   ; los golpes que le quedan del disparo 3
	and a			;ada8
	jp nz,dispara_9		;ada9   ; tambien ocupado
	ex af,af'			;adac
	ld (072fdh),a		;adad   ; guarda el estado del disparo 3
	cp 006h		;adb0   ; a la derecha
	jp nz,dispara_7		;adb2   ; a la izquierda
	ld a,(0717dh)		;adb5   ; la X de lo que se mueve
	add a,008h		;adb8   ; sale por delante
	and 0f8h		;adba   ; sale una casilla mas alla
	ld (072f5h),a		;adbc   ; guarda la X y la Y del disparo 3
	jp dispara_8		;adbf
dispara_7:
	ld a,(0717dh)		;adc2   ; la X de lo que se mueve
	add a,004h		;adc5   ; media casilla
	and 0f8h		;adc7   ; cuadrada con las casillas
	ld (072f5h),a		;adc9   ; guarda la X y la Y del disparo 3
dispara_8:
	ld a,(0717eh)		;adcc   ; la Y de lo que se mueve
	add a,009h		;adcf   ; nueve lineas por debajo de la cabeza
	ld (072f6h),a		;add1   ; guarda la Y del disparo 3
	ld hl,(0740ch)		;add4   ; el tamano de los disparos
	ld (072f7h),hl		;add7   ; guarda el tamano del disparo 3
	ld hl,(07411h)		;adda   ; el dibujo del disparo
	ld (072f9h),hl		;addd   ; guarda el dibujo del disparo 3
	ld a,001h		;ade0   ; su primer paso
	ld (072ffh),a		;ade2   ; guarda el otro contador del disparo 3
	ld (07300h),a		;ade5   ; guarda los golpes que le quedan del disparo 3
	call suena_disparo		;ade8   ; suena
	ret			;adeb
dispara_9:
	ld a,(07410h)		;adec   ; cuantos disparos puede haber a la vez
	cp 004h		;adef
	ret c			;adf1   ; con la tercera, tres
	ld a,(072ffh)		;adf2   ; el otro contador del disparo 3
	cp 003h		;adf5   ; tres pasos
	ret c			;adf7
	ld a,(0732fh)		;adf8   ; los golpes que le quedan del disparo 4
	and a			;adfb
	ret nz			;adfc   ; los cuatro ocupados
	ex af,af'			;adfd
	ld (0732ch),a		;adfe   ; guarda el estado del disparo 4
	cp 006h		;ae01   ; a la derecha
	jp nz,dispara_10		;ae03   ; a la izquierda
	ld a,(0717dh)		;ae06   ; la X de lo que se mueve
	add a,008h		;ae09   ; sale por delante
	and 0f8h		;ae0b   ; sale una casilla mas alla
	ld (07324h),a		;ae0d   ; guarda la X y la Y del disparo 4
	jp dispara_11		;ae10
dispara_10:
	ld a,(0717dh)		;ae13   ; la X de lo que se mueve
	add a,004h		;ae16   ; media casilla
	and 0f8h		;ae18   ; cuadrada con las casillas
	ld (07324h),a		;ae1a   ; guarda la X y la Y del disparo 4
dispara_11:
	ld a,(0717eh)		;ae1d   ; la Y de lo que se mueve
	add a,009h		;ae20   ; nueve lineas por debajo de la cabeza
	ld (07325h),a		;ae22   ; guarda la Y del disparo 4
	ld hl,(0740ch)		;ae25   ; el tamano de los disparos
	ld (07326h),hl		;ae28   ; guarda el tamano del disparo 4
	ld hl,(07411h)		;ae2b   ; el dibujo del disparo
	ld (07328h),hl		;ae2e   ; guarda el dibujo del disparo 4
	ld a,001h		;ae31   ; su primer paso
	ld (0732eh),a		;ae33   ; guarda el otro contador del disparo 4
	ld (0732fh),a		;ae36   ; guarda los golpes que le quedan del disparo 4
	call suena_disparo		;ae39   ; suena
	ret			;ae3c
salta_o_escala:
	ld a,(073e8h)		;ae3d   ; 1: esta delante de una escala
	cp 001h		;ae40   ; delante de una escala?
	jp nz,salta_ya		;ae42
	call se_agarra		;ae45
	ret			;ae48
salta_ya:
	call salta		;ae49
	ret			;ae4c
se_agarra:
	ld a,001h		;ae4d   ; en la escala
	ld (073f9h),a		;ae4f   ; guarda en la escala: 1 o 2, segun la mano; 0, no
	xor a			;ae52   ; suelta todo lo demas
	ld (073feh),a		;ae53   ; guarda el paso de andar
	ld (073f4h),a		;ae56   ; guarda 4: arriba, o en pleno salto
	ld (073f2h),a		;ae59   ; guarda 1: derecha; 2: izquierda
	ld (073fah),a		;ae5c   ; guarda por donde va el salto
	ld bc,07cd8h		;ae5f   ; en la escala, una mano
	ld (07181h),bc		;ae62   ; guarda su dibujo
	ld a,(0717eh)		;ae66   ; cuadra la Y con las casillas
	and 0f8h		;ae69   ; cuadra la Y con las casillas
	ld (0717eh),a		;ae6b   ; guarda la Y de lo que se mueve
	ret			;ae6e
anda_izquierda:
	ld a,(0717dh)		;ae6f   ; la X de lo que se mueve
	cp 009h		;ae72   ; menos de 9
	call c,a_la_izquierda		;ae74   ; en el borde, a la sala de la izquierda
	sub 004h		;ae77   ; cuatro puntos
	ld (073ffh),a		;ae79   ; guarda la X a la que quiere ir
	ld c,a			;ae7c
	ld a,(0717eh)		;ae7d   ; la Y de lo que se mueve
	ld b,a			;ae80
	call tipo_de_punto		;ae81   ; su sitio en el bufer de tipos
	call mira_columna		;ae84   ; lo que hay ahi
	ld (0744dh),a		;ae87   ; guarda lo que hay a la izquierda
	and 00fh		;ae8a   ; sin los cuatro bits de lo que se coge
	cp 003h		;ae8c   ; 3 o mas: no deja pasar
	jp nc,anda_izquierda_2		;ae8e   ; 3 o mas: una pared
	call apunta_sitio		;ae91   ; apunta el ultimo sitio seguro
	ld a,(073ffh)		;ae94   ; la X a la que quiere ir
	ld (0717dh),a		;ae97   ; guarda la X de lo que se mueve
	ld a,(073f4h)		;ae9a   ; 4: arriba, o en pleno salto
	and a			;ae9d
	jp nz,anda_izquierda_2		;ae9e   ; saltando no mueve las piernas
	ld a,(073fbh)		;aea1   ; 1: esta cayendo
	cp 001h		;aea4
	jp z,anda_izquierda_2		;aea6   ; cayendo, tampoco
	ld a,(07403h)		;aea9   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 001h		;aeac
	jp z,anda_izquierda_1		;aeae   ; se ha dado la vuelta
	ld a,(073feh)		;aeb1   ; el paso de andar
	and a			;aeb4
	jp z,anda_izquierda_1		;aeb5
	cp 004h		;aeb8
	jp z,anda_izquierda_1		;aeba   ; el paso siguiente: 96 bytes mas alla
	inc a			;aebd   ; el paso siguiente
	ld (073feh),a		;aebe   ; guarda el paso de andar
	ld hl,(07181h)		;aec1   ; su dibujo
	ld de,00060h		;aec4
	add hl,de			;aec7
	ld (07181h),hl		;aec8   ; guarda su dibujo
	ret			;aecb
anda_izquierda_1:
	ld hl,07978h		;aecc   ; a la izquierda, primer paso
	ld (07181h),hl		;aecf   ; guarda su dibujo
	ld a,001h		;aed2
	ld (073feh),a		;aed4   ; guarda el paso de andar
anda_izquierda_2:
	ret			;aed7
anda_derecha:
	ld a,(0717dh)		;aed8   ; la X de lo que se mueve
	cp 0e8h		;aedb   ; 232 o mas
	call nc,a_la_derecha		;aedd   ; en el borde, a la sala de la derecha
	add a,004h		;aee0   ; cuatro puntos
	ld (073ffh),a		;aee2   ; guarda la X a la que quiere ir
	add a,00fh		;aee5   ; el borde derecho del guerrero
	ld c,a			;aee7
	ld a,(0717eh)		;aee8   ; la Y de lo que se mueve
	ld b,a			;aeeb
	call tipo_de_punto		;aeec   ; su sitio en el bufer de tipos
	call mira_columna		;aeef   ; lo que hay ahi
	ld (0744ch),a		;aef2   ; guarda lo que hay a la derecha
	and 00fh		;aef5   ; sin los cuatro bits de lo que se coge
	cp 003h		;aef7   ; 3 o mas: no deja pasar
	jp nc,anda_derecha_2		;aef9   ; 3 o mas: una pared
	call apunta_sitio		;aefc   ; apunta el ultimo sitio seguro
	ld a,(073ffh)		;aeff   ; la X a la que quiere ir
	ld (0717dh),a		;af02   ; guarda la X de lo que se mueve
	ld a,(073f4h)		;af05   ; 4: arriba, o en pleno salto
	and a			;af08
	jp nz,anda_derecha_2		;af09   ; saltando no mueve las piernas
	ld a,(073fbh)		;af0c   ; 1: esta cayendo
	cp 001h		;af0f
	jp z,anda_derecha_2		;af11   ; cayendo, tampoco
	ld a,(07403h)		;af14   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 002h		;af17
	jp z,anda_derecha_1		;af19   ; se ha dado la vuelta
	ld a,(073feh)		;af1c   ; el paso de andar
	and a			;af1f
	jp z,anda_derecha_1		;af20
	cp 004h		;af23   ; cuatro pasos y vuelta a empezar
	jp z,anda_derecha_1		;af25
	inc a			;af28
	ld (073feh),a		;af29   ; guarda el paso de andar
	ld hl,(07181h)		;af2c   ; su dibujo
	ld de,00060h		;af2f
	add hl,de			;af32
	ld (07181h),hl		;af33   ; guarda su dibujo
	ret			;af36
anda_derecha_1:
	ld hl,07b58h		;af37   ; a la derecha, primer paso
	ld (07181h),hl		;af3a   ; guarda su dibujo
	ld a,001h		;af3d
	ld (073feh),a		;af3f   ; guarda el paso de andar
anda_derecha_2:
	ret			;af42
apunta_sitio:		; Solo con los pies en el suelo: ahi volvera si muere
	ld a,(073fah)		;af43   ; por donde va el salto
	and a			;af46
	jp nz,apunta_sitio_1		;af47   ; en pleno salto
	ld a,(073f9h)		;af4a   ; en la escala: 1 o 2, segun la mano; 0, no
	and a			;af4d
	jp nz,apunta_sitio_1		;af4e   ; en una escala
	ld a,(073fbh)		;af51   ; 1: esta cayendo
	and a			;af54
	jp nz,apunta_sitio_1		;af55   ; cayendo
	ld hl,(0717dh)		;af58   ; la X de lo que se mueve
	ld (0744eh),hl		;af5b   ; guarda la X y la Y del ultimo sitio seguro
	ld a,(073b4h)		;af5e   ; la sala
	ld (07450h),a		;af61   ; guarda la sala del ultimo sitio seguro
apunta_sitio_1:
	ret			;af64   ; en el aire no se apunta

; ----------------------------------------------------------------------
; El salto y la caida van por tablas de avances por vuelta: 0xB6EA para subir y 0xB6FE para caer. Lo que frena es el tipo de casilla: 2, el suelo de
; arriba de las escalas, que se puede subir por debajo; 3 o mas, solido.
; ----------------------------------------------------------------------
cae:
	ld a,(0717dh)		;af65   ; la X de lo que se mueve
	ld c,a			;af68
	ld hl,(073fch)		;af69   ; por donde va la tabla de la caida
	ld a,(hl)			;af6c
	cp 008h		;af6d   ; ya va a la mayor velocidad
	jp z,cae_1		;af6f
	inc hl			;af72
	ld (073fch),hl		;af73   ; guarda por donde va la tabla de la caida
cae_1:
	ld a,(0717eh)		;af76   ; la Y de lo que se mueve
	cp 078h		;af79   ; al fondo de la pantalla, a la sala de abajo
	call nc,abajo		;af7b   ; a la sala de abajo
	add a,(hl)			;af7e   ; suma lo que toca
	ld (07400h),a		;af7f   ; guarda la Y a la que quiere ir
	cp 070h		;af82   ; fuera del cuadro
	jp nc,cae_mas		;af84   ; mas abajo del cuadro no se mira
	add a,017h		;af87   ; los pies
	ld b,a			;af89
	ld a,(0717eh)		;af8a   ; la Y de lo que se mueve
	and 007h		;af8d   ; a medias: sigue
	jp nz,cae_mas		;af8f   ; solo se mira justo en la casilla
	call tipo_de_punto		;af92   ; los pies
	call mira_fila		;af95   ; los tipos de debajo
	ld (0744ah),a		;af98   ; guarda lo que hay bajo los pies
	and 00fh		;af9b   ; sin los cuatro bits de lo que se coge
	cp 002h		;af9d   ; 2 o mas: no deja pasar
	jp nc,aterriza		;af9f   ; 2 o mas: hay suelo
cae_mas:
	ld a,(07400h)		;afa2   ; la Y a la que quiere ir
	ld (0717eh),a		;afa5   ; guarda la Y de lo que se mueve
	ld a,001h		;afa8   ; 1: esta cayendo
	ld (073fbh),a		;afaa   ; guarda 1: esta cayendo
	xor a			;afad
	ld (073feh),a		;afae   ; guarda el paso de andar
	ld (073f4h),a		;afb1   ; guarda 4: arriba, o en pleno salto
	jp pose_cayendo		;afb4
aterriza:
	ld hl,0b6feh		;afb7   ; la caida, desde el principio
	ld (073fch),hl		;afba   ; guarda por donde va la tabla de la caida
	xor a			;afbd
	ld (073fbh),a		;afbe   ; guarda 1: esta cayendo
	ret			;afc1
pose_cayendo:
	ld a,(07403h)		;afc2   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 001h		;afc5
	jp nz,pose_cayendo_1		;afc7
	ld bc,07b58h		;afca   ; a la derecha
	ld (07181h),bc		;afcd   ; guarda su dibujo
	ret			;afd1
pose_cayendo_1:
	ld bc,07978h		;afd2   ; a la izquierda
	ld (07181h),bc		;afd5   ; guarda su dibujo
	ret			;afd9
salta:
	ld hl,0b6eah		;afda   ; los avances del salto
	ld a,(073fah)		;afdd   ; por donde va el salto
	ld c,a			;afe0
	inc a			;afe1   ; un paso mas
	ld (073fah),a		;afe2   ; guarda por donde va el salto
	ld b,000h		;afe5
	add hl,bc			;afe7   ; lo que sube en este paso
	ld a,(hl)			;afe8
	and a			;afe9
	jp z,salto_acabado		;afea   ; 0: ha llegado a lo alto del salto
	ld a,(0717dh)		;afed   ; la X de lo que se mueve
	ld c,a			;aff0
	ld a,(hl)			;aff1
	and 080h		;aff2   ; el signo
	jp z,salta_bajando		;aff4   ; los negativos suben
	ld a,(0717eh)		;aff7   ; la Y de lo que se mueve
	and a			;affa   ; en el borde de arriba
	call z,arriba		;affb   ; arriba del todo, a la sala de arriba
	add a,(hl)			;affe
	ld b,a			;afff
	ld (07400h),a		;b000   ; guarda la Y a la que quiere ir
	cp 010h		;b003
	jp c,salta_1		;b005   ; fuera del cuadro no se mira
	ld a,(0717eh)		;b008   ; la Y de lo que se mueve
	and 007h		;b00b   ; solo se mira cuando la Y cae justa
	jp nz,salta_1		;b00d
	call tipo_de_punto		;b010   ; su sitio en el bufer de tipos
	call mira_fila		;b013   ; los tipos de encima
	ld (0744bh),a		;b016   ; guarda lo que hay sobre la cabeza
	and 00fh		;b019   ; sin los cuatro bits de lo que se coge
	cp 003h		;b01b   ; 3 o mas: no deja pasar
	jp nc,salto_cortado		;b01d   ; 3 o mas: se da con el techo
salta_1:
	ld a,(07400h)		;b020   ; la Y a la que quiere ir
	ld (0717eh),a		;b023   ; guarda la Y de lo que se mueve
	jp pose_saltando		;b026   ; a poner el dibujo
salta_bajando:		; La segunda mitad de la tabla ya baja
	ld a,(0717eh)		;b029   ; la Y de lo que se mueve
	cp 078h		;b02c   ; en el borde de abajo
	call nc,abajo		;b02e   ; a la sala de abajo
	add a,(hl)			;b031
	ld (07400h),a		;b032   ; guarda la Y a la que quiere ir
	cp 078h		;b035
	jp nc,salta_bajando_1		;b037   ; fuera del cuadro no se mira
	add a,017h		;b03a   ; los pies
	ld b,a			;b03c
	ld a,(0717eh)		;b03d   ; solo se mira cuando la Y cae justa
	and 007h		;b040   ; solo se mira cuando la Y cae justa
	jp nz,salta_bajando_1		;b042   ; a medias: sigue
	call tipo_de_punto		;b045   ; su sitio en el bufer de tipos
	call mira_fila		;b048   ; lo que hay en esas dos casillas
	ld (0744ah),a		;b04b   ; guarda lo que hay bajo los pies
	and 00fh		;b04e   ; sin los cuatro bits de lo que se coge
	cp 003h		;b050   ; 3 o mas: no deja pasar
	jp nc,salto_cortado		;b052   ; hay suelo: se acabo el salto
salta_bajando_1:
	ld a,(07400h)		;b055   ; la Y a la que quiere ir
	ld (0717eh),a		;b058   ; guarda la Y de lo que se mueve
	jp pose_saltando		;b05b
pose_saltando:
	ld a,(07403h)		;b05e   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 001h		;b061
	jp nz,pose_saltando_1		;b063
	ld bc,07b58h		;b066
	ld (07181h),bc		;b069   ; guarda su dibujo
	ret			;b06d
pose_saltando_1:
	ld bc,07978h		;b06e
	ld (07181h),bc		;b071   ; guarda su dibujo
	ret			;b075
salto_cortado:
	xor a			;b076
	ld (073f4h),a		;b077   ; guarda 4: arriba, o en pleno salto
	ld (073fah),a		;b07a   ; guarda por donde va el salto
	ld a,002h		;b07d   ; vuelve a tocar suelo con el segundo dibujo de andar
	ld (073feh),a		;b07f   ; guarda el paso de andar
	ld a,(07403h)		;b082   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 001h		;b085
	jp nz,salto_cortado_1		;b087
	ld bc,07b58h		;b08a
	ld (07181h),bc		;b08d   ; guarda su dibujo
	ret			;b091
salto_cortado_1:
	ld bc,07978h		;b092
	ld (07181h),bc		;b095   ; guarda su dibujo
	ret			;b099
salto_acabado:		; Y empieza a caer, ya con velocidad
	xor a			;b09a
	ld (073f4h),a		;b09b   ; guarda 4: arriba, o en pleno salto
	ld (073fah),a		;b09e   ; guarda por donde va el salto
	ld a,002h		;b0a1   ; el segundo dibujo de andar
	ld (073feh),a		;b0a3   ; guarda el paso de andar
	ld hl,0b703h		;b0a6   ; la tabla de la caida, por la mitad
	ld (073fch),hl		;b0a9   ; guarda por donde va la tabla de la caida
	ld a,(07403h)		;b0ac   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 001h		;b0af
	jp nz,salto_acabado_1		;b0b1
	ld bc,07b58h		;b0b4
	ld (07181h),bc		;b0b7   ; guarda su dibujo
	jp cae		;b0bb
salto_acabado_1:
	ld bc,07978h		;b0be
	ld (07181h),bc		;b0c1   ; guarda su dibujo
	jp cae		;b0c5
en_la_escala:
	ld a,(073f5h)		;b0c8   ; 8: abajo
	cp 008h		;b0cb   ; abajo?
	jp nz,sube_escala		;b0cd
	xor a			;b0d0
	ld (073f5h),a		;b0d1   ; guarda 8: abajo
	ld a,(0717dh)		;b0d4   ; la X de lo que se mueve
	ld c,a			;b0d7
	ld a,(0717eh)		;b0d8   ; la Y de lo que se mueve
	cp 078h		;b0db   ; en el borde de abajo
	call nc,abajo		;b0dd   ; a la sala de abajo
	add a,008h		;b0e0   ; ocho lineas
	ld (07400h),a		;b0e2   ; guarda la Y a la que quiere ir
	add a,017h		;b0e5   ; los pies
	ld b,a			;b0e7
	ld a,(0717eh)		;b0e8   ; la Y de lo que se mueve
	and 007h		;b0eb   ; solo se mira cuando la Y cae justa
	jp nz,cambia_de_mano_2		;b0ed
	call tipo_de_punto		;b0f0   ; su sitio en el bufer de tipos
	call mira_fila		;b0f3   ; lo que hay bajo los pies
	ld (0744ah),a		;b0f6   ; guarda lo que hay bajo los pies
	and 00fh		;b0f9   ; sin los cuatro bits de lo que se coge
	cp 003h		;b0fb   ; 3 o mas: no deja pasar
	jp nc,cambia_de_mano_3		;b0fd   ; 3 o mas: hasta aqui
	jp cambia_de_mano		;b100
cambia_de_mano:
	ld a,(073f9h)		;b103   ; en la escala: 1 o 2, segun la mano; 0, no
	cp 001h		;b106
	jp nz,cambia_de_mano_1		;b108
	ld a,002h		;b10b
	ld (073f9h),a		;b10d   ; guarda en la escala: 1 o 2, segun la mano; 0, no
	ld bc,07cd8h		;b110   ; una mano
	ld (07181h),bc		;b113   ; guarda su dibujo
	jp cambia_de_mano_2		;b117
cambia_de_mano_1:
	ld a,001h		;b11a
	ld (073f9h),a		;b11c   ; guarda en la escala: 1 o 2, segun la mano; 0, no
	ld bc,07d38h		;b11f   ; la otra
	ld (07181h),bc		;b122   ; guarda su dibujo
cambia_de_mano_2:
	ld a,(07400h)		;b126   ; la Y a la que quiere ir
	ld (0717eh),a		;b129   ; guarda la Y de lo que se mueve
cambia_de_mano_3:
	ret			;b12c
sube_escala:
	ld a,(073f4h)		;b12d   ; 4: arriba, o en pleno salto
	cp 004h		;b130   ; arriba?
	ret nz			;b132
	xor a			;b133
	ld (073f4h),a		;b134   ; guarda 4: arriba, o en pleno salto
	ld a,(0717dh)		;b137   ; la X de lo que se mueve
	ld c,a			;b13a
	ld a,(0717eh)		;b13b   ; la Y de lo que se mueve
	cp 000h		;b13e   ; en el borde de arriba
	call z,arriba		;b140   ; a la sala de arriba
	sub 008h		;b143   ; ocho lineas
	ld (07400h),a		;b145   ; guarda la Y a la que quiere ir
	ld b,a			;b148
	ld a,(0717eh)		;b149   ; la Y de lo que se mueve
	and 007h		;b14c   ; solo se mira cuando la Y cae justa
	jp nz,cambia_de_mano_2		;b14e   ; a medias: sube sin mirar
	call tipo_de_punto		;b151   ; su sitio en el bufer de tipos
	call mira_fila		;b154   ; lo que hay en esas dos casillas
	ld (0744bh),a		;b157   ; guarda lo que hay sobre la cabeza
	and 00fh		;b15a   ; sin los cuatro bits de lo que se coge
	cp 003h		;b15c   ; 3 o mas: no deja pasar
	jp nc,cambia_de_mano_3		;b15e   ; 3 o mas: hasta aqui
	jp cambia_de_mano		;b161
mira_columna:		; Junta los tipos de tres casillas hacia abajo; cuatro si la Y no cae justa
	ld a,(0717eh)		;b164   ; la Y de lo que se mueve
	and 007h		;b167
	ld de,00020h		;b169
	ld a,(hl)			;b16c
	jp z,mira_columna_1		;b16d   ; justa: tres casillas
	add hl,de			;b170   ; no: una mas
	or (hl)			;b171
mira_columna_1:
	add hl,de			;b172
	or (hl)			;b173
	add hl,de			;b174
	or (hl)			;b175
	ret			;b176
mira_fila:		; Junta los de dos casillas hacia la derecha; tres si la X no cae justa
	ld a,(0717dh)		;b177   ; la X de lo que se mueve
	and 007h		;b17a
	ld a,(hl)			;b17c
	jp z,mira_fila_1		;b17d   ; justa: dos casillas
	inc hl			;b180   ; no: una mas
	or (hl)			;b181
mira_fila_1:
	inc hl			;b182
	or (hl)			;b183
	ret			;b184

; ----------------------------------------------------------------------
; ===== CAMBIAR DE SALA =====
; ----------------------------------------------------------------------
a_la_derecha:
	ld a,(073b4h)		;b185   ; la sala
	inc a			;b188   ; una mas
	ld (073b4h),a		;b189   ; guarda la sala
	call monta_sala		;b18c   ; la monta y la pinta
	ld a,004h		;b18f   ; X 4
	ld (0717dh),a		;b191   ; guarda la X de lo que se mueve
	ret			;b194
a_la_izquierda:
	ld a,(073b4h)		;b195   ; la sala
	dec a			;b198   ; una menos
	ld (073b4h),a		;b199   ; guarda la sala
	call monta_sala		;b19c   ; monta la sala y la pinta
	ld a,0ech		;b19f   ; X 236
	ld (0717dh),a		;b1a1   ; guarda la X de lo que se mueve
	ret			;b1a4
arriba:
	ld a,(073b4h)		;b1a5   ; la sala
	sub 019h		;b1a8   ; una fila del mapa: 25
	ld (073b4h),a		;b1aa   ; guarda la sala
	call monta_sala		;b1ad   ; monta la sala y la pinta
	ld a,078h		;b1b0   ; Y 120
	ld (0717eh),a		;b1b2   ; guarda la Y de lo que se mueve
	ret			;b1b5
abajo:
	ld a,(073b4h)		;b1b6   ; la sala
	add a,019h		;b1b9   ; veinticinco mas
	ld (073b4h),a		;b1bb   ; guarda la sala
	call monta_sala		;b1be   ; monta la sala y la pinta
	xor a			;b1c1   ; Y 0
	ld (0717eh),a		;b1c2   ; guarda la Y de lo que se mueve
	ret			;b1c5

; ----------------------------------------------------------------------
; ===== LOS QUE ANDAN =====
; ----------------------------------------------------------------------
andante:		; Estados 2 y 3
	ld (0717dh),hl		;b1c6   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;b1c9   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;b1cd   ; guarda su dibujo
	ld a,(07185h)		;b1d1   ; su estado
	cp 002h		;b1d4
	jp z,andante_2		;b1d6   ; a la derecha, el dibujo es el primero
	ld a,(07180h)		;b1d9   ; su alto
	ld b,a			;b1dc
	ld a,(0717fh)		;b1dd   ; su ancho en columnas y su alto
	ld c,a			;b1e0
	xor a			;b1e1
andante_1:
	add a,c			;b1e2   ; ancho por alto
	djnz andante_1		;b1e3   ; por el alto
	ld c,a			;b1e5
	ld b,000h		;b1e6
	ld hl,(07181h)		;b1e8   ; el dibujo que mira a la derecha
	add hl,bc			;b1eb   ; su otro dibujo
	ld (07181h),hl		;b1ec   ; el que mira a la izquierda
andante_2:
	ld a,(07187h)		;b1ef   ; su otro contador
	and a			;b1f2
	jp nz,andante_avanza		;b1f3   ; saltando no cae
	ld a,(0741ch)		;b1f6   ; 1: este andante no salta
	and a			;b1f9
	jp nz,andante_avanza		;b1fa   ; este no salta: tampoco cae
	ld bc,(0717dh)		;b1fd   ; la X de lo que se mueve
	ld a,008h		;b201   ; ocho lineas
	add a,b			;b203
	ld b,a			;b204
	push bc			;b205   ; sus pies
	ld a,(07180h)		;b206   ; su alto
	dec a			;b209
	add a,b			;b20a
	ld b,a			;b20b
	call tipo_de_punto		;b20c   ; su sitio en el bufer de tipos
	call toca_en_fila		;b20f   ; los tipos de debajo de los pies
	pop bc			;b212
	cp 003h		;b213   ; 3 o mas: no deja pasar
	jp nc,andante_avanza		;b215   ; 3 o mas: hay suelo
	ld a,b			;b218
	ld (0717eh),a		;b219   ; baja
	jp andante_fuera		;b21c
andante_avanza:
	ld a,(07185h)		;b21f   ; su estado
	cp 002h		;b222
	jp z,andante_derecha		;b224
	cp 003h		;b227
	jp z,andante_izquierda		;b229
	jp andante_fuera		;b22c
andante_derecha:
	ld a,002h		;b22f
	ld (07185h),a		;b231   ; guarda su estado
	ld a,(0717dh)		;b234   ; la X de lo que se mueve
	add a,004h		;b237   ; cuatro puntos
	ld c,a			;b239
	push bc			;b23a
	ld a,(0717fh)		;b23b   ; el ancho en puntos
	dec a			;b23e
	sla a		;b23f
	sla a		;b241
	sla a		;b243
	dec a			;b245
	add a,c			;b246
	ld c,a			;b247
	ld a,(0717eh)		;b248   ; la Y de lo que se mueve
	ld b,a			;b24b
	call tipo_de_punto		;b24c   ; su sitio en el bufer de tipos
	call toca_en_columna		;b24f   ; lo que tiene delante
	pop bc			;b252
	and 00fh		;b253   ; sin los cuatro bits de lo que se coge
	cp 003h		;b255   ; 3 o mas: no deja pasar
	jp nc,andante_izquierda		;b257   ; 3 o mas: se da la vuelta
	ld a,c			;b25a
	ld (0717dh),a		;b25b   ; avanza
	jp andante_salta		;b25e
andante_izquierda:
	ld a,003h		;b261
	ld (07185h),a		;b263   ; guarda su estado
	ld a,(0717dh)		;b266   ; la X de lo que se mueve
	sub 004h		;b269   ; cuatro puntos
	ld c,a			;b26b
	push bc			;b26c
	ld a,(0717eh)		;b26d   ; la Y de lo que se mueve
	ld b,a			;b270
	call tipo_de_punto		;b271   ; su sitio en el bufer de tipos
	call toca_en_columna		;b274   ; lo que tiene delante
	pop bc			;b277
	and 00fh		;b278   ; sin los cuatro bits de lo que se coge
	cp 003h		;b27a   ; 3 o mas: no deja pasar
	jp nc,andante_derecha		;b27c   ; se da la vuelta
	ld a,c			;b27f
	ld (0717dh),a		;b280   ; avanza
	jp andante_salta		;b283
andante_salta:
	ld a,(073edh)		;b286   ; 1: los andantes de la sala saltan
	and a			;b289
	jp z,andante_fuera		;b28a   ; en esta sala no saltan
	ld a,(07187h)		;b28d   ; su otro contador
	and a			;b290
	jp nz,andante_salta_1		;b291   ; ya esta en el aire
	call azar		;b294   ; un numero al azar
	cp 0c8h		;b297   ; 55 de cada 256 vueltas
	jp c,andante_fuera		;b299
	ld a,001h		;b29c
	ld (07186h),a		;b29e   ; guarda su contador
	ld (07187h),a		;b2a1   ; empieza el salto
andante_salta_1:
	ld a,(07186h)		;b2a4   ; su contador
	cp 00eh		;b2a7   ; el ultimo paso del salto
	jp nz,andante_salta_2		;b2a9
	xor a			;b2ac   ; se acaba
	ld (07187h),a		;b2ad   ; guarda su otro contador
	ld a,(07186h)		;b2b0   ; su contador
andante_salta_2:
	inc a			;b2b3
	ld (07186h),a		;b2b4   ; guarda su contador
	ld hl,0b413h		;b2b7   ; los mismos avances que el salto del guerrero
	ld c,a			;b2ba
	ld b,000h		;b2bb
	add hl,bc			;b2bd
	ld a,(0717eh)		;b2be   ; la Y de lo que se mueve
	ld b,a			;b2c1
	ld a,(hl)			;b2c2
	add a,b			;b2c3
	ld b,a			;b2c4
	ld a,(0717dh)		;b2c5   ; la X de lo que se mueve
	ld c,a			;b2c8
	ld a,(hl)			;b2c9
	and 080h		;b2ca   ; los negativos suben
	jp nz,andante_salta_3		;b2cc   ; los negativos suben
	push bc			;b2cf
	ld a,(07180h)		;b2d0   ; su alto
	dec a			;b2d3
	add a,b			;b2d4
	ld b,a			;b2d5
	call tipo_de_punto		;b2d6   ; su sitio en el bufer de tipos
	call toca_en_fila		;b2d9   ; lo que hay en esa fila de casillas
	pop bc			;b2dc
	and 00fh		;b2dd   ; sin los cuatro bits de lo que se coge
	cp 002h		;b2df   ; 2 o mas: no deja pasar
	jp nc,andante_salta_4		;b2e1   ; hay suelo
	ld a,b			;b2e4
	ld (0717eh),a		;b2e5   ; su Y nueva
	jp andante_fuera		;b2e8
andante_salta_3:
	push bc			;b2eb
	call tipo_de_punto		;b2ec   ; su sitio en el bufer de tipos
	call toca_en_fila		;b2ef   ; lo que hay en esa fila de casillas
	pop bc			;b2f2
	and 00fh		;b2f3   ; sin los cuatro bits de lo que se coge
	cp 003h		;b2f5   ; 3 o mas: no deja pasar
	jp nc,andante_salta_4		;b2f7   ; techo
	ld a,b			;b2fa
	ld (0717eh),a		;b2fb   ; su Y nueva
	jp andante_fuera		;b2fe
andante_salta_4:
	xor a			;b301
	ld (07187h),a		;b302   ; se acabo el salto
	jp andante_fuera		;b305
andante_fuera:		; Se quita al salir por un lado, por arriba o por abajo
	ld a,(0717dh)		;b308   ; la X de lo que se mueve
	cp 008h		;b30b   ; por la izquierda
	jp nc,andante_fuera_1		;b30d
	xor a			;b310   ; se sale por la izquierda
	ld (07188h),a		;b311   ; guarda si sigue en pantalla
	jp andante_toca		;b314
andante_fuera_1:
	cp 0e7h		;b317   ; por la derecha
	jp c,andante_fuera_2		;b319
	xor a			;b31c   ; por la derecha
	ld (07188h),a		;b31d   ; guarda si sigue en pantalla
	jp andante_toca		;b320
andante_fuera_2:
	ld a,(0717eh)		;b323   ; la Y de lo que se mueve
	cp 008h		;b326   ; por arriba
	jp nc,andante_fuera_3		;b328
	xor a			;b32b   ; por arriba
	ld (07188h),a		;b32c   ; guarda si sigue en pantalla
	jp andante_toca		;b32f
andante_fuera_3:
	cp 080h		;b332   ; por abajo
	jp c,andante_toca		;b334
	xor a			;b337   ; por abajo
	ld (07188h),a		;b338   ; guarda si sigue en pantalla
andante_toca:
	call toca_guerrero		;b33b   ; choca con el guerrero?
	ld c,a			;b33e
	ld a,(073f0h)		;b33f   ; 1: lo esta tocando un enemigo
	or c			;b342
	ld (073f0h),a		;b343   ; apunta el golpe
	ld a,(073eeh)		;b346   ; 1: los enemigos de la sala disparan
	and a			;b349
	jp z,andante_ya		;b34a   ; en esta sala no disparan
	call azar		;b34d   ; un numero al azar
	cp 01eh		;b350   ; 30 de cada 256 vueltas
	jp nc,andante_ya		;b352
	ld a,(07185h)		;b355   ; 2 o 3
	add a,007h		;b358   ; de 2 y 3 a 9 y 10, el estado de su bala
	call suelta_bala		;b35a   ; la suelta
	jp andante_ya		;b35d
suelta_bala:		; A, su estado. Solo puede haber dos a la vez
	ex af,af'			;b360
	ld a,(0735eh)		;b361   ; los golpes que le quedan de la bala enemiga 1
	and a			;b364
	jp nz,suelta_bala_3		;b365   ; la primera esta ocupada
	ex af,af'			;b368
	ld (0735bh),a		;b369   ; guarda el estado de la bala enemiga 1
	cp 009h		;b36c   ; a la derecha?
	jp nz,suelta_bala_1		;b36e
	ld a,(0717fh)		;b371   ; sale por su lado derecho
	dec a			;b374
	sla a		;b375
	sla a		;b377
	sla a		;b379
	ld c,a			;b37b
	ld a,(0717dh)		;b37c   ; la X de lo que se mueve
	add a,c			;b37f
	and 0f8h		;b380   ; cuadrada con las casillas
	ld (07353h),a		;b382   ; guarda la X y la Y de la bala enemiga 1
	jp suelta_bala_2		;b385
suelta_bala_1:
	ld a,(0717dh)		;b388   ; a la izquierda, desde su X
	add a,004h		;b38b   ; media casilla
	and 0f8h		;b38d
	ld (07353h),a		;b38f   ; guarda la X y la Y de la bala enemiga 1
suelta_bala_2:
	ld a,(0740eh)		;b392   ; a que altura
	ld c,a			;b395   ; la altura de esa clase
	ld a,(0717eh)		;b396   ; la Y de lo que se mueve
	add a,c			;b399
	ld (07354h),a		;b39a   ; guarda la Y de la bala enemiga 1
	ld hl,(0740ah)		;b39d   ; 16x8
	ld (07355h),hl		;b3a0   ; guarda el tamano de la bala enemiga 1
	ld hl,(07413h)		;b3a3   ; el dibujo que dice la tabla
	ld (07357h),hl		;b3a6   ; guarda el dibujo de la bala enemiga 1
	ld a,001h		;b3a9   ; un golpe la quita
	ld (0735eh),a		;b3ab   ; guarda los golpes que le quedan de la bala enemiga 1
	ld (0735dh),a		;b3ae   ; guarda el otro contador de la bala enemiga 1
	call suena_bala		;b3b1   ; suena
	ret			;b3b4
suelta_bala_3:
	ld a,(0738dh)		;b3b5   ; los golpes que le quedan de la bala enemiga 2
	and a			;b3b8
	ret nz			;b3b9   ; las dos ocupadas
	ex af,af'			;b3ba
	ld (0738ah),a		;b3bb   ; guarda el estado de la bala enemiga 2
	cp 009h		;b3be
	jp nz,suelta_bala_4		;b3c0   ; a la izquierda
	ld a,(0717fh)		;b3c3   ; sale por su lado derecho
	dec a			;b3c6
	sla a		;b3c7
	sla a		;b3c9
	sla a		;b3cb
	ld c,a			;b3cd
	ld a,(0717dh)		;b3ce   ; la X de lo que se mueve
	add a,c			;b3d1
	and 0f8h		;b3d2   ; cuadrada con las casillas
	ld (07382h),a		;b3d4   ; guarda la X y la Y de la bala enemiga 2
	jp suelta_bala_5		;b3d7
suelta_bala_4:
	ld a,(0717dh)		;b3da   ; a la izquierda, desde su X
	add a,004h		;b3dd   ; media casilla
	and 0f8h		;b3df
	ld (07382h),a		;b3e1   ; guarda la X y la Y de la bala enemiga 2
suelta_bala_5:
	ld a,(0740eh)		;b3e4   ; a que altura
	ld c,a			;b3e7   ; la altura de esa clase
	ld a,(0717eh)		;b3e8   ; la Y de lo que se mueve
	add a,c			;b3eb
	ld (07383h),a		;b3ec   ; guarda la Y de la bala enemiga 2
	ld hl,(0740ah)		;b3ef   ; de 16x8
	ld (07384h),hl		;b3f2   ; guarda el tamano de la bala enemiga 2
	ld hl,(07413h)		;b3f5   ; el dibujo que dice la tabla
	ld (07386h),hl		;b3f8   ; guarda el dibujo de la bala enemiga 2
	ld a,001h		;b3fb   ; un golpe la quita
	ld (0738dh),a		;b3fd   ; guarda los golpes que le quedan de la bala enemiga 2
	ld (0738ch),a		;b400   ; guarda el otro contador de la bala enemiga 2
	call suena_bala		;b403   ; suena
	ret			;b406
andante_ya:
	ld hl,(0717dh)		;b407   ; la X de lo que se mueve
	ld bc,(0717fh)		;b40a   ; su ancho en columnas y su alto
	ld de,(07181h)		;b40e   ; su dibujo
	ret			;b412

; ----------------------------------------------------------------------
; DATOS salto_andante: Lo que avanza en cada paso del salto, empezando por el
;   segundo: arriba y abajo
;   0xb413..0xb423  (16 bytes)
DATA_salto_andante:
	defb 000h,000h,0f8h,0fch,0fch,0fch,0feh,0ffh,0ffh,001h,001h,002h,004h,004h,004h,008h	; b413  ................

; ======================================================================
; CODIGO 0xb423..0xb6d9  (694 bytes)
; ======================================================================


toca_guerrero:		; A = 1 si lo que se mueve tapa al guerrero, quitandole cuatro lineas y cuatro puntos
	ld a,(071ach)		;b423   ; la X y la Y del guerrero
	ld c,a			;b426   ; la X del guerrero
	ld a,(0717dh)		;b427   ; la X de lo que se mueve
	ld b,a			;b42a
	ld a,(0717fh)		;b42b   ; su ancho en columnas y su alto
	dec a			;b42e
	sla a		;b42f
	sla a		;b431
	sla a		;b433
	ld e,a			;b435
	ld a,014h		;b436   ; 16 puntos y 4 menos de roce
	add a,e			;b438
	ld d,a			;b439
	ld a,e			;b43a
	add a,b			;b43b
	sub c			;b43c   ; la distancia en X
	jp c,toca_guerrero_1		;b43d
	cp d			;b440
	jp nc,toca_guerrero_1		;b441   ; lejos
	ld a,(071adh)		;b444   ; la Y del guerrero
	ld c,a			;b447
	ld a,(0717eh)		;b448   ; la Y de lo que se mueve
	ld b,a			;b44b
	ld a,(07180h)		;b44c   ; su alto
	ld e,a			;b44f
	ld a,014h		;b450   ; 24 menos 4
	add a,e			;b452
	ld d,a			;b453
	ld a,e			;b454
	add a,b			;b455
	sub c			;b456   ; la distancia en Y
	jp c,toca_guerrero_1		;b457
	cp d			;b45a
	jp nc,toca_guerrero_1		;b45b   ; lejos
	ld a,001h		;b45e   ; lo toca
	ret			;b460
toca_guerrero_1:
	xor a			;b461   ; no lo toca
	ret			;b462

; ----------------------------------------------------------------------
; ===== LOS QUE VUELAN =====
; ----------------------------------------------------------------------
volador:		; Estado 4. Persigue con inercia: cada vuelta cambia la velocidad en 1 hacia el guerrero, y 11 de cada 256 veces al reves
	ld (0717dh),hl		;b463   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;b466   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;b46a   ; guarda su dibujo
	ld a,(071ach)		;b46e   ; la X y la Y del guerrero
	sub l			;b471   ; a que lado esta
	jp c,volador_1		;b472
	jp volador_derecha		;b475   ; a la derecha
volador_1:
	call azar		;b478   ; un numero al azar
	cp 0f5h		;b47b
	jp nc,volador_derecha_1		;b47d   ; a la izquierda, casi siempre
volador_izquierda:
	ld a,(07186h)		;b480   ; su contador
	and a			;b483   ; va parado
	jp z,volador_izquierda_1		;b484
	and 080h		;b487
	jp z,volador_izquierda_3		;b489   ; ya iba a la derecha: frena
volador_izquierda_1:
	ld a,(07186h)		;b48c   ; su contador
	cp 0f9h		;b48f   ; como mucho, siete puntos por vuelta
	jp z,volador_izquierda_2		;b491
	dec a			;b494   ; un punto mas deprisa hacia la izquierda
	ld (07186h),a		;b495   ; guarda su contador
volador_izquierda_2:
	ld b,a			;b498
	ld a,(0717dh)		;b499   ; la X de lo que se mueve
	add a,b			;b49c   ; su X nueva
	ld c,a			;b49d
	ld a,(0717eh)		;b49e   ; la Y de lo que se mueve
	ld b,a			;b4a1
	call tipo_de_punto		;b4a2   ; su sitio en el bufer de tipos
	call toca_en_columna		;b4a5   ; los tipos de delante
	and 00fh		;b4a8   ; sin los cuatro bits de lo que se coge
	cp 003h		;b4aa   ; 3 o mas: no deja pasar
	jp nc,volador_vertical		;b4ac   ; 3 o mas: no pasa
	ld a,c			;b4af   ; avanza
	ld (0717dh),a		;b4b0   ; guarda la X de lo que se mueve
	jp volador_vertical		;b4b3
volador_izquierda_3:
	ld a,(07186h)		;b4b6   ; su contador
	dec a			;b4b9   ; frena
	ld (07186h),a		;b4ba   ; guarda su contador
	ld b,a			;b4bd
	ld a,(0717dh)		;b4be   ; la X de lo que se mueve
	add a,b			;b4c1   ; su X nueva
	ld c,a			;b4c2
	push bc			;b4c3
	ld a,(0717fh)		;b4c4   ; su borde derecho
	dec a			;b4c7
	sla a		;b4c8
	sla a		;b4ca
	sla a		;b4cc
	ld b,a			;b4ce
	ld a,c			;b4cf
	add a,b			;b4d0
	ld c,a			;b4d1
	ld a,(0717eh)		;b4d2   ; la Y de lo que se mueve
	ld b,a			;b4d5
	call tipo_de_punto		;b4d6   ; su sitio en el bufer de tipos
	call toca_en_columna		;b4d9   ; lo que hay en esa columna de casillas
	pop bc			;b4dc
	and 00fh		;b4dd   ; sin los cuatro bits de lo que se coge
	cp 003h		;b4df   ; 3 o mas: no deja pasar
	jp nc,volador_vertical		;b4e1   ; 3 o mas: no pasa
	ld a,c			;b4e4   ; avanza
	ld (0717dh),a		;b4e5   ; guarda la X de lo que se mueve
	jp volador_vertical		;b4e8
volador_derecha:
	call azar		;b4eb   ; un numero al azar
	cp 0f5h		;b4ee
	jp nc,volador_izquierda		;b4f0   ; a la derecha, casi siempre
volador_derecha_1:
	ld a,(07186h)		;b4f3   ; su contador
	and 080h		;b4f6
	jp nz,volador_derecha_3		;b4f8   ; iba a la izquierda: frena
	ld a,(07186h)		;b4fb   ; su contador
	cp 007h		;b4fe   ; como mucho, siete
	jp z,volador_derecha_2		;b500
	inc a			;b503   ; un punto mas deprisa hacia la derecha
	ld (07186h),a		;b504   ; guarda su contador
volador_derecha_2:
	ld a,(07186h)		;b507   ; su contador
	ld b,a			;b50a
	ld a,(0717dh)		;b50b   ; la X de lo que se mueve
	add a,b			;b50e   ; su X nueva
	ld c,a			;b50f
	push bc			;b510
	ld a,(0717fh)		;b511   ; su borde derecho
	dec a			;b514
	sla a		;b515
	sla a		;b517
	sla a		;b519
	ld b,a			;b51b
	ld a,c			;b51c
	add a,b			;b51d
	ld c,a			;b51e
	ld a,(0717eh)		;b51f   ; la Y de lo que se mueve
	ld b,a			;b522
	call tipo_de_punto		;b523   ; su sitio en el bufer de tipos
	call toca_en_columna		;b526   ; lo que hay en esa columna de casillas
	pop bc			;b529
	and 00fh		;b52a   ; sin los cuatro bits de lo que se coge
	cp 003h		;b52c   ; 3 o mas: no deja pasar
	jp nc,volador_vertical		;b52e   ; 3 o mas: no pasa
	ld a,c			;b531   ; avanza
	ld (0717dh),a		;b532   ; guarda la X de lo que se mueve
	jp volador_vertical		;b535
volador_derecha_3:
	ld a,(07186h)		;b538   ; su contador
	inc a			;b53b   ; frena
	ld (07186h),a		;b53c   ; guarda su contador
	ld b,a			;b53f
	ld a,(0717dh)		;b540   ; la X de lo que se mueve
	add a,b			;b543   ; su X nueva
	ld c,a			;b544
	ld a,(0717eh)		;b545   ; la Y de lo que se mueve
	ld b,a			;b548
	call tipo_de_punto		;b549   ; su sitio en el bufer de tipos
	call toca_en_columna		;b54c   ; lo que hay en esa columna de casillas
	and 00fh		;b54f   ; sin los cuatro bits de lo que se coge
	cp 003h		;b551   ; 3 o mas: no deja pasar
	jp nc,volador_vertical		;b553   ; 3 o mas: no pasa
	ld a,c			;b556   ; avanza
	ld (0717dh),a		;b557   ; guarda la X de lo que se mueve
volador_vertical:		; Y lo mismo arriba y abajo
	ld hl,(0717dh)		;b55a   ; la X de lo que se mueve
	ld a,(071adh)		;b55d   ; la Y del guerrero
	sub h			;b560   ; a que altura esta
	jp c,volador_vertical_1		;b561
	jp volador_vertical_6		;b564
volador_vertical_1:
	call azar		;b567   ; un numero al azar
	cp 0f5h		;b56a
	jp nc,volador_vertical_7		;b56c   ; hacia arriba, casi siempre
volador_vertical_2:
	ld a,(07187h)		;b56f   ; su otro contador
	and a			;b572
	jp z,volador_vertical_3		;b573
	and 080h		;b576
	jp z,volador_vertical_5		;b578   ; frena
volador_vertical_3:
	ld a,(07187h)		;b57b   ; su otro contador
	cp 0f9h		;b57e   ; como mucho, siete
	jp z,volador_vertical_4		;b580
	dec a			;b583   ; una linea mas deprisa hacia arriba
	ld (07187h),a		;b584   ; guarda su otro contador
volador_vertical_4:
	ld b,a			;b587
	ld a,(0717eh)		;b588   ; la Y de lo que se mueve
	add a,b			;b58b   ; su Y nueva
	ld b,a			;b58c
	ld a,(0717dh)		;b58d   ; la X de lo que se mueve
	ld c,a			;b590
	call tipo_de_punto		;b591   ; su sitio en el bufer de tipos
	call toca_en_fila		;b594   ; lo que hay en esa fila de casillas
	and 00fh		;b597   ; sin los cuatro bits de lo que se coge
	cp 003h		;b599   ; 3 o mas: no deja pasar
	jp nc,volador_fuera		;b59b   ; 3 o mas: no pasa
	ld a,b			;b59e   ; sube
	ld (0717eh),a		;b59f   ; guarda la Y de lo que se mueve
	jp volador_fuera		;b5a2
volador_vertical_5:
	ld a,(07187h)		;b5a5   ; su otro contador
	dec a			;b5a8   ; frena
	ld (07187h),a		;b5a9   ; guarda su otro contador
	ld b,a			;b5ac
	ld a,(0717eh)		;b5ad   ; la Y de lo que se mueve
	add a,b			;b5b0   ; su Y nueva
	ld b,a			;b5b1
	push bc			;b5b2
	ld a,(07180h)		;b5b3   ; su alto
	ld c,a			;b5b6
	ld a,b			;b5b7
	add a,c			;b5b8   ; su borde de abajo
	ld b,a			;b5b9
	ld a,(0717dh)		;b5ba   ; la X de lo que se mueve
	ld c,a			;b5bd
	call tipo_de_punto		;b5be   ; su sitio en el bufer de tipos
	call toca_en_fila		;b5c1   ; lo que hay en esa fila de casillas
	pop bc			;b5c4
	and 00fh		;b5c5   ; sin los cuatro bits de lo que se coge
	cp 003h		;b5c7   ; 3 o mas: no deja pasar
	jp nc,volador_fuera		;b5c9   ; 3 o mas: no pasa
	ld a,b			;b5cc   ; sube o baja
	ld (0717eh),a		;b5cd   ; guarda la Y de lo que se mueve
	jp volador_fuera		;b5d0
volador_vertical_6:
	call azar		;b5d3   ; un numero al azar
	cp 0f5h		;b5d6
	jp nc,volador_vertical_2		;b5d8   ; hacia abajo, casi siempre
volador_vertical_7:
	ld a,(07187h)		;b5db   ; su otro contador
	and 080h		;b5de
	jp nz,volador_vertical_9		;b5e0   ; frena
	ld a,(07187h)		;b5e3   ; su otro contador
	cp 007h		;b5e6   ; como mucho, siete
	jp z,volador_vertical_8		;b5e8
	inc a			;b5eb   ; una linea mas deprisa hacia abajo
	ld (07187h),a		;b5ec   ; guarda su otro contador
volador_vertical_8:
	ld a,(07187h)		;b5ef   ; su otro contador
	ld b,a			;b5f2
	ld a,(0717eh)		;b5f3   ; la Y de lo que se mueve
	add a,b			;b5f6   ; su Y nueva
	ld b,a			;b5f7
	push bc			;b5f8
	ld a,(07180h)		;b5f9   ; su alto
	ld c,a			;b5fc
	ld a,b			;b5fd
	add a,c			;b5fe   ; su borde de abajo
	ld b,a			;b5ff
	ld a,(0717dh)		;b600   ; la X de lo que se mueve
	ld c,a			;b603
	call tipo_de_punto		;b604   ; su sitio en el bufer de tipos
	call toca_en_fila		;b607   ; lo que hay en esa fila de casillas
	pop bc			;b60a
	and 00fh		;b60b   ; sin los cuatro bits de lo que se coge
	cp 003h		;b60d   ; 3 o mas: no deja pasar
	jp nc,volador_fuera		;b60f   ; 3 o mas: no pasa
	ld a,b			;b612   ; baja
	ld (0717eh),a		;b613   ; guarda la Y de lo que se mueve
	jp volador_fuera		;b616
volador_vertical_9:
	ld a,(07187h)		;b619   ; su otro contador
	inc a			;b61c   ; frena
	ld (07187h),a		;b61d   ; guarda su otro contador
	ld b,a			;b620
	ld a,(0717eh)		;b621   ; la Y de lo que se mueve
	add a,b			;b624   ; su Y nueva
	ld b,a			;b625
	ld a,(0717dh)		;b626   ; la X de lo que se mueve
	ld c,a			;b629
	call tipo_de_punto		;b62a   ; su sitio en el bufer de tipos
	call toca_en_fila		;b62d   ; lo que hay en esa fila de casillas
	and 00fh		;b630   ; sin los cuatro bits de lo que se coge
	cp 003h		;b632   ; 3 o mas: no deja pasar
	jp nc,volador_fuera		;b634   ; 3 o mas: no pasa
	ld a,b			;b637   ; baja
	ld (0717eh),a		;b638   ; guarda la Y de lo que se mueve
	jp volador_fuera		;b63b
volador_fuera:
	ld a,(0717dh)		;b63e   ; la X de lo que se mueve
	cp 004h		;b641
	jp nc,volador_fuera_1		;b643
	xor a			;b646
	ld (07188h),a		;b647   ; guarda si sigue en pantalla
	jp volador_fuera_7		;b64a
volador_fuera_1:
	cp 0f0h		;b64d
	jp c,volador_fuera_2		;b64f   ; por la derecha
	xor a			;b652
	ld (07188h),a		;b653   ; guarda si sigue en pantalla
	jp volador_fuera_7		;b656
volador_fuera_2:
	ld a,(07180h)		;b659   ; su alto
	ld c,a			;b65c
	ld a,(0717eh)		;b65d   ; la Y de lo que se mueve
	add a,c			;b660
	cp 011h		;b661   ; por arriba
	jp nc,volador_fuera_3		;b663
	xor a			;b666
	ld (07188h),a		;b667   ; guarda si sigue en pantalla
	ld (07187h),a		;b66a   ; guarda su otro contador
	jp volador_fuera_7		;b66d
volador_fuera_3:
	ld a,(073b4h)		;b670   ; la sala
	cp 0e1h		;b673
	jp c,volador_fuera_4		;b675   ; las salas del agua
	ld c,068h		;b678
	jp volador_fuera_5		;b67a
volador_fuera_4:
	ld c,080h		;b67d
volador_fuera_5:
	ld a,(0717eh)		;b67f   ; la Y de lo que se mueve
	cp c			;b682
	jp c,volador_fuera_6		;b683   ; por abajo
	xor a			;b686
	ld (07188h),a		;b687   ; guarda si sigue en pantalla
	jp volador_fuera_7		;b68a
volador_fuera_6:
	call toca_guerrero		;b68d   ; toca al guerrero?
	ld c,a			;b690
	ld a,(073f1h)		;b691   ; 1: lo esta tocando un volador
	or c			;b694
	ld (073f1h),a		;b695   ; apunta el roce
volador_fuera_7:
	ld hl,(0717dh)		;b698   ; la X de lo que se mueve
	ld bc,(0717fh)		;b69b   ; su ancho en columnas y su alto
	ld de,(07181h)		;b69f   ; su dibujo
	ret			;b6a3
suena_disparo:		; Uno por arma; pegado al borde no suena
	ld a,(07403h)		;b6a4   ; hacia donde mira: 1, derecha; 2, izquierda
	cp 001h		;b6a7   ; a la derecha
	jp nz,suena_disparo_1		;b6a9
	ld a,(0717dh)		;b6ac   ; la X de lo que se mueve
	cp 0dfh		;b6af   ; mirando a la derecha
	jp nc,suena_disparo_3		;b6b1
	jp suena_disparo_2		;b6b4
suena_disparo_1:
	cp 002h		;b6b7   ; a la izquierda
	jp nz,suena_disparo_3		;b6b9
	ld a,(0717dh)		;b6bc   ; la X de lo que se mueve
	cp 011h		;b6bf   ; mirando a la izquierda
	jp c,suena_disparo_3		;b6c1
suena_disparo_2:
	ld a,(07410h)		;b6c4   ; cuantos a la vez
	dec a			;b6c7
	sla a		;b6c8   ; dos bytes por sonido
	ld c,a			;b6ca
	ld b,000h		;b6cb
	ld hl,0b6d9h		;b6cd   ; los cuatro sonidos
	add hl,bc			;b6d0
	ld e,(hl)			;b6d1   ; su direccion
	inc hl			;b6d2
	ld d,(hl)			;b6d3
	ld (09437h),de		;b6d4   ; en el canal A
suena_disparo_3:
	ret			;b6d8

; ----------------------------------------------------------------------
; DATOS sonidos_de_disparo: Los sonidos de los disparos de cada arma; el
;   quinto no se usa
;   0xb6d9..0xb6e3  (10 bytes)
DATA_sonidos_de_disparo:
	defw 07530h	; b6d9
	defw 0754bh	; b6db
	defw 07564h	; b6dd
	defw 0757dh	; b6df
	defw 07596h	; b6e1

; ======================================================================
; CODIGO 0xb6e3..0xb6ea  (7 bytes)
; ======================================================================


suena_bala:
	ld hl,07596h		;b6e3
	ld (09439h),hl		;b6e6   ; en el canal B
	ret			;b6e9

; ----------------------------------------------------------------------
; DATOS avances_salto: El salto: cuarenta lineas arriba en nueve vueltas y
;   otras tantas abajo. 0, el final
;   0xb6ea..0xb6fe  (20 bytes)
DATA_avances_salto:
	defb 0f8h,0f8h,0f8h,0fch,0fch,0fch,0feh,0ffh,0ffh,001h,001h,002h,004h,004h,004h,008h	; b6ea  ................
	defb 008h,008h,000h,000h	; b6fa

; ----------------------------------------------------------------------
; DATOS avances_caida: La caida: 0, 0, 0, 1, 1, 2, 4, 8 y se queda en 8.
;   DATCAE, en la fuente de los autores
;   0xb6fe..0xb707  (9 bytes)
DATA_avances_caida:
	defb 000h,001h,001h,002h,004h,008h,008h,000h,000h	; b6fe  .........

; ----------------------------------------------------------------------
; DATOS vacio_b707: Ceros
;   0xb707..0xb798  (145 bytes)
DATA_vacio_b707:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b707  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b717  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b727  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b737  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b747  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b757  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b767  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b777  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b787  ................
	defb 000h	; b797

; ======================================================================
; CODIGO 0xb798..0xbae1  (841 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS DISPAROS =====
; ----------------------------------------------------------------------
disparo:		; Estados 6 y 7
	ld (0717dh),hl		;b798   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;b79b   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;b79f   ; guarda su dibujo
	ld a,(07185h)		;b7a3   ; su estado
	cp 006h		;b7a6   ; a la derecha?
	jp nz,disparo_1		;b7a8
	ld b,h			;b7ab
	ld a,l			;b7ac
	add a,008h		;b7ad   ; ocho puntos
	ld c,a			;b7af
	push bc			;b7b0
	call tipo_de_punto		;b7b1   ; su sitio en el bufer de tipos
	call toca_en_columna		;b7b4   ; lo que hay delante
	and 00fh		;b7b7   ; sin los cuatro bits de lo que se coge
	cp 003h		;b7b9   ; 3 o mas: no deja pasar
	pop bc			;b7bb
	jp nc,estalla		;b7bc   ; 3 o mas: estalla
	ld a,c			;b7bf   ; avanza
	ld (0717dh),a		;b7c0   ; guarda la X de lo que se mueve
	jp disparo_2		;b7c3
disparo_1:
	ld a,l			;b7c6
	sub 008h		;b7c7   ; ocho puntos a la izquierda
	ld c,a			;b7c9
	ld b,h			;b7ca
	push bc			;b7cb
	call tipo_de_punto		;b7cc   ; su sitio en el bufer de tipos
	call toca_en_columna		;b7cf   ; lo que hay en esa columna de casillas
	and 00fh		;b7d2   ; sin los cuatro bits de lo que se coge
	cp 003h		;b7d4   ; 3 o mas: no deja pasar
	pop bc			;b7d6
	jp nc,estalla		;b7d7   ; estalla
	ld a,c			;b7da   ; avanza
	ld (0717dh),a		;b7db   ; guarda la X de lo que se mueve
disparo_2:
	ld a,(0717dh)		;b7de   ; la X de lo que se mueve
	cp 0f0h		;b7e1
	jp nc,disparo_3		;b7e3   ; se sale
	cp 009h		;b7e6   ; por la izquierda
	jp nc,disparo_enemigo_1		;b7e8
disparo_3:
	xor a			;b7eb
	ld (07188h),a		;b7ec   ; guarda si sigue en pantalla
	jp disparo_ya		;b7ef
estalla:
	ld a,008h		;b7f2   ; estado 8
	ld (07185h),a		;b7f4   ; guarda su estado
	ld a,002h		;b7f7   ; a dos vueltas del final
	ld (07187h),a		;b7f9   ; guarda su otro contador
	jp disparo_ya		;b7fc
disparo_enemigo_1:		; Uno por uno, contra los cuatro enemigos
	ld a,(071e6h)		;b7ff   ; los golpes que le quedan del enemigo 1
	and a			;b802
	jp z,disparo_enemigo_2		;b803   ; no esta
	ld a,(071e3h)		;b806   ; el estado del enemigo 1
	cp 008h		;b809   ; estado 8
	jp z,disparo_enemigo_2		;b80b   ; ese ya esta estallando
	ld hl,(071dbh)		;b80e   ; la X y la Y del enemigo 1
	ld (0741dh),hl		;b811   ; guarda la X y la Y del que puede chocar
	ld hl,(071ddh)		;b814   ; el tamano del enemigo 1
	ld (0741fh),hl		;b817   ; guarda el tamano del que puede chocar
	call se_tocan		;b81a   ; se tocan?
	cp 001h		;b81d   ; si
	jp nz,disparo_enemigo_2		;b81f   ; no: el siguiente
	xor a			;b822   ; el disparo se acaba
	ld (07188h),a		;b823   ; guarda si sigue en pantalla
	ld a,(071e6h)		;b826   ; los golpes que le quedan del enemigo 1
	dec a			;b829   ; un golpe menos
	jp nz,disparo_enemigo_1_1		;b82a   ; le quedan golpes
	ld a,(071e3h)		;b82d   ; si no le quedan
	call puntos		;b830   ; los puntos
	ld a,008h		;b833   ; estado 8
	ld (071e3h),a		;b835   ; estalla
	xor a			;b838
	ld (071e5h),a		;b839   ; guarda el otro contador del enemigo 1
	jp disparo_ya		;b83c
disparo_enemigo_1_1:
	ld (071e6h),a		;b83f   ; guarda los golpes que le quedan del enemigo 1
	ld a,(071e3h)		;b842   ; el estado del enemigo 1
	call suena_golpe		;b845
	jp disparo_alcance		;b848   ; suena el golpe
disparo_enemigo_2:
	ld a,(07215h)		;b84b   ; los golpes que le quedan del enemigo 2
	and a			;b84e
	jp z,disparo_enemigo_3		;b84f   ; no esta
	ld a,(07212h)		;b852   ; el estado del enemigo 2
	cp 008h		;b855   ; estado 8
	jp z,disparo_enemigo_3		;b857   ; ese ya esta estallando
	ld hl,(0720ah)		;b85a   ; la X y la Y del enemigo 2
	ld (0741dh),hl		;b85d   ; guarda la X y la Y del que puede chocar
	ld hl,(0720ch)		;b860   ; el tamano del enemigo 2
	ld (0741fh),hl		;b863   ; guarda el tamano del que puede chocar
	call se_tocan		;b866   ; se tocan?
	cp 001h		;b869   ; si
	jp nz,disparo_enemigo_3		;b86b   ; no: el siguiente
	xor a			;b86e   ; el disparo se acaba
	ld (07188h),a		;b86f   ; guarda si sigue en pantalla
	ld a,(07215h)		;b872   ; los golpes que le quedan del enemigo 2
	dec a			;b875   ; un golpe menos
	jp nz,disparo_enemigo_2_1		;b876   ; le quedan golpes
	ld a,(07212h)		;b879   ; el estado del enemigo 2
	call puntos		;b87c   ; los puntos
	ld a,008h		;b87f   ; estado 8
	ld (07212h),a		;b881   ; guarda el estado del enemigo 2
	xor a			;b884
	ld (07214h),a		;b885   ; guarda el otro contador del enemigo 2
	jp disparo_ya		;b888
disparo_enemigo_2_1:
	ld (07215h),a		;b88b   ; guarda los golpes que le quedan del enemigo 2
	ld a,(07212h)		;b88e   ; el estado del enemigo 2
	call suena_golpe		;b891
	jp disparo_alcance		;b894   ; suena el golpe
disparo_enemigo_3:
	ld a,(07244h)		;b897   ; los golpes que le quedan del enemigo 3
	and a			;b89a
	jp z,disparo_enemigo_4		;b89b   ; no esta
	ld a,(07241h)		;b89e   ; el estado del enemigo 3
	cp 008h		;b8a1   ; estado 8
	jp z,disparo_enemigo_4		;b8a3   ; ese ya esta estallando
	ld hl,(07239h)		;b8a6   ; la X y la Y del enemigo 3
	ld (0741dh),hl		;b8a9   ; guarda la X y la Y del que puede chocar
	ld hl,(0723bh)		;b8ac   ; el tamano del enemigo 3
	ld (0741fh),hl		;b8af   ; guarda el tamano del que puede chocar
	call se_tocan		;b8b2   ; se tocan?
	cp 001h		;b8b5   ; si
	jp nz,disparo_enemigo_4		;b8b7   ; no: el siguiente
	xor a			;b8ba   ; el disparo se acaba
	ld (07188h),a		;b8bb   ; guarda si sigue en pantalla
	ld a,(07244h)		;b8be   ; los golpes que le quedan del enemigo 3
	dec a			;b8c1   ; un golpe menos
	jp nz,disparo_enemigo_3_1		;b8c2   ; le quedan golpes
	ld a,(07241h)		;b8c5   ; el estado del enemigo 3
	call puntos		;b8c8   ; los puntos
	ld a,008h		;b8cb   ; estado 8
	ld (07241h),a		;b8cd   ; guarda el estado del enemigo 3
	xor a			;b8d0
	ld (07243h),a		;b8d1   ; guarda el otro contador del enemigo 3
	jp disparo_ya		;b8d4
disparo_enemigo_3_1:
	ld (07244h),a		;b8d7   ; guarda los golpes que le quedan del enemigo 3
	ld a,(07241h)		;b8da   ; el estado del enemigo 3
	call suena_golpe		;b8dd
	jp disparo_alcance		;b8e0   ; suena el golpe
disparo_enemigo_4:
	ld a,(07273h)		;b8e3   ; los golpes que le quedan del enemigo 4
	and a			;b8e6
	jp z,disparo_bala_1		;b8e7   ; no esta
	ld a,(07270h)		;b8ea   ; el estado del enemigo 4
	cp 008h		;b8ed   ; estado 8
	jp z,disparo_bala_1		;b8ef   ; ese ya esta estallando
	ld hl,(07268h)		;b8f2   ; la X y la Y del enemigo 4
	ld (0741dh),hl		;b8f5   ; guarda la X y la Y del que puede chocar
	ld hl,(0726ah)		;b8f8   ; el tamano del enemigo 4
	ld (0741fh),hl		;b8fb   ; guarda el tamano del que puede chocar
	call se_tocan		;b8fe   ; se tocan?
	cp 001h		;b901   ; si
	jp nz,disparo_bala_1		;b903   ; no: las balas
	xor a			;b906   ; el disparo se acaba
	ld (07188h),a		;b907   ; guarda si sigue en pantalla
	ld a,(07273h)		;b90a   ; los golpes que le quedan del enemigo 4
	dec a			;b90d   ; un golpe menos
	jp nz,disparo_enemigo_4_1		;b90e   ; le quedan golpes
	ld a,(07270h)		;b911   ; el estado del enemigo 4
	call puntos		;b914   ; los puntos
	ld a,008h		;b917   ; estado 8
	ld (07270h),a		;b919   ; guarda el estado del enemigo 4
	xor a			;b91c
	ld (07272h),a		;b91d   ; guarda el otro contador del enemigo 4
	jp disparo_ya		;b920
disparo_enemigo_4_1:
	ld (07273h),a		;b923   ; guarda los golpes que le quedan del enemigo 4
	ld a,(07270h)		;b926   ; el estado del enemigo 4
	call suena_golpe		;b929
	jp disparo_alcance		;b92c   ; suena el golpe
disparo_bala_1:		; Un disparo tambien quita una bala
	ld a,(0735eh)		;b92f   ; los golpes que le quedan de la bala enemiga 1
	and a			;b932
	jp z,disparo_bala_2		;b933   ; no esta
	ld a,(0735bh)		;b936   ; el estado de la bala enemiga 1
	cp 008h		;b939   ; estado 8
	jp z,disparo_bala_2		;b93b
	ld hl,(07353h)		;b93e   ; la X y la Y de la bala enemiga 1
	ld (0741dh),hl		;b941   ; guarda la X y la Y del que puede chocar
	ld hl,(07355h)		;b944   ; el tamano de la bala enemiga 1
	inc l			;b947   ; su tamano, con una columna mas
	ld (0741fh),hl		;b948   ; guarda el tamano del que puede chocar
	call se_tocan		;b94b   ; se tocan?
	cp 001h		;b94e   ; si
	jp nz,disparo_bala_2		;b950   ; no: la otra bala
	xor a			;b953   ; el disparo se acaba
	ld (07188h),a		;b954   ; guarda si sigue en pantalla
	ld a,(0735eh)		;b957   ; los golpes que le quedan de la bala enemiga 1
	dec a			;b95a
	jp nz,disparo_bala_1_1		;b95b   ; le quedan golpes
	ld a,008h		;b95e   ; estalla
	ld (0735bh),a		;b960   ; guarda el estado de la bala enemiga 1
	ld a,002h		;b963   ; a dos vueltas del final
	ld (0735dh),a		;b965   ; guarda el otro contador de la bala enemiga 1
	jp disparo_ya		;b968
disparo_bala_1_1:
	ld (0735eh),a		;b96b   ; guarda los golpes que le quedan de la bala enemiga 1
	ld a,(0735bh)		;b96e   ; el estado de la bala enemiga 1
	call suena_golpe		;b971
	jp disparo_alcance		;b974
disparo_bala_2:
	ld a,(0738dh)		;b977   ; los golpes que le quedan de la bala enemiga 2
	and a			;b97a
	jp z,disparo_bala_2_ya		;b97b   ; no esta
	ld a,(0738ah)		;b97e   ; el estado de la bala enemiga 2
	cp 008h		;b981   ; estado 8
	jp z,disparo_bala_2_ya		;b983
	ld hl,(07382h)		;b986   ; la X y la Y de la bala enemiga 2
	ld (0741dh),hl		;b989   ; guarda la X y la Y del que puede chocar
	ld hl,(07384h)		;b98c   ; el tamano de la bala enemiga 2
	inc l			;b98f   ; su tamano, con una columna mas
	ld (0741fh),hl		;b990   ; guarda el tamano del que puede chocar
	call se_tocan		;b993   ; se tocan?
	cp 001h		;b996   ; si
	jp nz,disparo_bala_2_ya_1		;b998
	xor a			;b99b   ; el disparo se acaba
	ld (07188h),a		;b99c   ; guarda si sigue en pantalla
	ld a,(0738dh)		;b99f   ; los golpes que le quedan de la bala enemiga 2
	dec a			;b9a2
	jp nz,disparo_bala_2_ya		;b9a3
	ld a,008h		;b9a6   ; estado 8
	ld (0738ah),a		;b9a8   ; guarda el estado de la bala enemiga 2
	ld a,002h		;b9ab   ; a dos vueltas del final
	ld (0738ch),a		;b9ad   ; guarda el otro contador de la bala enemiga 2
	jp disparo_ya		;b9b0
disparo_bala_2_ya:
	ld (0738dh),a		;b9b3   ; guarda los golpes que le quedan de la bala enemiga 2
	ld a,(0738ah)		;b9b6   ; el estado de la bala enemiga 2
	call suena_golpe		;b9b9
disparo_bala_2_ya_1:
	jp disparo_alcance		;b9bc
disparo_alcance:
	ld a,(0740fh)		;b9bf   ; el alcance del arma
	ld c,a			;b9c2
	ld a,(07187h)		;b9c3   ; su otro contador
	cp c			;b9c6   ; ha llegado
	jp z,estalla		;b9c7   ; ya: estalla
	inc a			;b9ca   ; un paso mas
	ld (07187h),a		;b9cb   ; guarda su otro contador
disparo_ya:
	ld hl,(0717dh)		;b9ce   ; la X de lo que se mueve
	ld bc,(0717fh)		;b9d1   ; su ancho en columnas y su alto
	ld de,(07181h)		;b9d5   ; su dibujo
	ret			;b9d9

; ----------------------------------------------------------------------
; ===== LOS ESTALLIDOS =====
; ----------------------------------------------------------------------
estallido:		; Estado 8: cuatro vueltas y se quita. El dibujo depende del tamano de lo que estalla
	ld (0717dh),hl		;b9da   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;b9dd   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;b9e1   ; guarda su dibujo
	srl b		;b9e5   ; el alto, en casillas
	srl b		;b9e7
	srl b		;b9e9
	ld a,(07187h)		;b9eb   ; su otro contador
	cp 004h		;b9ee   ; la cuarta vuelta
	jp z,estallido_acaba		;b9f0
	inc a			;b9f3   ; una vuelta mas
	ld (07187h),a		;b9f4   ; guarda su otro contador
	ld a,c			;b9f7
	cp 002h		;b9f8   ; de 2 columnas
	jp nz,estallido_1		;b9fa
	ld a,b			;b9fd
	cp 001h		;b9fe   ; 8 lineas
	jp nz,estallido_acaba		;ba00
	ld hl,0baedh		;ba03   ; la chispa
	jp estallido_dibujo		;ba06
estallido_1:
	cp 003h		;ba09   ; de 3
	jp nz,estallido_3		;ba0b
	ld a,b			;ba0e
	cp 001h		;ba0f   ; 8 lineas
	jp nz,estallido_2		;ba11
	ld hl,0baf9h		;ba14
	jp estallido_dibujo		;ba17
estallido_2:
	cp 002h		;ba1a   ; 16 lineas
	jp nz,estallido_acaba		;ba1c
	ld hl,0bae9h		;ba1f
	jp estallido_dibujo		;ba22
estallido_3:
	cp 004h		;ba25   ; de 4
	jp nz,estallido_5		;ba27
	ld a,b			;ba2a
	cp 002h		;ba2b   ; 16 lineas
	jp nz,estallido_4		;ba2d
	ld hl,0bae9h		;ba30
	ld a,(0717dh)		;ba33   ; la X de lo que se mueve
	add a,004h		;ba36   ; centrado
	ld (0717dh),a		;ba38   ; guarda la X de lo que se mueve
	ld a,003h		;ba3b
	ld (0717fh),a		;ba3d   ; guarda su ancho en columnas y su alto
	jp estallido_dibujo		;ba40
estallido_4:
	cp 003h		;ba43   ; 24 lineas
	jp nz,estallido_dibujo		;ba45
	ld hl,0bae1h		;ba48
	jp estallido_dibujo		;ba4b
estallido_5:
	cp 005h		;ba4e   ; de 5
	jp nz,estallido_acaba		;ba50
	ld a,b			;ba53
	cp 003h		;ba54   ; 24 lineas
	jp nz,estallido_6		;ba56
	ld hl,0bae1h		;ba59
	ld a,(0717dh)		;ba5c   ; la X de lo que se mueve
	add a,004h		;ba5f   ; centrado
	ld (0717dh),a		;ba61   ; guarda la X de lo que se mueve
	ld a,004h		;ba64
	ld (0717fh),a		;ba66   ; guarda su ancho en columnas y su alto
	jp estallido_dibujo		;ba69
estallido_6:
	cp 005h		;ba6c   ; el jefe, 40 lineas
	jp nz,estallido_7		;ba6e
	ld hl,0bae1h		;ba71
	ld a,(0717dh)		;ba74   ; la X de lo que se mueve
	add a,004h		;ba77   ; centrado
	and 0fch		;ba79
	ld (0717dh),a		;ba7b   ; guarda la X de lo que se mueve
	ld a,(0717eh)		;ba7e   ; la Y de lo que se mueve
	add a,008h		;ba81
	ld (0717eh),a		;ba83   ; guarda la Y de lo que se mueve
	ld a,004h		;ba86
	ld (0717fh),a		;ba88   ; guarda su ancho en columnas y su alto
	ld a,018h		;ba8b
	ld (07180h),a		;ba8d   ; guarda su alto
	jp estallido_dibujo		;ba90
estallido_7:
	cp 006h		;ba93   ; 48 lineas: no hay ningun dibujo tan alto
	jp nz,estallido_acaba		;ba95
	ld hl,0bae1h		;ba98
	ld a,(0717dh)		;ba9b   ; la X de lo que se mueve
	add a,008h		;ba9e
	ld (0717dh),a		;baa0   ; guarda la X de lo que se mueve
	ld a,(0717eh)		;baa3   ; la Y de lo que se mueve
	add a,00ch		;baa6
	ld (0717eh),a		;baa8   ; guarda la Y de lo que se mueve
	ld a,004h		;baab
	ld (0717fh),a		;baad   ; guarda su ancho en columnas y su alto
	ld a,018h		;bab0
	ld (07180h),a		;bab2   ; guarda su alto
	jp estallido_dibujo		;bab5
estallido_dibujo:		; Los cuatro dibujos, uno por vuelta
	ld a,(07187h)		;bab8   ; su otro contador
	dec a			;babb
	ld b,a			;babc
	and a			;babd
	jp z,estallido_dibujo_2		;babe
	ld de,00002h		;bac1
estallido_dibujo_1:
	add hl,de			;bac4   ; dos bytes por dibujo
	djnz estallido_dibujo_1		;bac5
estallido_dibujo_2:
	ld e,(hl)			;bac7   ; su direccion
	inc hl			;bac8
	ld d,(hl)			;bac9
	ld (07181h),de		;baca   ; guarda su dibujo
	jp estallido_acaba_1		;bace
estallido_acaba:
	xor a			;bad1   ; fuera
	ld (07188h),a		;bad2   ; guarda si sigue en pantalla
estallido_acaba_1:
	ld hl,(0717dh)		;bad5   ; la X de lo que se mueve
	ld bc,(0717fh)		;bad8   ; su ancho en columnas y su alto
	ld de,(07181h)		;badc   ; su dibujo
	ret			;bae0

; ----------------------------------------------------------------------
; DATOS estallido_24: El BLAM!: 0x1980 y 0x1B00, dos veces
;   0xbae1..0xbae9  (8 bytes)
DATA_estallido_24:
	defw 01980h,01b00h,01980h,01b00h	; bae1

; ----------------------------------------------------------------------
; DATOS estallido_16: 0x1800 y 0x18C0
;   0xbae9..0xbaf1  (8 bytes)
DATA_estallido_16:
	defw 01800h,018c0h,01800h,018c0h	; bae9

; ----------------------------------------------------------------------
; DATOS estallido_8: 0x1C80 y 0x1C88. El de un disparo empieza a contar por la
;   tercera vuelta y se lee desde 0xBAED: coge estos dos
;   0xbaf1..0xbaf9  (8 bytes)
DATA_estallido_8:
	defw 01c80h,01c88h,01c80h,01c88h	; baf1

; ----------------------------------------------------------------------
; DATOS estallido_16x8: 0x1C90 y 0x1CF0
;   0xbaf9..0xbb01  (8 bytes)
DATA_estallido_16x8:
	defw 01c90h,01cf0h,01c90h,01cf0h	; baf9

; ======================================================================
; CODIGO 0xbb01..0xbc55  (340 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS BALAS =====
; ----------------------------------------------------------------------
bala:		; Estados 9 y 10: recta, ocho puntos por vuelta
	ld (0717dh),hl		;bb01   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;bb04   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;bb08   ; guarda su dibujo
	ld hl,(0717dh)		;bb0c   ; la X de lo que se mueve
	ld a,(07185h)		;bb0f   ; su estado
	cp 009h		;bb12
	jp z,bala_1		;bb14   ; a la derecha?
	jp bala_2		;bb17
bala_1:
	ld b,h			;bb1a
	ld a,l			;bb1b
	add a,008h		;bb1c   ; ocho puntos
	ld c,a			;bb1e
	push bc			;bb1f
	call tipo_de_punto		;bb20   ; su sitio en el bufer de tipos
	call toca_en_columna		;bb23   ; lo que hay en esa columna de casillas
	and 00fh		;bb26   ; sin los cuatro bits de lo que se coge
	cp 003h		;bb28   ; 3 o mas: no deja pasar
	pop bc			;bb2a
	jp nc,bala_4		;bb2b   ; hay pared
	ld a,c			;bb2e   ; avanza
	ld (0717dh),a		;bb2f   ; guarda la X de lo que se mueve
	jp bala_3		;bb32
bala_2:
	ld a,l			;bb35
	sub 008h		;bb36   ; a la izquierda
	ld c,a			;bb38
	ld b,h			;bb39
	push bc			;bb3a
	call tipo_de_punto		;bb3b   ; su sitio en el bufer de tipos
	call toca_en_columna		;bb3e   ; lo que hay en esa columna de casillas
	and 00fh		;bb41   ; sin los cuatro bits de lo que se coge
	cp 003h		;bb43   ; 3 o mas: no deja pasar
	pop bc			;bb45
	jp nc,bala_4		;bb46   ; hay pared
	ld a,c			;bb49   ; avanza
	ld (0717dh),a		;bb4a   ; guarda la X de lo que se mueve
bala_3:
	ld a,(0717dh)		;bb4d   ; la X de lo que se mueve
	cp 0f0h		;bb50
	jp nc,bala_5		;bb52   ; fuera
	cp 009h		;bb55
	jp c,bala_5		;bb57
	ld a,(0717eh)		;bb5a   ; la Y de lo que se mueve
	cp 074h		;bb5d   ; por debajo
	jp nc,bala_5		;bb5f   ; por debajo
	jp bala_6		;bb62
bala_4:
	ld a,008h		;bb65   ; estalla
	ld (07185h),a		;bb67   ; estado 8
	ld a,002h		;bb6a
	ld (07187h),a		;bb6c   ; guarda su otro contador
	jp bala_7		;bb6f
bala_5:
	xor a			;bb72
	ld (07188h),a		;bb73   ; guarda si sigue en pantalla
	jp bala_7		;bb76
bala_6:
	ld a,(07463h)		;bb79   ; un byte que nadie escribe: vale 0
	cp 008h		;bb7c
	jp z,bala_7		;bb7e   ; siempre vale
	ld hl,(071ach)		;bb81   ; el guerrero
	ld (0741dh),hl		;bb84   ; guarda la X y la Y del que puede chocar
	ld hl,(071aeh)		;bb87   ; el tamano del guerrero: 2 columnas por 24 lineas
	ld (0741fh),hl		;bb8a   ; guarda el tamano del que puede chocar
	call se_tocan		;bb8d   ; se tocan?
	cp 001h		;bb90   ; se tocan?
	jp nz,bala_7		;bb92
	ld (0742ah),a		;bb95   ; 32 de energia, que quita 0xCA1B
	xor a			;bb98
	ld (07188h),a		;bb99   ; guarda si sigue en pantalla
	jp bala_7		;bb9c
bala_7:
	ld a,(07187h)		;bb9f   ; su otro contador
	cp 014h		;bba2   ; veinte vueltas como mucho
	jp z,bala_8		;bba4
	inc a			;bba7
	ld (07187h),a		;bba8   ; guarda su otro contador
	jp bala_9		;bbab
bala_8:
	ld a,008h		;bbae
	ld (07185h),a		;bbb0   ; guarda su estado
	ld a,002h		;bbb3
	ld (07187h),a		;bbb5   ; guarda su otro contador
bala_9:
	ld hl,(0717dh)		;bbb8   ; la X de lo que se mueve
	ld bc,(0717fh)		;bbbb   ; su ancho en columnas y su alto
	ld de,(07181h)		;bbbf   ; su dibujo
	ret			;bbc3
jefe:		; Estado 11. Se pasea por la mitad derecha con inercia, salta de vez en cuando y dispara
	ld (0717dh),hl		;bbc4   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;bbc7   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;bbcb   ; guarda su dibujo
	call azar		;bbcf   ; a un lado o al otro, al azar
	cp 064h		;bbd2
	jp nc,jefe_1		;bbd4   ; a la derecha
	jp jefe_4		;bbd7
jefe_1:
	ld a,(07186h)		;bbda   ; su contador
	cp 004h		;bbdd   ; como mucho, cuatro puntos por vuelta
	jp z,jefe_2		;bbdf
	inc a			;bbe2
	ld (07186h),a		;bbe3   ; guarda su contador
jefe_2:
	ld c,a			;bbe6
	ld a,(0717dh)		;bbe7   ; la X de lo que se mueve
	add a,c			;bbea   ; su X nueva
	cp 0c0h		;bbeb   ; hasta la X 192
	jp c,jefe_3		;bbed   ; llega al tope: se para
	xor a			;bbf0
	ld (07186h),a		;bbf1   ; guarda su contador
	jp jefe_salta		;bbf4
jefe_3:
	ld (0717dh),a		;bbf7   ; guarda la X de lo que se mueve
	jp jefe_salta		;bbfa
jefe_4:
	ld a,(07186h)		;bbfd   ; su contador
	cp 0fch		;bc00   ; como mucho, menos cuatro
	jp z,jefe_5		;bc02
	dec a			;bc05
	ld (07186h),a		;bc06   ; guarda su contador
jefe_5:
	ld c,a			;bc09
	ld a,(0717dh)		;bc0a   ; la X de lo que se mueve
	add a,c			;bc0d   ; su X nueva
	cp 080h		;bc0e   ; hasta la X 128
	jp nc,jefe_6		;bc10   ; llega al tope: se para
	xor a			;bc13
	ld (07186h),a		;bc14   ; guarda su contador
	jp jefe_salta		;bc17
jefe_6:
	ld (0717dh),a		;bc1a   ; guarda la X de lo que se mueve
	jp jefe_salta		;bc1d
jefe_salta:
	ld a,(07187h)		;bc20   ; su otro contador
	and a			;bc23
	jp nz,jefe_salta_1		;bc24   ; ya esta en el aire
	call azar		;bc27   ; un numero al azar
	cp 0c8h		;bc2a
	jp c,jefe_salta_3		;bc2c   ; 56 de cada 256 vueltas
jefe_salta_1:
	ld a,(07187h)		;bc2f   ; su otro contador
	cp 010h		;bc32   ; el ultimo paso
	jp nz,jefe_salta_2		;bc34
	xor a			;bc37   ; se acabo el salto
	ld (07187h),a		;bc38   ; guarda su otro contador
	jp jefe_salta_3		;bc3b
jefe_salta_2:
	inc a			;bc3e
	ld (07187h),a		;bc3f   ; guarda su otro contador
	ld hl,0bc55h		;bc42   ; los avances
	ld c,a			;bc45
	ld b,000h		;bc46
	add hl,bc			;bc48
	ld a,(hl)			;bc49   ; lo que toca en este paso
	ld b,a			;bc4a
	ld a,(0717eh)		;bc4b   ; la Y de lo que se mueve
	add a,b			;bc4e   ; su Y nueva
	ld (0717eh),a		;bc4f   ; guarda la Y de lo que se mueve
jefe_salta_3:
	jp jefe_toca		;bc52   ; el golpe y el disparo

; ----------------------------------------------------------------------
; DATOS salto_jefe: Los avances del salto del jefe
;   0xbc55..0xbc67  (18 bytes)
DATA_salto_jefe:
	defb 000h,0fch,0fch,0fch,0fch,0fch,0feh,0ffh,0ffh,001h,001h,002h,004h,004h,004h,004h	; bc55  ................
	defb 004h,000h	; bc65

; ======================================================================
; CODIGO 0xbc67..0xbd5e  (247 bytes)
; ======================================================================


bala_del_jefe:		; Estado 12: va hacia la izquierda y sube y baja como una onda
	ld (0717dh),hl		;bc67   ; guarda la X de lo que se mueve
	ld (0717fh),bc		;bc6a   ; guarda su ancho en columnas y su alto
	ld (07181h),de		;bc6e   ; guarda su dibujo
	ld hl,(0717dh)		;bc72   ; la X de lo que se mueve
	ld a,(07187h)		;bc75   ; su otro contador
	cp 001h		;bc78   ; la primera vuelta
	jp nz,bala_del_jefe_1		;bc7a
	call azar		;bc7d   ; empieza la onda por cualquier sitio
	and 007h		;bc80
	ld (07186h),a		;bc82   ; guarda su contador
bala_del_jefe_1:
	ld a,l			;bc85
	sub 008h		;bc86   ; ocho puntos
	ld c,a			;bc88
	ld b,h			;bc89
	push bc			;bc8a
	call tipo_de_punto		;bc8b   ; su sitio en el bufer de tipos
	call toca_en_columna		;bc8e   ; lo que hay en esa columna de casillas
	cp 003h		;bc91
	pop bc			;bc93
	jp nc,estalla		;bc94   ; hay pared
	ld a,c			;bc97   ; avanza
	ld (0717dh),a		;bc98   ; guarda la X de lo que se mueve
	ld a,(07186h)		;bc9b   ; su contador
	ld c,a			;bc9e
	ld b,000h		;bc9f
	ld hl,0bd5eh		;bca1   ; la onda
	add hl,bc			;bca4
	ld c,(hl)			;bca5   ; lo que sube o baja
	ld a,(0717eh)		;bca6   ; la Y de lo que se mueve
	add a,c			;bca9   ; su Y nueva
	ld (0717eh),a		;bcaa   ; guarda la Y de lo que se mueve
	ld a,(0717dh)		;bcad   ; la X de lo que se mueve
	cp 0f0h		;bcb0   ; por la derecha
	jp nc,bala_del_jefe_fuera		;bcb2
	cp 009h		;bcb5   ; por la izquierda
	jp c,bala_del_jefe_fuera		;bcb7
	jp bala_del_jefe_toca		;bcba
bala_trozo:		; Detras de un jp: no llega nadie
	ld a,008h		;bcbd
	ld (07185h),a		;bcbf   ; guarda su estado
	jp bala_del_jefe_ya		;bcc2
bala_del_jefe_fuera:
	xor a			;bcc5
	ld (07188h),a		;bcc6   ; guarda si sigue en pantalla
	jp bala_del_jefe_ya		;bcc9
bala_del_jefe_toca:
	ld a,(07463h)		;bccc   ; siempre vale
	cp 008h		;bccf
	jp z,bala_del_jefe_toca_1		;bcd1
	ld hl,(071ach)		;bcd4   ; la X y la Y del guerrero
	ld (0741dh),hl		;bcd7   ; guarda la X y la Y del que puede chocar
	ld hl,(071aeh)		;bcda   ; el tamano del guerrero: 2 columnas por 24 lineas
	ld (0741fh),hl		;bcdd   ; guarda el tamano del que puede chocar
	call se_tocan		;bce0   ; se tocan?
	cp 001h		;bce3
	jp nz,bala_del_jefe_toca_1		;bce5
	call quita_cuatro		;bce8   ; quita 4 de energia, enseguida
	xor a			;bceb
	ld (07188h),a		;bcec   ; guarda si sigue en pantalla
	jp bala_del_jefe_ya		;bcef
bala_del_jefe_toca_1:
	ld a,(07187h)		;bcf2   ; su otro contador
	cp 014h		;bcf5
	jp z,estalla		;bcf7   ; veinte vueltas y estalla
	inc a			;bcfa   ; un paso mas
	ld (07187h),a		;bcfb   ; guarda su otro contador
	ld a,(07186h)		;bcfe   ; su contador
	inc a			;bd01   ; la onda sigue
	ld (07186h),a		;bd02   ; guarda su contador
	jp bala_del_jefe_ya_1		;bd05
bala_trozo_2:		; El mismo trozo: tampoco llega nadie
	ld a,008h		;bd08
	ld (07185h),a		;bd0a   ; guarda su estado
bala_del_jefe_ya:
	xor a			;bd0d
	ld (07187h),a		;bd0e   ; guarda su otro contador
	ld (07186h),a		;bd11   ; guarda su contador
bala_del_jefe_ya_1:
	ld hl,(0717dh)		;bd14   ; la X de lo que se mueve
	ld bc,(0717fh)		;bd17   ; su ancho en columnas y su alto
	ld de,(07181h)		;bd1b   ; su dibujo
	ret			;bd1f
jefe_toca:
	call toca_guerrero		;bd20   ; choca con el guerrero?
	ld c,a			;bd23
	ld a,(073f0h)		;bd24   ; 1: lo esta tocando un enemigo
	or c			;bd27
	ld (073f0h),a		;bd28   ; guarda 1: lo esta tocando un enemigo
	ld a,(073eeh)		;bd2b   ; 1: los enemigos de la sala disparan
	and a			;bd2e
	jp z,jefe_toca_1		;bd2f
	call azar		;bd32   ; un numero al azar
	cp 0c8h		;bd35   ; 56 de cada 256 vueltas no; las demas dispara, si puede
	jp nc,jefe_toca_1		;bd37
	ld a,(0717dh)		;bd3a   ; la X de lo que se mueve
	add a,008h		;bd3d   ; la bala sale centrada
	ld (0717dh),a		;bd3f   ; guarda la X de lo que se mueve
	ld a,(07185h)		;bd42   ; su estado
	add a,001h		;bd45   ; de 11 a 12, el estado de su bala
	call suelta_bala		;bd47
	ld a,(0717dh)		;bd4a   ; la X de lo que se mueve
	sub 008h		;bd4d
	ld (0717dh),a		;bd4f   ; guarda la X de lo que se mueve
jefe_toca_1:
	ld hl,(0717dh)		;bd52   ; la X de lo que se mueve
	ld bc,(0717fh)		;bd55   ; su ancho en columnas y su alto
	ld de,(07181h)		;bd59   ; su dibujo
	ret			;bd5d

; ----------------------------------------------------------------------
; DATOS onda: Los avances de la bala del jefe
;   0xbd5e..0xbd7e  (32 bytes)
DATA_onda:
	defb 004h,004h,002h,002h,001h,001h,0ffh,0feh,0fch,0feh,0ffh,001h	; bd5e  ............
	defb 002h,004h,004h,002h,002h,001h,001h,0ffh,0feh,0fch,0feh,0ffh	; bd6a  ............
	defb 001h,002h,004h,004h,002h,002h,001h,001h	; bd76  ........

; ======================================================================
; CODIGO 0xbd7e..0xbdd3  (85 bytes)
; ======================================================================


quita_cuatro:
	ld a,(07418h)		;bd7e   ; la energia: 88 puntos, uno por cada punto de la barra
	sub 004h		;bd81   ; cuatro de energia
	jp c,quita_cuatro_1		;bd83
	jp z,quita_cuatro_1		;bd86   ; no le queda tanta
	ld b,004h		;bd89   ; tres puntos menos en la cuenta
	call quita_energia		;bd8b
	ret			;bd8e
quita_cuatro_1:
	ld a,(07418h)		;bd8f   ; no le queda tanta
	ld b,a			;bd92
	call quita_energia		;bd93
	ld a,001h		;bd96
	ld (073f0h),a		;bd98   ; como si lo hubiera tocado un enemigo
	ret			;bd9b
quita_energia:		; B - 1 puntos, uno a uno en la barra
	ld a,(07418h)		;bd9c   ; la energia: 88 puntos, uno por cada punto de la barra
	dec a			;bd9f
	dec b			;bda0
	jp z,quita_energia_1		;bda1   ; ya esta
	ld (07418h),a		;bda4   ; guarda la energia: 88 puntos, uno por cada punto de la barra
	push bc			;bda7   ; a salvo la cuenta
	call barra_menos		;bda8   ; la barra
	pop bc			;bdab
	jp quita_energia		;bdac
quita_energia_1:
	ret			;bdaf
suena_golpe:		; A, el estado de quien lo recibe
	cp 002h		;bdb0   ; andante
	jp z,suena_golpe_andante		;bdb2
	cp 003h		;bdb5
	jp z,suena_golpe_andante		;bdb7
	cp 004h		;bdba   ; volador
	jp z,suena_golpe_andante		;bdbc
	cp 00bh		;bdbf   ; el jefe
	jp z,suena_golpe_jefe		;bdc1
	ret			;bdc4   ; a una bala no le suena nada
suena_golpe_andante:
	ld hl,07677h		;bdc5
	ld (0943bh),hl		;bdc8   ; en el canal C
	ret			;bdcb
suena_golpe_jefe:
	ld hl,0765bh		;bdcc
	ld (0943bh),hl		;bdcf   ; en el canal C
	ret			;bdd2

; ----------------------------------------------------------------------
; DATOS vacio_bdd3: Ceros
;   0xbdd3..0xbe3c  (105 bytes)
DATA_vacio_bdd3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bde3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; be33  .........

; ======================================================================
; CODIGO 0xbe3c..0xc0b4  (632 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO QUE LE PASA AL GUERRERO =====
; ----------------------------------------------------------------------
que_le_pasa:
	call protecciones		;be3c   ; las protecciones, que parpadean
	ld a,(0745ah)		;be3f   ; con esta proteccion no le toca nada
	and a			;be42
	jp nz,roza_volador		;be43
	ld a,(07429h)		;be46   ; 1: ha muerto
	and a			;be49
	jp nz,muere		;be4a   ; muerto
	ld a,(0742ah)		;be4d   ; 1: le ha dado una bala
	and a			;be50
	jp z,que_le_pasa_1		;be51   ; le ha dado una bala: 32 de energia
	call quita_treinta		;be54   ; 32 de energia
que_le_pasa_1:
	ld a,(073f0h)		;be57   ; 1: lo esta tocando un enemigo
	and a			;be5a
	jp z,roza_volador		;be5b   ; nadie le toca
	call quita_doce		;be5e   ; un enemigo: 12 de energia
	ld a,(07429h)		;be61   ; 1: ha muerto
	and a			;be64
	jp z,roza_volador		;be65
muere:
	call calma		;be68   ; suena y 30 vueltas de calma
	call olvida_lo_que_toca		;be6b   ; olvida lo que tocaba
	call suelta_todo		;be6e   ; y lo que estaba haciendo
	ld hl,07af8h		;be71   ; a la derecha
	ld (07401h),hl		;be74   ; guarda una direccion que nadie lee
	ld (071b0h),hl		;be77   ; guarda el dibujo del guerrero
	ld a,(07450h)		;be7a   ; vuelve al ultimo sitio seguro
	ld (073b4h),a		;be7d   ; guarda la sala
	ld hl,(0744eh)		;be80   ; la X y la Y del ultimo sitio seguro
	ld (071ach),hl		;be83   ; guarda la X y la Y del guerrero
	ld a,(0745dh)		;be86   ; el arma: 1 a 4; 5, la MAGNUM
	cp 005h		;be89
	jp z,muere_2		;be8b   ; la MAGNUM no se pierde
	ld (0745eh),a		;be8e   ; guarda el arma de antes
	cp 001h		;be91
	jp z,muere_1		;be93
	dec a			;be96   ; el arma anterior
muere_1:
	ld (0745dh),a		;be97   ; guarda el arma: 1 a 4; 5, la MAGNUM
muere_2:
	ld a,(07417h)		;be9a   ; las vidas
	dec a			;be9d   ; una menos
	jp nz,muere_sigue		;be9e
	ld a,001h		;bea1   ; no quedan vidas
	ld (073f7h),a		;bea3   ; guarda 1: se acabaron las vidas
	ret			;bea6
muere_sigue:
	ld (07417h),a		;bea7   ; guarda las vidas
	ld a,(0745dh)		;beaa   ; el arma: 1 a 4; 5, la MAGNUM
	cp 005h		;bead
	jp z,muere_sigue_1		;beaf   ; la MAGNUM no pierde los adornos
	call pinta_armas		;beb2   ; los adornos del arma
	call pon_arma		;beb5
muere_sigue_1:
	call pierde_vida		;beb8   ; cierra el cuadro, una vida menos y la barra llena
	ret			;bebb
roza_volador:
	ld a,(0745bh)		;bebc   ; protegido de los voladores
	and a			;bebf
	jp nz,mira_salidas		;bec0
	ld a,(073f1h)		;bec3   ; 1: lo esta tocando un volador
	and a			;bec6
	jp z,mira_salidas		;bec7
	ld a,(07418h)		;beca   ; la energia: 88 puntos, uno por cada punto de la barra
	dec a			;becd   ; un punto por vuelta
	and a			;bece
	jp nz,roza_volador_1		;becf
	jp muere		;bed2
roza_volador_1:
	ld (07418h),a		;bed5   ; guarda la energia: 88 puntos, uno por cada punto de la barra
	call barra_menos		;bed8
mira_salidas:		; Al llegar a la salida de cada sector, si tiene la pieza y la llave y ha caido el jefe
	ld a,(073b4h)		;bedb   ; la sala
	cp 090h		;bede   ; la salida del sector 3
	jp nz,mira_salidas_1		;bee0   ; otra sala
	ld a,(073b9h)		;bee3   ; la pieza de la MAGNUM
	and a			;bee6
	jp z,mira_lo_que_toca		;bee7   ; falta
	ld a,(073beh)		;beea   ; la llave
	and a			;beed
	jp z,mira_lo_que_toca		;beee   ; falta
	ld a,(07455h)		;bef1   ; el jefe
	and a			;bef4
	jp z,mira_lo_que_toca		;bef5   ; sigue vivo
	ld a,(071ach)		;bef8   ; la X y la Y del guerrero
	cp 0ach		;befb   ; la X 172
	jp c,mira_lo_que_toca		;befd   ; aun no ha llegado
	ld a,06dh		;bf00   ; la primera sala del sector 4
	ld (073b4h),a		;bf02   ; guarda la sala
	ld hl,04078h		;bf05   ; X 120, Y 64
	ld (071ach),hl		;bf08   ; guarda la X y la Y del guerrero
	call suelta_todo		;bf0b   ; con las manos vacias
	call premio_magnum		;bf0e   ; la MAGNUM
	call rotulo_sector_4		;bf11   ; SECTOR 4
	ret			;bf14
mira_salidas_1:
	ld a,(073b4h)		;bf15   ; la sala
	cp 0b3h		;bf18   ; la salida del sector 2
	jp nz,mira_salidas_2		;bf1a   ; otra sala
	ld a,(073c6h)		;bf1d   ; la llave
	and a			;bf20
	jp z,mira_lo_que_toca		;bf21   ; falta
	ld a,(073cbh)		;bf24   ; la pieza de la MAGNUM
	and a			;bf27
	jp z,mira_lo_que_toca		;bf28   ; falta
	ld a,(07454h)		;bf2b   ; el jefe
	and a			;bf2e
	jp z,mira_lo_que_toca		;bf2f   ; sigue vivo
	ld a,(071ach)		;bf32   ; la X y la Y del guerrero
	cp 050h		;bf35   ; la X 80
	jp c,mira_lo_que_toca		;bf37   ; aun no ha llegado
	ld a,000h		;bf3a   ; la primera sala del sector 3
	ld (073b4h),a		;bf3c   ; guarda la sala
	ld hl,01880h		;bf3f   ; X 128, Y 24
	ld (071ach),hl		;bf42   ; guarda la X y la Y del guerrero
	call suelta_todo		;bf45   ; con las manos vacias
	call fin_de_sector		;bf48   ; los puntos por la energia
	call rotulo_sector_3		;bf4b   ; SECTOR 3
	ret			;bf4e
mira_salidas_2:
	ld a,(073b4h)		;bf4f   ; la sala
	cp 014h		;bf52   ; la salida del sector 1
	jp nz,mira_salidas_3		;bf54   ; otra sala
	ld a,(073d5h)		;bf57   ; la pieza de la MAGNUM
	and a			;bf5a
	jp z,mira_lo_que_toca		;bf5b   ; falta
	ld a,(073c0h)		;bf5e   ; la llave
	and a			;bf61
	jp z,mira_lo_que_toca		;bf62   ; falta
	ld a,(071ach)		;bf65   ; la X y la Y del guerrero
	cp 0c0h		;bf68   ; la X 192
	jp nc,mira_lo_que_toca		;bf6a   ; aun no ha llegado
	ld a,03ah		;bf6d   ; la primera sala del sector 2
	ld (073b4h),a		;bf6f   ; guarda la sala
	ld hl,04078h		;bf72   ; X 120, Y 64
	ld (071ach),hl		;bf75   ; guarda la X y la Y del guerrero
	call suelta_todo		;bf78   ; con las manos vacias
	call fin_de_sector		;bf7b   ; los puntos por la energia
	call rotulo_sector_2		;bf7e   ; SECTOR 2
	ret			;bf81
mira_salidas_3:
	ld a,(073b4h)		;bf82   ; la sala
	cp 0c2h		;bf85   ; la salida del sector 4
	jp nz,mira_lo_que_toca		;bf87   ; otra sala
	ld a,(07456h)		;bf8a   ; el jefe
	and a			;bf8d
	jp z,mira_lo_que_toca		;bf8e   ; sigue vivo
	ld a,(071ach)		;bf91   ; la X y la Y del guerrero
	cp 0c8h		;bf94   ; la X 200
	jp c,mira_lo_que_toca		;bf96   ; aun no ha llegado
	ld a,001h		;bf99   ; se acabo el juego
	ld (073f8h),a		;bf9b   ; guarda 1: ha salido del ultimo sector
	ret			;bf9e
mira_lo_que_toca:
	ld e,000h		;bf9f
	ld hl,0744ah		;bfa1   ; los cuatro que apuntan el salto, la caida y los lados
	ld a,(hl)			;bfa4
	inc hl			;bfa5
	or (hl)			;bfa6
	inc hl			;bfa7
	or (hl)			;bfa8
	inc hl			;bfa9
	or (hl)			;bfaa
	and 0f0h		;bfab   ; el tipo, en los cuatro bits altos
	ld (0745fh),a		;bfad   ; guarda lo que ha tocado: el tipo de la casilla
	call coge		;bfb0   ; segun lo que sea
	ld a,e			;bfb3
	and a			;bfb4
	ret nz			;bfb5   ; 0: habia cogido algo
	call tras_coger		;bfb6
	ret			;bfb9

; ----------------------------------------------------------------------
; Los tipos: 0x10, una vida; 0x20, el arma siguiente; 0x30, proteccion contra los voladores; 0x40, 0x60 y 0x80, las piezas de la MAGNUM; 0x50, 0x70 y 0x90, las llaves (parecido nuestro); 0xA0, proteccion contra
; todo; 0xB0, mortal.
; ----------------------------------------------------------------------
coge:
	cp 010h		;bfba
	jp nz,coge_1		;bfbc
	call apunta_cogido		;bfbf   ; apunta que ya no esta
	ld a,(07417h)		;bfc2   ; las vidas
	inc a			;bfc5   ; una mas
	ld (07417h),a		;bfc6   ; guarda las vidas
	call pinta_vidas		;bfc9   ; pinta las vidas
	ld e,000h		;bfcc
	ret			;bfce
coge_1:
	cp 020h		;bfcf
	jp nz,coge_2		;bfd1
	call apunta_cogido		;bfd4   ; apunta que lo tiene
	ld a,(0745dh)		;bfd7   ; el arma: 1 a 4; 5, la MAGNUM
	ld (0745eh),a		;bfda   ; guarda el arma de antes
	cp 004h		;bfdd   ; el arma 4 es la ultima
	ret nc			;bfdf   ; con la cuarta no hay mas
	inc a			;bfe0
	ld (0745dh),a		;bfe1   ; guarda el arma: 1 a 4; 5, la MAGNUM
	call pinta_armas		;bfe4   ; los adornos
	call pon_arma		;bfe7   ; los disparos
	ld e,000h		;bfea
	ret			;bfec
coge_2:
	cp 030h		;bfed
	jp nz,coge_3		;bfef
	call apunta_cogido		;bff2   ; apunta que lo tiene
	ld a,0a4h		;bff5   ; 164 vueltas: 9,8 segundos
	ld (0745bh),a		;bff7   ; guarda lo que queda de proteccion contra los voladores
	ld e,000h		;bffa
	ret			;bffc
coge_3:
	cp 040h		;bffd   ; la pieza de la MAGNUM del sector 3
	jp nz,coge_4		;bfff
	call apunta_cogido		;c002   ; apunta que lo tiene
	ret			;c005
coge_4:
	cp 050h		;c006   ; la llave del sector 3
	jp nz,coge_5		;c008
	call apunta_cogido		;c00b   ; apunta que lo tiene
	ret			;c00e
coge_5:
	cp 060h		;c00f   ; la pieza del sector 2
	jp nz,coge_6		;c011
	call apunta_cogido		;c014   ; apunta que lo tiene
	ret			;c017
coge_6:
	cp 070h		;c018   ; la llave del sector 2
	jp nz,coge_7		;c01a
	call apunta_cogido		;c01d   ; apunta que lo tiene
	ret			;c020
coge_7:
	cp 080h		;c021   ; la pieza del sector 1
	jp nz,coge_8		;c023
	call apunta_cogido		;c026   ; apunta que lo tiene
	ret			;c029
coge_8:
	cp 090h		;c02a   ; la llave del sector 1
	jp nz,coge_9		;c02c
	call apunta_cogido		;c02f   ; apunta que lo tiene
	ret			;c032
coge_9:
	cp 0a0h		;c033
	jp nz,coge_10		;c035
	call apunta_cogido		;c038   ; apunta que lo tiene
	ld a,0a4h		;c03b   ; 164 vueltas: 9,8 segundos
	ld (0745ah),a		;c03d   ; guarda lo que queda de proteccion contra todos los enemigos y sus balas
	ld e,000h		;c040
	ret			;c042
coge_10:
	cp 0b0h		;c043
	jp nz,no_era_nada		;c045   ; algo mortal
	ld a,001h		;c048
	ld (07460h),a		;c04a   ; guarda 1: ha tocado algo mortal
	call mueve_todo		;c04d   ; pinta el esqueleto
	jp muere		;c050   ; y muere
no_era_nada:
	ld e,001h		;c053
	ret			;c055
barra_menos:		; Quita un punto de la barra, cuatro lineas de alto
	ld a,(07418h)		;c056   ; la energia: 88 puntos, uno por cada punto de la barra
	and 0f8h		;c059   ; la casilla
	ld c,a			;c05b
	ld b,000h		;c05c
	ld hl,0155ah		;c05e
	add hl,bc			;c061
	ld a,(07418h)		;c062   ; la energia: 88 puntos, uno por cada punto de la barra
	cpl			;c065   ; el punto
	and 007h		;c066
	inc a			;c068
	ld b,a			;c069
	ld a,0ffh		;c06a
barra_menos_1:
	sla a		;c06c   ; los de su izquierda, encendidos
	djnz barra_menos_1		;c06e
	ld c,a			;c070
	ld b,004h		;c071   ; cuatro lineas
	di			;c073
	ld a,l			;c074
	out (099h),a		;c075   ; el byte bajo de la direccion de la VRAM
	ld a,h			;c077
	or 040h		;c078   ; bit 6: para escribir
	out (099h),a		;c07a   ; el byte alto de la direccion
barra_menos_2:
	ld a,c			;c07c
	out (098h),a		;c07d   ; a la VRAM
	nop			;c07f
	nop			;c080
	djnz barra_menos_2		;c081
	ei			;c083
	ret			;c084
pinta_vidas:
	ld hl,01220h		;c085   ; fila 18, columna 4
	ld a,(07417h)		;c088   ; las vidas
	add a,030h		;c08b   ; la cifra
	call dibujo_de_letra		;c08d   ; su dibujo
	call ocho_bytes		;c090
	ret			;c093
apunta_cogido:
	ld a,(073b4h)		;c094   ; la sala
	ld b,a			;c097
	ld c,000h		;c098
	ld hl,0c0b4h		;c09a   ; las salas de los objetos, en su orden
apunta_cogido_1:
	ld a,(hl)			;c09d   ; la que toca
	cp 0ffh		;c09e
	ret z			;c0a0   ; no es de ninguna
	cp b			;c0a1
	jp z,apunta_cogido_2		;c0a2   ; esa es
	inc hl			;c0a5   ; la siguiente
	inc c			;c0a6
	jp apunta_cogido_1		;c0a7
apunta_cogido_2:
	ld hl,073b6h		;c0aa   ; los objetos ya cogidos: un byte por cada uno de los 39
	ld b,000h		;c0ad
	add hl,bc			;c0af
	ld a,001h		;c0b0
	ld (hl),a			;c0b2   ; cogido
	ret			;c0b3

; ----------------------------------------------------------------------
; DATOS salas_de_objetos: En que sala esta cada uno de los 39 objetos de
;   0xA0D9. 0xFF, el final
;   0xc0b4..0xc0dc  (40 bytes)
DATA_salas_de_objetos:
	defb 001h,00bh,007h,021h,02fh,031h,035h,023h,049h,050h,02ah,05fh,061h,064h,06eh,03ch	; c0b4  ...!/15#IP*_adn<
	defb 097h,037h,0bch,066h,0e3h,0f0h,0feh,027h,060h,06ch,065h,0e5h,08eh,0e4h,00ch,018h	; c0c4  .7.f...'`le.....
	defb 0feh,058h,05bh,072h,0feh,0feh,0feh,0ffh	; c0d4  .X[r....

; ======================================================================
; CODIGO 0xc0dc..0xc16d  (145 bytes)
; ======================================================================


tras_coger:		; Suena y vuelve a montar la sala, ya sin el objeto
	ld a,(0745fh)		;c0dc   ; lo que ha tocado: el tipo de la casilla
	cp 010h		;c0df   ; una vida
	jp nz,tras_coger_1		;c0e1
	call suena_objeto		;c0e4   ; suena
	jp tras_coger_5		;c0e7
tras_coger_1:
	cp 020h		;c0ea   ; el arma
	jp nz,tras_coger_2		;c0ec
	call suena_objeto		;c0ef   ; suena
	jp tras_coger_5		;c0f2
tras_coger_2:
	cp 030h		;c0f5   ; proteccion contra los voladores
	jp nz,tras_coger_3		;c0f7
	call suena_objeto		;c0fa   ; suena
	jp tras_coger_5		;c0fd
tras_coger_3:
	cp 091h		;c100   ; una pieza o una llave
	jp nc,tras_coger_4		;c102
	call suena_pieza		;c105   ; suena
	jp tras_coger_5		;c108
tras_coger_4:
	cp 0a0h		;c10b   ; proteccion contra todo
	jp nz,olvida_lo_que_toca_1		;c10d
	call suena_objeto		;c110   ; suena
tras_coger_5:
	call monta_sala		;c113   ; la sala, ya sin el
olvida_lo_que_toca:
	xor a			;c116
	ld (0744ah),a		;c117   ; guarda lo que hay bajo los pies
	ld (0744bh),a		;c11a   ; guarda lo que hay sobre la cabeza
	ld (0744ch),a		;c11d   ; guarda lo que hay a la derecha
	ld (0744dh),a		;c120   ; guarda lo que hay a la izquierda
olvida_lo_que_toca_1:
	ret			;c123
suelta_todo:
	xor a			;c124
	ld (07460h),a		;c125   ; guarda 1: ha tocado algo mortal
	ld (073e8h),a		;c128   ; guarda 1: esta delante de una escala
	ld (073f9h),a		;c12b   ; guarda en la escala: 1 o 2, segun la mano; 0, no
	ld (073fah),a		;c12e   ; guarda por donde va el salto
	ld (073fbh),a		;c131   ; guarda 1: esta cayendo
	ld (073f4h),a		;c134   ; guarda 4: arriba, o en pleno salto
	ld (07429h),a		;c137   ; guarda 1: ha muerto
	ld a,002h		;c13a   ; a la izquierda
	ld (07403h),a		;c13c   ; guarda hacia donde mira: 1, derecha; 2, izquierda
	ld hl,0b6feh		;c13f   ; la caida, desde el principio
	ld (073fch),hl		;c142   ; guarda por donde va la tabla de la caida
	ret			;c145

; ----------------------------------------------------------------------
; ===== LOS FINALES =====
; ----------------------------------------------------------------------
sin_vidas:
	call suena_pieza		;c146   ; suena
	call cierra_cuadro		;c149   ; cierra el cuadro
	call mira_record		;c14c   ; pasa los puntos al record
	ld hl,0c179h		;c14f   ; LA MISION HA FRACASADO
	call letrero		;c152   ; lo escribe
	call espera_final		;c155   ; 0,66 segundos
	ld hl,0c16dh		;c158   ; SE ACABO
	call letrero		;c15b   ; lo escribe
	call espera_final		;c15e   ; 0,66 segundos
	call espera_final		;c161   ; 0,66 segundos
	call espera_final		;c164   ; 0,66 segundos
	call cierra_cuadro		;c167   ; cierra el cuadro
	jp menu		;c16a   ; al menu

; ----------------------------------------------------------------------
; DATOS txt_se_acabo: SE ACABO
;   0xc16d..0xc179  (12 bytes)
DATA_txt_se_acabo:
	defb 00ch,00ah,001h	; c16d
	defb 053h,045h,020h,041h,043h,041h,042h,04fh,00dh	; c170  SE ACABO.

; ----------------------------------------------------------------------
; DATOS txt_fracasado: LA MISION HA FRACASADO
;   0xc179..0xc193  (26 bytes)
DATA_txt_fracasado:
	defb 005h,006h,001h	; c179
	defb 04ch,041h,020h,04dh,049h,053h,049h,04fh,04eh,020h,048h,041h,020h,046h,052h,041h,043h,041h,053h,041h,044h,04fh,00dh	; c17c  LA MISION HA FRACASADO.

; ======================================================================
; CODIGO 0xc193..0xc1cd  (58 bytes)
; ======================================================================


espera_final:		; El cp de mas la hace un poco mas larga que 0x924F
	ld bc,0ffffh		;c193
espera_final_1:
	dec bc			;c196
	ld a,b			;c197
	or c			;c198
	cp 000h		;c199
	jp nz,espera_final_1		;c19b
	ret			;c19e
gana:		; Ha salido del cuarto sector
	call suena_final		;c19f
	call cierra_cuadro		;c1a2   ; cierra el cuadro
	ld hl,0c1cdh		;c1a5   ; LO CONSEGUISTE
	call letrero		;c1a8   ; lo escribe
	call espera_final		;c1ab   ; 0,66 segundos
	call mira_record		;c1ae   ; pasa los puntos al record
	call espera_final		;c1b1   ; 0,66 segundos
	call cierra_cuadro		;c1b4   ; cierra el cuadro
	call letreros_del_final		;c1b7   ; los seis letreros
gana_1:
	call espera_tecla		;c1ba   ; espera una tecla
	call una_sola		;c1bd   ; una tecla
	and a			;c1c0
	jp nz,gana_1		;c1c1
	call suena_pieza		;c1c4   ; suena
	call cierra_cuadro		;c1c7   ; cierra el cuadro
	jp menu		;c1ca   ; al menu

; ----------------------------------------------------------------------
; DATOS txt_conseguiste: LO CONSEGUISTE
;   0xc1cd..0xc1df  (18 bytes)
DATA_txt_conseguiste:
	defb 009h,008h,001h	; c1cd
	defb 04ch,04fh,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,053h,054h,045h,00dh	; c1d0  LO CONSEGUISTE.

; ======================================================================
; CODIGO 0xc1df..0xc20f  (48 bytes)
; ======================================================================


letreros_del_final:
	call espera_final		;c1df   ; 0,66 segundos
	ld a,005h		;c1e2   ; la sala vacia de 0xA1B3
	ld (073b4h),a		;c1e4   ; guarda la sala
	call monta_sala		;c1e7   ; monta la sala y la pinta
	ld hl,0c20fh		;c1ea   ; HAS ACABADO
	call letrero		;c1ed   ; lo escribe
	ld hl,0c21fh		;c1f0   ; TU MISION CON EXITO
	call letrero		;c1f3   ; lo escribe
	ld hl,0c237h		;c1f6   ; NO HAY MEDALLAS
	call letrero		;c1f9   ; lo escribe
	ld hl,0c24bh		;c1fc   ; NI FELICITACIONES
	call letrero		;c1ff   ; lo escribe
	ld hl,0c261h		;c202   ; SIGUES CON VIDA
	call letrero		;c205   ; lo escribe
	ld hl,0c275h		;c208   ; ESE ES EL PREMIO
	call letrero		;c20b   ; lo escribe
	ret			;c20e

; ----------------------------------------------------------------------
; DATOS txt_final_1: HAS  ACABADO
;   0xc20f..0xc21f  (16 bytes)
DATA_txt_final_1:
	defb 00ah,003h,002h	; c20f
	defb 048h,041h,053h,020h,020h,041h,043h,041h,042h,041h,044h,04fh,00dh	; c212  HAS  ACABADO.

; ----------------------------------------------------------------------
; DATOS txt_final_2: TU MISION  CON EXITO
;   0xc21f..0xc237  (24 bytes)
DATA_txt_final_2:
	defb 006h,005h,002h	; c21f
	defb 054h,055h,020h,04dh,049h,053h,049h,04fh,04eh,020h,020h,043h,04fh,04eh,020h,045h,058h,049h,054h,04fh,00dh	; c222  TU MISION  CON EXITO.

; ----------------------------------------------------------------------
; DATOS txt_final_3: NO HAY  MEDALLAS
;   0xc237..0xc24b  (20 bytes)
DATA_txt_final_3:
	defb 008h,007h,002h	; c237
	defb 04eh,04fh,020h,048h,041h,059h,020h,020h,04dh,045h,044h,041h,04ch,04ch,041h,053h,00dh	; c23a  NO HAY  MEDALLAS.

; ----------------------------------------------------------------------
; DATOS txt_final_4: NI  FELICITACIONES
;   0xc24b..0xc261  (22 bytes)
DATA_txt_final_4:
	defb 007h,009h,002h	; c24b
	defb 04eh,049h,020h,020h,046h,045h,04ch,049h,043h,049h,054h,041h,043h,049h,04fh,04eh,045h,053h,00dh	; c24e  NI  FELICITACIONES.

; ----------------------------------------------------------------------
; DATOS txt_final_5: SIGUES  CON VIDA
;   0xc261..0xc275  (20 bytes)
DATA_txt_final_5:
	defb 008h,00ch,002h	; c261
	defb 053h,049h,047h,055h,045h,053h,020h,020h,043h,04fh,04eh,020h,056h,049h,044h,041h,00dh	; c264  SIGUES  CON VIDA.

; ----------------------------------------------------------------------
; DATOS txt_final_6: ESE ES EL PREMIO
;   0xc275..0xc289  (20 bytes)
DATA_txt_final_6:
	defb 008h,00eh,002h	; c275
	defb 045h,053h,045h,020h,045h,053h,020h,045h,04ch,020h,050h,052h,045h,04dh,049h,04fh,00dh	; c278  ESE ES EL PREMIO.

; ======================================================================
; CODIGO 0xc289..0xc318  (143 bytes)
; ======================================================================


calma:
	call suena_muerte		;c289
	ld a,01eh		;c28c   ; 30 vueltas: 1,8 segundos
	ld (07453h),a		;c28e   ; guarda vueltas sin que salga ningun enemigo, despues de morir
	ret			;c291
pierde_vida:
	call cierra_cuadro		;c292   ; cierra el cuadro
	ld hl,07418h		;c295   ; la energia, una menos: la barra se vuelve a contar entera
	dec (hl)			;c298
	call pinta_vidas		;c299
	call llena_barra_1		;c29c
	call monta_sala		;c29f   ; monta la sala y la pinta
	ret			;c2a2   ; la sala
protecciones:		; Mientras duran, los dos dibujos del marco cambian de color
	ld a,(0745bh)		;c2a3   ; lo que queda de proteccion contra los voladores
	and a			;c2a6
	jp z,proteccion_1_apagada		;c2a7   ; se ha acabado
	dec a			;c2aa
	ld (0745bh),a		;c2ab   ; una vuelta menos
	and 00fh		;c2ae   ; 16 colores
	ld c,a			;c2b0
	ld b,000h		;c2b1
	ld hl,0c318h		;c2b3
	add hl,bc			;c2b6   ; el color
	ld e,(hl)			;c2b7   ; el color
	ld hl,03230h		;c2b8
	call dos_casillas		;c2bb   ; el dibujo de la izquierda
	jp proteccion_1_apagada_1		;c2be
dos_casillas:		; Dos filas de dos casillas del color E
	di			;c2c1
	ld a,l			;c2c2
	out (099h),a		;c2c3   ; el byte bajo de la direccion de la VRAM
	ld a,h			;c2c5
	or 040h		;c2c6   ; bit 6: para escribir
	out (099h),a		;c2c8   ; el byte alto de la direccion
	ld b,010h		;c2ca
dos_casillas_1:
	ld a,e			;c2cc   ; dos casillas
	out (098h),a		;c2cd   ; a la VRAM
	nop			;c2cf
	djnz dos_casillas_1		;c2d0
	inc h			;c2d2   ; la fila de debajo
	ld b,010h		;c2d3
	ld a,l			;c2d5
	out (099h),a		;c2d6   ; el byte bajo de la direccion de la VRAM
	ld a,h			;c2d8
	or 040h		;c2d9   ; bit 6: para escribir
	out (099h),a		;c2db   ; el byte alto de la direccion
dos_casillas_2:
	ld a,e			;c2dd
	out (098h),a		;c2de   ; a la VRAM
	nop			;c2e0
	djnz dos_casillas_2		;c2e1
	ei			;c2e3
	ret			;c2e4
proteccion_1_apagada:
	ld (0745bh),a		;c2e5   ; guarda lo que queda de proteccion contra los voladores
	ld hl,03230h		;c2e8
	ld e,041h		;c2eb   ; azul sobre negro
	call dos_casillas		;c2ed   ; el dibujo de la izquierda
proteccion_1_apagada_1:
	ld a,(0745ah)		;c2f0   ; la otra
	and a			;c2f3
	jp z,proteccion_2_apagada		;c2f4
	dec a			;c2f7   ; una vuelta menos
	ld (0745ah),a		;c2f8   ; guarda lo que queda de proteccion contra todos los enemigos y sus balas
	and 00fh		;c2fb   ; sin los cuatro bits de lo que se coge
	ld c,a			;c2fd
	ld b,000h		;c2fe
	ld hl,0c318h		;c300
	add hl,bc			;c303   ; el color
	ld e,(hl)			;c304
	ld hl,032d0h		;c305
	call dos_casillas		;c308   ; el dibujo de la derecha
	ret			;c30b
proteccion_2_apagada:
	ld (0745ah),a		;c30c   ; guarda lo que queda de proteccion contra todos los enemigos y sus balas
	ld hl,032d0h		;c30f
	ld e,041h		;c312   ; azul sobre negro
	call dos_casillas		;c314   ; el dibujo de la derecha
	ret			;c317

; ----------------------------------------------------------------------
; DATOS parpadeo: Los colores de las protecciones, uno por vuelta
;   0xc318..0xc328  (16 bytes)
DATA_parpadeo:
	defb 0f1h,0b1h,051h,021h,0d1h,081h,041h,011h,041h,081h,0d1h,021h,051h,0b1h,0e1h,0f1h	; c318  ..Q!..A.A..!Q...

; ======================================================================
; CODIGO 0xc328..0xc35f  (55 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENTRE SECTORES =====
; ----------------------------------------------------------------------
fin_de_sector:
	call suena_sector		;c328   ; suena
	call cierra_cuadro		;c32b   ; cierra el cuadro
	call bonos		;c32e   ; los puntos por la energia que queda
	call cierra_cuadro		;c331   ; cierra el cuadro
	call monta_sala		;c334   ; y la sala nueva
	ret			;c337
rotulo_sector_2:
	ld hl,0c35fh		;c338
	call letrero		;c33b   ; lo escribe
	call espera_tres		;c33e   ; segundo y medio
	call monta_sala		;c341   ; monta la sala y la pinta
	ret			;c344
rotulo_sector_3:
	ld hl,0c36bh		;c345
	call letrero		;c348   ; lo escribe
	call espera_tres		;c34b   ; segundo y medio
	call monta_sala		;c34e   ; monta la sala y la pinta
	ret			;c351
rotulo_sector_4:
	ld hl,0c377h		;c352
	call letrero		;c355   ; lo escribe
	call espera_tres		;c358   ; segundo y medio
	call monta_sala		;c35b   ; monta la sala y la pinta
	ret			;c35e

; ----------------------------------------------------------------------
; DATOS txt_sector_2: SECTOR 2
;   0xc35f..0xc36b  (12 bytes)
DATA_txt_sector_2:
	defb 00ch,008h,003h	; c35f
	defb 053h,045h,043h,054h,04fh,052h,020h,032h,00dh	; c362  SECTOR 2.

; ----------------------------------------------------------------------
; DATOS txt_sector_3: SECTOR 3
;   0xc36b..0xc377  (12 bytes)
DATA_txt_sector_3:
	defb 00ch,004h,003h	; c36b
	defb 053h,045h,043h,054h,04fh,052h,020h,033h,00dh	; c36e  SECTOR 3.

; ----------------------------------------------------------------------
; DATOS txt_sector_4: SECTOR 4
;   0xc377..0xc383  (12 bytes)
DATA_txt_sector_4:
	defb 00ch,008h,003h	; c377
	defb 053h,045h,043h,054h,04fh,052h,020h,034h,00dh	; c37a  SECTOR 4.

; ======================================================================
; CODIGO 0xc383..0xc3c5  (66 bytes)
; ======================================================================


espera_tres:		; Tres veces 0,51 segundos
	call espera_medio_2		;c383
	call espera_medio_2		;c386
	call espera_medio_2		;c389
	ret			;c38c
espera_medio_2:
	ld bc,0ffffh		;c38d
espera_medio_2_1:
	dec bc			;c390
	ld a,b			;c391
	or c			;c392
	jp nz,espera_medio_2_1		;c393
	ret			;c396
una_vida_mas:
	ld a,(07417h)		;c397   ; las vidas
	inc a			;c39a
	ld (07417h),a		;c39b   ; guarda las vidas
	call pinta_vidas		;c39e
	ret			;c3a1
suena_objeto:		; Las cinco que siguen son iguales: el mismo sonido que el primer disparo
	ld hl,07530h		;c3a2
	ld (09437h),hl		;c3a5   ; guarda por donde va el canal A
	ret			;c3a8
suena_muerte:
	ld hl,07530h		;c3a9
	ld (09437h),hl		;c3ac   ; guarda por donde va el canal A
	ret			;c3af
suena_pieza:
	ld hl,07530h		;c3b0
	ld (09437h),hl		;c3b3   ; guarda por donde va el canal A
	ret			;c3b6
suena_final:
	ld hl,07530h		;c3b7
	ld (09437h),hl		;c3ba   ; guarda por donde va el canal A
	ret			;c3bd
suena_sector:
	ld hl,07530h		;c3be
	ld (09437h),hl		;c3c1   ; guarda por donde va el canal A
	ret			;c3c4

; ----------------------------------------------------------------------
; DATOS vacio_c3c5: Ceros
;   0xc3c5..0xc418  (83 bytes)
DATA_vacio_c3c5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c405  ................
	defb 000h,000h,000h	; c415

; ======================================================================
; CODIGO 0xc418..0xc4e7  (207 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS ARMAS =====
; ----------------------------------------------------------------------
pinta_armas:		; Apaga los adornos del arma de antes y enciende los de la de ahora
	ld a,(0745eh)		;c418   ; el arma de antes
	cp 005h		;c41b
	jp z,apaga_magnum		;c41d   ; de la MAGNUM se vuelve apagandola
	call adornos_del_arma		;c420   ; donde estan los suyos
	call apaga_adornos		;c423   ; los apaga
	ld a,(0745dh)		;c426   ; el arma: 1 a 4; 5, la MAGNUM
	cp 005h		;c429
	jp z,pinta_magnum		;c42b
	call adornos_del_arma		;c42e
	call enciende_adornos		;c431   ; los enciende
	ret			;c434
pinta_magnum:
	ld hl,032a8h		;c435   ; fila 18, columna 21
	ld a,031h		;c438   ; cuatro casillas verdes
	call casilla_mas		;c43a   ; una casilla
	ld a,031h		;c43d
	call casilla_mas		;c43f   ; una casilla
	ld a,031h		;c442
	call casilla_mas		;c444   ; una casilla
	ld a,031h		;c447
	call casilla_mas		;c449   ; una casilla
	ld hl,033a8h		;c44c   ; y cuatro azules debajo
	ld a,051h		;c44f
	call casilla_mas		;c451   ; una casilla
	ld a,051h		;c454
	call casilla_mas		;c456   ; una casilla
	ld a,051h		;c459
	call casilla_mas		;c45b   ; una casilla
	ld a,051h		;c45e
	call casilla_mas		;c460   ; una casilla
	ret			;c463
casilla_mas:		; Una casilla del color A y pasa a la de al lado
	di			;c464
	ex af,af'			;c465
	ld a,l			;c466
	out (099h),a		;c467   ; el byte bajo de la direccion de la VRAM
	ld a,h			;c469
	or 040h		;c46a   ; bit 6: para escribir
	out (099h),a		;c46c   ; el byte alto de la direccion
	ex af,af'			;c46e
	ld b,008h		;c46f
casilla_mas_1:
	out (098h),a		;c471   ; un byte cada 36 ciclos
	nop			;c473
	nop			;c474
	djnz casilla_mas_1		;c475
	ld de,00008h		;c477
	add hl,de			;c47a
	ei			;c47b
	ret			;c47c
apaga_magnum:
	ld hl,032a8h		;c47d
	ld a,011h		;c480
	call casilla_mas		;c482   ; una casilla
	call casilla_mas		;c485   ; una casilla
	call casilla_mas		;c488   ; una casilla
	call casilla_mas		;c48b   ; una casilla
	ld hl,033a8h		;c48e
	call casilla_mas		;c491   ; una casilla
	call casilla_mas		;c494   ; una casilla
	call casilla_mas		;c497   ; una casilla
	call casilla_mas		;c49a   ; una casilla
	ret			;c49d
adornos_del_arma:		; HL = donde estan en la VRAM los del arma A
	ld hl,0c4e7h		;c49e
	dec a			;c4a1
	sla a		;c4a2   ; dos bytes por arma
	ld c,a			;c4a4
	ld b,000h		;c4a5
	add hl,bc			;c4a7
	ld e,(hl)			;c4a8   ; su direccion
	inc hl			;c4a9
	ld d,(hl)			;c4aa
	ex de,hl			;c4ab
	ret			;c4ac
apaga_adornos:
	ld a,011h		;c4ad   ; negro sobre negro
	push hl			;c4af
	call casilla_mas		;c4b0   ; una casilla
	call casilla_mas		;c4b3   ; una casilla
	call casilla_mas		;c4b6   ; una casilla
	pop hl			;c4b9
	inc h			;c4ba   ; la fila de debajo
	call casilla_mas		;c4bb   ; tres casillas arriba y tres abajo
	call casilla_mas		;c4be   ; una casilla
	call casilla_mas		;c4c1   ; una casilla
	ret			;c4c4
enciende_adornos:
	ld a,071h		;c4c5   ; celeste
	push hl			;c4c7
	call casilla_mas		;c4c8   ; una casilla
	ld a,071h		;c4cb
	call casilla_mas		;c4cd   ; una casilla
	ld a,071h		;c4d0
	call casilla_mas		;c4d2   ; una casilla
	pop hl			;c4d5
	inc h			;c4d6   ; la fila de debajo
	ld a,0b1h		;c4d7   ; amarillo
	call casilla_mas		;c4d9   ; una casilla
	ld a,0b1h		;c4dc
	call casilla_mas		;c4de   ; una casilla
	ld a,0b1h		;c4e1
	call casilla_mas		;c4e3   ; una casilla
	ret			;c4e6

; ----------------------------------------------------------------------
; DATOS sitio_de_adornos: Los adornos de las cuatro armas, en la tabla de
;   colores: columnas 9, 12, 15 y 18 de la fila 18
;   0xc4e7..0xc4ef  (8 bytes)
DATA_sitio_de_adornos:
	defw 03248h	; c4e7
	defw 03260h	; c4e9
	defw 03278h	; c4eb
	defw 03290h	; c4ed

; ======================================================================
; CODIGO 0xc4ef..0xc76d  (638 bytes)
; ======================================================================


pon_arma:		; Cuantos disparos a la vez, hasta donde llegan y que dibujo llevan
	ld a,(0745dh)		;c4ef   ; el arma: 1 a 4; 5, la MAGNUM
	cp 001h		;c4f2
	jp nz,pon_arma_1		;c4f4
	ld (07410h),a		;c4f7   ; uno
	ld a,00ah		;c4fa   ; 10 pasos: 80 puntos
	ld (0740fh),a		;c4fc   ; guarda hasta donde llega el disparo, en pasos de 8 puntos
	ld hl,04040h		;c4ff   ; la letra (
	ld (07411h),hl		;c502   ; guarda el dibujo del disparo
	ret			;c505
pon_arma_1:
	cp 002h		;c506
	jp nz,pon_arma_2		;c508
	ld (07410h),a		;c50b   ; dos
	ld a,00ch		;c50e   ; 12 pasos
	ld (0740fh),a		;c510   ; guarda hasta donde llega el disparo, en pasos de 8 puntos
	ld hl,04048h		;c513   ; la )
	ld (07411h),hl		;c516   ; guarda el dibujo del disparo
	ret			;c519
pon_arma_2:
	cp 003h		;c51a
	jp nz,pon_arma_3		;c51c
	ld (07410h),a		;c51f   ; tres
	ld a,00eh		;c522   ; 14 pasos
	ld (0740fh),a		;c524   ; guarda hasta donde llega el disparo, en pasos de 8 puntos
	ld hl,04050h		;c527   ; la *
	ld (07411h),hl		;c52a   ; guarda el dibujo del disparo
	ret			;c52d
pon_arma_3:
	cp 004h		;c52e
	jp nz,pon_arma_4		;c530
	ld (07410h),a		;c533   ; cuatro
	ld a,010h		;c536   ; 16 pasos
	ld (0740fh),a		;c538   ; guarda hasta donde llega el disparo, en pasos de 8 puntos
	ld hl,04058h		;c53b   ; la +
	ld (07411h),hl		;c53e   ; guarda el dibujo del disparo
	ret			;c541
pon_arma_4:
	cp 005h		;c542
	ret nz			;c544
	ld a,004h		;c545   ; la MAGNUM: cuatro
	ld (07410h),a		;c547   ; guarda cuantos disparos puede haber a la vez
	ld a,018h		;c54a   ; 24 pasos: 192 puntos
	ld (0740fh),a		;c54c   ; guarda hasta donde llega el disparo, en pasos de 8 puntos
	ld hl,04058h		;c54f   ; el mismo dibujo que la cuarta
	ld (07411h),hl		;c552   ; guarda el dibujo del disparo
	ret			;c555

; ----------------------------------------------------------------------
; ===== LOS PUNTOS =====
; ----------------------------------------------------------------------
puntos:		; A, el estado de quien ha caido
	cp 002h		;c556   ; un andante
	jp z,puntos_andante		;c558
	cp 003h		;c55b
	jp z,puntos_andante		;c55d
	cp 004h		;c560   ; un volador
	jp z,puntos_volador		;c562
	cp 00bh		;c565   ; el jefe
	jp z,puntos_jefe		;c567
	ret			;c56a   ; de una bala o un estallido no se dan puntos
puntos_andante:
	ld a,001h		;c56b   ; un 1 en las decenas; en pantalla, 1000
	ld (07432h),a		;c56d   ; guarda lo que se suma a las decenas
	xor a			;c570
	ld (07430h),a		;c571   ; guarda lo que se suma a los millares
	ld (07431h),a		;c574   ; guarda lo que se suma a las centenas
	ld (07433h),a		;c577   ; guarda lo que se suma a las unidades
	call suma_puntos		;c57a   ; los suma
	jp suena_andante		;c57d   ; su sonido
puntos_volador:
	ld a,005h		;c580   ; un 5 en las unidades; en pantalla, 500
	ld (07433h),a		;c582   ; guarda lo que se suma a las unidades
	xor a			;c585
	ld (07432h),a		;c586   ; guarda lo que se suma a las decenas
	ld (07431h),a		;c589   ; guarda lo que se suma a las centenas
	ld (07430h),a		;c58c   ; guarda lo que se suma a los millares
	call suma_puntos		;c58f   ; los suma
	jp suena_volador		;c592   ; su sonido
puntos_jefe:
	ld a,(073b4h)		;c595   ; cual de los tres
	cp 08fh		;c598
	jp nz,puntos_jefe_1		;c59a
	call puntos_jefe_3		;c59d   ; los del jefe del sector 3
	ld a,001h		;c5a0   ; el jefe del sector 3
	ld (07455h),a		;c5a2   ; apunta que ha caido
	jp puntos_jefe_6		;c5a5   ; con su sonido
puntos_jefe_1:
	cp 0b2h		;c5a8
	jp nz,puntos_jefe_5		;c5aa
	call puntos_jefe_2		;c5ad   ; los puntos del jefe del sector 2
	ld a,001h		;c5b0   ; el del sector 2
	ld (07454h),a		;c5b2   ; guarda 1: ha caido el jefe del sector 2
	jp puntos_jefe_6		;c5b5
puntos_jefe_5:
	cp 0c2h		;c5b8
	jp nz,puntos_jefe_6		;c5ba
	call puntos_jefe_4		;c5bd   ; los del jefe del sector 4
	ld a,001h		;c5c0   ; el del sector 4
	ld (07456h),a		;c5c2   ; guarda 1: ha caido el jefe del sector 4
puntos_jefe_6:
	ld a,0ffh		;c5c5   ; ya no sale nada mas en esta sala
	ld (073ech),a		;c5c7   ; guarda que sale: 0, voladores; 1, andantes; 2, de los dos; 3, el jefe; 0xFF, nada
	ret			;c5ca   ; vuelve
puntos_jefe_2:
	ld a,001h		;c5cb   ; 100: en pantalla, 10000
	ld (07431h),a		;c5cd   ; guarda lo que se suma a las centenas
	xor a			;c5d0
	ld (07430h),a		;c5d1   ; guarda lo que se suma a los millares
	ld (07432h),a		;c5d4   ; guarda lo que se suma a las decenas
	ld (07433h),a		;c5d7   ; guarda lo que se suma a las unidades
	call suma_puntos		;c5da   ; los suma
	jp suena_jefe		;c5dd
puntos_jefe_3:
	ld a,001h		;c5e0   ; 150: en pantalla, 15000
	ld (07431h),a		;c5e2   ; guarda lo que se suma a las centenas
	ld a,005h		;c5e5
	ld (07432h),a		;c5e7   ; guarda lo que se suma a las decenas
	xor a			;c5ea
	ld (07433h),a		;c5eb   ; guarda lo que se suma a las unidades
	ld (07430h),a		;c5ee   ; guarda lo que se suma a los millares
	call suma_puntos		;c5f1   ; los suma
	jp suena_jefe		;c5f4
puntos_jefe_4:
	ld a,002h		;c5f7   ; 200: en pantalla, 20000
	ld (07431h),a		;c5f9   ; guarda lo que se suma a las centenas
	xor a			;c5fc
	ld (07430h),a		;c5fd   ; guarda lo que se suma a los millares
	ld (07432h),a		;c600   ; guarda lo que se suma a las decenas
	ld (07433h),a		;c603   ; guarda lo que se suma a las unidades
	call suma_puntos		;c606   ; los suma
	jp suena_jefe		;c609
suma_puntos:		; Cifra a cifra, con lo que se lleva
	ld a,(0742fh)		;c60c   ; las unidades
	ld c,a			;c60f
	ld a,(07433h)		;c610   ; lo que se suma a las unidades
	add a,c			;c613   ; pasa de nueve?
	ld c,a			;c614
	sub 00ah		;c615
	jp c,suma_puntos_1		;c617
	ld (0742fh),a		;c61a   ; guarda los puntos, cifra de las unidades
	ld a,(07432h)		;c61d   ; me llevo una
	inc a			;c620
	ld (07432h),a		;c621   ; guarda lo que se suma a las decenas
	jp suma_puntos_2		;c624
suma_puntos_1:
	ld a,c			;c627
	ld (0742fh),a		;c628   ; guarda los puntos, cifra de las unidades
suma_puntos_2:
	ld a,(0742eh)		;c62b   ; las decenas
	ld c,a			;c62e
	ld a,(07432h)		;c62f   ; lo que se suma a las decenas
	add a,c			;c632
	ld c,a			;c633
	sub 00ah		;c634
	jp c,suma_puntos_3		;c636
	ld (0742eh),a		;c639   ; guarda los puntos, cifra de las decenas
	ld a,(07431h)		;c63c   ; lo que se suma a las centenas
	inc a			;c63f   ; me llevo una
	ld (07431h),a		;c640   ; me llevo una
	jp suma_puntos_4		;c643
suma_puntos_3:
	ld a,c			;c646
	ld (0742eh),a		;c647   ; guarda los puntos, cifra de las decenas
suma_puntos_4:
	ld a,(0742dh)		;c64a   ; las centenas
	ld c,a			;c64d
	ld a,(07431h)		;c64e   ; lo que se suma a las centenas
	add a,c			;c651
	ld c,a			;c652
	sub 00ah		;c653
	jp c,suma_puntos_5		;c655
	ld (0742dh),a		;c658   ; guarda los puntos, cifra de las centenas
	ld a,(07430h)		;c65b   ; lo que se suma a los millares
	inc a			;c65e
	ld (07430h),a		;c65f   ; me llevo una
	jp suma_puntos_6		;c662
suma_puntos_5:
	ld a,c			;c665
	ld (0742dh),a		;c666   ; guarda los puntos, cifra de las centenas
suma_puntos_6:
	ld a,(0742ch)		;c669   ; los millares
	ld c,a			;c66c
	ld a,(07430h)		;c66d   ; lo que se suma a los millares
	add a,c			;c670
	ld c,a			;c671
	sub 00ah		;c672
	jp c,suma_puntos_7		;c674
	xor a			;c677   ; da la vuelta: todo a cero
	ld (0742ch),a		;c678   ; guarda los puntos, cifra de los millares
	ld (0742dh),a		;c67b   ; guarda los puntos, cifra de las centenas
	ld (0742eh),a		;c67e   ; guarda los puntos, cifra de las decenas
	ld (0742fh),a		;c681   ; guarda los puntos, cifra de las unidades
	jp suma_puntos_8		;c684
suma_puntos_7:
	ld a,c			;c687
	ld (0742ch),a		;c688   ; guarda los puntos, cifra de los millares
suma_puntos_8:
	ret			;c68b

; ----------------------------------------------------------------------
; ===== EL RECORD =====
; ----------------------------------------------------------------------
rueda_cifra:		; Pasa una cifra de los puntos al record, girando las dos: la cifra mas 20 pasos
	ld a,(hl)			;c68c
	add a,014h		;c68d   ; la cifra mas veinte pasos
	ld b,a			;c68f
rueda_cifra_1:
	push hl			;c690   ; las dos cifras
	push de			;c691
	push bc			;c692
	halt			;c693
	call rueda_paso		;c694
	ld a,(07427h)		;c697   ; un byte que llega a E y nadie usa
	ld c,a			;c69a
	ld a,(07428h)		;c69b   ; un byte que llega a C y nadie usa
	ld e,a			;c69e
	call suena_cifra		;c69f
	pop bc			;c6a2
	pop de			;c6a3
	pop hl			;c6a4
	djnz rueda_cifra_1		;c6a5   ; las cifras que hagan falta
	ret			;c6a7
rueda_paso:
	push de			;c6a8
	halt			;c6a9
	ld a,(hl)			;c6aa
	dec a			;c6ab   ; una menos
	jp p,rueda_paso_1		;c6ac
	ld a,009h		;c6af   ; de 0 a 9
rueda_paso_1:
	ld (hl),a			;c6b1
	add a,030h		;c6b2
	call dibujo_de_letra		;c6b4   ; su dibujo
	ld (07423h),de		;c6b7   ; su dibujo
	pop de			;c6bb
	ld a,(de)			;c6bc
	inc a			;c6bd   ; una mas
	cp 00ah		;c6be   ; de 9 a 0
	jp nz,rueda_paso_2		;c6c0
	xor a			;c6c3   ; pasa de nueve: cero
rueda_paso_2:
	ld (de),a			;c6c4
	add a,030h		;c6c5
	call dibujo_de_letra		;c6c7   ; su dibujo
	ld hl,(07425h)		;c6ca   ; donde se pinta la cifra del record
	call pinta_las_dos		;c6cd   ; las pinta
	ret			;c6d0
pinta_las_dos:
	call pinta_cifra		;c6d1   ; la pinta
	ld hl,(07421h)		;c6d4   ; la de los puntos
	ld de,(07423h)		;c6d7   ; el dibujo de esa cifra
	call pinta_cifra		;c6db   ; la pinta
	ret			;c6de
pinta_puntos:		; Las cuatro cifras que cambian; los dos ceros de detras son del marco
	ld a,(0742ch)		;c6df   ; los millares
	add a,030h		;c6e2
	call dibujo_de_letra		;c6e4   ; su dibujo
	ld hl,00030h		;c6e7   ; columna 6
	call pinta_cifra		;c6ea   ; la pinta
	ld a,(0742dh)		;c6ed   ; las centenas
	add a,030h		;c6f0
	call dibujo_de_letra		;c6f2   ; su dibujo
	ld hl,00038h		;c6f5
	call pinta_cifra		;c6f8   ; la pinta
	ld a,(0742eh)		;c6fb   ; las decenas
	add a,030h		;c6fe
	call dibujo_de_letra		;c700   ; su dibujo
	ld hl,00040h		;c703
	call pinta_cifra		;c706   ; la pinta
	ld a,(0742fh)		;c709   ; las unidades
	add a,030h		;c70c
	call dibujo_de_letra		;c70e   ; su dibujo
	ld hl,00048h		;c711
	call pinta_cifra		;c714   ; la pinta
	ret			;c717
pinta_cifra:
	di			;c718
	ld a,l			;c719
	out (099h),a		;c71a   ; el byte bajo de la direccion de la VRAM
	ld a,h			;c71c
	or 040h		;c71d   ; bit 6: para escribir
	out (099h),a		;c71f   ; el byte alto
	ld b,008h		;c721
pinta_cifra_1:
	ld a,(de)			;c723   ; ocho lineas
	out (098h),a		;c724   ; a la VRAM
	nop			;c726
	inc de			;c727
	djnz pinta_cifra_1		;c728
	ei			;c72a
	ret			;c72b
bonos:		; BONOS: un punto por cada uno de energia que quede
	ld hl,0c76dh		;c72c
	call letrero		;c72f   ; lo escribe
	call espera_uno_2		;c732
bonos_1:
	halt			;c735   ; una interrupcion por punto
	ld a,001h		;c736   ; uno en las unidades; en pantalla, 100
	ld (07433h),a		;c738   ; guarda lo que se suma a las unidades
	xor a			;c73b
	ld (07432h),a		;c73c   ; guarda lo que se suma a las decenas
	ld (07431h),a		;c73f   ; guarda lo que se suma a las centenas
	ld (07430h),a		;c742   ; nada en las demas
	call suma_puntos		;c745   ; los suma
	call pinta_puntos		;c748   ; las pinta
	ld a,(07418h)		;c74b   ; lo que queda de energia
	ld e,a			;c74e   ; con C y E listos para un sonido que no los mira
	add a,023h		;c74f
	ld c,a			;c751
	call suena_cifra		;c752   ; suena
	ld a,(07418h)		;c755   ; la energia: 88 puntos, uno por cada punto de la barra
	dec a			;c758   ; un punto menos
	and a			;c759
	jp z,bonos_2		;c75a   ; se acabo la cuenta
	ld (07418h),a		;c75d   ; y baja la barra
	call barra_menos		;c760   ; en la barra
	jp bonos_1		;c763   ; el siguiente
bonos_2:
	call espera_uno_2		;c766
	call llena_barra_1		;c769   ; la vuelve a llenar
	ret			;c76c

; ----------------------------------------------------------------------
; DATOS txt_bonos: BONOS
;   0xc76d..0xc776  (9 bytes)
DATA_txt_bonos:
	defb 00dh,008h,003h	; c76d
	defb 042h,04fh,04eh,04fh,053h,00dh	; c770

; ======================================================================
; CODIGO 0xc776..0xc89f  (297 bytes)
; ======================================================================


mira_record:		; Compara cifra a cifra
	ld a,(07434h)		;c776   ; los millares
	ld c,a			;c779
	ld a,(0742ch)		;c77a   ; los puntos, cifra de los millares
	cp c			;c77d
	ret c			;c77e   ; menos: no hay record
	jp nz,pon_record		;c77f   ; mas: si
	ld a,(07435h)		;c782   ; las centenas
	ld c,a			;c785
	ld a,(0742dh)		;c786   ; los puntos, cifra de las centenas
	cp c			;c789
	ret c			;c78a
	jp nz,pon_record		;c78b
	ld a,(07436h)		;c78e   ; el record, cifra de las decenas
	ld c,a			;c791
	ld a,(0742eh)		;c792   ; las decenas
	cp c			;c795
	ret c			;c796
	jp nz,pon_record		;c797
	ld a,(07437h)		;c79a   ; el record, cifra de las unidades
	ld c,a			;c79d
	ld a,(0742fh)		;c79e   ; las unidades
	cp c			;c7a1
	ret c			;c7a2
	jp nz,pon_record		;c7a3
	ret			;c7a6   ; iguales
pon_record:
	xor a			;c7a7   ; el record, a cero
	ld (07434h),a		;c7a8   ; guarda el record, cifra de los millares
	ld (07435h),a		;c7ab   ; guarda el record, cifra de las centenas
	ld (07436h),a		;c7ae   ; guarda el record, cifra de las decenas
	ld (07437h),a		;c7b1   ; guarda el record, cifra de las unidades
	ld a,064h		;c7b4
	ld (07427h),a		;c7b6   ; guarda un byte que llega a E y nadie usa
	ld a,032h		;c7b9
	ld (07428h),a		;c7bb   ; guarda un byte que llega a C y nadie usa
	ld hl,00048h		;c7be   ; donde se pintan los puntos
	ld (07421h),hl		;c7c1   ; guarda donde se pinta la cifra de los puntos
	ld hl,000b8h		;c7c4   ; y donde el record
	ld (07425h),hl		;c7c7   ; guarda donde se pinta la cifra del record
	ld hl,0742fh		;c7ca   ; las unidades
	ld de,07437h		;c7cd   ; el record, cifra de las unidades
	call rueda_cifra		;c7d0   ; las rueda
	ld a,05fh		;c7d3
	ld (07427h),a		;c7d5   ; guarda un byte que llega a E y nadie usa
	ld a,02dh		;c7d8
	ld (07428h),a		;c7da   ; guarda un byte que llega a C y nadie usa
	ld hl,00040h		;c7dd
	ld (07421h),hl		;c7e0   ; guarda donde se pinta la cifra de los puntos
	ld hl,000b0h		;c7e3
	ld (07425h),hl		;c7e6   ; guarda donde se pinta la cifra del record
	ld hl,0742eh		;c7e9   ; las decenas
	ld de,07436h		;c7ec   ; el record, cifra de las decenas
	call rueda_cifra		;c7ef   ; las rueda
	ld a,05ah		;c7f2
	ld (07427h),a		;c7f4   ; guarda un byte que llega a E y nadie usa
	ld a,028h		;c7f7
	ld (07428h),a		;c7f9   ; guarda un byte que llega a C y nadie usa
	ld hl,00038h		;c7fc
	ld (07421h),hl		;c7ff   ; guarda donde se pinta la cifra de los puntos
	ld hl,000a8h		;c802
	ld (07425h),hl		;c805   ; guarda donde se pinta la cifra del record
	ld hl,0742dh		;c808   ; las centenas
	ld de,07435h		;c80b   ; el record, cifra de las centenas
	call rueda_cifra		;c80e   ; las rueda
	ld a,055h		;c811
	ld (07427h),a		;c813   ; guarda un byte que llega a E y nadie usa
	ld a,023h		;c816
	ld (07428h),a		;c818   ; guarda un byte que llega a C y nadie usa
	ld hl,00030h		;c81b
	ld (07421h),hl		;c81e   ; guarda donde se pinta la cifra de los puntos
	ld hl,000a0h		;c821
	ld (07425h),hl		;c824   ; guarda donde se pinta la cifra del record
	ld hl,0742ch		;c827   ; los millares
	ld de,07434h		;c82a   ; el record, cifra de los millares
	call rueda_cifra		;c82d   ; las rueda
	ret			;c830
suena_cifra:		; El sonido del primer disparo; no hace caso de C y E
	ld hl,07530h		;c831
	ld (09437h),hl		;c834   ; guarda por donde va el canal A
	ret			;c837
espera_uno_2:
	push bc			;c838   ; dos veces 0,51 segundos
	push de			;c839
	ld b,002h		;c83a
espera_uno_2_1:
	ld de,0ffffh		;c83c   ; 65.535 vueltas
espera_uno_2_2:
	dec de			;c83f
	ld a,e			;c840
	or d			;c841
	jp nz,espera_uno_2_2		;c842
	djnz espera_uno_2_1		;c845
	pop de			;c847
	pop bc			;c848
	ret			;c849

; ----------------------------------------------------------------------
; ===== LA MAGNUM =====
; ----------------------------------------------------------------------
premio_magnum:		; Al salir del sector 3
	call suena_aviso		;c84a
	call cierra_cuadro		;c84d   ; cierra el cuadro
	call bonos		;c850   ; el letrero y la cuenta
	call cierra_cuadro		;c853   ; cierra el cuadro
	call ensenia_piezas		;c856   ; las tres piezas
	ld hl,0c89fh		;c859   ; YA TIENES EN TU PODER
	call letrero		;c85c   ; lo escribe
	ld hl,0c8b9h		;c85f   ; LA PODEROSA
	call letrero		;c862   ; lo escribe
	ld hl,0c8c9h		;c865   ; MSX MAGNUM
	call letrero		;c868   ; lo escribe
	call suena_aviso		;c86b
	call espera_uno_3		;c86e   ; un segundo
	call espera_uno_3		;c871   ; y otro
	ld hl,0c8d7h		;c874   ; A POR ELLOS
	call letrero		;c877   ; lo escribe
	call suena_aviso		;c87a
premio_magnum_1:
	call espera_tecla		;c87d   ; espera una tecla
	call una_sola		;c880   ; una tecla
	and a			;c883
	jp nz,premio_magnum_1		;c884   ; vale cualquiera
	call una_vida_mas		;c887   ; una vida mas
	call monta_sala		;c88a   ; la primera sala del sector 4
	ld a,(0745dh)		;c88d   ; el arma: 1 a 4; 5, la MAGNUM
	ld (0745eh),a		;c890   ; guarda el arma de antes
	ld a,005h		;c893
	ld (0745dh),a		;c895   ; el arma 5
	call pinta_armas		;c898   ; los adornos
	call pon_arma		;c89b   ; los disparos
	ret			;c89e

; ----------------------------------------------------------------------
; DATOS txt_magnum_1: YA TIENES  EN TU PODER
;   0xc89f..0xc8b9  (26 bytes)
DATA_txt_magnum_1:
	defb 005h,003h,001h	; c89f
	defb 059h,041h,020h,054h,049h,045h,04eh,045h,053h,020h,020h,045h,04eh,020h,054h,055h,020h,050h,04fh,044h,045h,052h,00dh	; c8a2  YA TIENES  EN TU PODER.

; ----------------------------------------------------------------------
; DATOS txt_magnum_2: LA  PODEROSA
;   0xc8b9..0xc8c9  (16 bytes)
DATA_txt_magnum_2:
	defb 00ah,005h,001h	; c8b9
	defb 04ch,041h,020h,020h,050h,04fh,044h,045h,052h,04fh,053h,041h,00dh	; c8bc  LA  PODEROSA.

; ----------------------------------------------------------------------
; DATOS txt_magnum_3: MSX MAGNUM
;   0xc8c9..0xc8d7  (14 bytes)
DATA_txt_magnum_3:
	defb 00bh,007h,002h	; c8c9
	defb 04dh,053h,058h,020h,04dh,041h,047h,04eh,055h,04dh,00dh	; c8cc  MSX MAGNUM.

; ----------------------------------------------------------------------
; DATOS txt_magnum_4: A  POR ELLOS
;   0xc8d7..0xc8ed  (22 bytes)
DATA_txt_magnum_4:
	defb 007h,00dh,002h	; c8d7
	defb 020h,020h,020h,041h,020h,020h,050h,04fh,052h,020h,045h,04ch,04ch,04fh,053h,020h,020h,020h,00dh	; c8da     A  POR ELLOS   .

; ======================================================================
; CODIGO 0xc8ed..0xc92d  (64 bytes)
; ======================================================================


ensenia_piezas:		; Las tres piezas, una detras de otra, en el centro del cuadro
	call borra_bufers		;c8ed   ; borra los bufers
	ld hl,0c92dh		;c8f0   ; la del sector 1
	call pinta_objeto		;c8f3   ; la pone
	ld a,00eh		;c8f6
	call vuelca_dibujo		;c8f8   ; el cuadro, a la pantalla
	call vuelca_colores		;c8fb   ; y los colores
	call suena_volador		;c8fe   ; suena
	call espera_uno_3		;c901
	ld hl,0c932h		;c904   ; la del sector 2
	call pinta_objeto		;c907   ; la pone
	ld a,00eh		;c90a
	call vuelca_dibujo		;c90c   ; el cuadro, a la pantalla
	call vuelca_colores		;c90f   ; y los colores
	call suena_volador		;c912
	call espera_uno_3		;c915
	ld hl,0c937h		;c918   ; la del sector 3
	call pinta_objeto		;c91b   ; la pone
	ld a,00eh		;c91e
	call vuelca_dibujo		;c920   ; el cuadro, a la pantalla
	call vuelca_colores		;c923   ; y los colores
	call suena_volador		;c926
	call espera_uno_3		;c929
	ret			;c92c

; ----------------------------------------------------------------------
; DATOS piezas_del_premio: Como los objetos: sala, columna, fila, tipo y
;   dibujo
;   0xc92d..0xc93c  (15 bytes)
DATA_piezas_del_premio:
	defb 000h,00dh,009h,080h,008h	; c92d
	defb 000h,00fh,009h,060h,006h	; c932
	defb 000h,011h,009h,040h,004h	; c937

; ======================================================================
; CODIGO 0xc93c..0xca7f  (323 bytes)
; ======================================================================


espera_uno_3:
	ld b,002h		;c93c   ; dos veces 0,51 segundos
espera_uno_3_1:
	ld de,0ffffh		;c93e
espera_uno_3_2:
	dec de			;c941
	ld a,d			;c942
	or e			;c943
	jp nz,espera_uno_3_2		;c944
	djnz espera_uno_3_1		;c947
	ret			;c949

; ----------------------------------------------------------------------
; ===== EL CARTEL DE LA SALIDA =====
; ----------------------------------------------------------------------
cartel_de_salida:		; En las salas por las que se sale de un sector se enciende un dibujo del marco
	ld a,(073b4h)		;c94a   ; la sala
	cp 014h		;c94d   ; la del sector 1
	jp z,cartel_encendido		;c94f
	cp 0b3h		;c952   ; la del 2
	jp z,cartel_encendido		;c954
	cp 090h		;c957   ; la del 3
	jp z,cartel_encendido		;c959
	cp 0c2h		;c95c   ; la del 4
	jp z,cartel_encendido		;c95e
	cp 05ah		;c961   ; y la sala 0x5A
	jp z,abre_hueco		;c963
	jp cartel_apagado		;c966
cartel_encendido:
	call pinta_cartel_encendido		;c969
	ret			;c96c
cartel_apagado:
	call pinta_cartel_apagado		;c96d
	ret			;c970
pinta_cartel_encendido:
	ld hl,035c8h		;c971   ; fila 21, columna 25
	push hl			;c974
	ld a,018h		;c975   ; negro sobre rojo
	call casilla_mas		;c977   ; una casilla
	ld a,0f8h		;c97a
	call casilla_mas		;c97c   ; una casilla
	pop hl			;c97f   ; la fila de debajo
	inc h			;c980
	ld a,018h		;c981
	call casilla_mas		;c983   ; una casilla
	ld a,018h		;c986
	call casilla_mas		;c988   ; una casilla
	ret			;c98b
pinta_cartel_apagado:
	ld hl,035c8h		;c98c
	push hl			;c98f
	ld a,011h		;c990   ; negro sobre negro
	call casilla_mas		;c992   ; una casilla
	ld a,0f1h		;c995
	call casilla_mas		;c997   ; una casilla
	pop hl			;c99a   ; la fila de debajo
	inc h			;c99b
	ld a,011h		;c99c
	call casilla_mas		;c99e   ; una casilla
	ld a,011h		;c9a1
	call casilla_mas		;c9a3   ; una casilla
	ret			;c9a6
abre_hueco:		; En la sala 0x5A quita la clase de diez casillas de la esquina: se puede pasar a traves del dibujo
	ld a,000h		;c9a7   ; sin tipo: se puede pasar
	ld hl,00000h		;c9a9
	ld (06ed6h),hl		;c9ac   ; cuatro casillas de la fila 2 del cuadro y luego tres filas mas
	ld (06ed6h),hl		;c9af
	ld (06ef6h),hl		;c9b2
	ld (06f16h),hl		;c9b5
	ld (06eb8h),a		;c9b8
	ld (06ed8h),a		;c9bb
	ld (06ef8h),a		;c9be
	ld (06f18h),a		;c9c1
	ret			;c9c4

; ----------------------------------------------------------------------
; Las tres que siguen no las llama nadie: un sonido por golpe en el canal B. El juego lo hace en 0xBDB0, en el canal C.
; ----------------------------------------------------------------------
suena_golpe_viejo:
	cp 002h		;c9c5
	jp z,suena_cola		;c9c7
	cp 003h		;c9ca
	jp z,suena_cola		;c9cc
	cp 004h		;c9cf
	jp z,suena_cola		;c9d1
	cp 00bh		;c9d4
	jp z,suena_golpe_jefe_viejo		;c9d6
	ret			;c9d9
suena_andante:
	ld hl,07677h		;c9da
	ld (09439h),hl		;c9dd   ; en el canal B: sin tono, solo el ruido (0x933B)
	ret			;c9e0
suena_volador:
	ld hl,07664h		;c9e1
	ld (09439h),hl		;c9e4   ; en el canal B
	ret			;c9e7
suena_aviso:
	ld hl,075b7h		;c9e8
	ld (09439h),hl		;c9eb   ; en el canal B
	ret			;c9ee
suena_jefe:
	ld hl,075ddh		;c9ef
	ld (09439h),hl		;c9f2   ; en el canal B
	ld hl,0761ah		;c9f5
	ld (0943bh),hl		;c9f8   ; y en el C
	ret			;c9fb
suena_cola:
	ld hl,07658h		;c9fc
	ld (09439h),hl		;c9ff   ; guarda por donde va el canal B
	ret			;ca02
suena_golpe_jefe_viejo:
	ld hl,0765bh		;ca03
	ld (09439h),hl		;ca06   ; guarda por donde va el canal B
	ret			;ca09
quita_doce:		; Un roce con un enemigo: 12 de energia, 11 en la cuenta
	ld a,(07418h)		;ca0a   ; la energia: 88 puntos, uno por cada punto de la barra
	sub 00ch		;ca0d
	jp c,se_queda_sin_energia		;ca0f
	jp z,se_queda_sin_energia		;ca12   ; si no llega, muere
	ld b,00ch		;ca15
	call quita_energia_2		;ca17   ; once puntos menos
	ret			;ca1a
quita_treinta:		; Una bala: 32 de energia, 31 en la cuenta
	ld a,(07418h)		;ca1b   ; la energia: 88 puntos, uno por cada punto de la barra
	sub 020h		;ca1e
	jp c,se_queda_sin_energia		;ca20
	jp z,se_queda_sin_energia		;ca23   ; si no llega, muere
	ld b,020h		;ca26
	call quita_energia_2		;ca28   ; treinta y uno menos
	ret			;ca2b
se_queda_sin_energia:
	ld a,(07418h)		;ca2c   ; la energia: 88 puntos, uno por cada punto de la barra
	ld b,a			;ca2f
	call quita_energia_2		;ca30   ; la barra, a uno
	ld a,001h		;ca33   ; 1: ha muerto
	ld (07429h),a		;ca35   ; ha muerto
	ret			;ca38
quita_energia_2:		; Igual que 0xBD9C: quita B - 1
	ld a,(07418h)		;ca39   ; la energia: 88 puntos, uno por cada punto de la barra
	dec a			;ca3c
	dec b			;ca3d
	jp z,quita_energia_2_1		;ca3e
	ld (07418h),a		;ca41   ; un punto menos
	push bc			;ca44   ; a salvo la cuenta
	call barra_menos		;ca45   ; la barra
	pop bc			;ca48
	jp quita_energia_2		;ca49
quita_energia_2_1:
	ret			;ca4c

; ----------------------------------------------------------------------
; ===== LOS CREDITOS =====
; ----------------------------------------------------------------------
creditos:		; Una sola vez, antes del menu
	ld de,0d2f0h		;ca4d
	call pinta_rotulo		;ca50   ; el rotulo
	ld hl,0ca7fh		;ca53   ; PROGRAMA:
	call letrero		;ca56   ; lo escribe
	ld hl,0ca8ch		;ca59   ; JULIO SANTOS
	call letrero		;ca5c   ; lo escribe
	ld hl,0ca9ch		;ca5f   ; GRAFICOS:
	call letrero		;ca62   ; lo escribe
	ld hl,0caa9h		;ca65   ; RAUL LOPEZ
	call letrero		;ca68   ; lo escribe
	ld hl,0cab7h		;ca6b   ; el copyright
	call letrero		;ca6e   ; lo escribe
creditos_1:
	call espera_tecla		;ca71   ; una tecla
	call una_sola		;ca74   ; una sola?
	and a			;ca77
	jp nz,creditos_1		;ca78
	call suena_aviso		;ca7b   ; suena
	ret			;ca7e

; ----------------------------------------------------------------------
; DATOS txt_programa: PROGRAMA:
;   0xca7f..0xca8c  (13 bytes)
DATA_txt_programa:
	defb 008h,007h,001h	; ca7f
	defb 050h,052h,04fh,047h,052h,041h,04dh,041h,03ah,00dh	; ca82  PROGRAMA:.

; ----------------------------------------------------------------------
; DATOS txt_julio: JULIO SANTOS
;   0xca8c..0xca9c  (16 bytes)
DATA_txt_julio:
	defb 00ch,008h,002h	; ca8c
	defb 04ah,055h,04ch,049h,04fh,020h,053h,041h,04eh,054h,04fh,053h,00dh	; ca8f  JULIO SANTOS.

; ----------------------------------------------------------------------
; DATOS txt_graficos: GRAFICOS:
;   0xca9c..0xcaa9  (13 bytes)
DATA_txt_graficos:
	defb 008h,00ah,001h	; ca9c
	defb 047h,052h,041h,046h,049h,043h,04fh,053h,03ah,00dh	; ca9f  GRAFICOS:.

; ----------------------------------------------------------------------
; DATOS txt_raul: RAUL LOPEZ
;   0xcaa9..0xcab7  (14 bytes)
DATA_txt_raul:
	defb 00dh,00bh,002h	; caa9
	defb 052h,041h,055h,04ch,020h,04ch,04fh,050h,045h,05ah,00dh	; caac  RAUL LOPEZ.

; ----------------------------------------------------------------------
; DATOS txt_copyright_2: <C> 1989 ZEUS SOFT
;   0xcab7..0xcacd  (22 bytes)
DATA_txt_copyright_2:
	defb 007h,00eh,001h	; cab7
	defb 03ch,043h,03eh,020h,031h,039h,038h,039h,020h,05ah,045h,055h,053h,020h,053h,04fh,046h,054h,00dh	; caba  <C> 1989 ZEUS SOFT.

; ======================================================================
; CODIGO 0xcacd..0xcb52  (133 bytes)
; ======================================================================


pinta_rotulo:		; DE, el rotulo: 12x3 casillas
	ld hl,00350h		;cacd   ; fila 3, columna 10
	call rotulo_dibujo_vram		;cad0   ; el dibujo
	ld hl,02350h		;cad3   ; sus colores, detras
	call rotulo_colores_vram		;cad6   ; la tabla de colores
	ret			;cad9
rotulo_dibujo_vram:
	ld c,003h		;cada   ; tres filas
rotulo_dibujo_vram_1:
	push bc			;cadc
	push hl			;cadd
	push de			;cade
	ld b,00ch		;cadf   ; doce casillas
rotulo_dibujo_vram_2:
	push bc			;cae1
	push hl			;cae2
	push de			;cae3
	call rotulo_casilla		;cae4   ; una casilla
	pop de			;cae7
	pop hl			;cae8
	ld bc,00008h		;cae9
	add hl,bc			;caec
	inc de			;caed
	pop bc			;caee
	djnz rotulo_dibujo_vram_2		;caef
	pop de			;caf1
	pop hl			;caf2
	ld bc,00060h		;caf3   ; ocho lineas de doce bytes
	ex de,hl			;caf6
	add hl,bc			;caf7
	ex de,hl			;caf8
	inc h			;caf9
	pop bc			;cafa
	dec c			;cafb
	jp nz,rotulo_dibujo_vram_1		;cafc
	ret			;caff
rotulo_casilla:		; El dibujo va por lineas: de una a otra, doce bytes
	di			;cb00
	ld a,l			;cb01
	out (099h),a		;cb02   ; el byte bajo de la direccion de la VRAM
	ld a,h			;cb04
	or 040h		;cb05   ; bit 6: para escribir
	out (099h),a		;cb07   ; el byte alto de la direccion
	ld b,008h		;cb09
rotulo_casilla_1:
	push bc			;cb0b   ; un byte del dibujo
	ld a,(de)			;cb0c
	out (098h),a		;cb0d   ; a la VRAM
	ld bc,0000ch		;cb0f
	ex de,hl			;cb12
	add hl,bc			;cb13   ; la linea siguiente: doce bytes
	ex de,hl			;cb14
	pop bc			;cb15
	djnz rotulo_casilla_1		;cb16
	ret			;cb18
rotulo_colores_vram:
	ld c,003h		;cb19   ; tres filas
rotulo_colores_vram_1:
	push bc			;cb1b
	push hl			;cb1c
	push de			;cb1d
	ld b,00ch		;cb1e   ; doce casillas
rotulo_colores_vram_2:
	push bc			;cb20
	push hl			;cb21
	push de			;cb22
	call rotulo_color		;cb23   ; una casilla
	pop de			;cb26
	pop hl			;cb27
	ld bc,00008h		;cb28
	add hl,bc			;cb2b   ; la casilla de al lado
	inc de			;cb2c
	pop bc			;cb2d
	djnz rotulo_colores_vram_2		;cb2e
	pop de			;cb30
	pop hl			;cb31
	ld bc,0000ch		;cb32
	ex de,hl			;cb35
	add hl,bc			;cb36
	ex de,hl			;cb37
	inc h			;cb38   ; la fila de debajo
	pop bc			;cb39
	dec c			;cb3a
	jp nz,rotulo_colores_vram_1		;cb3b
	ret			;cb3e
rotulo_color:		; Ocho lineas del mismo color
	di			;cb3f
	ld a,l			;cb40
	out (099h),a		;cb41   ; el byte bajo de la direccion de la VRAM
	ld a,h			;cb43
	or 040h		;cb44   ; bit 6: para escribir
	out (099h),a		;cb46   ; el byte alto de la direccion
	ld b,008h		;cb48
	ld a,(de)			;cb4a   ; su color
rotulo_color_1:
	out (098h),a		;cb4b   ; a la VRAM
	nop			;cb4d
	nop			;cb4e
	djnz rotulo_color_1		;cb4f
	ret			;cb51

; ----------------------------------------------------------------------
; DATOS vacio_cb52: Ceros
;   0xcb52..0xd2f0  (1950 bytes)
DATA_vacio_cb52:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cb92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cba2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cbb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cbc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cbd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cbe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cbf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cca2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ccb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ccc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ccd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cce2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ccf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cda2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cdb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cdc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cdd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cde2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cdf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cea2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ceb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cec2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ced2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cee2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cef2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfa2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cff2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d002  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d012  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d022  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d032  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d042  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d052  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d062  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d072  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d082  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d092  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d102  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d112  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d122  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d132  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d142  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d152  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d162  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d172  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d182  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d192  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d202  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d212  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d222  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d232  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d242  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d252  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d262  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d272  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d282  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d292  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2e2  ..............

; ----------------------------------------------------------------------
; DATOS rotulo_dibujo: El rotulo BESTIAL WARRIOR del menu: 96x24 puntos, doce
;   bytes por linea
;   0xd2f0..0xd410  (288 bytes)
DATA_rotulo_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2f0  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d2fc  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d308  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d314  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d320  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d32c  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d338  ............
	defb 0ffh,0fbh,0ffh,0efh,0ffh,0bfh,0ffh,03fh,0f7h,0ffh,0dfh,000h	; d344  .......?....
	defb 0f8h,01bh,0e0h,00fh,080h,003h,0f0h,00fh,087h,0c0h,05fh,000h	; d350  .........._.
	defb 0fbh,0f3h,0efh,08fh,0ffh,083h,0f0h,00fh,087h,0c0h,05fh,000h	; d35c  .........._.
	defb 0f8h,01bh,0e0h,000h,001h,083h,0f0h,00fh,087h,0dfh,0dfh,000h	; d368  ............
	defb 0f8h,01bh,0e0h,00fh,081h,083h,0f0h,00fh,087h,0c0h,05fh,000h	; d374  .........._.
	defb 0ffh,0fbh,0ffh,0efh,0ffh,083h,0f0h,03fh,0f7h,0c0h,05fh,0ffh	; d380  .......?.._.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d38c  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d398  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3a4  ............
	defb 042h,000h,0fch,001h,0f8h,003h,0f0h,003h,080h,01fh,080h,07eh	; d3b0  B..........~
	defb 042h,000h,084h,001h,008h,002h,010h,001h,000h,010h,080h,042h	; d3bc  B..........B
	defb 05ah,000h,0bch,001h,070h,002h,0e0h,001h,000h,010h,080h,05ch	; d3c8  Z...p......\
	defb 066h,000h,084h,001h,008h,002h,010h,003h,080h,01fh,080h,042h	; d3d4  f..........B
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3e0  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3ec  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3f8  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d404  ............

; ----------------------------------------------------------------------
; DATOS rotulo_colores: Sus colores, 12x3 casillas
;   0xd410..0xd434  (36 bytes)
DATA_rotulo_colores:
	defb 050h,050h,070h,070h,0f0h,0f0h,0f0h,0f0h,070h,070h,050h,050h	; d410  PPpp....ppPP
	defb 050h,050h,070h,070h,0f0h,0f0h,0f0h,0f0h,070h,070h,050h,050h	; d41c  PPpp....ppPP
	defb 050h,050h,070h,070h,0f0h,0f0h,0f0h,0f0h,070h,070h,050h,050h	; d428  PPpp....ppPP

; ----------------------------------------------------------------------
; DATOS vacio_d434: Ceros
;   0xd434..0xd558  (292 bytes)

; ----------------------------------------------------------------------
; ===== LO QUE SOBRA =====
; Hasta el final no hay nada que use el juego: es la memoria del ordenador donde se hizo, un Amstrad CPC. Hay pedazos del directorio de un
; disco (RSMSX.OBJ, MAPA11.BAK, PANTPAGI.BAK, PANTPAGI.ENS), lineas de la fuente del programa que mandaba el juego al MSX por el puerto
; serie y ese programa mismo, que llama a rutinas del Amstrad.
; ----------------------------------------------------------------------
DATA_vacio_d434:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d434  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d444  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d454  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d464  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d474  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d484  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d494  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d504  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d514  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d524  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d534  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d544  ................
	defb 000h,000h,000h,000h	; d554

; ----------------------------------------------------------------------
; DATOS simbolos: Dieciseis dibujos de 8x8: flechas, munecos y senales. No los
;   lee nadie
;   0xd558..0xd5d8  (128 bytes)
DATA_simbolos:
	defb 018h,03ch,07eh,0ffh,018h,018h,018h,018h	; d558  .<~.....
	defb 018h,018h,018h,018h,0ffh,07eh,03ch,018h	; d560  .....~<.
	defb 010h,030h,070h,0ffh,0ffh,070h,030h,010h	; d568  .0p..p0.
	defb 008h,00ch,00eh,0ffh,0ffh,00eh,00ch,008h	; d570  ........
	defb 000h,000h,018h,03ch,07eh,0ffh,0ffh,000h	; d578  ...<~...
	defb 000h,000h,0ffh,0ffh,07eh,03ch,018h,000h	; d580  ....~<..
	defb 080h,0e0h,0f8h,0feh,0f8h,0e0h,080h,000h	; d588  ........
	defb 002h,00eh,03eh,0feh,03eh,00eh,002h,000h	; d590  ..>.>...
	defb 038h,038h,092h,07ch,010h,028h,028h,028h	; d598  88.|.(((
	defb 038h,038h,010h,0feh,010h,028h,044h,082h	; d5a0  88...(D.
	defb 038h,038h,012h,07ch,090h,028h,024h,022h	; d5a8  88.|.($"
	defb 038h,038h,090h,07ch,012h,028h,048h,088h	; d5b0  88.|.(H.
	defb 000h,03ch,018h,03ch,03ch,03ch,018h,000h	; d5b8  .<.<<<..
	defb 03ch,0ffh,0ffh,018h,00ch,018h,030h,018h	; d5c0  <.....0.
	defb 018h,03ch,07eh,018h,018h,07eh,03ch,018h	; d5c8  .<~..~<.
	defb 000h,024h,066h,0ffh,066h,024h,000h,000h	; d5d0  .$f.f$..

; ----------------------------------------------------------------------
; DATOS restos_1: Variables sueltas, dos veces la ficha de RSMSX.OBJ y los
;   nombres de dos ordenes del puerto serie: SFORM y SSEND
;   0xd5d8..0xd6d8  (256 bytes)
DATA_restos_1:
	defb 0fch,0a6h,001h,000h,000h,000h,007h,000h,000h,000h,000h,010h,0a9h,0ffh,0f4h,0bfh	; d5d8  ................
	defb 0ffh,000h,052h,053h,04dh,053h,058h,020h,020h,020h,04fh,042h,04ah,000h,000h,000h	; d5e8  ..RSMSX   OBJ...
	defb 004h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5f8  ................
	defb 000h,004h,000h,000h,0ffh,080h,0c9h,06ah,009h,020h,030h,020h,020h,020h,00dh,062h	; d608  .......j. 0   .b
	defb 04bh,0dbh,000h,0fbh,019h,05bh,040h,041h,02dh,000h,000h,000h,000h,020h,000h,000h	; d618  K....[@A-.... ..
	defb 000h,000h,000h,000h,089h,000h,089h,000h,002h,010h,017h,010h,017h,000h,052h,053h	; d628  ..............RS
	defb 04dh,053h,058h,020h,020h,020h,04fh,042h,04ah,000h,000h,000h,000h,000h,000h,002h	; d638  MSX   OBJ.......
	defb 000h,000h,020h,04eh,000h,022h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d648  .. N."..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d658  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,022h,001h,000h	; d668  ............."..
	defb 08eh,003h,006h,04ah,058h,04ah,058h,000h,048h,04ah,048h,010h,012h,000h,008h,008h	; d678  ...JXJX.HJH.....
	defb 04bh,0cah,04ah,088h,000h,088h,000h,088h,024h,020h,000h,020h,06ch,068h,020h,0ech	; d688  K.J.....$ . lh .
	defb 00bh,088h,020h,020h,000h,000h,000h,000h,000h,000h,000h,008h,024h,028h,000h,008h	; d698  ..  ........$(..
	defb 000h,000h,000h,000h,028h,0a8h,008h,088h,0ffh,0ffh,0ffh,0ffh,009h,008h,025h,028h	; d6a8  ....(.........%(
	defb 008h,088h,008h,008h,008h,008h,008h,0c8h,02fh,0adh,065h,02fh,00dh,00ah,0ffh,000h	; d6b8  ......../.e/....
	defb 000h,001h,00ch,0c0h,053h,046h,04fh,052h,0cdh,053h,053h,045h,04eh,0c4h,008h,000h	; d6c8  ....SFOR.SSEN...

; ----------------------------------------------------------------------
; DATOS restos_2: 9600 y 9600 (0x2580) y mas variables del programa del puerto
;   serie
;   0xd6d8..0xd705  (45 bytes)
DATA_restos_2:
	defb 000h,000h,000h,000h,080h,025h,080h,025h,000h,000h,023h,04fh,0f4h,001h,01ah,000h	; d6d8  .....%.%..#O....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d6e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh	; d6f8  ............?

; ----------------------------------------------------------------------
; DATOS restos_fuente_1: Lineas 1340 a 1390 de otra fuente:
;   DATO,ESTADO,TIEMPO, *D+, *L+ y DEFS 0
;   0xd705..0xd74d  (72 bytes)
DATA_restos_fuente_1:
	defb 007h,000h,0beh,003h,030h,00dh,03ch,005h,03bh,020h,020h,020h,020h,020h,020h,044h	; d705  ....0.<.;      D
	defb 041h,054h,04fh,02ch,045h,053h,054h,041h,044h,04fh,02ch,054h,049h,045h,04dh,050h	; d715  ATO,ESTADO,TIEMP
	defb 04fh,00dh,046h,005h,00dh,050h,005h,02ah,044h,02bh,00dh,05ah,005h,02ah,04ch,02bh	; d725  O.F..P.*D+.Z.*L+
	defb 00dh,064h,005h,044h,045h,046h,053h,009h,030h,00dh,06eh,005h,03bh,020h,054h,0cfh	; d735  .d.DEFS.0.n.; T.
	defb 0e5h,0a4h,0cfh,050h,0a5h,0cfh,057h,0a5h	; d745  ...P..W.

; ----------------------------------------------------------------------
; DATOS restos_3: Direcciones y numeros sin dueño
;   0xd74d..0xd81a  (205 bytes)
DATA_restos_3:
	defb 0cfh,0a0h,0a5h,0cfh,018h,0a6h,0cfh,007h,0a6h,0cfh,003h,0a6h,0cfh,0feh,0a4h,0cfh	; d74d  ................
	defb 07fh,0a5h,0cfh,099h,0a5h,0cfh,0c6h,0a5h,0cfh,053h,0a6h,0cfh,092h,0a6h,030h,0cdh	; d75d  .........S....0.
	defb 007h,008h,008h,024h,000h,003h,007h,000h,0b3h,000h,03fh,000h,0c0h,000h,010h,000h	; d76d  ...$......?.....
	defb 000h,000h,0c1h,009h,02ah,052h,0e5h,002h,004h,003h,0ffh,000h,0fch,091h,07eh,0f9h	; d77d  ....*R........~.
	defb 09dh,0c3h,02ch,073h,09bh,09ch,045h,014h,03eh,048h,0beh,03dh,0ffh,0ffh,0ffh,0ffh	; d78d  ..,s..E.>H.=....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0f7h,0ffh,0fch,01dh,0ffh,0efh,0ffh,08eh,0f8h	; d79d  ................
	defb 000h,000h,000h,024h,000h,003h,007h,000h,0aah,000h,03fh,000h,0c0h,000h,010h,000h	; d7ad  ...$......?.....
	defb 002h,000h,041h,009h,02ah,052h,0e5h,002h,004h,000h,000h,000h,000h,000h,000h,000h	; d7bd  ..A.*R..........
	defb 000h,000h,000h,021h,005h,000h,000h,020h,004h,000h,000h,020h,000h,093h,082h,0a3h	; d7cd  ...!... ... ....
	defb 0a3h,000h,000h,0b6h,096h,008h,008h,035h,014h,010h,010h,000h,000h,000h,000h,001h	; d7dd  .......5........
	defb 001h,018h,008h,000h,000h,040h,000h,020h,000h,000h,000h,030h,0a9h,090h,0a8h,0a9h	; d7ed  .....@. ...0....
	defb 0a8h,0b9h,0a8h,000h,000h,008h,008h,000h,000h,020h,000h,030h,0a9h,0d0h,0a8h,0e9h	; d7fd  ......... .0....
	defb 0a8h,0f9h,0a8h,000h,04dh,041h,050h,041h,031h,031h,020h,020h,042h	; d80d  ....MAPA11  B

; ----------------------------------------------------------------------
; DATOS directorio: Fichas de 32 bytes de un directorio de CP/M: MAPA11.BAK,
;   PANTPAGI.BAK (dos veces), PANTPAGI.ENS y RSMSX.OBJ
;   0xd81a..0xd912  (248 bytes)
DATA_directorio:
	defb 041h,04bh,000h,000h,000h,018h,086h,08eh,08fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e5h,050h,041h,04eh,054h,050h,041h,047h,049h,042h	; d81a  AK.....................PANTPAGIB
	defb 041h,04bh,000h,000h,000h,01eh,091h,092h,093h,097h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,041h,04eh,054h,050h,041h,047h,049h,042h	; d83a  AK.....................PANTPAGIB
	defb 041h,04bh,000h,000h,000h,005h,098h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,041h,04eh,054h,050h,041h,047h,049h,045h	; d85a  AK.....................PANTPAGIE
	defb 04eh,053h,000h,000h,000h,01eh,099h,09ah,09bh,09ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h,053h,04dh,053h,058h,020h,020h,020h,04fh	; d87a  NS.....................RSMSX   O
	defb 042h,04ah,000h,000h,000h,000h,000h,000h,002h,000h,000h,020h,04eh,000h,022h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d89a  BJ......... N.".................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,022h,001h,000h,08eh,003h,00dh,00ah,0ffh,000h,000h	; d8ba  ......................".........
	defb 001h,00ch,0c0h,053h,046h,04fh,052h,0cdh,053h,053h,045h,04eh,0c4h,008h,000h,000h,000h,000h,000h,080h,025h,080h,025h,000h,000h,023h,04fh,0f4h,001h,01ah,000h,000h	; d8da  ...SFOR.SSEN........%.%..#O.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,05fh,0feh	; d8fa  ......................_.

; ----------------------------------------------------------------------
; DATOS programa_del_cpc: El programa que mandaba el juego: codigo para 0x4E40
;   o por ahi. Busca SFORM y SSEND con 0xBCD4, los llama con 0x001B y escribe
;   con 0xBB5A, que son del Amstrad CPC. ERROR EN DATOS!!, PERIFERICO NO
;   CONECTADO!! y * BREAK *
;   0xd912..0xda55  (323 bytes)
DATA_programa_del_cpc:
	defb 002h,021h,059h,04eh,0dah,0f1h,04eh,0feh,004h,0d2h,0f1h,04eh,0ddh,04eh,000h,0ddh	; d912  .!YN..N....N.N..
	defb 046h,001h,078h,0b1h,0cah,0f1h,04eh,07bh,0edh,043h,095h,04eh,0ddh,06eh,002h,0ddh	; d922  F.x...N{.C.N.n..
	defb 066h,003h,022h,092h,04eh,022h,0a0h,04eh,0feh,002h,028h,01eh,0ddh,06eh,004h,0ddh	; d932  f.".N".N..(..n..
	defb 066h,005h,022h,092h,04eh,018h,013h,045h,052h,052h,04fh,052h,020h,045h,04eh,020h	; d942  f.".N..ERROR EN 
	defb 044h,041h,054h,04fh,053h,021h,021h,00dh,00ah,0ffh,021h,028h,04fh,0cdh,0d4h,0bch	; d952  DATOS!!...!(O...
	defb 03eh,001h,030h,072h,03eh,005h,0ddh,021h,032h,04fh,0cdh,01bh,000h,021h,02dh,04fh	; d962  >.0r>..!2O...!-O
	defb 0cdh,0d4h,0bch,03eh,001h,030h,05fh,079h,032h,025h,04fh,022h,026h,04fh,0ddh,021h	; d972  ...>.0_y2%O"&O.!
	defb 000h,000h,001h,000h,000h,079h,0cdh,0beh,04eh,078h,0cdh,0beh,04eh,021h,000h,000h	; d982  .....y..Nx..N!..
	defb 0e5h,07dh,0cdh,0beh,04eh,0e1h,07ch,0cdh,0beh,04eh,0ddh,07eh,000h,0cdh,0beh,04eh	; d992  .}..N.|..N.~...N
	defb 0ddh,023h,00bh,078h,0b1h,020h,0f3h,0afh,0cdh,0beh,04eh,0afh,0ddh,0e5h,0c5h,032h	; d9a2  .#.x. ....N....2
	defb 03ch,04fh,03ah,025h,04fh,04fh,02ah,026h,04fh,0ddh,021h,03ch,04fh,03eh,003h,0cdh	; d9b2  <O:%OO*&O.!<O>..
	defb 01bh,000h,03ah,024h,04fh,0a7h,028h,007h,03eh,042h,0cdh,01eh,0bbh,028h,0e3h,0c1h	; d9c2  ..:$O.(.>B...(..
	defb 0ddh,0e1h,0c8h,0f1h,03eh,002h,021h,0fbh,04eh,03dh,028h,003h,021h,017h,04fh,07eh	; d9d2  ....>.!.N=(.!.O~
	defb 0feh,0ffh,0c8h,0cdh,05ah,0bbh,023h,018h,0f6h,050h,045h,052h,049h,046h,045h,052h	; d9e2  ....Z.#..PERIFER
	defb 049h,043h,04fh,020h,04eh,04fh,020h,043h,04fh,04eh,045h,043h,054h,041h,044h,04fh	; d9f2  ICO NO CONECTADO
	defb 021h,021h,00dh,00ah,0ffh,02ah,020h,042h,052h,045h,041h,04bh,020h,02ah,00dh,00ah	; da02  !!...* BREAK *..
	defb 0ffh,000h,000h,001h,00ch,0c0h,053h,046h,04fh,052h,0cdh,053h,053h,045h,04eh,0c4h	; da12  ......SFOR.SSEN.
	defb 008h,000h,000h,000h,000h,000h,080h,025h,080h,025h,000h,000h,023h,04fh,0f4h,001h	; da22  .......%.%..#O..
	defb 01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,007h	; da42  ..............?.
	defb 000h,0beh,003h	; da52

; ----------------------------------------------------------------------
; DATOS restos_fuente_2: Otra vez las lineas 1340 a 1390, la ultima a medias,
;   y puntos sueltos de un dibujo
;   0xda55..0xdac0  (107 bytes)
DATA_restos_fuente_2:
	defb 030h,00dh,03ch,005h,03bh,020h,020h,020h,020h,020h,020h,044h,041h,054h,04fh,02ch	; da55  0.<.;      DATO,
	defb 045h,053h,054h,041h,044h,04fh,02ch,054h,049h,045h,04dh,050h,04fh,00dh,046h,005h	; da65  ESTADO,TIEMPO.F.
	defb 00dh,050h,005h,02ah,044h,02bh,00dh,05ah,005h,02ah,04ch,02bh,00dh,064h,005h,044h	; da75  .P.*D+.Z.*L+.d.D
	defb 045h,046h,053h,009h,030h,00dh,06eh,005h,03bh,020h,054h,024h,024h,024h,024h,024h	; da85  EFS.0.n.; T$$$$$
	defb 024h,03eh,02ch,018h,008h,03ch,02ch,039h,029h,018h,008h,034h,034h,018h,018h,03ch	; da95  $>,..<,9)..44..<
	defb 02dh,018h,089h,008h,008h,008h,008h,03ch,02ch,018h,008h,0ffh,0ffh,0ffh,0ffh,028h	; daa5  -......<,......(
	defb 038h,02ch,02ch,018h,008h,008h,008h,018h,008h,018h,008h	; dab5  8,,........
