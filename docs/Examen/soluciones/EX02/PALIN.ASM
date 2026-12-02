;**********************************************************
; PALIN.ASM  (solucion)
;
; Modulo con el procedimiento espalin.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        extrn   astrlen: proc, astrupr: proc
        public  espalin

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ESPALIN
;
; Dice si una cadena es palindromo, sin tomar en cuenta los
; espacios ni las mayusculas. Compara el primer caracter con
; el ultimo, el segundo con el penultimo, etc., saltando los
; espacios. La cadena queda en mayusculas.
;
; Parametros:   SI = cadena
; Regresa:      AX = 1 si es palindromo, 0 si no
;**********************************************************
proc    espalin
        push    bx              ; Preserva BX, CX, DI
        push    cx
        push    di
        call    astrupr         ; strupr(cadena)
        call    astrlen         ; CX = strlen(cadena)
        mov     bx, si          ; BX = inicio
        mov     di, si          ; DI = final
        add     di, cx
        dec     di
        mov     ax, 1           ; supone que si es
@@whi:  cmp     bx, di          ; while(BX < DI)
        jae     @@fin           ; {
        cmp     [byte bx], ' '  ;    if([BX] == ' ')
        jne     @@der           ;    {
        inc     bx              ;       BX++
        jmp     @@whi           ;       continue
@@der:                          ;    }
        cmp     [byte di], ' '  ;    if([DI] == ' ')
        jne     @@compara       ;    {
        dec     di              ;       DI--
        jmp     @@whi           ;       continue
@@compara:                      ;    }
        mov     cl, [bx]        ;    if([BX] != [DI])
        cmp     cl, [di]
        jne     @@no            ;       no es palindromo
        inc     bx              ;    BX++
        dec     di              ;    DI--
        jmp     @@whi           ; }
@@no:   xor     ax, ax          ; AX = 0
@@fin:  pop     di              ; Restaura DI, CX, BX
        pop     cx
        pop     bx
        ret
endp    espalin

;****** CODIGO DE TERMINACION *****************************

        end
