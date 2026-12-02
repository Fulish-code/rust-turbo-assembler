;**********************************************************
; EX11.ASM  (solucion)
;
; Examen: n-esimo numero de Fibonacci (0 <= n <= 23).
;
;    10 = 55
;
; Modulos: EX11 (este), FIB, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; aputi(fibonacci(asacanum(cadena)))
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      TAMCAD dup(0)
sigual  db      ' = ', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   fibonacci: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; AX = asacanum(cadena)
        call    asacanum
        call    fibonacci       ; AX = fibonacci(AX)
        call    aputi           ; aputi(AX)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
