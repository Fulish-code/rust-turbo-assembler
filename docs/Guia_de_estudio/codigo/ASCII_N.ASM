;**********************************************************
; ASCII_N.ASM
;
; Modulo con las conversiones cadena <-> numero:
; aatoi (cadena -> binario) y aitoa (binario -> cadena).
; Usa astrlen, astrupr y astrrev del modulo STRING.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        extrn   astrlen: proc, astrupr: proc, astrrev: proc
        public  aatoi, aitoa

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; AATOI
;
; Convierte una cadena terminada en 0 que representa un
; numero de tipo palabra con signo a binario. El signo, si
; existe, va primero. La cadena puede terminar en d, b o h
; (base). No se permiten espacios.
;
; Parametros:   SI = cadena con el numero
; Regresa:      AX = numero en binario
;**********************************************************
proc    aatoi
        push    bx              ; Preserva BX, CX, DX, SI
        push    cx
        push    dx
        push    si
        call    astrupr         ; strupr(cadena)
        call    astrlen         ; CX = strlen(cadena)
        call    obtenSigno      ; DX = ([SI] == '-'), SI++, CX--
        call    obtenBase       ; BX = base, CX--
        call    atou            ; AX = atou(cadena)
        cmp     dx, 0           ; if(DX == 0)
        je      @@sig           ;    goto @@sig
        neg     ax              ; AX = -AX
@@sig:  pop     si              ; Restaura SI, DX, CX, BX
        pop     dx
        pop     cx
        pop     bx
        ret
endp    aatoi

;**********************************************************
; OBTENSIGNO  (solo la llama aatoi)
;
; Parametros:   SI = cadena, CX = longitud
; Regresa:      DX = 1 si [SI] == '-', 0 si no
;               si hay signo (+ o -): SI++ y CX--
;**********************************************************
proc    obtenSigno
        xor     dx, dx          ; DX = 0
        cmp     [byte si], '+'  ; if([SI] == '+')
        je      @@pos           ;    goto @@pos
        cmp     [byte si], '-'  ; if([SI] == '-')
        je      @@neg           ;    goto @@neg
        jmp     @@fin           ; goto @@fin
@@neg:  mov     dx, 1           ; DX = 1
@@pos:  inc     si              ; SI++
        dec     cx              ; CX--
@@fin:  ret
endp    obtenSigno

;**********************************************************
; OBTENBASE  (solo la llama aatoi)
;
; Lee el ultimo caracter y determina la base (10 por
; omision).
;
; Parametros:   SI = cadena, CX = longitud
; Regresa:      BX = 2, 10 o 16
;               CX-- si el ultimo caracter es B, D o H
;**********************************************************
proc    obtenBase
        push    si              ; Preserva SI
        add     si, cx          ; SI = cadena + CX - 1
        dec     si
        mov     bx, 10          ; base = 10
        cmp     [byte si], 'B'  ; if([SI] == 'B')
        je      @@bin           ;    goto @@bin
        cmp     [byte si], 'H'  ; if([SI] == 'H')
        je      @@hex           ;    goto @@hex
        cmp     [byte si], 'D'  ; if([SI] == 'D')
        je      @@dec           ;    goto @@dec
        jmp     @@fin           ; goto @@fin
@@bin:  mov     bx, 2           ; base = 2
        jmp     @@dec           ; goto @@dec
@@hex:  mov     bx, 16          ; base = 16
@@dec:  dec     cx              ; CX--
@@fin:  pop     si              ; Restaura SI
        ret
endp    obtenBase

;**********************************************************
; ATOU  (solo la llama aatoi)
;
; Convierte una cadena de digitos sin signo a binario.
;
; Parametros:   SI = cadena, BX = base, CX = num. de digitos
; Regresa:      AX = numero en binario
;**********************************************************
proc    atou
        push    dx              ; Preserva DX, DI
        push    di
        xor     ax, ax          ; n = 0
        jcxz    @@fin           ; if(!CX) goto @@fin
        xor     di, di          ; DI = n = 0
@@do:   mov     ax, di          ; AX = base * n
        mul     bx
        mov     dl, [byte si]   ; DX = [SI]
        xor     dh, dh
        call    valC            ; DX = valor del digito
        add     ax, dx          ; AX = base * n + DX
        mov     di, ax          ; n = AX
        inc     si              ; SI++
        loop    @@do            ; while(--CX > 0)
        mov     ax, di          ; AX = n
@@fin:  pop     di              ; Restaura DI, DX
        pop     dx
        ret
endp    atou

;**********************************************************
; VALC  (solo la llama atou)
;
; Parametros:   DX = caracter ('0'-'9' o 'A'-'F')
; Regresa:      DX = valor numerico (0-15)
;**********************************************************
proc    valC
        cmp     dx, '9'         ; if(DX > '9') goto @@hex
        ja      @@hex
        sub     dx, '0'         ; return DX - '0'
        ret
@@hex:  sub     dx, 'A' - 10    ; return DX - ('A' - 10)
        ret
endp    valC

;**********************************************************
; AITOA
;
; Convierte un numero binario sin signo a una cadena
; terminada en 0, en base 2, 10 o 16, seguida de su sufijo
; (b, d o h). SI queda sin cambio.
;
; Parametros:   AX = numero
;               BX = base (2, 10 o 16)
;               SI = cadena destino (con espacio suficiente:
;                    hasta 16 digitos + sufijo + 0)
; Regresa:      nada (la cadena queda en [SI])
;**********************************************************
proc    aitoa
        push    ax              ; Preserva AX, DX, DI
        push    dx
        push    di
        mov     di, si          ; DI = SI (recorre la cadena)
@@do:   xor     dx, dx          ; DX:AX = n
        div     bx              ; AX = n / base, DX = residuo
        cmp     dl, 9           ; if(DL > 9) goto @@letra
        ja      @@letra
        add     dl, '0'         ; DL = DL + '0'
        jmp     @@guarda
@@letra:
        add     dl, 'A' - 10    ; DL = DL + ('A' - 10)
@@guarda:
        mov     [di], dl        ; [DI++] = DL
        inc     di
        cmp     ax, 0           ; while(n != 0)
        jne     @@do
        mov     [byte di], 0    ; termina la cadena
        call    astrrev         ; los digitos salieron al reves
        mov     dl, 'd'         ; sufijo segun la base
        cmp     bx, 2
        jne     @@nobin
        mov     dl, 'b'
@@nobin:
        cmp     bx, 16
        jne     @@nohex
        mov     dl, 'h'
@@nohex:
        mov     [di], dl        ; agrega el sufijo
        mov     [byte di+1], 0  ; y el 0 final
        pop     di              ; Restaura DI, DX, AX
        pop     dx
        pop     ax
        ret
endp    aitoa

;****** CODIGO DE TERMINACION *****************************

        end
