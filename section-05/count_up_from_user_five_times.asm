; Computer Architecture - Section 5 | count_up_from_user_five_times
; Source: Section 5 PDF, page(s) 7-8
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
prompt db "Please enter a number: $"
newline db 13,10,"$"
num db 0
.code
mov ah, 09h
lea dx, prompt
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov num, al
mov ah, 09h
lea dx, newline
int 21h
mov cx, 5
again:
mov dl, num
add dl, 30h
mov ah, 02h
int 21h
inc num
mov ah, 09h
lea dx, newline
int 21h
loop again
mov ah, 4Ch
int 21h
