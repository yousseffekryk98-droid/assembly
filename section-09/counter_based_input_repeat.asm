; Computer Architecture - Section 9 | counter_based_input_repeat
; Source: Section 9 PDF, page(s) 3-4
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Please enter a number: $"
m2 db 13,10,"$"
num db 0
.code
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov num, al
mov ah, 09h
lea dx, m2
int 21h
mov cx, 5
again:
mov dl, num
add dl, 30h
mov ah, 02h
int 21h
inc num
mov ah, 09h
lea dx, m2
int 21h
loop again
mov ah, 4Ch
int 21h
