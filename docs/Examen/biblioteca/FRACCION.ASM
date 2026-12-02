;**********************************************************
; FRACCION.ASM  (no viene en el PDF)
;
; Modulo con mcd, mcm y redfrac, con los parametros que
; pide el problema del Tema 6 (ARITFRAC). mcd usa el
; algoritmo de Euclides.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  mcd, mcm, redfrac

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MCD
;
; Maximo comun divisor de dos enteros con signo (algoritmo
; de Euclides). El resultado siempre es positivo; mcd(a, 0)
; es |a|.
;
; Parametros:   AX = a, DX = b
; Regresa:      AX = mcd(a, b)
;**********************************************************
proc    mcd
        push    bx              ; Preserva BX, DX
        push    dx
        cmp     ax, 0           ; a = |a|
        jge     @@absb
        neg     ax
@@absb: cmp     dx, 0           ; b = |b|
        jge     @@ini
        neg     dx
@@ini:  mov     bx, dx          ; BX = b
@@whi:  cmp     bx, 0           ; while(b != 0)
        je      @@fin           ; {
        xor     dx, dx          ;    r = a % b
        div     bx
        mov     ax, bx          ;    a = b
        mov     bx, dx          ;    b = r
        jmp     @@whi           ; }
@@fin:  pop     dx              ; Restaura DX, BX
        pop     bx
        ret
endp    mcd

;**********************************************************
; MCM
;
; Minimo comun multiplo de dos enteros positivos.
;
; Parametros:   AX = a, DX = b
; Regresa:      DX:AX = mcm(a, b) = a / mcd(a, b) * b
;**********************************************************
proc    mcm
        push    bx              ; Preserva BX, CX
        push    cx
        mov     bx, ax          ; BX = a, CX = b
        mov     cx, dx
        call    mcd             ; AX = mcd(a, b)
        xchg    ax, bx          ; AX = a, BX = mcd
        xor     dx, dx          ; AX = a / mcd
        div     bx
        mul     cx              ; DX:AX = a / mcd * b
        pop     cx              ; Restaura CX, BX
        pop     bx
        ret
endp    mcm

;**********************************************************
; REDFRAC
;
; Reduce una fraccion a su minima expresion. El signo queda
; en el numerador (el denominador sale positivo) y 0/n
; queda como 0/1.
;
; Parametros:   AX = numerador, DX = denominador (no 0)
; Regresa:      AX = numerador, DX = denominador
;**********************************************************
proc    redfrac
        push    bx              ; Preserva BX, CX, SI
        push    cx
        push    si
        cmp     dx, 0           ; if(den < 0)
        jge     @@pos           ; {
        neg     ax              ;    num = -num
        neg     dx              ;    den = -den
@@pos:                          ; }
        mov     si, ax          ; SI = num, CX = den
        mov     cx, dx
        call    mcd             ; BX = mcd(num, den)
        mov     bx, ax
        cmp     bx, 0           ; if(mcd == 0) (num = den = 0)
        je      @@fin           ;    no se divide
        mov     ax, si          ; num = num / mcd
        cwd
        idiv    bx
        mov     si, ax
        mov     ax, cx          ; den = den / mcd
        xor     dx, dx
        div     bx
        mov     cx, ax
@@fin:  mov     ax, si          ; AX = num, DX = den
        mov     dx, cx
        pop     si              ; Restaura SI, CX, BX
        pop     cx
        pop     bx
        ret
endp    redfrac

;****** CODIGO DE TERMINACION *****************************

        end
