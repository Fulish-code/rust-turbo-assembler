;**********************************************************
; EX18.ASM  (solucion)
;
; Examen: calculadora en tres bases (CALCULA2, problema 2
; del Tema 8). La entrada es "dato1 op dato2" con un
; espacio a cada lado de op (+ - * /); los datos son
; palabras sin signo en decimal, binario (b) o hex (h):
;
;    36h + 156d = 210d = 11010010b = D2h
;
; Modulos: EX18 (este), CALCULA, ASCII_N, STRING, STR_IO3.
;
; agets(soper); aputs(" = ")
; sscan(soper) -> AX dato1, BX dato2, CX operacion
; switch(operacion) { ... }
; sprint(AX, sresul); aputs(sresul)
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
soper   db      TAMCAD dup(0)
sresul  db      TAMCAD dup(0)
sigual  db      ' = ', 0
sdiv0   db      'error: division entre 0', 0
soperr  db      'error: operacion', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   sscan: proc, sprint: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset soper ; agets(soper)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs

        mov     si, offset soper ; AX = dato1, BX = dato2
        call    sscan           ; CX = operacion

        cmp     cl, '+'         ; switch(CL)
        je      @@suma
        cmp     cl, '-'
        je      @@resta
        cmp     cl, '*'
        je      @@mult
        cmp     cl, '/'
        je      @@divi
        mov     si, offset soperr ; default: error
        jmp     @@muestra

@@suma: add     ax, bx          ; case '+': AX += BX
        jmp     @@imprime
@@resta:
        sub     ax, bx          ; case '-': AX -= BX
        jmp     @@imprime
@@mult: mul     bx              ; case '*': AX *= BX
        jmp     @@imprime
@@divi: cmp     bx, 0           ; case '/': if(BX == 0)
        jne     @@sidiv
        mov     si, offset sdiv0 ;    error
        jmp     @@muestra
@@sidiv:
        xor     dx, dx          ; AX = DX:AX / BX
        div     bx

@@imprime:
        mov     si, offset sresul ; sprint(AX, sresul)
        call    sprint
@@muestra:
        call    aputs           ; aputs(SI)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
