;**********************************************************
; EX13.ASM  (solucion)
;
; Examen: un numero en las tres bases y sus bits en 1.
; La entrada puede estar en decimal (200 o 200d), binario
; (11001000b) o hexadecimal (C8h):
;
;    200 = 200d = 11001000b = C8h, 3 bits en 1
;
; Modulos: EX13 (este), BITS, ASCII_N, STRING, CADNUM,
;          STR_IO3.
;
; agets(cadena); aputs(" = ")
; n = aatoi(cadena)
; aitoa(n, 10); aputs; aputs(" = ")
; aitoa(n, 2);  aputs; aputs(" = ")
; aitoa(n, 16); aputs; aputs(", ")
; aputi(cuentabits(n)); aputs(" bits en 1")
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
scoma   db      ', ', 0
sbits   db      ' bits en 1', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc, aputi: proc
        extrn   aatoi: proc, aitoa: proc
        extrn   cuentabits: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; AX = aatoi(cadena)
        call    aatoi

        mov     bx, 10          ; decimal
        call    muestra
        mov     si, offset sigual
        call    aputs
        mov     bx, 2           ; binario
        call    muestra
        mov     si, offset sigual
        call    aputs
        mov     bx, 16          ; hexadecimal
        call    muestra
        mov     si, offset scoma
        call    aputs

        call    cuentabits      ; aputi(cuentabits(n))
        mov     ax, cx
        call    aputi
        mov     si, offset sbits
        call    aputs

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
