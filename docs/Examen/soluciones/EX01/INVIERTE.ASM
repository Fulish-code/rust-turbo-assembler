;**********************************************************
; INVIERTE.ASM  (solucion)
;
; Modulo con el procedimiento invierte.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        extrn   astrlen: proc
        public  invierte

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; INVIERTE
;
; Invierte una cadena terminada en 0 en su lugar: un indice
; avanza desde el inicio y otro retrocede desde el final,
; intercambiando caracteres hasta que se cruzan.
;
; Parametros:   SI = cadena
; Regresa:      SI = cadena (ya invertida)
;**********************************************************
proc    invierte
        push    ax              ; Preserva AX, BX, CX, DI
        push    bx
        push    cx
        push    di
        call    astrlen         ; CX = strlen(cadena)
        mov     bx, si          ; BX = inicio
        mov     di, si          ; DI = final (ultimo caracter)
        add     di, cx
        dec     di
@@whi:  cmp     bx, di          ; while(BX < DI)
        jae     @@fin           ; {
        mov     al, [bx]        ;    intercambia [BX] y [DI]
        mov     ah, [di]
        mov     [bx], ah
        mov     [di], al
        inc     bx              ;    BX++
        dec     di              ;    DI--
        jmp     @@whi           ; }
@@fin:  pop     di              ; Restaura DI, CX, BX, AX
        pop     cx
        pop     bx
        pop     ax
        ret
endp    invierte

;****** CODIGO DE TERMINACION *****************************

        end
