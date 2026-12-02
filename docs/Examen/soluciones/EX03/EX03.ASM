;**********************************************************
; EX03.ASM  (solucion)
;
; Examen: tipo titulo.
; Lee una frase y la despliega con la primera letra de cada
; palabra en mayuscula y las demas en minuscula:
;
;    hOLA mundo = Hola Mundo
;
; Modulos: EX03 (este), TITULO, STRING2, STR_IO3.
;
; agets(cadena); aputs(" = ")
; atitulo(cadena); aputs(cadena)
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
        extrn   atitulo: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; atitulo(cadena)
        call    atitulo
        call    aputs           ; aputs(cadena)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
