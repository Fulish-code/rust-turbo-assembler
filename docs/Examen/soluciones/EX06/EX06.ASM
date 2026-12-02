;**********************************************************
; EX06.ASM  (solucion)
;
; Examen: cifrado Cesar.
; La entrada es "texto,desplazamiento". Cada letra se
; recorre ese numero de lugares en el alfabeto (con vuelta
; de la Z a la A); lo demas queda igual:
;
;    HOLA,3 = KRUA
;    KRUA,-3 = HOLA
;
; Modulos: EX06 (este), CESAR, STRING2, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; DI = astrchr(cadena, ','); [DI] = 0
; AX = asacanum(DI + 1)
; cesar(cadena, AX); aputs(cadena)
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      TAMCAD dup(0)
sigual  db      ' = ', 0
serror  db      'error: falta la coma', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   astrchr: proc, asacanum: proc
        extrn   cesar: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; DI = astrchr(cadena, ',')
        mov     al, ','
        call    astrchr
        jnc     @@coma          ; if(no hay coma)
        mov     si, offset serror ;   error
        call    aputs
        jmp     salir
@@coma: mov     [byte di], 0    ; corta el texto en la coma
        mov     si, di          ; AX = asacanum(DI + 1)
        inc     si
        call    asacanum
        mov     si, offset cadena ; cesar(cadena, AX)
        call    cesar
        call    aputs           ; aputs(cadena)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
