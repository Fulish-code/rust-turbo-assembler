;**********************************************************
; SUCESION.ASM  (solucion)
;
; Modulo con el procedimiento sucesion.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  sucesion

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; SUCESION
;
; Forma la cadena "1 2 ... n" (o "-1 -2 ... n" si n es
; negativo), con los numeros separados por un espacio.
;
; Parametros:   AX = n, DI = cadena destino
; Regresa:      nada (la cadena queda en [DI])
;**********************************************************
proc    sucesion
        push    ax              ; Preserva AX, BX, CX, DI
        push    bx
        push    cx
        push    di
        mov     cx, ax          ; CX = |n| numeros
        mov     bx, 1           ; BX = paso (+1 o -1)
        cmp     cx, 0
        jge     @@pos
        neg     cx
        mov     bx, -1
@@pos:  jcxz    @@fin           ; n = 0: cadena vacia
        mov     ax, bx          ; AX = primer numero
@@do:   call    escribenum      ; escribe AX
        dec     cx              ; if(--CX == 0) termina
        jz      @@fin
        mov     [byte di], ' '  ; separa con un espacio
        inc     di
        add     ax, bx          ; siguiente numero
        jmp     @@do
@@fin:  mov     [byte di], 0    ; termina la cadena
        pop     di              ; Restaura DI, CX, BX, AX
        pop     cx
        pop     bx
        pop     ax
        ret
endp    sucesion

;**********************************************************
; ESCRIBENUM
;
; Escribe un numero con signo en decimal.
;
; Parametros:   AX = numero, DI = donde escribirlo
; Regresa:      DI = despues del ultimo digito
;**********************************************************
proc    escribenum
        push    ax              ; Preserva AX, BX, CX, DX
        push    bx
        push    cx
        push    dx
        cmp     ax, 0           ; if(n < 0)
        jge     @@pos           ; {
        mov     [byte di], '-'  ;    escribe '-'
        inc     di
        neg     ax              ;    n = -n
@@pos:                          ; }
        mov     bx, 10
        xor     cx, cx          ; CX = numero de digitos
@@divi: xor     dx, dx          ; do {
        div     bx              ;    DX = n % 10, n = n / 10
        push    dx              ;    guarda el digito
        inc     cx
        cmp     ax, 0           ; } while(n != 0)
        jne     @@divi
@@escr: pop     dx              ; los digitos salen al derecho
        add     dl, '0'
        mov     [di], dl
        inc     di
        loop    @@escr
        pop     dx              ; Restaura DX, CX, BX, AX
        pop     cx
        pop     bx
        pop     ax
        ret
endp    escribenum

;****** CODIGO DE TERMINACION *****************************

        end
