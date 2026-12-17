; Computer Architecture - Section 10 | double_a_digit_function
; Source: Section 10 PDF, page(s) 9-10
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Please enter a number: $"
m2 db 13,10,"The double = $"
.code
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov al, al
call twice
mov cl, al
mov ah, 09h
lea dx, m2
int 21h
mov al, cl
xor ah, ah
mov bl, 10
div bl
mov bh, ah
cmp al, 0
je one_digit
mov dl, al
add dl, 30h
mov ah, 02h
int 21h
one_digit:
mov dl, bh
add dl, 30h
mov ah, 02h
int 21h
mov ah, 4Ch
int 21h
twice:
mov bl, 2
mul bl
ret
