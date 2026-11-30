;**********************************************************
; EJ04.ASM
;
; Suma el nible mas significativo y el menos significativo
; de la variable de un byte dato. El resultado queda en
; resul.
;
; El pseudocodigo de este programa es:
;
; AL = dato & 0Fh       (nible bajo)
; AH = dato >> 4        (nible alto)
; resul = AL + AH
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
dato    db      0A7h
resul   db      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     al, [dato]      ; AL = dato
        mov     ah, al          ; AH = dato
        and     al, 0Fh         ; AL = nible bajo
        mov     cl, 4           ; AH = nible alto
        shr     ah, cl
        add     al, ah          ; AL = AL + AH
        mov     [resul], al     ; resul = AL

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
