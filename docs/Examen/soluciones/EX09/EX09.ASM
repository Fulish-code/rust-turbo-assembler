;**********************************************************
; EX09.ASM  (solucion)
;
; Examen: maximo comun divisor y minimo comun multiplo.
;
;    12 18 = mcd 6, mcm 36
;
; Modulos: EX09 (este), MCDMCM, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; a = asacanum(cadena); b = asacanum(SI)
; aputs("mcd "); aputi(mcd(a, b))
; aputs(", mcm "); aputi(mcm(a, b))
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
smcd    db      'mcd ', 0
smcm    db      ', mcm ', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   mcd: proc, mcm: proc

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
        call    asacanum        ; CX = b
        mov     cx, ax

        mov     si, offset smcd ; aputs("mcd ")
        call    aputs
        mov     ax, bx          ; aputi(mcd(a, b))
        mov     dx, cx
        call    mcd
        call    aputi
        mov     si, offset smcm ; aputs(", mcm ")
        call    aputs
        mov     ax, bx          ; aputi(mcm(a, b))
        mov     dx, cx
        call    mcm
        call    aputi

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
