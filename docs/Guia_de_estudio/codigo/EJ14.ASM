;**********************************************************
; EJ14.ASM
;
; Cuenta las vocales (mayusculas o minusculas) de una
; cadena terminada en 0.
;
; El pseudocodigo de este programa es:
;
; nvocal = cuentav(cadena)
;**********************************************************

;****** CODIGO DE INICIO **********************************

        ideal
        dosseg
        model small
        stack 256

;****** VARIABLES DEL PROGRAMA ****************************

        dataseg

codsal  db      0
cadena  db      'Hola Mundo En ENSAMBLADOR', 0
nvocal  dw      ?

;****** CODIGO DEL PROGRAMA *******************************

        codeseg

inicio:
        mov     ax, @data       ; Inicializa el
        mov     ds, ax          ; segmento de datos

        mov     si, offset cadena ; SI = cadena
        call    cuentav         ; CX = cuentav(cadena)
        mov     [nvocal], cx    ; nvocal = CX

salir:
        mov     ah, 04Ch
        mov     al, [codsal]
        int     21h

;****** PROCEDIMIENTOS ************************************

;**********************************************************
; CUENTAV
;
; Cuenta las vocales de una cadena terminada en 0.
;
; Parametros:   SI = cadena
; Regresa:      CX = numero de vocales
;
; El pseudocodigo de este procedimiento es:
;
; CX = 0
; while((AL = *(SI++)) != 0)
; {
;     AL |= 20h                   ; letra a minuscula
;     if(AL es 'a','e','i','o','u') CX++
; }
;**********************************************************
proc    cuentav
        push    ax              ; Preserva AX, SI
        push    si
        xor     cx, cx          ; CX = 0
        cld                     ; Autoincrementa SI
@@whi:  lodsb                   ; AL = [SI++]
        cmp     al, 0           ; while(AL != 0)
        je      @@fin           ; {
        or      al, 20h         ;    AL a minuscula
        cmp     al, 'a'         ;    if(AL es vocal)
        je      @@vocal         ;       goto @@vocal
        cmp     al, 'e'
        je      @@vocal
        cmp     al, 'i'
        je      @@vocal
        cmp     al, 'o'
        je      @@vocal
        cmp     al, 'u'
        je      @@vocal
        jmp     @@whi
@@vocal:
        inc     cx              ;    CX++
        jmp     @@whi           ; }
@@fin:  pop     si              ; Restaura SI, AX
        pop     ax
        ret
endp    cuentav

;****** CODIGO DE TERMINACION *****************************

        end     inicio
