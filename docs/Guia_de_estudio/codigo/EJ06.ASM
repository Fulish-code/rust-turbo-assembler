;**********************************************************
; EJ06.ASM
;
; Determina si el anho en la variable anho es bisiesto.
; resul = 1 si es bisiesto, 0 si no.
; Bisiesto: divisible entre 4 y no entre 100, a menos que
; sea divisible entre 400.
;
; El pseudocodigo de este programa es:
;
; if(anho % 400 == 0) goto essi
; if(anho % 100 == 0) goto esno
; if(anho % 4 != 0) goto esno
; essi:  resul = 1; goto fin
; esno:  resul = 0
; fin:
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
anho    dw      2024
resul   db      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     ax, [anho]      ; if(anho % 400 == 0)
        xor     dx, dx
        mov     bx, 400
        div     bx
        cmp     dx, 0
        je      essi            ;    goto essi

        mov     ax, [anho]      ; if(anho % 100 == 0)
        xor     dx, dx
        mov     bx, 100
        div     bx
        cmp     dx, 0
        je      esno            ;    goto esno

        mov     ax, [anho]      ; if(anho % 4 != 0)
        xor     dx, dx
        mov     bx, 4
        div     bx
        cmp     dx, 0
        jne     esno            ;    goto esno

essi:   mov     [resul], 1      ; resul = 1
        jmp     fin
esno:   mov     [resul], 0      ; resul = 0
fin:

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
