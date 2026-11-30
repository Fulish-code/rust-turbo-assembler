;**********************************************************
; ESTADIS.ASM
;
; Programa completo (temas 4 a 7). Obtiene el mayor, el
; menor y la suma de un arreglo de palabras con signo y
; cuenta cuantos datos son negativos.
;
; El pseudocodigo de este programa es:
;
; (AX, DX) = maxmin(datos, nDatos)      ; mayor, menor
; mayor = AX;  menor = DX
; suma = sumarr(datos, nDatos)
; negs = 0
; for(i = 0; i < nDatos; i++) if(datos[i] < 0) negs++
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMMAX  equ     100

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
nDatos  dw      8
datos   dw      12, -7, 45, 0, -30, 18, 5, -1
        dw      TAMMAX-8 dup(?)
mayor   dw      ?
menor   dw      ?
suma    dw      ?
negs    dw      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     bx, offset datos ; BX = datos
        mov     cx, [nDatos]    ; CX = nDatos

        call    maxmin          ; AX = mayor, DX = menor
        mov     [mayor], ax
        mov     [menor], dx

        call    sumarr          ; AX = suma
        mov     [suma], ax

        xor     ax, ax          ; negs = 0 (en AX)
        xor     si, si          ; SI = 0
        jcxz    fincta          ; if(CX == 0) goto fincta
cuenta: test    [word bx+si], 8000h ; if(bit de signo == 0)
        jz      sigdato         ;    goto sigdato
        inc     ax              ; negs++
sigdato:
        inc     si              ; SI += 2
        inc     si
        loop    cuenta
fincta: mov     [negs], ax

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MAXMIN
;
; Obtiene el mayor y el menor de un arreglo de palabras con
; signo (al menos un elemento). Usa registro indirecto.
;
; Parametros:   BX = arreglo, CX = numero de elementos
; Regresa:      AX = mayor, DX = menor
;**********************************************************
proc    maxmin
        push    bx              ; Preserva BX, CX
        push    cx
        mov     ax, [bx]        ; mayor = datos[0]
        mov     dx, ax          ; menor = datos[0]
        dec     cx              ; quedan n-1 datos
        jcxz    @@fin
@@do:   inc     bx              ; BX apunta al siguiente
        inc     bx
        cmp     [bx], ax        ; if(*BX > mayor)
        jle     @@nomax
        mov     ax, [bx]        ;    mayor = *BX
@@nomax:
        cmp     [bx], dx        ; if(*BX < menor)
        jge     @@nomin
        mov     dx, [bx]        ;    menor = *BX
@@nomin:
        loop    @@do
@@fin:  pop     cx              ; Restaura CX, BX
        pop     bx
        ret
endp    maxmin

;**********************************************************
; SUMARR
;
; Parametros:   BX = arreglo, CX = numero de elementos
; Regresa:      AX = suma
;**********************************************************
proc    sumarr
        push    cx              ; Preserva CX, SI
        push    si
        xor     ax, ax          ; AX = 0
        xor     si, si          ; SI = 0
        jcxz    @@fin
@@do:   add     ax, [bx+si]     ; AX += datos[SI]
        inc     si
        inc     si
        loop    @@do
@@fin:  pop     si              ; Restaura SI, CX
        pop     cx
        ret
endp    sumarr

;****** CODIGO DE TERMINACION *****************************

        end     inicio
