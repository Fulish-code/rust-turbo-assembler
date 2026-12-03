;**********************************************************
; EX22.ASM  (solucion)
;
; Examen: evaluar dos formulas (de CAP4IA y CAP4IA2, Tema 4,
; pagina 44).
;
;    3 5 2 = w1 13, w2 4
;    10 2 0 = w1 20, w2 error
;
; Modulos: EX22 (este), FORMULA, CADNUM, STR_IO3.
;
; agets(cadena); x, y, z = asacanum(...)
; aputs(" = w1 "); aputi(formula1(x, y, z))
; aputs(", w2 "); w2 = formula2(x, y, z)
; if(CF) aputs("error") else aputi(w2)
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
sw1     db      ' = w1 ', 0
sw2     db      ', w2 ', 0
serror  db      'error', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   formula1: proc, formula2: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset cadena ; DX = x
        call    asacanum
        mov     dx, ax
        call    asacanum        ; BX = y
        mov     bx, ax
        call    asacanum        ; CX = z
        mov     cx, ax
        mov     ax, dx          ; AX = x

        mov     si, offset sw1  ; aputs(" = w1 ")
        call    aputs
        push    ax
        call    formula1        ; aputi(formula1(x, y, z))
        call    aputi
        pop     ax
        mov     si, offset sw2  ; aputs(", w2 ")
        call    aputs
        call    formula2        ; AX = formula2(x, y, z)
        jc      @@error
        call    aputi
        jmp     salir
@@error:
        mov     si, offset serror
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
