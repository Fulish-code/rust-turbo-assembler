;*************************************************************
; DOS_MAC.INC
;
; Macros para desplegar un caracter en pantalla y leer un
; caracter del teclado usando las rutinas del DOS.
;*************************************************************

;*************************************************************
; APUTCHAR  Despliega el caracter que esta en DL.
;           Modifica AH y AL.
;*************************************************************
macro   aputchar
        mov     ah, 02h         ;; Despliega un caracter
        int     21h             ;; Interrupcion del DOS
endm    aputchar

;*************************************************************
; AGETCHAR  Lee un caracter del teclado (con eco).
;           Regresa AL = ASCII. Modifica AH.
;*************************************************************
macro   agetchar
        mov     ah, 01h         ;; Lee un caracter
        int     21h             ;; Interrupcion del DOS
endm    agetchar
