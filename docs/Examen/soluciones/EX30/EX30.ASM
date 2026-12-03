;**********************************************************
; EX30.ASM  (solucion)
;
; Examen: suma de cuadrados (de la TAREA504 y de CUAD).
;
;    4 = 1 + 4 + 9 + 16 = 30
;    41 = error: n entre 1 y 40
;
; Modulos: EX30 (este), CUADRA, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = "); n = asacanum(cadena)
; if(n < 1 || n > 40) aputs("error: n entre 1 y 40")
; else {
;    for(i = 1; i <= n; i++) { if(i > 1) aputs(" + "); aputi(i * i) }
;    aputs(" = "); aputi(sumacuad(n))
; }
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81
MAXN    equ     40              ; 1 + 4 + ... + 1600 = 22140

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      TAMCAD dup(0)
sigual  db      ' = ', 0
smas    db      ' + ', 0
serror  db      'error: n entre 1 y 40', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   sumacuad: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; CX = n = asacanum(cadena)
        call    asacanum
        mov     cx, ax
        cmp     cx, 1           ; if(n fuera de rango) error
        jl      @@error
        cmp     cx, MAXN
        jg      @@error

        mov     bx, 1           ; for(i = 1; i <= n; i++)
@@for:  cmp     bx, 1           ; {
        je      @@cuad          ;    if(i > 1) aputs(" + ")
        mov     si, offset smas
        call    aputs
@@cuad: mov     ax, bx          ;    aputi(i * i)
        mul     bx
        call    aputi
        inc     bx
        cmp     bx, cx
        jle     @@for           ; }

        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     ax, cx          ; aputi(sumacuad(n))
        call    sumacuad
        call    aputi
        jmp     salir
@@error:
        mov     si, offset serror
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
