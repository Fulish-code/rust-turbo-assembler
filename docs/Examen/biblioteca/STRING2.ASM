;**********************************************************
; STRING2.ASM  (no viene en el PDF)
;
; Mas procedimientos para cadenas terminadas en 0, que
; complementan a STRING: astrchr y astrlwr.
; Usan DS:SI y ES:DI, por eso el programa principal debe
; hacer ES = DS antes de llamarlos.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  astrchr, astrlwr

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ASTRCHR
;
; Busca la primera aparicion de un caracter en una cadena
; terminada en 0.
;
; Parametros:   SI = cadena
;               AL = caracter a buscar
; Regresa:      CF = 0: DI = direccion del caracter
;               CF = 1: no esta (DI = 0)
;**********************************************************
proc    astrchr
        push    si              ; Preserva SI
@@whi:  cmp     [byte si], 0    ; while([SI] != 0)
        je      @@noesta        ; {
        cmp     [si], al        ;    if([SI] == AL)
        je      @@esta          ;       goto @@esta
        inc     si              ;    SI++
        jmp     @@whi           ; }
@@noesta:
        xor     di, di          ; DI = 0
        pop     si
        stc                     ; CF = 1: no esta
        ret
@@esta: mov     di, si          ; DI = direccion
        pop     si
        clc                     ; CF = 0: si esta
        ret
endp    astrchr

;**********************************************************
; ASTRLWR
;
; Convierte una cadena terminada en 0 a minusculas.
;
; Parametros:   SI = cadena
; Regresa:      SI = cadena (ya en minusculas)
;**********************************************************
proc    astrlwr
        push    ax              ; Preserva AX, SI
        push    si
@@whi:  mov     al, [si]        ; while([SI] != 0)
        cmp     al, 0           ; {
        je      @@fin
        cmp     al, 'A'         ;    if('A' <= [SI] <= 'Z')
        jb      @@sig
        cmp     al, 'Z'
        ja      @@sig
        add     [byte si], 'a'-'A' ;    [SI] = tolower([SI])
@@sig:  inc     si              ;    SI++
        jmp     @@whi           ; }
@@fin:  pop     si              ; Restaura SI, AX
        pop     ax
        ret
endp    astrlwr

;****** CODIGO DE TERMINACION *****************************

        end
