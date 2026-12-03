;**********************************************************
; EX31.ASM  (solucion)
;
; Examen: producto de dos palabras en 32 bits (de la
; TAREA402).
;
;    300 400 = 120000
;    65535 65535 = 4294836225
;
; Modulos: EX31 (este), MUL32, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; a = asacanum(cadena); b = asacanum(...)
; ultoa(a * b, salida); aputs(salida)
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
salida  db      20 dup(0)
sigual  db      ' = ', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc, asacanum: proc
        extrn   ultoa: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; BX = a
        call    asacanum
        mov     bx, ax
        call    asacanum        ; DX:AX = a * b (sin signo)
        mul     bx
        mov     si, offset salida ; ultoa(DX:AX, salida)
        call    ultoa
        call    aputs           ; aputs(salida)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
