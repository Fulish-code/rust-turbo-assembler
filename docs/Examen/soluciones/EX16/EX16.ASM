;**********************************************************
; EX16.ASM  (solucion)
;
; Examen: ordenar una lista de numeros con signo separados
; por espacios (maximo 20), de menor a mayor.
;
;    34 7 21 3 = 3 7 21 34
;
; Modulos: EX16 (este), ORDENA, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; n = 0; while(asacanum(SI) da un numero) datos[n++] = AX
; ordena(datos, n)
; for(i = 0; i < n; i++) { if(i > 0) aputs(" "); aputi(datos[i]) }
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
sesp    db      ' ', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   ordena: proc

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
        je      @@ordena
        call    asacanum        ;       hay otro numero)
        jc      @@ordena        ; {
        mov     [di], ax        ;    datos[CX] = AX
        add     di, 2
        inc     cx              ;    CX++
        jmp     @@lee           ; }
@@ordena:
        jcxz    salir           ; if(CX == 0) no hay nada
        mov     bx, offset datos ; ordena(datos, CX)
        call    ordena

        jmp     @@dato          ; el primero va sin espacio
@@otro: mov     si, offset sesp ; aputs(" ")
        call    aputs
@@dato: mov     ax, [bx]        ; aputi(datos[i])
        call    aputi
        add     bx, 2
        loop    @@otro

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
