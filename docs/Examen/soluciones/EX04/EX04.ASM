;**********************************************************
; EX04.ASM  (solucion)
;
; Examen: contar vocales, consonantes y digitos.
;
;    Hola Mundo 2026 = 4 vocales, 5 consonantes, 4 digitos
;
; Modulos: EX04 (este), CUENTA, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; cuenta(cadena)  ->  AX vocales, BX consonantes, CX digitos
; aputi(AX); aputs(" vocales, ")
; aputi(BX); aputs(" consonantes, ")
; aputi(CX); aputs(" digitos")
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
svoc    db      ' vocales, ', 0
scons   db      ' consonantes, ', 0
sdig    db      ' digitos', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc, aputi: proc
        extrn   cuenta: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; cuenta(cadena)
        call    cuenta
        call    aputi           ; aputi(vocales)
        mov     si, offset svoc
        call    aputs
        mov     ax, bx          ; aputi(consonantes)
        call    aputi
        mov     si, offset scons
        call    aputs
        mov     ax, cx          ; aputi(digitos)
        call    aputi
        mov     si, offset sdig
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
