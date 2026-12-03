;**********************************************************
; COMPBIT.ASM  (solucion)
;
; Modulo con el procedimiento compbit.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  compbit

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; COMPBIT
;
; Complementa (cambia de 0 a 1 o de 1 a 0) el bit i de un
; byte: dato XOR (1 << i).
;
; Parametros:   AL = dato, CL = i (0 a 7)
; Regresa:      AL = dato con el bit i complementado
;**********************************************************
proc    compbit
        push    bx              ; Preserva BX
        mov     bl, 1           ; BL = 1 << i
        shl     bl, cl
        xor     al, bl          ; AL = dato XOR mascara
        pop     bx              ; Restaura BX
        ret
endp    compbit

;****** CODIGO DE TERMINACION *****************************

        end
