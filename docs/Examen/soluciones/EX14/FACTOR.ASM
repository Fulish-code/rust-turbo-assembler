;**********************************************************
; FACTOR.ASM  (solucion)
;
; Modulo con el procedimiento factoriza.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  factoriza

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; FACTORIZA
;
; Descompone n en factores primos, de menor a mayor. Prueba
; los divisores d = 2, 3, 4...: mientras d divide a n, lo
; guarda y divide n entre d. Termina cuando n llega a 1.
;
; Parametros:   AX = n (n >= 1)
;               DI = arreglo de palabras para los factores
; Regresa:      CX = numero de factores (0 si n = 1)
;**********************************************************
proc    factoriza
        push    ax              ; Preserva AX, BX, DX, DI
        push    bx
        push    dx
        push    di
        xor     cx, cx          ; factores = 0
        mov     bx, 2           ; d = 2
@@whi:  cmp     ax, 1           ; while(n > 1)
        jbe     @@fin           ; {
        push    ax              ;    if(n % d == 0)
        xor     dx, dx
        div     bx
        cmp     dx, 0
        jne     @@nodiv         ;    {
        add     sp, 2           ;       n = n / d
        mov     [di], bx        ;       [DI] = d
        add     di, 2           ;       DI++
        inc     cx              ;       factores++
        jmp     @@whi           ;    }
@@nodiv:
        pop     ax              ;    else
        inc     bx              ;       d++
        jmp     @@whi           ; }
@@fin:  pop     di              ; Restaura DI, DX, BX, AX
        pop     dx
        pop     bx
        pop     ax
        ret
endp    factoriza

;****** CODIGO DE TERMINACION *****************************

        end
