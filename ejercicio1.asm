.model small
.stack 100h

.data
    ; Mensajes para el usuario
    msg_num1    db 10, 13, 'Ingrese primer numero (0-9): $'
    msg_num2    db 10, 13, 'Ingrese segundo numero (0-9): $'
    msg_op      db 10, 13, 'Ingrese operacion (+, -, *, /): $'
    msg_res     db 10, 13, 'Resultado: $'
    msg_error   db 10, 13, 'Operacion no valida!$'

    ; Variables para guardar los datos
    num1        db ?
    num2        db ?
    operador    db ?

.code
main proc
    ; 1. Inicializar segmento de datos
    mov ax, @data
    mov ds, ax

    ; --- PEDIR NUMERO 1 ---
    mov ah, 09h
    lea dx, msg_num1
    int 21h

    mov ah, 01h      ; Leer caracter
    int 21h
    sub al, 30h      ; Convertir de ASCII a numero (ej: '5' -> 5)
    mov num1, al     ; Guardar en variable

    ; --- PEDIR NUMERO 2 ---
    mov ah, 09h
    lea dx, msg_num2
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h      ; Convertir de ASCII a numero
    mov num2, al     ; Guardar

    ; --- PEDIR OPERADOR ---
    mov ah, 09h
    lea dx, msg_op
    int 21h

    mov ah, 01h      ; Leer caracter (+, -, *, /)
    int 21h
    mov operador, al ; Guardar el caracter tal cual (ASCII)

    ; --- LOGICA DE DECISION (Switch Case) ---
    cmp operador, '+'
    je sumar
    cmp operador, '-'
    je restar
    cmp operador, '*'
    je multiplicar
    cmp operador, '/'
    je dividir
    
    ; Si no es ninguno, ir a error
    jmp mostrar_error

    ; --- OPERACIONES ---
sumar:
    mov al, num1
    add al, num2
    jmp imprimir_resultado

restar:
    mov al, num1
    sub al, num2
    jmp imprimir_resultado

multiplicar:
    mov al, num1
    mul num2         ; AL = AL * num2 (Resultado queda en AX)
    jmp imprimir_resultado

dividir:
    mov al, num1
    mov ah, 0        ; Limpiar parte alta antes de dividir
    mov bl, num2
    div bl           ; AX / BL -> AL = Cociente, AH = Residuo
    ; Nota: Solo imprimiremos el cociente entero
    jmp imprimir_resultado

mostrar_error:
    mov ah, 09h
    lea dx, msg_error
    int 21h
    jmp salir

    ; --- IMPRIMIR RESULTADO ---
imprimir_resultado:
    ; Guardamos el resultado (que esta en AL) en BL temporalmente
    mov bl, al 

    ; Mostrar mensaje "Resultado: "
    mov ah, 09h
    lea dx, msg_res
    int 21h

    mov al, bl       ; Recuperar numero
    mov ah, 0        ; Asegurar que AH es 0
    
    ; Truco para separar Decenas y Unidades (AAM)
    aam              ; Divide AL entre 10. AH=Decenas, AL=Unidades
    
    add ax, 3030h    ; Convertir ambos digitos a ASCII ('0')
    mov bx, ax       ; Guardar en BX para imprimir

    ; Imprimir Decenas (BH)
    mov ah, 02h
    mov dl, bh
    int 21h

    ; Imprimir Unidades (BL)
    mov ah, 02h
    mov dl, bl
    int 21h

salir:
    mov ax, 4c00h    ; Terminar programa
    int 21h

main endp
end main