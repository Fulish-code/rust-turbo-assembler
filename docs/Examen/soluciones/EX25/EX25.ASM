;**********************************************************
; EX25.ASM  (solucion)
;
; Examen: separar los bits pares y nones de una palabra (de
; la TAREA406 y la TAREA506).
;
;    1011b = pares 1b, nones 11b
;
; Modulos: EX25 (este), PARNON, ASCII_N, STRING, STR_IO3.
;
; agets(cadena); n = aatoi(cadena)
; pares, nones = separa(n)
; aputs(" = pares "); aitoa(pares, 2); aputs
; aputs(", nones "); aitoa(nones, 2); aputs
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
snum    db      20 dup(0)
spares  db      ' = pares ', 0
snones  db      ', nones ', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   aatoi: proc, aitoa: proc
        extrn   separa: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset cadena ; AX = aatoi(cadena)
        call    aatoi
        call    separa          ; AL = pares, AH = nones
        mov     cx, ax
        mov     bx, 2           ; en binario

        mov     si, offset spares ; aputs(" = pares ")
        call    aputs
        mov     al, cl          ; muestra(pares)
        xor     ah, ah
        call    muestra
        mov     si, offset snones ; aputs(", nones ")
        call    aputs
        mov     al, ch          ; muestra(nones)
        call    muestra

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; MUESTRA
;
; Despliega un numero en la base dada (con su sufijo).
;
; Parametros:   AX = numero, BX = base
; Regresa:      nada
;**********************************************************
proc    muestra
        push    si              ; Preserva SI
        mov     si, offset snum ; aitoa(n, base, snum)
        call    aitoa
        call    aputs           ; aputs(snum)
        pop     si              ; Restaura SI
        ret
endp    muestra

;****** CODIGO DE TERMINACION *****************************

        end     inicio
