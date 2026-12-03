;**********************************************************
; TABLA.ASM  (solucion)
;
; Modulo con el procedimiento renglon.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  renglon

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; RENGLON
;
; Forma el renglon "n x i = n*i" de la tabla.
;
; Parametros:   AX = n, BX = i, DI = cadena destino
; Regresa:      nada (la cadena queda en [DI])
;**********************************************************
proc    renglon
        push    ax              ; Preserva AX, DX, DI
        push    dx
        push    di
        call    escribenum      ; "n"
        mov     [byte di], ' '  ; " x "
        mov     [byte di+1], 'x'
        mov     [byte di+2], ' '
        add     di, 3
        push    ax
        mov     ax, bx          ; "i"
        call    escribenum
        pop     ax
        mov     [byte di], ' '  ; " = "
        mov     [byte di+1], '='
        mov     [byte di+2], ' '
        add     di, 3
        imul    bx              ; "n*i"
        call    escribenum
        mov     [byte di], 0    ; termina la cadena
        pop     di              ; Restaura DI, DX, AX
        pop     dx
        pop     ax
        ret
endp    renglon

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
