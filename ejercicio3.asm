.MODEL SMALL
.STACK 100H
.DATA
    mensaje     DB 'Ingrese un numero (1-9): $'
    resultado   DB 13, 10, 'La suma es: $'
    nueva_linea DB 13, 10, '$'
    suma_ascii  DB '00$'  ; Buffer para almacenar la suma como texto (máx 45)

.CODE
MAIN PROC
    ; Inicializar segmento de datos
    MOV AX, @DATA
    MOV DS, AX

    ; Mostrar mensaje de entrada
    MOV AH, 09H
    LEA DX, mensaje
    INT 21H

    ; Leer carácter del teclado
    MOV AH, 01H
    INT 21H

    ; Validar que esté entre '1' y '9'
    CMP AL, '1'
    JL  FIN_PROGRAMA
    CMP AL, '9'
    JG  FIN_PROGRAMA

    ; Convertir ASCII a número
    SUB AL, '0'
    MOV BL, AL        ; BL = N

    ; Calcular suma 1+2+...+N
    XOR AX, AX        ; AX = suma
    MOV CX, BX        ; CX = contador = N
    MOV SI, 1         ; SI = número actual

CALCULAR_SUMA:
    ADD AX, SI
    INC SI
    LOOP CALCULAR_SUMA

    ; AX contiene la suma (máx 45 para N=9)

    ; Convertir AX a ASCII (2 dígitos como máximo)
    MOV BL, 10
    DIV BL            ; AL = decenas, AH = unidades
    ADD AL, '0'
    ADD AH, '0'
    MOV suma_ascii, AL
    MOV suma_ascii+1, AH

    ; Mostrar resultado
    MOV AH, 09H
    LEA DX, resultado
    INT 21H

    MOV AH, 09H
    LEA DX, suma_ascii
    INT 21H

    ; Nueva línea
    MOV AH, 09H
    LEA DX, nueva_linea
    INT 21H

FIN_PROGRAMA:
    ; Terminar programa
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN