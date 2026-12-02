;**********************************************************
; CADNUM.ASM  (no viene en el PDF)
;
; Modulo para sacar numeros de una cadena y desplegarlos:
; asacanum (cadena -> numero, avanzando SI) y aputi
; (despliega un numero con signo en decimal).
;
; A diferencia de aatoi, asacanum no necesita que la cadena
; tenga solo el numero: lee el numero que este en [SI] y
; deja SI justo despues de el. Sirve para cadenas como
; "6/12", "34 7 -2 21" o "100C".
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** INCLUSION DE ARCHIVOS *****************************

        include "dos_mac.inc"

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  asacanum, aputi

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ASACANUM
;
; Lee un numero decimal con signo de la cadena. Antes del
; numero se saltan los espacios. El signo (+ o -), si
; existe, va pegado a los digitos.
;
; Parametros:   SI = posicion en la cadena
; Regresa:      CF = 0: AX = numero, SI = despues del numero
;               CF = 1: no habia numero (AX = 0 y SI queda
;                       sin cambio)
;**********************************************************
proc    asacanum
        push    bx              ; Preserva BX, CX, DX
        push    cx
        push    dx
        push    si              ; Guarda SI por si no hay numero
@@esp:  cmp     [byte si], ' '  ; while([SI] == ' ')
        jne     @@signo         ;    SI++
        inc     si
        jmp     @@esp
@@signo:
        xor     cx, cx          ; CX = 0 (positivo)
        cmp     [byte si], '+'  ; if([SI] == '+')
        je      @@salta         ;    goto @@salta
        cmp     [byte si], '-'  ; if([SI] != '-')
        jne     @@digit         ;    goto @@digit
        mov     cx, 1           ; CX = 1 (negativo)
@@salta:
        inc     si              ; SI++
@@digit:
        mov     bl, [si]        ; if([SI] no es digito)
        cmp     bl, '0'         ;    no hay numero
        jb      @@nonum
        cmp     bl, '9'
        ja      @@nonum
        xor     ax, ax          ; n = 0
        mov     bx, 10
@@do:   mov     dl, [si]        ; while([SI] es digito)
        cmp     dl, '0'         ; {
        jb      @@fin
        cmp     dl, '9'
        ja      @@fin
        push    dx              ;    n = 10 * n + digito
        mul     bx
        pop     dx
        sub     dl, '0'
        xor     dh, dh
        add     ax, dx
        inc     si              ;    SI++
        jmp     @@do            ; }
@@fin:  jcxz    @@ok            ; if(negativo)
        neg     ax              ;    n = -n
@@ok:   add     sp, 2           ; Descarta el SI guardado
        pop     dx              ; Restaura DX, CX, BX
        pop     cx
        pop     bx
        clc                     ; CF = 0: si habia numero
        ret
@@nonum:
        xor     ax, ax          ; AX = 0
        pop     si              ; SI sin cambio
        pop     dx              ; Restaura DX, CX, BX
        pop     cx
        pop     bx
        stc                     ; CF = 1: no habia numero
        ret
endp    asacanum

;**********************************************************
; APUTI
;
; Despliega un numero con signo en decimal, sin sufijo
; (por ejemplo -17 o 46368).
;
; Parametros:   AX = numero
; Regresa:      nada (no modifica ningun registro)
;**********************************************************
proc    aputi
        push    ax              ; Preserva AX, BX, CX, DX
        push    bx
        push    cx
        push    dx
        cmp     ax, 0           ; if(n < 0)
        jge     @@pos           ; {
        push    ax              ;    despliega '-'
        mov     dl, '-'
        aputchar
        pop     ax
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
@@desp: pop     dx              ; los digitos salen al derecho
        add     dl, '0'
        aputchar
        loop    @@desp
        pop     dx              ; Restaura DX, CX, BX, AX
        pop     cx
        pop     bx
        pop     ax
        ret
endp    aputi

;****** CODIGO DE TERMINACION *****************************

        end
