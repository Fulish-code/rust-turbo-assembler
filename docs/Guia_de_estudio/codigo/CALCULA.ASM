;**********************************************************
; CALCULA.ASM
;
; Programa que realiza las cuatro operaciones con dos datos
; de tipo palabra sin signo. Lee del teclado una cadena como
;
;       36h + 156d
;
; (un espacio antes y despues de la operacion) y despliega
;
;       210d = 11010010b = D2h
;
; Modulos: CALCULA (este), ASCII_N, STRING, STR_IO.
;
; El pseudocodigo de este programa es:
;
; agets(soper)
; op = sscan(soper, &dato1, &dato2)
; switch(op) { '+', '-', '*', '/' }
; sprint(sresul, resultado)
; aputs(sresul)
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     80
CR      equ     13
LF      equ     10

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
soper   db      TAMCAD dup(0)
sresul  db      TAMCAD dup(0)
spide   db      'Operacion? ', 0
snl     db      CR, LF, 0
sigual  db      ' = ', 0
sdiv0   db      'Error: Div/0', 0
soperr  db      'Error: Oper ?', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aatoi: proc, aitoa: proc
        extrn   astrlen: proc, astrcat: proc
        extrn   aputs: proc, agets: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     si, offset spide ; aputs("Operacion? ")
        call    aputs
        mov     di, offset soper ; agets(soper)
        call    agets
        mov     si, offset snl  ; salto de linea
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
        mov     si, offset sresul ; sprint(sresul, AX)
        call    sprint
@@muestra:
        call    aputs           ; aputs(SI)
        mov     si, offset snl
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; SSCAN
;
; Obtiene de la cadena los dos datos y la operacion. El
; formato es "dato1 op dato2" con un espacio a cada lado de
; op. Modifica la cadena (pone un 0 despues de dato1).
;
; Parametros:   SI = cadena
; Regresa:      AX = dato1, BX = dato2, CX = operacion
;**********************************************************
proc    sscan
        push    dx              ; Preserva DX, SI, DI
        push    si
        push    di
        mov     di, si          ; DI = cadena
        mov     al, ' '         ; busca el primer espacio
        mov     cx, TAMCAD
        cld
        repne   scasb           ; DI queda despues del espacio
        mov     [byte di-1], 0  ; termina la cadena de dato1
        call    aatoi           ; AX = dato1 (SI = cadena)
        mov     dx, ax          ; DX = dato1
        mov     cl, [di]        ; CX = caracter de operacion
        xor     ch, ch
        add     di, 2           ; salta "op " y apunta a dato2
        mov     si, di
        call    aatoi           ; AX = dato2
        mov     bx, ax          ; BX = dato2
        mov     ax, dx          ; AX = dato1
        pop     di              ; Restaura DI, SI, DX
        pop     si
        pop     dx
        ret
endp    sscan

;**********************************************************
; SPRINT
;
; Forma la cadena "n en decimal = n en binario = n en hex".
;
; Parametros:   AX = n, SI = cadena destino
; Regresa:      nada (la cadena queda en [SI])
;**********************************************************
proc    sprint
        push    bx              ; Preserva BX, CX, SI, DI
        push    cx
        push    si
        push    di
        mov     di, si          ; DI = cadena (destino de astrcat)

        mov     bx, 10          ; cadena = itoa(n, 10)
        call    aitoa
        call    agrega          ; cadena += " = " + itoa(n, 2)
        mov     bx, 2
        call    aitoa
        call    agrega          ; cadena += " = " + itoa(n, 16)
        mov     bx, 16
        call    aitoa

        pop     di              ; Restaura DI, SI, CX, BX
        pop     si
        pop     cx
        pop     bx
        ret
endp    sprint

;**********************************************************
; AGREGA  (solo la llama sprint)
;
; Agrega " = " al final de la cadena [DI] y deja SI
; apuntando al nuevo final para que aitoa escriba ahi.
;
; Parametros:   DI = cadena
; Regresa:      SI = fin de la cadena
;**********************************************************
proc    agrega
        mov     si, offset sigual ; cadena += " = "
        call    astrcat
        mov     si, di          ; SI = cadena + strlen(cadena)
        call    astrlen
        add     si, cx
        ret
endp    agrega

;****** CODIGO DE TERMINACION *****************************

        end     inicio
