.model small
.stack 100h

.data
    espacio     db ' ', '$'     
    final_limpio db 10, 13, '$'

.code
main proc
    mov ax, @data
    mov ds, ax

    mov cl, 1           ; Contador (CL) inicia en 1
    
bucle_contador:
    cmp cl, 10
    ja fin_contador     ; Si CL > 10, salir

    mov al, cl          ; Mueve el valor binario a AL
    
    ; --- LÓGICA CORREGIDA ---
    cmp al, 9           ; Compara AL con 9
    JBE imprimir_un_digito ; Jump Below or Equal (Si es 1 a 9, imprime 1 dígito)
    
    ; Si llegamos aquí, AL es 10.
    jmp imprimir_dos_digitos 
    ; ------------------------

imprimir_un_digito:
    ; Imprimir un solo dígito (1-9)
    add al, 30h         ; Convierte el numero a ASCII
    mov ah, 02h
    mov dl, al
    int 21h
    jmp siguiente_iteracion

imprimir_dos_digitos:
    mov ah, 0           
    aam                 ; Divide 10 entre 10. AH=1, AL=0
    
    add ax, 3030h
    mov bx, ax

    ; Imprimir Decenas ('1')
    mov ah, 02h
    mov dl, bh
    int 21h

    ; Imprimir Unidades ('0')
    mov ah, 02h
    mov dl, bl
    int 21h

siguiente_iteracion:
    ; 3. Imprimir espacio separador
    mov ah, 09h
    lea dx, espacio
    int 21h

    inc cl
    jmp bucle_contador
    
fin_contador:
    ; 4. Limpieza de salida
    mov ah, 09h
    lea dx, final_limpio
    int 21h

    mov ah, 4ch
    int 21h

main endp
end main