;**********************************************************
; EX12.ASM  (solucion)
;
; Examen: convertir temperaturas.
; La entrada es un numero seguido de la unidad (C o F, en
; mayuscula o minuscula). Si es C la convierte a F y si es
; F la convierte a C (division entera):
;
;    100C = 212F
;    212f = 100C
;    25K = error: unidad
;
; Modulos: EX12 (este), TEMPERA, CADNUM, STR_IO3.
;
; agets(cadena); aputs(" = ")
; t = asacanum(cadena); unidad = toupper([SI])
; if(unidad == 'C') { aputi(cenfahr(t)); aputs("F") }
; else if(unidad == 'F') { aputi(fahrcen(t)); aputs("C") }
; else aputs("error: unidad")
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
sfahr   db      'F', 0
scent   db      'C', 0
serror  db      'error: unidad', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   asacanum: proc, aputi: proc
        extrn   cenfahr: proc, fahrcen: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset sigual ; aputs(" = ")
        call    aputs
        mov     si, offset cadena ; AX = temperatura
        call    asacanum
        mov     bl, [si]        ; BL = toupper(unidad)
        and     bl, 11011111b   ;      (apaga el bit 5)
        cmp     bl, 'C'
        je      @@cent
        cmp     bl, 'F'
        je      @@fahr
        mov     si, offset serror ; ni C ni F: error
        call    aputs
        jmp     salir
@@cent: call    cenfahr         ; C -> F
        mov     si, offset sfahr
        jmp     @@muestra
@@fahr: call    fahrcen         ; F -> C
        mov     si, offset scent
@@muestra:
        call    aputi           ; aputi(temperatura)
        call    aputs           ; aputs(unidad)

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
