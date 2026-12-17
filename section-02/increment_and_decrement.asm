; Computer Architecture - Section 2 | increment_and_decrement
; Source: Section 2 PDF, page(s) 12-13
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter a digit: $"
m2 db 13,10,"Increment: $"
m3 db 13,10,"Decrement: $"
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
mov cl, bl
inc cl
mov dl, cl
add dl, 30h
mov ah, 02h
int 21h
mov ah, 09h
lea dx, m3
int 21h
mov cl, bl
dec cl
mov dl, cl
add dl, 30h
mov ah, 02h
int 21h
mov ah, 4Ch
int 21h
