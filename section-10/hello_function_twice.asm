; Computer Architecture - Section 10 | hello_function_twice
; Source: Section 10 PDF, page(s) 6
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db 13,10,"Hello$"
.code
call hello
call hello
mov ah, 4Ch
int 21h
hello:
mov ah, 09h
lea dx, m1
int 21h
ret
