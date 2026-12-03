;**********************************************************
; EX20.ASM  (solucion)
;
; Examen: sucesion de 1 a n (de las practicas SUCES, P y
; NEGPOS).
;
;    5 = 1 2 3 4 5
;    -3 = -1 -2 -3
;    0 = cero
;
; Modulos: EX20 (este), SUCESION, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = "); n = asacanum(cadena)
; if(n == 0) aputs("cero")
; else if(n < -20 || n > 20) aputs("error: fuera de rango")
; else { sucesion(n, salida); aputs(salida) }
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81
MAXN    equ     20

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      TAMCAD dup(0)
salida  db      TAMCAD dup(0)
sigual  db      ' = ', 0
scero   db      'cero', 0
serror  db      'error: fuera de rango', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc, asacanum: proc
        extrn   sucesion: proc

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
        mov     si, offset scero
        cmp     ax, 0           ; if(n == 0) "cero"
        je      @@muestra
        mov     si, offset serror
        cmp     ax, -MAXN       ; if(n fuera de rango) error
        jl      @@muestra
        cmp     ax, MAXN
        jg      @@muestra
        mov     di, offset salida ; sucesion(n, salida)
        call    sucesion
        mov     si, di
@@muestra:
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
