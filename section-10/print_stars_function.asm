; Computer Architecture - Section 10 | print_stars_function
; Source: Section 10 PDF, page(s) 11-12
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter number of stars: $"
m2 db 13,10,"$"
.code
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov cl, al
mov ah, 09h
lea dx, m2
int 21h
call stars
mov ah, 4Ch
int 21h
stars:
cmp cl, 0
je stars_done
mov dl, '*'
mov ah, 02h
stars_loop:
int 21h
dec cl
jnz stars_loop
stars_done:
ret
