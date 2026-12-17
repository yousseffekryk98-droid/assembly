; Computer Architecture - Section 2 | multiplication_two_digits
; Source: Section 2 PDF, page(s) 14-16
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "First digit: $"
m2 db 13,10,"Second digit: $"
m3 db 13,10,"Product: $"
.code
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov bl, al
mov ah, 09h
lea dx, m2
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov cl, al
mov al, bl
mul cl                 ; AX = AL * CL, result from 0 to 81
mov bl, 10
div bl                 ; AL = tens, AH = units
mov ch, ah
mov bh, al
mov ah, 09h
lea dx, m3
int 21h
mov dl, bh
add dl, 30h
mov ah, 02h
int 21h
mov dl, ch
add dl, 30h
mov ah, 02h
int 21h
mov ah, 4Ch
int 21h
