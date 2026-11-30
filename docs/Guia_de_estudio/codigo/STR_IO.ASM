;**********************************************************
; STR_IO.ASM
;
; Modulo con aputs y agets usando las macros del BIOS
; (aputch y agetch).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** INCLUSION DE ARCHIVOS *****************************

        include "bios_mac.inc"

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
        push    ax              ; Preserva AX, BX, SI
        push    bx
        push    si
        cld                     ; Autoincrementa SI
@@whi:  lodsb                   ; AL = [SI++]
        cmp     al, 0           ; while(AL != 0)
        je      @@fin           ; {
        aputch                  ;    despliega AL
        jmp     @@whi           ; }
@@fin:  pop     si              ; Restaura SI, BX, AX
        pop     bx
        pop     ax
        ret
endp    aputs

;**********************************************************
; AGETS
;
; Lee del teclado una cadena hasta [Enter], mostrandola
; conforme se teclea. El Enter no se guarda; la cadena
; termina en 0.
;
; Parametros:   DI = cadena destino (requiere ES = DS)
; Regresa:      nada (la cadena queda en [DI])
;**********************************************************
proc    agets
        push    ax              ; Preserva AX, BX, DI
        push    bx
        push    di
        cld                     ; Autoincrementa DI
@@whi:  agetch                  ; AL = tecla
        cmp     al, 0Dh         ; while(AL != Enter)
        je      @@fin           ; {
        stosb                   ;    [DI++] = AL
        aputch                  ;    eco en pantalla
        jmp     @@whi           ; }
@@fin:  xor     al, al          ; [DI] = 0
        stosb
        pop     di              ; Restaura DI, BX, AX
        pop     bx
        pop     ax
        ret
endp    agets

;****** CODIGO DE TERMINACION *****************************

        end
