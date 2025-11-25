.MODEL SMALL
.STACK 100H

.DATA
titulo      DB 13,10,13,10
            DB '           *--- UNIVERSIDAD POLITECNICA ---*',13,10
            DB '           ===============================',13,10
            DB '              >>  FICHA ESTUDIANTIL  <<',13,10
            DB '           -------------------------------',13,10
            DB '              Fecha : 25 / 11 / 2025',13,10
            DB '           -------------------------------',13,10,'$'

marcoSup    DB 13,10
            DB '        +-------------------------------+',13,10,'$'

dato1       DB '        |  Nombre  : Maria Jose Lopes   |',13,10,'$'
dato2       DB '        |  Carrera : Ing. en Sistemas   |',13,10,'$'
dato3       DB '        |  Matricula: 2022-12345        |',13,10,'$'

marcoInf    DB '        +-------------------------------+',13,10,13,10,'$'

cerrar      DB '           >>  Presione cualquier tecla para salir  <<',13,10,'$'

.CODE
MAIN PROC
        mov ax,@DATA
        mov ds,ax

        lea dx,titulo
        mov ah,09h
        int 21h

        lea dx,marcoSup
        int 21h
        lea dx,dato1
        int 21h
        lea dx,dato2
        int 21h
        lea dx,dato3
        int 21h
        lea dx,marcoInf
        int 21h

        lea dx,cerrar
        int 21h

        mov ah,08h
        int 21h

        mov ah,4Ch
        int 21h
MAIN ENDP
END MAIN