;**********************************************************
; EJ11.ASM
;
; Macro que deja en DX:AX el mayor de dos datos signados de
; tipo palabra doble. Se invoca dos veces para obtener el
; mayor de tres datos (por eso necesita etiquetas locales).
;
; El pseudocodigo de este programa es:
;
; DX:AX = mayor2dw(dato1, dato2)
; tmp = DX:AX
; DX:AX = mayor2dw(tmp, dato3)
; mayor = DX:AX
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** MACROS ********************************************

;**********************************************************
; MAYOR2DW
;
; Deja en DX:AX el mayor de los datos signados de tipo
; palabra doble d1 y d2.
;**********************************************************
macro   mayor2dw d1, d2
        local   guarda, toma2
        mov     ax, [word d1]           ;; DX:AX = d1
        mov     dx, [word d1+2]
        cmp     dx, [word d2+2]         ;; partes altas (signo)
        jg      guarda
        jl      toma2
        cmp     ax, [word d2]           ;; partes bajas
        jae     guarda
toma2:  mov     ax, [word d2]           ;; DX:AX = d2
        mov     dx, [word d2+2]
guarda:
endm    mayor2dw

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
dato1   dd      -5
dato2   dd      123456
dato3   dd      99999
tmp     dd      ?
mayor   dd      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mayor2dw dato1, dato2           ; DX:AX = mayor(d1, d2)
        mov     [word tmp], ax          ; tmp = DX:AX
        mov     [word tmp+2], dx
        mayor2dw tmp, dato3             ; DX:AX = mayor(tmp, d3)
        mov     [word mayor], ax        ; mayor = DX:AX
        mov     [word mayor+2], dx

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
