; Computer Architecture - Section 5 | repeat_number_seven_five_times
; Source: Section 5 PDF, page(s) 6
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
unused db 0
.code
mov cx, 5
again:
mov dl, 7
add dl, 30h
mov ah, 02h
int 21h
loop again
mov ah, 4Ch
int 21h
