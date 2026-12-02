;**********************************************************
; ARITFRAC.ASM  (solucion)
;
; Modulo con addfrac, subfrac, mulfrac y divfrac (problema
; del Tema 6). Usa redfrac del modulo FRACCION.
;
; Todas reciben a/b en AX y DX, c/d en BX y CX, y regresan
; el resultado reducido en AX (numerador) y DX
; (denominador).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        extrn   redfrac: proc
        public  addfrac, subfrac, mulfrac, divfrac

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ADDFRAC
;
; a/b + c/d = (a*d + c*b) / (b*d)
;
; Parametros:   AX = a, DX = b, BX = c, CX = d
; Regresa:      AX/DX = suma reducida
;**********************************************************
proc    addfrac
        push    bx              ; Preserva BX, CX, SI, DI
        push    cx
        push    si
        push    di
        mov     si, ax          ; SI = a, DI = b
        mov     di, dx
        imul    cx              ; SI = a*d
        xchg    ax, si
        mov     ax, bx          ; AX = c*b
        imul    di
        add     si, ax          ; SI = a*d + c*b
        mov     ax, di          ; DX = b*d
        imul    cx
        mov     dx, ax
        mov     ax, si          ; AX = a*d + c*b
        call    redfrac
        pop     di              ; Restaura DI, SI, CX, BX
        pop     si
        pop     cx
        pop     bx
        ret
endp    addfrac

;**********************************************************
; SUBFRAC
;
; a/b - c/d = a/b + (-c)/d
;
; Parametros:   AX = a, DX = b, BX = c, CX = d
; Regresa:      AX/DX = resta reducida
;**********************************************************
proc    subfrac
        push    bx              ; Preserva BX
        neg     bx              ; c = -c
        call    addfrac
        pop     bx              ; Restaura BX
        ret
endp    subfrac

;**********************************************************
; MULFRAC
;
; a/b * c/d = (a*c) / (b*d)
;
; Parametros:   AX = a, DX = b, BX = c, CX = d
; Regresa:      AX/DX = producto reducido
;**********************************************************
proc    mulfrac
        push    si              ; Preserva SI
        push    dx              ; guarda b
        imul    bx              ; SI = a*c
        mov     si, ax
        pop     ax              ; DX = b*d
        imul    cx
        mov     dx, ax
        mov     ax, si          ; AX = a*c
        call    redfrac
        pop     si              ; Restaura SI
        ret
endp    mulfrac

;**********************************************************
; DIVFRAC
;
; (a/b) / (c/d) = a/b * d/c
;
; Parametros:   AX = a, DX = b, BX = c, CX = d (c no 0)
; Regresa:      AX/DX = cociente reducido
;**********************************************************
proc    divfrac
        push    bx              ; Preserva BX, CX
        push    cx
        xchg    bx, cx          ; c/d -> d/c
        call    mulfrac
        pop     cx              ; Restaura CX, BX
        pop     bx
        ret
endp    divfrac

;****** CODIGO DE TERMINACION *****************************

        end
