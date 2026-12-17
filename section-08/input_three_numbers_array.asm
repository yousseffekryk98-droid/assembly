; Computer Architecture - Section 8 | input_three_numbers_array
; Source: Section 8 PDF, page(s) 5-8
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Please enter a number: $"
m2 db 13,10,"$"
m3 db 13,10,"Array values: $"
myArray db 3 dup (?)
.code
mov cx, 3
lea bx, myArray
read_again:
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov [bx], al
inc bx
mov ah, 09h
lea dx, m2
int 21h
loop read_again
mov ah, 09h
lea dx, m3
int 21h
mov cx, 3
lea bx, myArray
show_again:
mov dl, [bx]
add dl, 30h
mov ah, 02h
int 21h
inc bx
loop show_again
mov ah, 4Ch
int 21h
