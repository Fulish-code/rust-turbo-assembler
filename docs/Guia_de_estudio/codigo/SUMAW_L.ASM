;************************************************************
; SUMAW_L.ASM
;
; Igual que SUMAW_S.ASM pero con el modelo grande: la
; direccion de regreso ocupa 4 bytes y el apuntador pDatos
; tambien (segmento:desplazamiento).
;************************************************************

;****** CODIGO DE INICIO ************************************

        ideal
        dosseg
        model large

;****** CODIGO DEL PROGRAMA *********************************

        codeseg

        public  _sumaw

;****** PROCEDIMIENTOS **************************************

;************************************************************
; int sumaw(int *pDatos, int nDatos)
;
; Parametros:
;
;       [BP+6]  = pDatos  (4 bytes: desplazamiento y segmento)
;       [BP+10] = nDatos
;
; Regresa:
;
;       AX = suma
;************************************************************
proc    _sumaw
        push    bp              ; Preserva BP
        mov     bp, sp
        push    si              ; Preserva SI

        les     bx, [bp+6]      ; ES:BX = pDatos
        mov     cx, [bp+10]     ; CX = nDatos
        xor     ax, ax          ; suma = 0
        xor     si, si          ; i = 0
        jcxz    @@fin           ; if(nDatos == 0) goto @@fin
@@do:   add     ax, [es:bx+si]  ; suma += pDatos[i]
        inc     si              ; i++
        inc     si
        loop    @@do            ; while(--CX > 0)

@@fin:  pop     si              ; Restaura SI, BP
        pop     bp
        ret                     ; return suma
endp    _sumaw

;****** CODIGO DE TERMINACION *******************************

        end
