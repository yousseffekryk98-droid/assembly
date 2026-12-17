; Computer Architecture - Section 4 | zero_or_nonzero_assignment
; Source: Section 4 PDF, page(s) 16
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
prompt db "Enter a digit (0-9): $"
zero_msg db 13,10,"Zero$"
nonzero_msg db 13,10,"Non-zero$"
.code
mov ah, 09h
lea dx, prompt
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov bl, al
cmp bl, 0
je is_zero
mov ah, 09h
lea dx, nonzero_msg
int 21h
jmp done
is_zero:
mov ah, 09h
lea dx, zero_msg
int 21h
done:
mov ah, 4Ch
int 21h
