; Computer Architecture - Section 10 | add_two_digits_function
; Source: Section 10 PDF, page(s) 7-8
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter 1st number: $"
m2 db 13,10,"Enter 2nd number: $"
m3 db 13,10,"Sum = $"
sum db 0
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
call addnums
mov sum, al
mov ah, 09h
lea dx, m3
int 21h
mov al, sum
xor ah, ah
mov dl, 10
div dl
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
addnums:
mov al, bl
add al, cl
ret
