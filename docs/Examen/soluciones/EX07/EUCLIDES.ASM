;**********************************************************
; EUCLIDES.ASM  (solucion)
;
; Modulo con mcd (algoritmo de Euclides) y redfrac.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  mcd, redfrac

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MCD
;
; Maximo comun divisor (algoritmo de Euclides):
;
;    while(b != 0) { r = a % b; a = b; b = r; }
;
; Trabaja con los valores absolutos, asi que el resultado
; siempre es positivo.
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
; REDFRAC
;
; Reduce una fraccion dividiendo numerador y denominador
; entre su mcd. El signo queda en el numerador.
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
        mov     ax, si          ; num = num / mcd
        cwd
        idiv    bx
        mov     si, ax
        mov     ax, cx          ; den = den / mcd
        xor     dx, dx
        div     bx
        mov     dx, ax          ; AX = num, DX = den
        mov     ax, si
        pop     si              ; Restaura SI, CX, BX
        pop     cx
        pop     bx
        ret
endp    redfrac

;****** CODIGO DE TERMINACION *****************************

        end
