;**********************************************************
; NIBLES.ASM  (solucion)
;
; Modulo con los procedimientos separanib e intnib.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  separanib, intnib

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; SEPARANIB
;
; Separa los dos nibles de un byte.
;
; Parametros:   AL = dato
; Regresa:      AH = nible mas significativo,
;               AL = nible menos significativo
;**********************************************************
proc    separanib
        push    cx              ; Preserva CX
        mov     ah, al          ; AH = dato >> 4
        mov     cl, 4
        shr     ah, cl
        and     al, 0Fh         ; AL = dato & 0Fh
        pop     cx              ; Restaura CX
        ret
endp    separanib

;**********************************************************
; INTNIB
;
; Intercambia los nibles de un byte.
;
; Parametros:   AL = dato
; Regresa:      AL = dato con los nibles intercambiados,
;               AH = 0
;**********************************************************
proc    intnib
        push    cx              ; Preserva CX
        mov     cl, 4           ; rotar 4 bits intercambia
        rol     al, cl          ; los nibles
        xor     ah, ah
        pop     cx              ; Restaura CX
        ret
endp    intnib

;****** CODIGO DE TERMINACION *****************************

        end
