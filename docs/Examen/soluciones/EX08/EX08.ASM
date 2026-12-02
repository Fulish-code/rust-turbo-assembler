;**********************************************************
; EX08.ASM  (solucion)
;
; Examen: operaciones con fracciones.
; La entrada es "a/b op c/d" con op = + - * o /. El
; resultado sale reducido:
;
;    1/2 + 1/3 = 5/6
;
; Modulos: EX08 (este), ARITFRAC, FRACCION, CADNUM,
;          STR_IO3.
;
; agets(cadena); aputs(" = ")
; a = asacanum(); salta '/'; b = asacanum()
; salta espacios; op = [SI++]
; c = asacanum(); salta '/'; d = asacanum()
; switch(op) { addfrac, subfrac, mulfrac o divfrac }
; aputi(num); aputs("/"); aputi(den)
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
sdiag   db      '/', 0
soperr  db      'error: operacion', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   addfrac: proc, subfrac: proc
        extrn   mulfrac: proc, divfrac: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs

        mov     si, offset cadena ; primera fraccion
        call    asacanum        ; [num1] en la pila
        push    ax
        inc     si              ; salta la '/'
        call    asacanum        ; [den1] en la pila
        push    ax
@@esp:  lodsb                   ; AL = operacion (salta
        cmp     al, ' '         ;      los espacios)
        je      @@esp
        mov     di, ax          ; DI = operacion
        call    asacanum        ; BX = num2
        mov     bx, ax
        inc     si              ; salta la '/'
        call    asacanum        ; CX = den2
        mov     cx, ax
        pop     dx              ; DX = den1
        pop     ax              ; AX = num1

        xchg    ax, di          ; AL = operacion, DI = num1
        cmp     al, '+'         ; switch(operacion)
        je      @@suma
        cmp     al, '-'
        je      @@resta
        cmp     al, '*'
        je      @@mult
        cmp     al, '/'
        je      @@divi
        mov     si, offset soperr ; default: error
        call    aputs
        jmp     salir
@@suma: mov     ax, di
        call    addfrac
        jmp     @@muestra
@@resta:
        mov     ax, di
        call    subfrac
        jmp     @@muestra
@@mult: mov     ax, di
        call    mulfrac
        jmp     @@muestra
@@divi: mov     ax, di
        call    divfrac
@@muestra:
        call    aputi           ; aputi(num)
        mov     si, offset sdiag ; aputs("/")
        call    aputs
        mov     ax, dx          ; aputi(den)
        call    aputi

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
