;**********************************************************
; CUADRA.ASM  (solucion)
;
; Modulo con el procedimiento sumacuad.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  sumacuad

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; SUMACUAD
;
; Suma de los cuadrados de 1 a n: 1 + 4 + 9 + ... + n*n.
;
; Parametros:   AX = n (1 a 40)
; Regresa:      AX = suma
;**********************************************************
proc    sumacuad
        push    bx              ; Preserva BX, CX, DX
        push    cx
        push    dx
        mov     cx, ax          ; CX = i = n
        xor     bx, bx          ; BX = suma = 0
@@do:   mov     ax, cx          ; do { suma += i * i
        mul     cx
        add     bx, ax
        loop    @@do            ; } while(--i > 0)
        mov     ax, bx          ; AX = suma
        pop     dx              ; Restaura DX, CX, BX
        pop     cx
        pop     bx
        ret
endp    sumacuad

;****** CODIGO DE TERMINACION *****************************

        end
