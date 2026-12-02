;**********************************************************
; EX17.ASM  (solucion)
;
; Examen: busqueda binaria interactiva (problema 1 del
; Tema 8, DEMO_OB2).
; Lee una lista de numeros con signo (maximo 20), la ordena
; y pregunta datos a buscar hasta que se conteste n:
;
;    Datos: 5 1 9 3 7
;    Dato a buscar: 7 = posicion 3
;    Otro? (s/n): s
;    Dato a buscar: 4 = no se encuentra
;    Otro? (s/n): n
;
; La posicion es la del arreglo ya ordenado, contando desde
; 0, como en el manual.
;
; Modulos: EX17 (este), ORD_BBIN, CADNUM, STR_IO3.
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** DECLARACION DE CONSTANTES SIMBOLICAS **************

TAMCAD  equ     81
MAXDAT  equ     20
CR      equ     13
LF      equ     10

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      TAMCAD dup(0)
datos   dw      MAXDAT dup(0)
ndatos  dw      0
sdatos  db      'Datos: ', 0
sbusca  db      CR, LF, 'Dato a buscar: ', 0
sotro   db      CR, LF, 'Otro? (s/n): ', 0
sposic  db      ' = posicion ', 0
snoesta db      ' = no se encuentra', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   ordena: proc, bbinaria: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     si, offset sdatos ; aputs("Datos: ")
        call    aputs
        mov     di, offset cadena ; agets(cadena)
        call    agets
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
        mov     [ndatos], cx    ; ordena(datos, ndatos)
        mov     bx, offset datos
        call    ordena

@@busca:                        ; do {
        mov     si, offset sbusca ; aputs("Dato a buscar: ")
        call    aputs
        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset cadena ; AX = asacanum(cadena)
        call    asacanum
        mov     bx, offset datos ; AX = bbinaria(AX, datos, n)
        mov     cx, [ndatos]
        call    bbinaria
        cmp     ax, -1          ; if(AX == -1)
        jne     @@esta
        mov     si, offset snoesta ; aputs(" = no se encuentra")
        call    aputs
        jmp     @@pregunta
@@esta: mov     si, offset sposic ; else aputs(" = posicion ")
        call    aputs
        call    aputi           ;      aputi(AX)
@@pregunta:
        mov     si, offset sotro ; aputs("Otro? (s/n): ")
        call    aputs
        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     al, [cadena]    ; } while(tolower(cadena[0]) != 'n')
        or      al, 00100000b
        cmp     al, 'n'
        jne     @@busca

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
