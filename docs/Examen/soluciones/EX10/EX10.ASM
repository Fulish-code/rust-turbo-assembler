;**********************************************************
; EX10.ASM  (solucion)
;
; Examen: ano bisiesto.
;
;    2024 = bisiesto
;    1900 = no bisiesto
;
; Modulos: EX10 (este), BISIESTO, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; if(esbisiesto(asacanum(cadena))) aputs("bisiesto")
; else aputs("no bisiesto")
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
ssi     db      'bisiesto', 0
sno     db      'no bisiesto', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc, asacanum: proc
        extrn   esbisiesto: proc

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
        call    esbisiesto      ; AX = esbisiesto(AX)
        mov     si, offset ssi
        cmp     ax, 0
        jne     @@muestra
        mov     si, offset sno
@@muestra:
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
