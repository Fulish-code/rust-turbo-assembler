;**********************************************************
; EJ12.ASM
;
; Suma los datos de tipo palabra de un arreglo usando un
; procedimiento y direccionamiento base-indexado.
;
; El pseudocodigo de este programa es:
;
; suma = sumarr(datos, nDatos)
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
nDatos  dw      6
datos   dw      10, -4, 25, 7, 100, -38
suma    dw      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     bx, offset datos ; BX = datos
        mov     cx, [nDatos]    ; CX = nDatos
        call    sumarr          ; AX = sumarr(datos, nDatos)
        mov     [suma], ax      ; suma = AX

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; SUMARR
;
; Suma los elementos de un arreglo de palabras.
;
; Parametros:   BX = direccion del arreglo
;               CX = numero de elementos
; Regresa:      AX = suma
;
; El pseudocodigo de este procedimiento es:
;
; AX = 0
; SI = 0
; if(CX == 0) goto fin
; do
; {
;     AX += datos[SI]
;     SI += 2
; }
; while(--CX > 0)
;**********************************************************
proc    sumarr
        push    cx              ; Preserva CX, SI
        push    si
        xor     ax, ax          ; AX = 0
        xor     si, si          ; SI = 0
        jcxz    @@fin           ; if(CX == 0) goto @@fin
@@do:   add     ax, [bx+si]     ; AX += datos[SI]
        inc     si              ; SI += 2 (palabras)
        inc     si
        loop    @@do            ; while(--CX > 0)
@@fin:  pop     si              ; Restaura SI, CX
        pop     cx
        ret
endp    sumarr

;****** CODIGO DE TERMINACION *****************************

        end     inicio
