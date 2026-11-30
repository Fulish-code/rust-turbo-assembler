;**********************************************************
; EJ13.ASM
;
; Ordena en forma ascendente un arreglo de palabras con
; signo usando el algoritmo de seleccion.
;
; El pseudocodigo de este programa es:
;
; ordena(datos, nDatos)
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
nDatos  dw      7
datos   dw      30, -2, 15, 8, -40, 15, 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     ax, offset datos ; AX = datos
        mov     cx, [nDatos]    ; CX = nDatos
        call    ordena          ; ordena(datos, nDatos)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ORDENA
;
; Ordena un arreglo de palabras con signo en forma
; ascendente (seleccion). Trabaja con desplazamientos:
; i y j avanzan de 2 en 2.
;
; Parametros:   AX = direccion del arreglo
;               CX = numero de elementos
; Regresa:      nada (el arreglo queda ordenado)
;
; El pseudocodigo de este procedimiento es:
;
; ult = 2 * (n - 1)               ; desplazamiento del ultimo
; for(i = 0; i < ult; i += 2)
; {
;     posMin = i;  valMin = datos[i]
;     for(j = i + 2; j <= ult; j += 2)
;         if(datos[j] < valMin) { valMin = datos[j]; posMin = j }
;     intercambia datos[i] y datos[posMin]
; }
;**********************************************************
proc    ordena
        push    ax              ; Preserva AX, BX, CX, DX,
        push    bx              ; SI, DI
        push    cx
        push    dx
        push    si
        push    di
        mov     bx, ax          ; BX = datos
        cmp     cx, 2           ; if(n < 2) goto @@fin
        jb      @@fin
        dec     cx              ; CX = ult = 2 * (n - 1)
        sal     cx, 1
        xor     si, si          ; i = 0
@@fori: cmp     si, cx          ; for(; i < ult; )
        jae     @@fin           ; {
        mov     dx, si          ;    posMin = i
        mov     ax, [bx+si]     ;    valMin = datos[i]
        mov     di, si          ;    j = i
@@forj: inc     di              ;    j += 2
        inc     di
        cmp     di, cx          ;    if(j > ult) termina for j
        ja      @@swap
        cmp     [bx+di], ax     ;    if(datos[j] >= valMin)
        jge     @@forj          ;       continue
        mov     ax, [bx+di]     ;    valMin = datos[j]
        mov     dx, di          ;    posMin = j
        jmp     @@forj
@@swap: mov     di, dx          ;    intercambia datos[i] y
        xchg    ax, [bx+si]     ;    datos[posMin]
        mov     [bx+di], ax
        inc     si              ;    i += 2
        inc     si
        jmp     @@fori          ; }
@@fin:  pop     di              ; Restaura DI, SI, DX, CX,
        pop     si              ; BX, AX
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret
endp    ordena

;****** CODIGO DE TERMINACION *****************************

        end     inicio
