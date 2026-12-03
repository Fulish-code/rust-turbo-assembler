;**********************************************************
; MUL32.ASM  (solucion)
;
; Modulo con el procedimiento ultoa.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  ultoa

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ULTOA
;
; Convierte un numero de 32 bits sin signo a una cadena en
; decimal. Cada digito sale de dividir DX:AX entre 10 en dos
; pasos (primero la parte alta, luego la baja con el residuo
; de la alta), para que el cociente nunca desborde div.
;
; Parametros:   DX:AX = numero, SI = cadena destino
; Regresa:      nada (la cadena queda en [SI])
;**********************************************************
proc    ultoa
        push    ax              ; Preserva AX, BX, CX, DX, DI
        push    bx
        push    cx
        push    dx
        push    di
        mov     bx, 10
        xor     cx, cx          ; CX = numero de digitos
@@do:   push    ax              ; do {
        mov     ax, dx          ;    alto / 10
        xor     dx, dx
        div     bx              ;    AX = alto / 10, DX = alto % 10
        mov     di, ax          ;    DI = nuevo alto
        pop     ax              ;    (DX:AX) / 10 con DX < 10
        div     bx              ;    AX = nuevo bajo, DX = digito
        push    dx              ;    guarda el digito
        inc     cx
        mov     dx, di          ;    DX:AX = n / 10
        cmp     dx, 0           ; } while(n != 0)
        jne     @@do
        cmp     ax, 0
        jne     @@do
        mov     di, si          ; los digitos salen al derecho
@@escr: pop     dx
        add     dl, '0'
        mov     [di], dl
        inc     di
        loop    @@escr
        mov     [byte di], 0    ; termina la cadena
        pop     di              ; Restaura DI, DX, CX, BX, AX
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret
endp    ultoa

;****** CODIGO DE TERMINACION *****************************

        end
