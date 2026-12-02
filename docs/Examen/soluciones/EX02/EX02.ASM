;**********************************************************
; EX02.ASM  (solucion)
;
; Examen: palindromo.
; Lee una frase y dice si es palindromo, sin tomar en cuenta
; los espacios ni las mayusculas:
;
;    Anita lava la tina = SI es palindromo
;
; Modulos: EX02 (este), PALIN, STRING, STR_IO3.
;
; agets(cadena); aputs(" = ")
; if(espalin(cadena)) aputs("SI es palindromo")
; else aputs("NO es palindromo")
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
ssi     db      'SI es palindromo', 0
sno     db      'NO es palindromo', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   espalin: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; AX = espalin(cadena)
        call    espalin
        mov     si, offset ssi  ; if(AX) aputs("SI ...")
        cmp     ax, 0
        jne     @@muestra
        mov     si, offset sno  ; else aputs("NO ...")
@@muestra:
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
