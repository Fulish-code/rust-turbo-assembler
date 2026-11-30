;**********************************************************
; EJ03.ASM
;
; Complementa el i-esimo bit de una variable de un byte.
; dato = variable, bit = numero de bit (0 a 7),
; resul = dato con ese bit invertido.
;
; El pseudocodigo de este programa es:
;
; AL = 1 << bit         (mascara)
; AL ^= dato
; resul = AL
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
dato    db      10100101b
bit     db      1
resul   db      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     al, 1           ; AL = 1
        mov     cl, [bit]       ; CL = bit
        shl     al, cl          ; AL = 1 << CL  (mascara)
        xor     al, [dato]      ; AL ^= dato
        mov     [resul], al     ; resul = AL

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
