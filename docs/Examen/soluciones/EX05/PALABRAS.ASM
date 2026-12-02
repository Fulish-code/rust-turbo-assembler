;**********************************************************
; PALABRAS.ASM  (solucion)
;
; Modulo con el procedimiento cuentapal.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  cuentapal

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; CUENTAPAL
;
; Cuenta las palabras de una cadena. Una palabra empieza
; en cada caracter que no es espacio y que va despues de un
; espacio (o al inicio de la cadena).
;
; Parametros:   SI = cadena
; Regresa:      CX = numero de palabras
;**********************************************************
proc    cuentapal
        push    ax              ; Preserva AX, BX
        push    bx
        xor     cx, cx          ; palabras = 0
        mov     bx, si          ; BX = cadena
        mov     ah, ' '         ; AH = caracter anterior
@@whi:  mov     al, [bx]        ; while([BX] != 0)
        cmp     al, 0           ; {
        je      @@fin
        cmp     al, ' '         ;    if([BX] != ' ' &&
        je      @@sig
        cmp     ah, ' '         ;       anterior == ' ')
        jne     @@sig
        inc     cx              ;       palabras++
@@sig:  mov     ah, al          ;    anterior = [BX]
        inc     bx              ;    BX++
        jmp     @@whi           ; }
@@fin:  pop     bx              ; Restaura BX, AX
        pop     ax
        ret
endp    cuentapal

;****** CODIGO DE TERMINACION *****************************

        end
