;**********************************************************
; EX21.ASM  (solucion)
;
; Examen: tabla de multiplicar (de la practica TABLA).
;
;    7
;    7 x 1 = 7
;    7 x 2 = 14
;    ...
;    7 x 10 = 70
;
; Modulos: EX21 (este), TABLA, CADNUM, STR_IO3.
;
; agets(cadena); n = asacanum(cadena)
; for(i = 1; i <= 10; i++) {
;    aputs(CR LF); renglon(n, i, salida); aputs(salida)
; }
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
salida  db      TAMCAD dup(0)
ssalto  db      13, 10, 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc, asacanum: proc
        extrn   renglon: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset cadena ; AX = n = asacanum(cadena)
        call    asacanum
        mov     bx, 1           ; for(i = 1; i <= 10; i++)
        mov     di, offset salida
@@for:  mov     si, offset ssalto ; {
        call    aputs           ;    aputs(CR LF)
        call    renglon         ;    renglon(n, i, salida)
        mov     si, di          ;    aputs(salida)
        call    aputs
        inc     bx
        cmp     bx, 10
        jle     @@for           ; }

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
