; Computer Architecture - Section 3 | addition_using_aaa
; Source: Section 3 PDF, page(s) 8-10
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
num1 db ?
num2 db ?
msg1 db "Enter digit: $"
msg2 db 13,10,"Enter digit: $"
msg3 db 13,10,"Result = $"
.code
mov ah, 09h
lea dx, msg1
int 21h
mov ah, 01h
int 21h
mov num1, al
mov ah, 09h
lea dx, msg2
int 21h
mov ah, 01h
int 21h
mov num2, al
mov al, num1
sub al, 30h
mov bl, num2
sub bl, 30h
mov ah, 00h
add al, bl
aaa                  ; decimal adjust: AH tens, AL ones
mov bx, ax
add bh, 30h
add bl, 30h
mov ah, 09h
lea dx, msg3
int 21h
mov ah, 02h
mov dl, bh
int 21h
mov dl, bl
int 21h
mov ah, 4Ch
int 21h
