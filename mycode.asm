
ORG 100H

.DATA
M1 DB 'Enter first number: $'
M2 DB 13,10,'Enter second number: $'
M3 DB 13,10,'Addition = $'
M4 DB 13,10,'Multiplication = $'

N1 DB ?
N2 DB ?

.CODE

MOV AH, 9
LEA DX, M1
INT 21H

MOV AH, 1
INT 21H
SUB AL, 48
MOV N1, AL

MOV AH, 9
LEA DX, M2
INT 21H

MOV AH, 1
INT 21H
SUB AL, 48
MOV N2, AL

MOV AH, 9
LEA DX, M3
INT 21H

MOV AL, N1
ADD AL, N2
MOV AH, 0
MOV BL, 10
DIV BL

MOV BX, AX

MOV DL, BL
ADD DL, 48
MOV AH, 2
INT 21H

MOV DL, BH
ADD DL, 48
MOV AH, 2
INT 21H


MOV AH, 9
LEA DX, M4
INT 21H

MOV AL, N1
MOV BL, N2
MUL BL

MOV BL, 10
DIV BL

MOV BX, AX

MOV DL, BL
ADD DL, 48
MOV AH, 2
INT 21H

MOV DL, BH
ADD DL, 48
MOV AH, 2
INT 21H

MOV AH, 76
INT 21H



