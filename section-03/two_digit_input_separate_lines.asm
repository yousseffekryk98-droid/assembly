; Computer Architecture - Section 3 | two_digit_input_separate_lines
; Source: Section 3 PDF, page(s) 2
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter a two-digit number: $"
.code
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
mov bl, al
mov ah, 01h
int 21h
mov bh, al
mov ah, 02h
mov dl, 13
int 21h
mov dl, 10
int 21h
mov dl, bl
int 21h
mov dl, 13
int 21h
mov dl, 10
int 21h
mov dl, bh
int 21h
mov ah, 4Ch
int 21h
