;**********************************************************
; FORMULA.ASM  (solucion)
;
; Modulo con los procedimientos formula1 y formula2.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  formula1, formula2

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; FORMULA1
;
; w1 = x * y - z (con signo).
;
; Parametros:   AX = x, BX = y, CX = z
; Regresa:      AX = w1
;**********************************************************
proc    formula1
        push    dx              ; Preserva DX
        imul    bx              ; AX = x * y
        sub     ax, cx          ; AX = x * y - z
        pop     dx              ; Restaura DX
        ret
endp    formula1

;**********************************************************
; FORMULA2
;
; w2 = (x + y) / z (division entera con signo).
;
; Parametros:   AX = x, BX = y, CX = z
; Regresa:      CF = 0: AX = w2
;               CF = 1: z es 0
;**********************************************************
proc    formula2
        push    dx              ; Preserva DX
        cmp     cx, 0           ; if(z == 0) error
        je      @@error
        add     ax, bx          ; AX = x + y
        cwd                     ; DX:AX = x + y con signo
        idiv    cx              ; AX = (x + y) / z
        clc
        jmp     @@fin
@@error:
        stc
@@fin:  pop     dx              ; Restaura DX
        ret
endp    formula2

;****** CODIGO DE TERMINACION *****************************

        end
