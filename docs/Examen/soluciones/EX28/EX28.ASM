;**********************************************************
; EX28.ASM  (solucion)
;
; Examen: rotar una palabra n lugares con corrimientos (de
; EILOG1 y ROT).
;
;    1234h 4 = izq 2341h, der 4123h
;
; Modulos: EX28 (este), ROTA, ASCII_N, STRING, STRING2,
;          CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; p = astrchr(cadena, ' '); if(!p) { aputs("error: falta n"); fin }
; *p = 0; dato = aatoi(cadena); n = asacanum(p + 1)
; aputs("izq "); aitoa(rotaizq(dato, n), 16); aputs
; aputs(", der "); aitoa(rotader(dato, n), 16); aputs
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
sigual  db      ' = ', 0
sizq    db      'izq ', 0
sder    db      ', der ', 0
serror  db      'error: falta n', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   aatoi: proc, aitoa: proc, astrchr: proc
        extrn   asacanum: proc
        extrn   rotaizq: proc, rotader: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; DI = astrchr(cadena, ' ')
        mov     al, ' '
        call    astrchr
        jc      @@error
        mov     [byte di], 0    ; corta el dato
        call    aatoi           ; DX = dato = aatoi(cadena)
        mov     dx, ax
        mov     si, di          ; CL = n = asacanum(p + 1)
        inc     si
        call    asacanum
        jc      @@error
        mov     cx, ax
        mov     bx, 16          ; en hexadecimal

        mov     si, offset sizq ; aputs("izq ")
        call    aputs
        mov     ax, dx          ; muestra(rotaizq(dato, n))
        call    rotaizq
        call    muestra
        mov     si, offset sder ; aputs(", der ")
        call    aputs
        mov     ax, dx          ; muestra(rotader(dato, n))
        call    rotader
        call    muestra
        jmp     salir
@@error:
        mov     si, offset serror
        call    aputs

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
