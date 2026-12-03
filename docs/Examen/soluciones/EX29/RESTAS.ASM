;**********************************************************
; RESTAS.ASM  (solucion)
;
; Modulo con el procedimiento divrestas.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  divrestas

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; DIVRESTAS
;
; Division por restas sucesivas (sin div):
; q = 0; while(a >= b) { a = a - b; q++ } r = a
;
; Parametros:   AX = dividendo, BX = divisor (distinto de 0)
; Regresa:      AX = cociente, DX = residuo
;**********************************************************
proc    divrestas
        mov     dx, ax          ; DX = lo que queda
        xor     ax, ax          ; q = 0
@@whi:  cmp     dx, bx          ; while(DX >= divisor)
        jb      @@fin           ; {
        sub     dx, bx          ;    DX = DX - divisor
        inc     ax              ;    q++
        jmp     @@whi           ; }
@@fin:  ret
endp    divrestas

;****** CODIGO DE TERMINACION *****************************

        end
