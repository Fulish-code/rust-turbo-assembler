;**********************************************************
; CUENTA.ASM  (solucion)
;
; Modulo con el procedimiento cuenta.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** VARIABLES DEL MODULO ******************************

        dataseg

vocales db      'AEIOUaeiou', 0

;****** CODIGO DEL MODULO *********************************

        codeseg

        extrn   astrchr: proc
        public  cuenta

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; CUENTA
;
; Cuenta las vocales, consonantes y digitos de una cadena.
; Una letra (A-Z o a-z) es vocal si esta en "AEIOUaeiou";
; si no, es consonante.
;
; Parametros:   SI = cadena
; Regresa:      AX = vocales, BX = consonantes, CX = digitos
;**********************************************************
proc    cuenta
        push    dx              ; Preserva DX, SI, DI
        push    si
        push    di
        mov     dx, si          ; DX = recorre la cadena
        xor     bx, bx          ; consonantes = 0
        xor     cx, cx          ; digitos = 0
        push    bp              ; BP = vocales = 0
        xor     bp, bp
@@whi:  mov     si, dx          ; while([DX] != 0)
        mov     al, [si]        ; {
        cmp     al, 0
        je      @@fin
        inc     dx              ;    DX++
        cmp     al, '0'         ;    if(digito)
        jb      @@letra
        cmp     al, '9'
        ja      @@letra
        inc     cx              ;       digitos++
        jmp     @@whi
@@letra:
        mov     ah, al          ;    AH = toupper(AL)
        cmp     ah, 'a'
        jb      @@mayus
        cmp     ah, 'z'
        ja      @@mayus
        sub     ah, 'a'-'A'
@@mayus:
        cmp     ah, 'A'         ;    if(no es letra)
        jb      @@whi           ;       continue
        cmp     ah, 'Z'
        ja      @@whi
        mov     si, offset vocales ; if(astrchr(vocales, AL))
        call    astrchr
        jc      @@cons
        inc     bp              ;       vocales++
        jmp     @@whi
@@cons: inc     bx              ;    else consonantes++
        jmp     @@whi           ; }
@@fin:  mov     ax, bp          ; AX = vocales
        pop     bp
        pop     di              ; Restaura DI, SI, DX
        pop     si
        pop     dx
        ret
endp    cuenta

;****** CODIGO DE TERMINACION *****************************

        end
