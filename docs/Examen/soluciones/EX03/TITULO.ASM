;**********************************************************
; TITULO.ASM  (solucion)
;
; Modulo con el procedimiento atitulo.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        extrn   astrlwr: proc
        public  atitulo

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ATITULO
;
; Pone en mayuscula la primera letra de cada palabra y en
; minuscula las demas. Primero pasa todo a minusculas y
; luego sube la letra que va despues de un espacio (o al
; inicio de la cadena).
;
; Parametros:   SI = cadena
; Regresa:      SI = cadena (ya convertida)
;**********************************************************
proc    atitulo
        push    ax              ; Preserva AX, BX
        push    bx
        call    astrlwr         ; strlwr(cadena)
        mov     bx, si          ; BX = cadena
        mov     ah, ' '         ; AH = caracter anterior
@@whi:  mov     al, [bx]        ; while([BX] != 0)
        cmp     al, 0           ; {
        je      @@fin
        cmp     ah, ' '         ;    if(anterior == ' ' &&
        jne     @@sig
        cmp     al, 'a'         ;       'a' <= [BX] <= 'z')
        jb      @@sig
        cmp     al, 'z'
        ja      @@sig
        sub     [byte bx], 'a'-'A' ;    [BX] = toupper([BX])
@@sig:  mov     ah, al          ;    anterior = [BX]
        inc     bx              ;    BX++
        jmp     @@whi           ; }
@@fin:  pop     bx              ; Restaura BX, AX
        pop     ax
        ret
endp    atitulo

;****** CODIGO DE TERMINACION *****************************

        end
