;**********************************************************
; EX15.ASM  (solucion)
;
; Examen: mayor, menor y suma de una lista de numeros con
; signo separados por espacios (maximo 20 numeros).
;
;    34 7 -2 21 = mayor 34, menor -2, suma 60
;
; Modulos: EX15 (este), ESTAD, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; n = 0; while(asacanum(SI) da un numero) datos[n++] = AX
; aputs("mayor "); aputi(mayor(datos, n))
; aputs(", menor "); aputi(menor(datos, n))
; aputs(", suma "); aputi(suma(datos, n))
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81
MAXDAT  equ     20

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      TAMCAD dup(0)
datos   dw      MAXDAT dup(0)
sigual  db      ' = ', 0
smayor  db      'mayor ', 0
smenor  db      ', menor ', 0
ssuma   db      ', suma ', 0
svacia  db      'error: no hay datos', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   mayor: proc, menor: proc, suma: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs

        mov     si, offset cadena ; CX = numeros leidos
        mov     di, offset datos
        xor     cx, cx
@@lee:  cmp     cx, MAXDAT      ; while(CX < MAXDAT &&
        je      @@calcula
        call    asacanum        ;       hay otro numero)
        jc      @@calcula       ; {
        mov     [di], ax        ;    datos[CX] = AX
        add     di, 2
        inc     cx              ;    CX++
        jmp     @@lee           ; }
@@calcula:
        jcxz    @@vacia         ; if(CX == 0) error
        mov     bx, offset datos

        mov     si, offset smayor ; aputs("mayor ")
        call    aputs
        call    mayor           ; aputi(mayor(datos, CX))
        call    aputi
        mov     si, offset smenor ; aputs(", menor ")
        call    aputs
        call    menor           ; aputi(menor(datos, CX))
        call    aputi
        mov     si, offset ssuma ; aputs(", suma ")
        call    aputs
        call    suma            ; aputi(suma(datos, CX))
        call    aputi
        jmp     salir

@@vacia:
        mov     si, offset svacia
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
