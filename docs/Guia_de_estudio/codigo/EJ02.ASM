;**********************************************************
; EJ02.ASM
;
; Implementa en ensamblador el codigo en C:
;       char x;
;       int y, z, w;
;       w = (x + y) / z;
;
; El pseudocodigo de este programa es:
;
; AX = (int)x
; AX += y
; DX:AX = (long)AX
; AX = DX:AX / z
; w = AX
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
x       db      -20
y       dw      100
z       dw      -8
w       dw      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     al, [x]         ; AX = (int)x
        cbw
        add     ax, [y]         ; AX += y
        cwd                     ; DX:AX = (long)AX
        idiv    [z]             ; AX = DX:AX / z
        mov     [w], ax         ; w = AX

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
