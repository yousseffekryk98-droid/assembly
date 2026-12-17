; Computer Architecture - Section 8 | initialized_array
; Source: Section 8 PDF, page(s) 3-4
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
myArray db 2,1,4
.code
mov cx, 3
lea bx, myArray
again:
mov dl, [bx]
add dl, 30h
mov ah, 02h
int 21h
inc bx
loop again
mov ah, 4Ch
int 21h
