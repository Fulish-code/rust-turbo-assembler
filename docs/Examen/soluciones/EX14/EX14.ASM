;**********************************************************
; EX14.ASM  (solucion)
;
; Examen: descomponer un numero en factores primos
; (2 <= n <= 32767). Si n es 1 se despliega 1.
;
;    84 = 2*2*3*7
;    97 = 97
;
; Modulos: EX14 (este), FACTOR, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; CX = factoriza(asacanum(cadena), factores)
; if(CX == 0) aputs("1")
; else for(i = 0; i < CX; i++) {
;    if(i > 0) aputs("*"); aputi(factores[i]) }
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81
MAXFAC  equ     16

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      TAMCAD dup(0)
factores dw     MAXFAC dup(0)
sigual  db      ' = ', 0
spor    db      '*', 0
suno    db      '1', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   factoriza: proc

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
        mov     di, offset factores ; CX = factoriza(AX, factores)
        call    factoriza
        jcxz    @@uno           ; if(CX == 0) aputs("1")

        mov     bx, offset factores
        jmp     @@factor        ; el primero va sin '*'
@@otro: mov     si, offset spor ; aputs("*")
        call    aputs
@@factor:
        mov     ax, [bx]        ; aputi(factores[i])
        call    aputi
        add     bx, 2
        loop    @@otro
        jmp     salir

@@uno:  mov     si, offset suno
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
