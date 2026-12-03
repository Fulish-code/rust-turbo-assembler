;**********************************************************
; PARIDAD.ASM  (solucion)
;
; Modulo con el procedimiento paridad.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  paridad

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; PARIDAD
;
; Pone el bit de paridad par en el bit 7: si los bits 0 a 6
; tienen un numero impar de unos, el bit 7 queda en 1; si no,
; en 0. Asi el byte siempre tiene un numero par de unos.
;
; Parametros:   AL = dato (0 a 127)
; Regresa:      AL = dato con el bit de paridad, AH = 0
;**********************************************************
proc    paridad
        push    bx              ; Preserva BX, CX
        push    cx
        and     al, 7Fh         ; bit 7 en 0
        mov     bl, al          ; BL = copia que se recorre
        xor     ch, ch          ; CH = numero de unos
        mov     cl, 7           ; 7 bits
@@do:   shr     bl, 1           ; CF = siguiente bit
        adc     ch, 0           ; cuenta los unos
        dec     cl
        jnz     @@do
        test    ch, 1           ; if(unos impares)
        jz      @@fin
        or      al, 80h         ;    bit 7 = 1
@@fin:  xor     ah, ah
        pop     cx              ; Restaura CX, BX
        pop     bx
        ret
endp    paridad

;****** CODIGO DE TERMINACION *****************************

        end
