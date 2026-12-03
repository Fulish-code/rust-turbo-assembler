;**********************************************************
; EX24.ASM  (solucion)
;
; Examen: los nibles de un byte (de la TAREA405 y de EILOG2).
; La entrada puede estar en decimal, binario o hexadecimal:
;
;    C8h = alto 12, bajo 8, suma 20, intercambiados 140
;
; Modulos: EX24 (este), NIBLES, ASCII_N, STRING, CADNUM,
;          STR_IO3.
;
; agets(cadena); dato = aatoi(cadena)
; alto, bajo = separanib(dato)
; aputs(" = alto "); aputi(alto); aputs(", bajo "); aputi(bajo)
; aputs(", suma "); aputi(alto + bajo)
; aputs(", intercambiados "); aputi(intnib(dato))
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
salto   db      ' = alto ', 0
sbajo   db      ', bajo ', 0
ssuma   db      ', suma ', 0
sinter  db      ', intercambiados ', 0

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

        extrn   aputs: proc, agets: proc
        extrn   aatoi: proc, aputi: proc
        extrn   separanib: proc, intnib: proc

inicio:
        mov     ax, @data       ; Inicializa el segmento
        mov     ds, ax          ; de datos y el segmento
        mov     es, ax          ; extra

        mov     di, offset cadena ; agets(cadena)
        call    agets
        mov     si, offset cadena ; BL = dato = aatoi(cadena)
        call    aatoi
        mov     bl, al
        call    separanib       ; AH = alto, AL = bajo
        mov     cx, ax          ; CH = alto, CL = bajo

        mov     si, offset salto  ; aputs(" = alto "); aputi(alto)
        call    aputs
        mov     al, ch
        xor     ah, ah
        call    aputi
        mov     si, offset sbajo  ; aputs(", bajo "); aputi(bajo)
        call    aputs
        mov     al, cl
        call    aputi
        mov     si, offset ssuma  ; aputs(", suma "); aputi(alto + bajo)
        call    aputs
        add     al, ch
        call    aputi
        mov     si, offset sinter ; aputs(", intercambiados ")
        call    aputs
        mov     al, bl          ; aputi(intnib(dato))
        call    intnib
        call    aputi

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** CODIGO DE TERMINACION *****************************

        end     inicio
