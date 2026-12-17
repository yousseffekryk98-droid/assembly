; Computer Architecture - Section 1 | expression_y_plus_4_times_3
; Source: Section 1 PDF, page(s) 5
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
y dw 5
x dw 0
.code
mov ax, y
add ax, 4
mov bx, 3
mul bx
mov x, ax
mov ah, 4Ch
int 21h
