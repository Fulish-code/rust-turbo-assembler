;**********************************************************
; ROTA.ASM  (solucion)
;
; Modulo con los procedimientos rotaizq y rotader, hechos con
; corrimientos (sin rol ni ror).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  rotaizq, rotader

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ROTAIZQ
;
; Rota una palabra n lugares a la izquierda:
; (dato << n) | (dato >> (16 - n)), con n entre 0 y 15.
;
; Parametros:   AX = dato, CL = n (se toma n mod 16)
; Regresa:      AX = dato rotado
;**********************************************************
proc    rotaizq
        push    bx              ; Preserva BX, CX
        push    cx
        and     cl, 0Fh         ; n = n mod 16
        jz      @@fin           ; n = 0: no cambia
        mov     bx, ax          ; BX = dato >> (16 - n)
        neg     cl
        add     cl, 16
        shr     bx, cl
        neg     cl              ; CL = n otra vez
        add     cl, 16
        shl     ax, cl          ; AX = dato << n
        or      ax, bx          ; junta las dos partes
@@fin:  pop     cx              ; Restaura CX, BX
        pop     bx
        ret
endp    rotaizq

;**********************************************************
; ROTADER
;
; Rota una palabra n lugares a la derecha:
; (dato >> n) | (dato << (16 - n)), con n entre 0 y 15.
;
; Parametros:   AX = dato, CL = n (se toma n mod 16)
; Regresa:      AX = dato rotado
;**********************************************************
proc    rotader
        push    bx              ; Preserva BX, CX
        push    cx
        and     cl, 0Fh         ; n = n mod 16
        jz      @@fin           ; n = 0: no cambia
        mov     bx, ax          ; BX = dato << (16 - n)
        neg     cl
        add     cl, 16
        shl     bx, cl
        neg     cl              ; CL = n otra vez
        add     cl, 16
        shr     ax, cl          ; AX = dato >> n
        or      ax, bx          ; junta las dos partes
@@fin:  pop     cx              ; Restaura CX, BX
        pop     bx
        ret
endp    rotader

;****** CODIGO DE TERMINACION *****************************

        end
