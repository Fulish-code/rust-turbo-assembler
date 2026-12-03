;**********************************************************
; EX27.ASM  (solucion)
;
; Examen: invertir los bits de una palabra (de EILOG3).
;
;    1 = 1000000000000000b = 8000h
;
; Modulos: EX27 (este), INVBITS, ASCII_N, STRING, STR_IO3.
;
; agets(cadena); r = invbits(aatoi(cadena))
; aputs(" = "); aitoa(r, 2); aputs
; aputs(" = "); aitoa(r, 16); aputs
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

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   aatoi: proc, aitoa: proc
        extrn   invbits: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset cadena ; AX = invbits(aatoi(cadena))
        call    aatoi
        call    invbits
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     bx, 2           ; muestra(r, 2)
        call    muestra
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     bx, 16          ; muestra(r, 16)
        call    muestra

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MUESTRA
;
; Despliega un numero en la base dada (con su sufijo).
;
; Parametros:   AX = numero, BX = base
; Regresa:      nada
;**********************************************************
proc    muestra
        push    si              ; Preserva SI
        mov     si, offset snum ; aitoa(n, base, snum)
        call    aitoa
        call    aputs           ; aputs(snum)
        pop     si              ; Restaura SI
        ret
endp    muestra

;****** CODIGO DE TERMINACION *****************************

        end     inicio
