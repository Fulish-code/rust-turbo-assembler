;**********************************************************
; STR_IO3.ASM  (no viene en el PDF)
;
; Modulo con aputs y agets usando las rutinas del DOS, como
; STR_IO2, pero agets no despliega el Enter: el cursor se
; queda al final de lo escrito, igual que con STR_IO (BIOS).
; Asi "6/12" [Enter] seguido de aputs(" = 1/2") queda en
; pantalla como "6/12 = 1/2".
;
; Como lee con el DOS, la entrada puede venir de un archivo
; (PROGRAMA < ENTRADA.TXT): asi comprueba el simulador de
; examen tu programa.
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
; Lee del teclado una cadena hasta [Enter]. Despliega cada
; caracter, pero no el Enter. La tecla de retroceso borra
; el ultimo caracter. La cadena termina en 0.
;
; Parametros:   DI = cadena destino (requiere ES = DS)
; Regresa:      nada (la cadena queda en [DI])
;**********************************************************
proc    agets
        push    ax              ; Preserva AX, BX, DX, DI
        push    bx
        push    dx
        push    di
        mov     bx, di          ; BX = inicio de la cadena
        cld                     ; Autoincrementa DI
@@whi:  mov     ah, 08h         ; AL = tecla (sin eco)
        int     21h
        cmp     al, 0Dh         ; if(AL == Enter)
        je      @@fin           ;    goto @@fin
        cmp     al, 0Ah         ; el Line Feed de un archivo
        je      @@whi           ;    se ignora
        cmp     al, 08h         ; if(AL == retroceso)
        je      @@borra         ;    goto @@borra
        stosb                   ; [DI++] = AL
        mov     dl, al          ; despliega el caracter
        aputchar
        jmp     @@whi
@@borra:
        cmp     di, bx          ; if(DI == inicio)
        je      @@whi           ;    no hay nada que borrar
        dec     di              ; DI--
        mov     dl, 08h         ; retrocede, borra y retrocede
        aputchar
        mov     dl, ' '
        aputchar
        mov     dl, 08h
        aputchar
        jmp     @@whi
@@fin:  xor     al, al          ; [DI] = 0
        stosb
        pop     di              ; Restaura DI, DX, BX, AX
        pop     dx
        pop     bx
        pop     ax
        ret
endp    agets

;****** CODIGO DE TERMINACION *****************************

        end
