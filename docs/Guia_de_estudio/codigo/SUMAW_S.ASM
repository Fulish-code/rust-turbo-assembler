;************************************************************
; SUMAW_S.ASM
;
; Modulo con la funcion sumaw() que suma los elementos de un
; arreglo de enteros. Sera llamada desde el modulo en C
; SUMAPPAL.C. Utiliza el modelo pequeno.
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
; Parametros:
;
;       [BP+4] = pDatos
;       [BP+6] = nDatos
;
; Regresa:
;
;       AX = suma
;************************************************************
proc    _sumaw
        push    bp              ; Preserva BP
        mov     bp, sp
        push    si              ; Preserva SI (C lo exige)

        mov     bx, [bp+4]      ; BX = pDatos
        mov     cx, [bp+6]      ; CX = nDatos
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
