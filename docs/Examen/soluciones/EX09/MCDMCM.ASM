;**********************************************************
; MCDMCM.ASM  (solucion)
;
; Modulo con mcd (algoritmo de Euclides) y mcm.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  mcd, mcm

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MCD
;
; Maximo comun divisor de dos enteros positivos
; (algoritmo de Euclides):
;
;    while(b != 0) { r = a % b; a = b; b = r; }
;
; Parametros:   AX = a, DX = b
; Regresa:      AX = mcd(a, b)
;**********************************************************
proc    mcd
        push    bx              ; Preserva BX, DX
        push    dx
        mov     bx, dx          ; BX = b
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
; Minimo comun multiplo: mcm(a, b) = a / mcd(a, b) * b
; (se divide antes de multiplicar para no desbordar).
;
; Parametros:   AX = a, DX = b
; Regresa:      DX:AX = mcm(a, b)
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

;****** CODIGO DE TERMINACION *****************************

        end
