;**********************************************************
; EX19.ASM  (solucion)
;
; Examen: ordenar tres nombres (de las practicas CMPNOM,
; CMPNOM2 y COMPNOM).
;
;    Nombre: Pedro
;    Nombre: ana
;    Nombre: Luis = ana, Luis, Pedro
;
; Modulos: EX19 (este), NOMBRES, STR_IO3.
;
; leer nom1, nom2, nom3 (apuntadores p1, p2, p3)
; if(comparanom(p1, p2) > 0) swap(p1, p2)
; if(comparanom(p2, p3) > 0) swap(p2, p3)
; if(comparanom(p1, p2) > 0) swap(p1, p2)
; aputs(" = "); aputs(p1); aputs(", "); ...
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
nom1    db      TAMCAD dup(0)
nom2    db      TAMCAD dup(0)
nom3    db      TAMCAD dup(0)
p1      dw      nom1            ; Apuntadores a los nombres:
p2      dw      nom2            ; se ordenan los apuntadores,
p3      dw      nom3            ; no las cadenas
spide   db      'Nombre: ', 0
spide2  db      13, 10, 'Nombre: ', 0
sigual  db      ' = ', 0
scoma   db      ', ', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   comparanom: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     si, offset spide  ; Lee los tres nombres
        call    aputs
        mov     di, offset nom1
        call    agets
        mov     si, offset spide2
        call    aputs
        mov     di, offset nom2
        call    agets
        mov     si, offset spide2
        call    aputs
        mov     di, offset nom3
        call    agets

        mov     bx, offset p1   ; Ordena los apuntadores
        call    ordenapar
        mov     bx, offset p2
        call    ordenapar
        mov     bx, offset p1
        call    ordenapar

        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, [p1]        ; aputs(p1); aputs(", ")
        call    aputs
        mov     si, offset scoma
        call    aputs
        mov     si, [p2]        ; aputs(p2); aputs(", ")
        call    aputs
        mov     si, offset scoma
        call    aputs
        mov     si, [p3]        ; aputs(p3)
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; ORDENAPAR
;
; Intercambia dos apuntadores consecutivos si el primer
; nombre va despues del segundo.
;
; Parametros:   BX = direccion del primer apuntador
; Regresa:      nada
;**********************************************************
proc    ordenapar
        push    ax              ; Preserva AX, SI, DI
        push    si
        push    di
        mov     si, [bx]        ; if(comparanom([BX], [BX+2]) > 0)
        mov     di, [bx+2]
        call    comparanom
        cmp     ax, 0
        jle     @@fin
        mov     [bx], di        ;    intercambia
        mov     [bx+2], si
@@fin:  pop     di              ; Restaura DI, SI, AX
        pop     si
        pop     ax
        ret
endp    ordenapar

;****** CODIGO DE TERMINACION *****************************

        end     inicio
