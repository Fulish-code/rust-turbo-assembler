;**********************************************************
; BITS.ASM  (solucion)
;
; Modulo con el procedimiento cuentabits.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  cuentabits

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; CUENTABITS
;
; Cuenta los bits en 1 de una palabra: la recorre 16 veces
; a la derecha y suma el acarreo que va saliendo.
;
; Parametros:   AX = numero
; Regresa:      CX = numero de bits en 1
;**********************************************************
proc    cuentabits
        push    ax              ; Preserva AX, DX
        push    dx
        xor     dx, dx          ; bits = 0
        mov     cx, 16          ; 16 bits
@@do:   shr     ax, 1           ; CF = bit que sale
        adc     dx, 0           ; bits += CF
        loop    @@do
        mov     cx, dx          ; CX = bits
        pop     dx              ; Restaura DX, AX
        pop     ax
        ret
endp    cuentabits

;****** CODIGO DE TERMINACION *****************************

        end
