;**********************************************************
; EJ09.ASM
;
; Cuenta cuantos bits valen 1 en la variable de tipo
; palabra dato. El resultado queda en unos.
;
; El pseudocodigo de este programa es:
;
; AX = dato
; BL = 0
; CX = 16
; do
; {
;     C = bit mas significativo de AX; AX <<= 1
;     BL += C
; }
; while(--CX > 0)
; unos = BL
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
dato    dw      0F00Fh
unos    db      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     ax, [dato]      ; AX = dato
        xor     bl, bl          ; BL = 0
        mov     cx, 16          ; CX = 16 bits
ciclo:                          ; do {
        shl     ax, 1           ;    C = bit 15, AX <<= 1
        adc     bl, 0           ;    BL += C
        loop    ciclo           ; } while(--CX > 0)
        mov     [unos], bl      ; unos = BL

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
