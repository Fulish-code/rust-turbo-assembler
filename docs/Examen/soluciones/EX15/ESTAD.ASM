;**********************************************************
; ESTAD.ASM  (solucion)
;
; Modulo con mayor, menor y suma de un arreglo de palabras
; con signo.
;
; Los tres reciben BX = direccion del arreglo y CX = numero
; de datos (CX > 0), y regresan el resultado en AX. No
; modifican ningun otro registro.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  mayor, menor, suma

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MAYOR
;
; Parametros:   BX = arreglo, CX = numero de datos
; Regresa:      AX = el mayor
;**********************************************************
proc    mayor
        push    cx              ; Preserva CX, SI
        push    si
        mov     si, bx          ; SI = arreglo
        mov     ax, [si]        ; mayor = datos[0]
@@do:   cmp     [si], ax        ; for(cada dato)
        jle     @@sig           ;    if(dato > mayor)
        mov     ax, [si]        ;       mayor = dato
@@sig:  add     si, 2
        loop    @@do
        pop     si              ; Restaura SI, CX
        pop     cx
        ret
endp    mayor

;**********************************************************
; MENOR
;
; Parametros:   BX = arreglo, CX = numero de datos
; Regresa:      AX = el menor
;**********************************************************
proc    menor
        push    cx              ; Preserva CX, SI
        push    si
        mov     si, bx          ; SI = arreglo
        mov     ax, [si]        ; menor = datos[0]
@@do:   cmp     [si], ax        ; for(cada dato)
        jge     @@sig           ;    if(dato < menor)
        mov     ax, [si]        ;       menor = dato
@@sig:  add     si, 2
        loop    @@do
        pop     si              ; Restaura SI, CX
        pop     cx
        ret
endp    menor

;**********************************************************
; SUMA
;
; Parametros:   BX = arreglo, CX = numero de datos
; Regresa:      AX = la suma
;**********************************************************
proc    suma
        push    cx              ; Preserva CX, SI
        push    si
        mov     si, bx          ; SI = arreglo
        xor     ax, ax          ; suma = 0
@@do:   add     ax, [si]        ; for(cada dato) suma += dato
        add     si, 2
        loop    @@do
        pop     si              ; Restaura SI, CX
        pop     cx
        ret
endp    suma

;****** CODIGO DE TERMINACION *****************************

        end
