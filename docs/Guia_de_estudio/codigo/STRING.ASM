;**********************************************************
; STRING.ASM
;
; Modulo con procedimientos para cadenas terminadas en 0:
; astrlen, astrupr, astrcat y astrrev.
; Usan DS:SI y ES:DI, por eso el programa principal debe
; hacer ES = DS antes de llamarlos.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  astrlen, astrupr, astrcat, astrrev

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ASTRLEN
;
; Regresa la longitud de una cadena terminada en 0.
;
; Parametros:   SI = cadena
; Regresa:      CX = strlen(cadena)
;**********************************************************
proc    astrlen
        push    ax              ; Preserva AX, DI
        push    di
        mov     di, si          ; DI = SI
        xor     al, al          ; AL = 0 (lo que se busca)
        cld                     ; Autoincrementa DI
@@whi:  scasb                   ; while([DI++] != 0);
        jnz     @@whi
        mov     cx, di          ; CX = DI - SI - 1
        sub     cx, si
        dec     cx
        pop     di              ; Restaura DI, AX
        pop     ax
        ret
endp    astrlen

;**********************************************************
; ASTRUPR
;
; Convierte una cadena terminada en 0 a mayusculas.
;
; Parametros:   SI = cadena
; Regresa:      SI = cadena (ya en mayusculas)
;**********************************************************
proc    astrupr
        push    ax              ; Preserva AX, CX, SI, DI
        push    cx
        push    si
        push    di
        call    astrlen         ; CX = strlen(cadena)
        jcxz    @@fin           ; if(!CX) goto @@fin
        mov     di, si          ; DI = SI
        cld                     ; Autoincrementa SI, DI
@@do:   lodsb                   ; AL = [SI++]
        cmp     al, 'a'         ; if(AL < 'a' ||
        jb      @@sig
        cmp     al, 'z'         ;    AL > 'z')
        ja      @@sig           ;    goto @@sig
        sub     al, 'a'-'A'     ; AL = toupper(AL)
@@sig:  stosb                   ; [DI++] = AL
        loop    @@do            ; while(--CX > 0)
@@fin:  pop     di              ; Restaura DI, SI, CX, AX
        pop     si
        pop     cx
        pop     ax
        ret
endp    astrupr

;**********************************************************
; ASTRCAT
;
; Concatena la cadena apuntada por SI al final de la
; cadena apuntada por DI. SI y DI quedan sin cambio.
;
; Parametros:   SI = cadena origen
;               DI = cadena destino (con espacio suficiente)
; Regresa:      nada (la cadena destino queda concatenada)
;**********************************************************
proc    astrcat
        push    cx              ; Preserva CX, SI, DI
        push    si
        push    di
        push    si              ; Guarda la direccion del origen
        mov     si, di          ; CX = strlen(destino)
        call    astrlen
        add     di, cx          ; DI = fin de destino (su 0)
        pop     si              ; SI = origen
        call    astrlen         ; CX = strlen(origen) + 1
        inc     cx              ;      (+1 para copiar el 0)
        cld                     ; Autoincrementa SI, DI
        rep     movsb           ; Copia el origen al final
        pop     di              ; Restaura DI, SI, CX
        pop     si
        pop     cx
        ret
endp    astrcat

;**********************************************************
; ASTRREV
;
; Invierte una cadena terminada en 0. SI queda sin cambio.
;
; Parametros:   SI = cadena
; Regresa:      SI = cadena (invertida)
;**********************************************************
proc    astrrev
        push    ax              ; Preserva AX, CX, SI, DI
        push    cx
        push    si
        push    di
        call    astrlen         ; CX = strlen(cadena)
        cmp     cx, 2           ; if(CX < 2) goto @@fin
        jb      @@fin           ;    (nada que invertir)
        mov     di, si          ; DI = SI + CX - 1
        add     di, cx          ;    (ultimo caracter)
        dec     di
        shr     cx, 1           ; CX = CX / 2 intercambios
@@do:   mov     al, [si]        ; intercambia [SI] y [DI]
        xchg    al, [di]
        mov     [si], al
        inc     si              ; SI++
        dec     di              ; DI--
        loop    @@do            ; while(--CX > 0)
@@fin:  pop     di              ; Restaura DI, SI, CX, AX
        pop     si
        pop     cx
        pop     ax
        ret
endp    astrrev

;****** CODIGO DE TERMINACION *****************************

        end
