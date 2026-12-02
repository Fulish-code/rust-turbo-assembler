;**********************************************************
; CALCULA.ASM  (solucion)
;
; Modulo con sscan y sprint (problema 2 del Tema 7). Usa
; aatoi y aitoa de ASCII_N, y astrlen y astrcat de STRING.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81

;****** VARIABLES DEL MODULO ******************************

        dataseg

sigual  db      ' = ', 0

;****** CODIGO DEL MODULO *********************************

        codeseg

        extrn   aatoi: proc, aitoa: proc
        extrn   astrlen: proc, astrcat: proc
        public  sscan, sprint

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

        end
