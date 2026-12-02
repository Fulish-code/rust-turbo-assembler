;**********************************************************
; EX01.ASM  (solucion)
;
; Examen: invertir una cadena.
; Lee una cadena y despliega " = " y la cadena invertida:
;
;    hola mundo = odnum aloh
;
; Modulos: EX01 (este), INVIERTE, STRING, STR_IO3.
;
; agets(cadena); aputs(" = ")
; invierte(cadena); aputs(cadena)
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
        extrn   invierte: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; invierte(cadena)
        call    invierte
        call    aputs           ; aputs(cadena)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
