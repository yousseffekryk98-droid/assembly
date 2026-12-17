; Computer Architecture - Section 8 | dynamic_array
; Source: Section 8 PDF, page(s) 9-15
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter a digit: $"
m2 db 13,10,"$"
m3 db 13,10,"Array values: $"
m4 db "Enter array size (1-9): $"
myArray db 9 dup (?)
array_size db 0
.code
mov ah, 09h
lea dx, m4
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov array_size, al
cmp array_size, 1
jb done
cmp array_size, 9
ja done
mov cl, array_size
mov ch, 0
lea bx, myArray
fill_loop:
mov ah, 09h
lea dx, m2
int 21h
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov [bx], al
inc bx
loop fill_loop
mov ah, 09h
lea dx, m3
int 21h
mov cl, array_size
mov ch, 0
lea bx, myArray
output_loop:
mov dl, [bx]
add dl, 30h
mov ah, 02h
int 21h
inc bx
loop output_loop
done:
mov ah, 4Ch
int 21h
