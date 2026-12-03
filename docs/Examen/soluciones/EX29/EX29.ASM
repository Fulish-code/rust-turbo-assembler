;**********************************************************
; EX29.ASM  (solucion)
;
; Examen: division por restas sucesivas (de la TAREA503).
;
;    17 5 = cociente 3, residuo 2
;    20 0 = error: division entre 0
;
; Modulos: EX29 (este), RESTAS, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; a = asacanum(cadena); b = asacanum(...)
; if(b == 0) aputs("error: division entre 0")
; else { q, r = divrestas(a, b)
;        aputs("cociente "); aputi(q); aputs(", residuo "); aputi(r) }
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
scoc    db      'cociente ', 0
sres    db      ', residuo ', 0
serror  db      'error: division entre 0', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   divrestas: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; DX = dividendo
        call    asacanum
        mov     dx, ax
        call    asacanum        ; BX = divisor
        mov     bx, ax
        cmp     bx, 0           ; if(divisor == 0) error
        je      @@error
        mov     ax, dx          ; AX = cociente, DX = residuo
        call    divrestas
        mov     si, offset scoc ; aputs("cociente "); aputi(q)
        call    aputs
        call    aputi
        mov     si, offset sres ; aputs(", residuo "); aputi(r)
        call    aputs
        mov     ax, dx
        call    aputi
        jmp     salir
@@error:
        mov     si, offset serror
        call    aputs

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
