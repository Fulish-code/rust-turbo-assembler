;*************************************************************
; BIOS_MAC.INC
;
; Macros para desplegar un caracter en pantalla y leer un
; caracter del teclado usando las rutinas del BIOS.
;*************************************************************

;*************************************************************
; APUTCH   Despliega el caracter que esta en AL.
;          Modifica AH y BH.
;*************************************************************
macro   aputch
        mov     ah, 0Eh         ;; Despliega un caracter
        mov     bh, 0           ;; en la pagina 0
        int     10h             ;; Interrupcion de video
endm    aputch

;*************************************************************
; AGETCH   Lee un caracter del teclado (sin eco).
;          Regresa AH = codigo de la tecla, AL = ASCII
;*************************************************************
macro   agetch
        mov     ah, 10h         ;; Leer un caracter
        int     16h             ;; Interrupcion del teclado
endm    agetch
