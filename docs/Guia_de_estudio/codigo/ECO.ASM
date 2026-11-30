;**********************************************************
; ECO.ASM
;
; Programa completo (temas 5 a 8). Lee una cadena y
; despliega su longitud, la cadena en mayusculas y la
; cadena invertida.
;
; Modulos: ECO (este), STRING, ASCII_N, STR_IO.
;
; El pseudocodigo de este programa es:
;
; aputs("Escribe algo: "); agets(cadena)
; n = astrlen(cadena)
; aputs("Longitud: "); aitoa(n, 10, snum); aputs(snum)
; astrupr(cadena); aputs("Mayusculas: "); aputs(cadena)
; astrrev(cadena); aputs("Invertida: "); aputs(cadena)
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

;****** MACROS ********************************************

;**********************************************************
; PUTS  Despliega la cadena dada por el parametro cad.
;**********************************************************
macro   puts    cad
        mov     si, offset cad  ;; SI = cad
        call    aputs           ;; aputs(cad)
endm    puts

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
spide   db      'Escribe algo: ', 0
slong   db      CR, LF, 'Longitud: ', 0
smayus  db      CR, LF, 'Mayusculas: ', 0
sinv    db      CR, LF, 'Invertida: ', 0
snl     db      CR, LF, 0
cadena  db      TAMCAD dup(0)
snum    db      20 dup(0)

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   astrlen: proc, astrupr: proc, astrrev: proc
        extrn   aitoa: proc
        extrn   aputs: proc, agets: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        puts    spide           ; aputs("Escribe algo: ")
        mov     di, offset cadena ; agets(cadena)
        call    agets

        mov     si, offset cadena ; CX = astrlen(cadena)
        call    astrlen
        puts    slong           ; aputs("Longitud: ")
        mov     ax, cx          ; aitoa(CX, 10, snum)
        mov     bx, 10
        mov     si, offset snum
        call    aitoa
        call    aputs           ; aputs(snum)  (SI = snum)

        mov     si, offset cadena ; astrupr(cadena)
        call    astrupr
        puts    smayus
        puts    cadena

        mov     si, offset cadena ; astrrev(cadena)
        call    astrrev
        puts    sinv
        puts    cadena
        puts    snl

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
