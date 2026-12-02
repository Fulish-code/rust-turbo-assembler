;**********************************************************
; CESAR.ASM  (solucion)
;
; Modulo con el procedimiento cesar.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  cesar

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; CESAR
;
; Cifra una cadena con el cifrado Cesar: cada letra se
; recorre d lugares en el alfabeto, dando la vuelta de la Z
; a la A. Respeta mayusculas y minusculas; los demas
; caracteres quedan igual. d puede ser negativo o mayor
; que 26: primero se lleva al rango 0..25.
;
; Parametros:   SI = cadena, AX = desplazamiento d
; Regresa:      SI = cadena (ya cifrada)
;**********************************************************
proc    cesar
        push    ax              ; Preserva AX, BX, CX, DX
        push    bx
        push    cx
        push    dx
        cwd                     ; DX = d % 26
        mov     cx, 26
        idiv    cx
        cmp     dx, 0           ; if(DX < 0) DX += 26
        jge     @@ini
        add     dx, 26
@@ini:  mov     bx, si          ; BX = cadena
@@whi:  mov     al, [bx]        ; while([BX] != 0)
        cmp     al, 0           ; {
        je      @@fin
        mov     ah, 'A'         ;    AH = 'A' o 'a' segun
        cmp     al, 'A'         ;         el tipo de letra
        jb      @@sig
        cmp     al, 'Z'
        jbe     @@letra
        mov     ah, 'a'
        cmp     al, 'a'
        jb      @@sig
        cmp     al, 'z'
        ja      @@sig
@@letra:
        sub     al, ah          ;    AL = (AL - base + d) % 26
        add     al, dl
        cmp     al, 26
        jb      @@pon
        sub     al, 26
@@pon:  add     al, ah          ;    [BX] = AL + base
        mov     [bx], al
@@sig:  inc     bx              ;    BX++
        jmp     @@whi           ; }
@@fin:  pop     dx              ; Restaura DX, CX, BX, AX
        pop     cx
        pop     bx
        pop     ax
        ret
endp    cesar

;****** CODIGO DE TERMINACION *****************************

        end
