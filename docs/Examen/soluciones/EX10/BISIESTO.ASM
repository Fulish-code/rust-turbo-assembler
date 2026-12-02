;**********************************************************
; BISIESTO.ASM  (solucion)
;
; Modulo con el procedimiento esbisiesto (problema 1 del
; Tema 5).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  esbisiesto

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ESBISIESTO
;
; Un ano es bisiesto si es divisible entre 4 pero no entre
; 100, a menos que tambien sea divisible entre 400.
;
; Parametros:   AX = ano
; Regresa:      AX = 1 si es bisiesto, 0 si no
;**********************************************************
proc    esbisiesto
        push    bx              ; Preserva BX, CX, DX
        push    cx
        push    dx
        mov     cx, ax          ; CX = ano
        xor     dx, dx          ; if(ano % 400 == 0)
        mov     bx, 400
        div     bx
        cmp     dx, 0
        je      @@si            ;    es bisiesto
        mov     ax, cx          ; if(ano % 100 == 0)
        xor     dx, dx
        mov     bx, 100
        div     bx
        cmp     dx, 0
        je      @@no            ;    no es bisiesto
        test    cx, 3           ; if(ano % 4 == 0)
        jz      @@si            ;    es bisiesto
@@no:   xor     ax, ax          ; AX = 0
        jmp     @@fin
@@si:   mov     ax, 1           ; AX = 1
@@fin:  pop     dx              ; Restaura DX, CX, BX
        pop     cx
        pop     bx
        ret
endp    esbisiesto

;****** CODIGO DE TERMINACION *****************************

        end
