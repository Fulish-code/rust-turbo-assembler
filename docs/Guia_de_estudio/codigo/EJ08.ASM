;**********************************************************
; EJ08.ASM
;
; Obtiene el mayor de dos numeros signados de tipo palabra
; doble.
;
; El pseudocodigo de este programa es:
;
; DX:AX = dato1
; if(parte alta de dato1 > parte alta de dato2) goto guarda
; if(parte alta de dato1 < parte alta de dato2) goto toma2
; if(parte baja de dato1 >= parte baja de dato2) goto guarda
;                         (las partes bajas, SIN signo)
; toma2:  DX:AX = dato2
; guarda: mayor = DX:AX
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
dato1   dd      -100000
dato2   dd      70000
mayor   dd      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     ax, [word dato1]        ; DX:AX = dato1
        mov     dx, [word dato1+2]
        cmp     dx, [word dato2+2]      ; compara partes altas
        jg      guarda                  ; (con signo)
        jl      toma2
        cmp     ax, [word dato2]        ; altas iguales: compara
        jae     guarda                  ; bajas (sin signo)
toma2:  mov     ax, [word dato2]        ; DX:AX = dato2
        mov     dx, [word dato2+2]
guarda: mov     [word mayor], ax        ; mayor = DX:AX
        mov     [word mayor+2], dx

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
