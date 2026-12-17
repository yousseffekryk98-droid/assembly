; Computer Architecture - Section 9 | print_even_numbers_2_to_10
; Source: Section 9 PDF, page(s) 5
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
num db 2
.code
mov cx, 5
again:
; DIV separates 10 into the two display digits.
mov al, num
xor ah, ah
mov bl, 10
div bl
mov bh, ah
cmp al, 0
je ones_only
mov dl, al
add dl, 30h
mov ah, 02h
int 21h
ones_only:
mov dl, bh
add dl, 30h
mov ah, 02h
int 21h
mov dl, ' '
mov ah, 02h
int 21h
add num, 2
loop again
mov ah, 4Ch
int 21h
