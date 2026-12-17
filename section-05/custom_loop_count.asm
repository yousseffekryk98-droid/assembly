; Computer Architecture - Section 5 | custom_loop_count
; Source: Section 5 PDF, page(s) 9-10
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "Enter starting digit: $"
m2 db 13,10,"$"
m3 db 13,10,"Enter loop count: $"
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
lea dx, m3
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov cl, al
mov ch, 0                ; LOOP consumes full CX
cmp cx, 0
je finished
mov ah, 09h
lea dx, m2
int 21h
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
finished:
mov ah, 4Ch
int 21h
