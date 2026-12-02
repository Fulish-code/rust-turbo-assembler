;**********************************************************
; EX07.ASM  (solucion)
;
; Examen: reducir una fraccion (algoritmo de Euclides).
;
;    6/12 = 1/2
;    5/0 = error: denominador 0
;
; Modulos: EX07 (este), EUCLIDES, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; num = asacanum(cadena); SI++ (salta '/')
; den = asacanum(SI)
; if(den == 0) aputs("error: denominador 0")
; else { redfrac(num, den); aputi(num); aputs("/"); aputi(den) }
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
sdiag   db      '/', 0
serror  db      'error: denominador 0', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   redfrac: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs

        mov     si, offset cadena ; BX = numerador
        call    asacanum
        mov     bx, ax
        inc     si              ; salta la '/'
        call    asacanum        ; DX = denominador
        mov     dx, ax
        cmp     dx, 0           ; if(den == 0)
        jne     @@reduce
        mov     si, offset serror ;   error
        call    aputs
        jmp     salir
@@reduce:
        mov     ax, bx          ; redfrac(num, den)
        call    redfrac
        call    aputi           ; aputi(num)
        mov     si, offset sdiag ; aputs("/")
        call    aputs
        mov     ax, dx          ; aputi(den)
        call    aputi

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
