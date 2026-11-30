;**********************************************************
; EJ15.ASM
;
; Pide el nombre del usuario y responde "HOLA, NOMBRE!"
; con el nombre en mayusculas.
;
; Modulos: EJ15 (este), STRING, STR_IO.
;
; El pseudocodigo de este programa es:
;
; aputs("Como te llamas? ")
; agets(nombre)
; astrupr(nombre)
; saludo = "HOLA, "
; astrcat(saludo, nombre)
; astrcat(saludo, "!")
; aputs(saludo)
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     80
CR      equ     13
LF      equ     10

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
spide   db      'Como te llamas? ', 0
snl     db      CR, LF, 0
sfin    db      '!', CR, LF, 0
nombre  db      TAMCAD dup(0)
saludo  db      'HOLA, ', 0
        db      TAMCAD dup(0)   ; espacio para concatenar

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   astrupr: proc, astrcat: proc
        extrn   aputs: proc, agets: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     si, offset spide ; aputs(spide)
        call    aputs
        mov     di, offset nombre ; agets(nombre)
        call    agets
        mov     si, offset snl  ; salto de linea
        call    aputs

        mov     si, offset nombre ; astrupr(nombre)
        call    astrupr
        mov     di, offset saludo ; astrcat(saludo, nombre)
        call    astrcat
        mov     si, offset sfin ; astrcat(saludo, "!")
        call    astrcat
        mov     si, offset saludo ; aputs(saludo)
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
