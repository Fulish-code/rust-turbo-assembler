;**********************************************************
; PARNON.ASM  (solucion)
;
; Modulo con el procedimiento separa.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  separa

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; SEPARA
;
; Junta los bits pares (0, 2, ..., 14) de una palabra en un
; byte y los nones (1, 3, ..., 15) en otro: el bit 2k va al
; bit k de pares y el bit 2k+1 al bit k de nones.
;
; Parametros:   AX = palabra
; Regresa:      AL = pares, AH = nones
;**********************************************************
proc    separa
        push    bx              ; Preserva BX, CX, DX
        push    cx
        push    dx
        mov     dx, ax          ; DX = palabra
        mov     cx, 8           ; 8 parejas de bits
@@do:   shr     dx, 1           ; CF = bit par
        rcr     bl, 1           ; entra por la izquierda de BL
        shr     dx, 1           ; CF = bit non
        rcr     bh, 1           ; entra por la izquierda de BH
        loop    @@do            ; tras 8 vueltas quedan en orden
        mov     ax, bx          ; AL = pares, AH = nones
        pop     dx              ; Restaura DX, CX, BX
        pop     cx
        pop     bx
        ret
endp    separa

;****** CODIGO DE TERMINACION *****************************

        end
