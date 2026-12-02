;**********************************************************
; TEMPERA.ASM  (solucion)
;
; Modulo con cenfahr y fahrcen (problema 3 del Tema 4, de
; ida y de vuelta).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  cenfahr, fahrcen

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; CENFAHR
;
; F = C * 9 / 5 + 32  (con signo, division entera)
;
; Parametros:   AX = grados centigrados
; Regresa:      AX = grados Fahrenheit
;**********************************************************
proc    cenfahr
        push    bx              ; Preserva BX, DX
        push    dx
        mov     bx, 9           ; DX:AX = C * 9
        imul    bx
        mov     bx, 5           ; AX = C * 9 / 5
        idiv    bx
        add     ax, 32          ; AX = C * 9 / 5 + 32
        pop     dx              ; Restaura DX, BX
        pop     bx
        ret
endp    cenfahr

;**********************************************************
; FAHRCEN
;
; C = (F - 32) * 5 / 9  (con signo, division entera)
;
; Parametros:   AX = grados Fahrenheit
; Regresa:      AX = grados centigrados
;**********************************************************
proc    fahrcen
        push    bx              ; Preserva BX, DX
        push    dx
        sub     ax, 32          ; AX = F - 32
        mov     bx, 5           ; DX:AX = (F - 32) * 5
        imul    bx
        mov     bx, 9           ; AX = (F - 32) * 5 / 9
        idiv    bx
        pop     dx              ; Restaura DX, BX
        pop     bx
        ret
endp    fahrcen

;****** CODIGO DE TERMINACION *****************************

        end
