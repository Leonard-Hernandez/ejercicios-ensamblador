section .data
    prompt db "Ingresa un número N: ", 0
    prompt_len equ $ - prompt
    result_msg db "La suma es: ", 0
    result_len equ $ - result_msg
    newline db 10, 0

section .bss
    input resb 16      ; buffer para entrada del usuario
    sum_str resb 16    ; buffer para convertir la suma a texto

section .text
    global _start

_start:
    ; Imprimir prompt
    mov eax, 4          ; syscall: write
    mov ebx, 1          ; stdout
    mov ecx, prompt
    mov edx, prompt_len
    int 0x80

    ; Leer entrada del usuario
    mov eax, 3          ; syscall: read
    mov ebx, 0          ; stdin
    mov ecx, input
    mov edx, 16
    int 0x80

    ; Convertir entrada de ASCII a entero
    xor eax, eax        ; eax = 0
    xor ecx, ecx        ; ecx = 0
    mov esi, input

.convert_loop:
    movzx edx, byte [esi]
    cmp dl, 10          ; fin de línea
    je .done_convert
    sub dl, '0'
    imul eax, eax, 10
    add eax, edx
    inc esi
    jmp .convert_loop

.done_convert:
    mov ecx, eax        ; ecx = N
    xor eax, eax        ; eax = 0 (suma acumulada)

    ; Calcular suma 1+2+...+N
.sum_loop:
    add eax, ecx
    loop .sum_loop

    ; Convertir entero a string
    mov edi, sum_str + 15
    mov byte [edi], 0
    dec edi
    mov ebx, 10

.convert_sum:
    xor edx, edx
    div ebx
    add dl, '0'
    mov [edi], dl
    dec edi
    test eax, eax
    jnz .convert_sum

    inc edi

    ; Imprimir "La suma es: "
    mov eax, 4
    mov ebx, 1
    mov ecx, result_msg
    mov edx, result_len
    int 0x80

    ; Imprimir número
    mov eax, 4
    mov ebx, 1
    mov ecx, edi
    mov edx, sum_str + 16
    sub edx, ecx
    int 0x80

    ; Imprimir salto de línea
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80

    ; Salir
    mov eax, 1
    xor ebx, ebx
    int 0x80