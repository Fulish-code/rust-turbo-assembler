;**********************************************************
; EJ01.ASM
;
; Implementa en ensamblador el codigo en C:
;       char x, y, z;
;       int w;
;       w = x * y - z;
;
; El pseudocodigo de este programa es:
;
; AX = x * y            (con signo, byte por byte)
; BX = AX
; AX = (int)z
; BX -= AX
; w = BX
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
x       db      -7
y       db      5
z       db      10
w       dw      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     al, [x]         ; AX = x * y
        imul    [y]
        mov     bx, ax          ; BX = AX
        mov     al, [z]         ; AX = (int)z
        cbw
        sub     bx, ax          ; BX -= AX
        mov     [w], bx         ; w = BX

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
