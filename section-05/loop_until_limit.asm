; Computer Architecture - Section 5 | loop_until_limit
; Source: Section 5 PDF, page(s) 11-12
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter loop limit: $"
m2 db 13,10,"$"
m3 db 13,10,"Successfully terminated!$"
.code
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov cl, al
mov bl, 0
mov ah, 09h
lea dx, m2
int 21h
start:
cmp bl, cl
je finish
mov dl, bl
add dl, 30h
mov ah, 02h
int 21h
inc bl
mov ah, 09h
lea dx, m2
int 21h
jmp start
finish:
mov ah, 09h
lea dx, m3
int 21h
mov ah, 4Ch
int 21h
