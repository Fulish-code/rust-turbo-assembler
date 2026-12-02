;**********************************************************
; EX05.ASM  (solucion)
;
; Examen: contar palabras.
; Las palabras estan separadas por uno o mas espacios:
;
;    el gato   come = 3 palabras
;    hola = 1 palabra
;
; Modulos: EX05 (este), PALABRAS, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; CX = cuentapal(cadena); aputi(CX)
; if(CX == 1) aputs(" palabra") else aputs(" palabras")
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
suna    db      ' palabra', 0
svarias db      ' palabras', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc, aputi: proc
        extrn   cuentapal: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; CX = cuentapal(cadena)
        call    cuentapal
        mov     ax, cx          ; aputi(CX)
        call    aputi
        mov     si, offset suna ; if(CX == 1) " palabra"
        cmp     cx, 1
        je      @@muestra
        mov     si, offset svarias ; else " palabras"
@@muestra:
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
