;**********************************************************
; ORD_BBIN.ASM  (solucion)
;
; Modulo con ordena y bbinaria (problema 1 del Tema 7).
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small

;****** CODIGO DEL MODULO *********************************

        codeseg

        public  ordena, bbinaria

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ORDENA
;
; Ordena un arreglo de palabras con signo de menor a mayor
; (ordenamiento por seleccion).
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

;**********************************************************
; BBINARIA
;
; Busqueda binaria de la primera ocurrencia de llave en un
; arreglo ordenado:
;
;    izq = 0; der = n
;    while(izq < der) {
;       medio = (izq + der) / 2
;       if(datos[medio] < llave) izq = medio + 1
;       else der = medio
;    }
;    if(izq < n && datos[izq] == llave) return izq
;    return -1
;
; Parametros:   AX = llave, BX = arreglo, CX = numero de datos
; Regresa:      AX = posicion (desde 0) o -1 si no esta
;**********************************************************
proc    bbinaria
        push    dx              ; Preserva DX, SI, DI
        push    si
        push    di
        xor     si, si          ; SI = izq = 0
        mov     di, cx          ; DI = der = n
@@whi:  cmp     si, di          ; while(izq < der)
        jae     @@fin           ; {
        mov     dx, si          ;    DX = medio
        add     dx, di
        shr     dx, 1
        push    bx              ;    if(datos[medio] < llave)
        add     bx, dx
        add     bx, dx
        cmp     [bx], ax
        pop     bx
        jge     @@izq
        mov     si, dx          ;       izq = medio + 1
        inc     si
        jmp     @@whi
@@izq:  mov     di, dx          ;    else der = medio
        jmp     @@whi           ; }
@@fin:  cmp     si, cx          ; if(izq < n &&
        jae     @@noesta
        push    bx              ;    datos[izq] == llave)
        add     bx, si
        add     bx, si
        cmp     [bx], ax
        pop     bx
        jne     @@noesta
        mov     ax, si          ;    return izq
        jmp     @@sal
@@noesta:
        mov     ax, -1          ; return -1
@@sal:  pop     di              ; Restaura DI, SI, DX
        pop     si
        pop     dx
        ret
endp    bbinaria

;****** CODIGO DE TERMINACION *****************************

        end
