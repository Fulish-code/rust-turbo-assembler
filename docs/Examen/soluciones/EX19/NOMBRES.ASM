;**********************************************************
; NOMBRES.ASM  (solucion)
;
; Modulo con el procedimiento comparanom.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  comparanom

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; COMPARANOM
;
; Compara dos cadenas en orden alfabetico sin importar las
; mayusculas.
;
; Parametros:   SI = cadena 1, DI = cadena 2
; Regresa:      AX = -1 si cadena 1 va antes, 0 si son
;               iguales, 1 si va despues
;**********************************************************
proc    comparanom
        push    bx              ; Preserva BX, SI, DI
        push    si
        push    di
@@do:   mov     al, [si]        ; BL = mayuscula([SI])
        call    amayus
        mov     bl, al
        mov     al, [di]        ; AL = mayuscula([DI])
        call    amayus
        cmp     bl, al          ; if(BL != AL) ya se sabe
        jne     @@dif
        cmp     bl, 0           ; if(fin de las dos) iguales
        je      @@igual
        inc     si              ; SI++, DI++
        inc     di
        jmp     @@do
@@dif:  jb      @@antes
        mov     ax, 1           ; va despues
        jmp     @@fin
@@antes:
        mov     ax, -1          ; va antes
        jmp     @@fin
@@igual:
        xor     ax, ax          ; iguales
@@fin:  pop     di              ; Restaura DI, SI, BX
        pop     si
        pop     bx
        ret
endp    comparanom

;**********************************************************
; AMAYUS
;
; Pasa una letra a mayuscula; los demas caracteres no
; cambian.
;
; Parametros:   AL = caracter
; Regresa:      AL = caracter
;**********************************************************
proc    amayus
        cmp     al, 'a'
        jb      @@fin
        cmp     al, 'z'
        ja      @@fin
        sub     al, 'a' - 'A'
@@fin:  ret
endp    amayus

;****** CODIGO DE TERMINACION *****************************

        end
