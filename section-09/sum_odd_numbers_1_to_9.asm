; Computer Architecture - Section 9 | sum_odd_numbers_1_to_9
; Source: Section 9 PDF, page(s) 6-7
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
num db 1
sum db 0
m1 db "Sum = $"
.code
begin_loop:
mov al, num
cmp al, 10
jge finish
add sum, al
add num, 2
jmp begin_loop
finish:
mov ah, 09h
lea dx, m1
int 21h
mov al, sum
mov ah, 0
mov bl, 10
div bl
mov bh, ah
mov dl, al
add dl, 30h
mov ah, 02h
int 21h
mov dl, bh
add dl, 30h
mov ah, 02h
int 21h
mov ah, 4Ch
int 21h
