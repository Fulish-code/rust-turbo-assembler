;************************************************************
; SUMAW_SA.ASM
;
; Igual que SUMAW_S.ASM pero usando la directiva arg para
; dar nombre a los parametros. Modelo pequeno.
;************************************************************

;****** CODIGO DE INICIO ************************************

        ideal
        dosseg
        model small

;****** CODIGO DEL PROGRAMA *********************************

        codeseg

        public  _sumaw

;****** PROCEDIMIENTOS **************************************

;************************************************************
; int sumaw(int *pDatos, int nDatos)
;
; Regresa la suma de los nDatos elementos del arreglo pDatos.
;
; Parametros:   pDatos, nDatos
; Regresa:      AX = suma
;************************************************************
proc    _sumaw
        arg     pDatos: word, nDatos: word
        push    bp              ; Preserva BP
        mov     bp, sp
        push    si              ; Preserva SI

        mov     bx, [pDatos]    ; BX = pDatos
        mov     cx, [nDatos]    ; CX = nDatos
        xor     ax, ax          ; suma = 0
        xor     si, si          ; i = 0
        jcxz    @@fin           ; if(nDatos == 0) goto @@fin
@@do:   add     ax, [bx+si]     ; suma += pDatos[i]
        inc     si              ; i++
        inc     si
        loop    @@do            ; while(--CX > 0)

@@fin:  pop     si              ; Restaura SI, BP
        pop     bp
        ret                     ; return suma
endp    _sumaw

;****** CODIGO DE TERMINACION *******************************

        end
