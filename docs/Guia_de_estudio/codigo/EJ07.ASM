;**********************************************************
; EJ07.ASM
;
; Calcula el n-esimo numero de Fibonacci.
; n (byte) = numero buscado, fibn (palabra) = Fib(n).
;
; El pseudocodigo de este programa es:
;
; AX = 0                ; Fib(0)
; BX = 1                ; Fib(1)
; CX = n
; if(CX == 0) goto fin
; do
; {
;     DX = AX + BX
;     AX = BX
;     BX = DX
; }
; while(--CX > 0)
; fin:
; fibn = AX
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
n       db      10
fibn    dw      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        xor     ax, ax          ; AX = Fib(0) = 0
        mov     bx, 1           ; BX = Fib(1) = 1
        mov     cl, [n]         ; CX = n
        xor     ch, ch
        jcxz    fin             ; if(CX == 0) goto fin
ciclo:                          ; do {
        mov     dx, ax          ;    DX = AX + BX
        add     dx, bx
        mov     ax, bx          ;    AX = BX
        mov     bx, dx          ;    BX = DX
        loop    ciclo           ; } while(--CX > 0)
fin:    mov     [fibn], ax      ; fibn = AX

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
