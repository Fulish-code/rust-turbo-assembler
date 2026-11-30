;**********************************************************
; EJ10.ASM
;
; Reduce la fraccion numer/denom a su minima expresion
; usando los procedimientos mcd y redfrac. redfrac usa
; variables locales en la pila con la directiva local.
;
; El pseudocodigo de este programa es:
;
; AX = numer
; DX = denom
; redfrac()
; numer = AX
; denom = DX
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
numer   dw      12
denom   dw      60

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     ax, [numer]     ; AX = numer
        mov     dx, [denom]     ; DX = denom
        call    redfrac         ; redfrac()
        mov     [numer], ax     ; numer = AX
        mov     [denom], dx     ; denom = DX

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MCD
;
; Obtiene el maximo comun divisor de dos numeros no
; signados (algoritmo de Euclides).
;
; Parametros:   AX = a, DX = b
; Regresa:      AX = mcd(a, b)
;
; El pseudocodigo de este procedimiento es:
;
; while(b != 0)
; {
;     r = a % b
;     a = b
;     b = r
; }
; return a
;**********************************************************
proc    mcd
        push    bx              ; Preserva BX, DX
        push    dx
        mov     bx, dx          ; BX = b
@@whi:  cmp     bx, 0           ; while(b != 0)
        je      @@fin           ; {
        xor     dx, dx          ;    DX = a % b
        div     bx
        mov     ax, bx          ;    a = b
        mov     bx, dx          ;    b = r
        jmp     @@whi           ; }
@@fin:  pop     dx              ; Restaura DX, BX
        pop     bx
        ret                     ; return a (en AX)
endp    mcd

;**********************************************************
; REDFRAC
;
; Reduce una fraccion a su minima expresion.
;
; Parametros:   AX = numerador, DX = denominador
; Regresa:      AX = numerador reducido
;               DX = denominador reducido
;**********************************************************
proc    redfrac
        local   num: word, den: word = tamVarsLoc
        push    bp              ; Preserva BP
        mov     bp, sp          ; Crea las variables
        sub     sp, tamVarsLoc  ; locales en la pila
        push    bx              ; Preserva BX

        mov     [num], ax       ; num = numerador
        mov     [den], dx       ; den = denominador
        call    mcd             ; BX = mcd(num, den)
        mov     bx, ax
        xor     dx, dx          ; num = num / BX
        mov     ax, [num]
        div     bx
        mov     [num], ax
        xor     dx, dx          ; DX = den / BX
        mov     ax, [den]
        div     bx
        mov     dx, ax
        mov     ax, [num]       ; AX = num

        pop     bx              ; Restaura BX
        mov     sp, bp          ; Elimina variables locales
        pop     bp              ; Restaura BP
        ret
endp    redfrac

;****** CODIGO DE TERMINACION *****************************

        end     inicio
