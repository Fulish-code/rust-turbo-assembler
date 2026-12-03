;**********************************************************
; INVBITS.ASM  (solucion)
;
; Modulo con el procedimiento invbits.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  invbits

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; INVBITS
;
; Invierte el orden de los bits de una palabra: el bit 15
; queda en el 0, el 14 en el 1, etc.
;
; Parametros:   AX = palabra
; Regresa:      AX = palabra con los bits invertidos
;**********************************************************
proc    invbits
        push    bx              ; Preserva BX, CX
        push    cx
        mov     cx, 16          ; 16 bits
@@do:   shr     ax, 1           ; CF = bit mas bajo que queda
        rcl     bx, 1           ; entra por la derecha de BX
        loop    @@do
        mov     ax, bx          ; AX = resultado
        pop     cx              ; Restaura CX, BX
        pop     bx
        ret
endp    invbits

;****** CODIGO DE TERMINACION *****************************

        end
