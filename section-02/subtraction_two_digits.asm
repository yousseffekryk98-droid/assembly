; Computer Architecture - Section 2 | subtraction_two_digits
; Source: Section 2 PDF, page(s) 8-11
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter first digit: $"
m2 db 13,10,"Enter second digit: $"
m3 db 13,10,"Result (one digit): $"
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
sub bl, cl
mov ah, 09h
lea dx, m3
int 21h
mov dl, bl
add dl, 30h
mov ah, 02h
int 21h
mov ah, 4Ch
int 21h
