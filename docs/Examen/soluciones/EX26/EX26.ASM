;**********************************************************
; EX26.ASM  (solucion)
;
; Examen: bit de paridad (de la TAREA407 y de los examenes
; EX y P2).
;
;    7 = 10000111b = 135
;    200 = error: dato mayor que 127
;
; Modulos: EX26 (este), PARIDAD, ASCII_N, STRING, CADNUM,
;          STR_IO3.
;
; agets(cadena); aputs(" = "); dato = aatoi(cadena)
; if(dato > 127) aputs("error: dato mayor que 127")
; else { r = paridad(dato); aitoa(r, 2); aputs; aputs(" = "); aputi(r) }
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
serror  db      'error: dato mayor que 127', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   aatoi: proc, aitoa: proc, aputi: proc
        extrn   paridad: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; AX = dato = aatoi(cadena)
        call    aatoi
        cmp     ax, 127         ; if(dato > 127) error
        ja      @@error
        call    paridad         ; AL = paridad(dato)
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
