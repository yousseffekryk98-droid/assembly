; Computer Architecture - Section 1 | hello_world
; Source: Section 1 PDF, page(s) 16-17
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
message db "Hello World!$"
.code
mov ah, 09h
lea dx, message
int 21h
mov ah, 4Ch
int 21h
