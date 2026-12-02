;**********************************************************
; ORDENA.ASM  (solucion)
;
; Modulo con el procedimiento ordena.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  ordena

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ORDENA
;
; Ordena un arreglo de palabras con signo de menor a mayor
; (ordenamiento por seleccion): para cada posicion i busca
; el menor de datos[i..n-1] y lo intercambia con datos[i].
;
; Parametros:   BX = arreglo, CX = numero de datos
; Regresa:      nada (el arreglo queda ordenado)
;**********************************************************
proc    ordena
        push    ax              ; Preserva AX, BX, CX, DX, SI, DI
        push    bx
        push    cx
        push    dx
        push    si
        push    di
        mov     si, bx          ; SI = &datos[i]
@@ext:  cmp     cx, 1           ; while(quedan 2 o mas)
        jbe     @@fin           ; {
        mov     di, si          ;    DI = &menor = &datos[i]
        mov     bx, si          ;    BX = &datos[j]
        mov     dx, cx          ;    DX = datos que faltan
        dec     dx              ;         despues de i
@@int:  add     bx, 2           ;    for(j = i+1; j < n; j++)
        mov     ax, [bx]        ;       if(datos[j] < menor)
        cmp     ax, [di]
        jge     @@nomen
        mov     di, bx          ;          &menor = &datos[j]
@@nomen:
        dec     dx
        jnz     @@int
        mov     ax, [si]        ;    intercambia datos[i]
        xchg    ax, [di]        ;    y el menor
        mov     [si], ax
        add     si, 2           ;    i++
        dec     cx
        jmp     @@ext           ; }
@@fin:  pop     di              ; Restaura DI, SI, DX, CX, BX, AX
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret
endp    ordena

;****** CODIGO DE TERMINACION *****************************

        end
