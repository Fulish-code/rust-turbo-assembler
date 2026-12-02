;**********************************************************
; FIB.ASM  (solucion)
;
; Modulo con el procedimiento fibonacci (problema 2 del
; Tema 5).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  fibonacci

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; FIBONACCI
;
; Fib(n) = n si n = 0, 1
; Fib(n) = Fib(n-1) + Fib(n-2) si n >= 2
;
; Se calcula con un ciclo, guardando los dos anteriores.
;
; Parametros:   AX = n
; Regresa:      AX = Fib(n)
;**********************************************************
proc    fibonacci
        push    bx              ; Preserva BX, CX, DX
        push    cx
        push    dx
        cmp     ax, 1           ; if(n <= 1) return n
        jbe     @@fin
        mov     cx, ax          ; CX = n - 1 vueltas
        dec     cx
        xor     bx, bx          ; BX = Fib(0)
        mov     ax, 1           ; AX = Fib(1)
@@do:   mov     dx, ax          ; do {
        add     ax, bx          ;    AX = AX + BX
        mov     bx, dx          ;    BX = anterior
        loop    @@do            ; } while(--CX)
@@fin:  pop     dx              ; Restaura DX, CX, BX
        pop     cx
        pop     bx
        ret
endp    fibonacci

;****** CODIGO DE TERMINACION *****************************

        end
