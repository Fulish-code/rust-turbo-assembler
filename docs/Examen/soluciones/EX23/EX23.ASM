;**********************************************************
; EX23.ASM  (solucion)
;
; Examen: complementar el i-esimo bit de un byte (de la
; TAREA404 y del examen ERI).
;
;    200 3 = 11000000b = 192
;    5 9 = error: bit
;
; Modulos: EX23 (este), COMPBIT, ASCII_N, STRING, CADNUM,
;          STR_IO3.
;
; agets(cadena); aputs(" = ")
; dato = asacanum(cadena); i = asacanum(...)
; if(i > 7) aputs("error: bit")
; else { r = compbit(dato, i); aitoa(r, 2); aputs; aputs(" = "); aputi(r) }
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
snum    db      20 dup(0)
sigual  db      ' = ', 0
serror  db      'error: bit', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc, aitoa: proc
        extrn   compbit: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; BX = dato
        call    asacanum
        mov     bx, ax
        call    asacanum        ; CX = i
        mov     cx, ax
        cmp     cx, 7           ; if(i > 7) error (sin signo:
        ja      @@error         ; tambien si es negativo)
        mov     al, bl          ; AL = compbit(dato, i)
        call    compbit
        xor     ah, ah          ; AX = resultado (byte)
        mov     bx, 2           ; aitoa(r, 2); aputs
        mov     si, offset snum
        call    aitoa
        call    aputs
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        call    aputi           ; aputi(r)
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
