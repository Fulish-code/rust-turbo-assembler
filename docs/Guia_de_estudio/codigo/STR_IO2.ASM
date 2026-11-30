;**********************************************************
; STR_IO2.ASM
;
; Modulo con aputs y agets usando las macros del DOS
; (aputchar y agetchar).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** INCLUSION DE ARCHIVOS *****************************

        include "dos_mac.inc"

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  aputs, agets

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; APUTS
;
; Despliega una cadena terminada en 0.
;
; Parametros:   SI = cadena
; Regresa:      nada
;**********************************************************
proc    aputs
        push    ax              ; Preserva AX, DX, SI
        push    dx
        push    si
        cld                     ; Autoincrementa SI
@@whi:  lodsb                   ; AL = [SI++]
        cmp     al, 0           ; while(AL != 0)
        je      @@fin           ; {
        mov     dl, al          ;    DL = caracter
        aputchar                ;    despliega DL
        jmp     @@whi           ; }
@@fin:  pop     si              ; Restaura SI, DX, AX
        pop     dx
        pop     ax
        ret
endp    aputs

;**********************************************************
; AGETS
;
; Lee del teclado una cadena hasta [Enter]. La funcion 01h
; del DOS ya hace el eco. El Enter no se guarda; la cadena
; termina en 0.
;
; Parametros:   DI = cadena destino (requiere ES = DS)
; Regresa:      nada (la cadena queda en [DI])
;**********************************************************
proc    agets
        push    ax              ; Preserva AX, DI
        push    di
        cld                     ; Autoincrementa DI
@@whi:  agetchar                ; AL = tecla (con eco)
        cmp     al, 0Dh         ; while(AL != Enter)
        je      @@fin           ; {
        stosb                   ;    [DI++] = AL
        jmp     @@whi           ; }
@@fin:  xor     al, al          ; [DI] = 0
        stosb
        pop     di              ; Restaura DI, AX
        pop     ax
        ret
endp    agets

;****** CODIGO DE TERMINACION *****************************

        end
