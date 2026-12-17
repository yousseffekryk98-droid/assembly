; Computer Architecture - Section 2 | division_two_digits
; Source: Section 2 PDF, page(s) 17-19
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Dividend digit: $"
m2 db 13,10,"Divisor digit: $"
m3 db 13,10,"Quotient: $"
m4 db 13,10,"Remainder: $"
m5 db 13,10,"Cannot divide by zero.$"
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
cmp cl, 0
je zero_division
xor ah, ah
mov al, bl
div cl
mov bh, al
mov bl, ah
mov ah, 09h
lea dx, m3
int 21h
mov dl, bh
add dl, 30h
mov ah, 02h
int 21h
mov ah, 09h
lea dx, m4
int 21h
mov dl, bl
add dl, 30h
mov ah, 02h
int 21h
jmp finished
zero_division:
mov ah, 09h
lea dx, m5
int 21h
finished:
mov ah, 4Ch
int 21h
