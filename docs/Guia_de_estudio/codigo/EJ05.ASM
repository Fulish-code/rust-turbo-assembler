;**********************************************************
; EJ05.ASM
;
; Convierte una temperatura en grados centigrados (centi)
; a grados Fahrenheit (fahr). Rango: -200 a 200.
;
;       fahr = centi * 9 / 5 + 32
;
; El pseudocodigo de este programa es:
;
; DX:AX = centi * 9     (con signo)
; AX = DX:AX / 5
; AX += 32
; fahr = AX
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
centi   dw      -40
fahr    dw      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     ax, [centi]     ; DX:AX = centi * 9
        mov     bx, 9
        imul    bx
        mov     bx, 5           ; AX = DX:AX / 5
        idiv    bx
        add     ax, 32          ; AX += 32
        mov     [fahr], ax      ; fahr = AX

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
