; Computer Architecture - Section 9 | calculator_four_operations
; Source: Section 9 PDF, page(s) 8-14
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
m1 db "First digit: $"
m2 db 13,10,"Second digit: $"
m3 db 13,10,"Operator (+,-,*,/): $"
m4 db 13,10,"Result = $"
m5 db 13,10,"Another? 1=yes, 0=no: $"
m6 db 13,10,"Wrong input$"
m7 db 13,10,"Division by zero$"
left_digit db ?
right_digit db ?
operator db ?
.code
calc:
mov ah, 09h
lea dx, m1
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov left_digit, al
mov ah, 09h
lea dx, m2
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov right_digit, al
mov ah, 09h
lea dx, m3
int 21h
mov ah, 01h
int 21h
mov operator, al
cmp al, '+'
je do_add
cmp al, '-'
je do_sub
cmp al, '*'
je do_mul
cmp al, '/'
je do_div
jmp wrong

do_add:
mov al, left_digit
add al, right_digit
jmp show_unsigned

do_sub:
mov al, left_digit
cmp al, right_digit
jae positive_sub
mov ah, 09h
lea dx, m4
int 21h
mov dl, '-'
mov ah, 02h
int 21h
mov al, right_digit
sub al, left_digit
jmp print_al
positive_sub:
sub al, right_digit
jmp show_unsigned

do_mul:
mov al, left_digit
mul right_digit
jmp show_unsigned

do_div:
mov bl, right_digit
cmp bl, 0
je divide_by_zero
mov al, left_digit
xor ah, ah
div bl
jmp show_unsigned

divide_by_zero:
mov ah, 09h
lea dx, m7
int 21h
jmp repeat_prompt
wrong:
mov ah, 09h
lea dx, m6
int 21h
jmp repeat_prompt
show_unsigned:
mov ch, al
mov ah, 09h
lea dx, m4
int 21h
mov al, ch
print_al:
; Print any unsigned two-digit result from 0 to 81.
mov ah, 0
mov bl, 10
div bl
mov bh, ah
cmp al, 0
je print_units
mov dl, al
add dl, 30h
mov ah, 02h
int 21h
print_units:
mov dl, bh
add dl, 30h
mov ah, 02h
int 21h
repeat_prompt:
mov ah, 09h
lea dx, m5
int 21h
mov ah, 01h
int 21h
cmp al, '1'
je calc
cmp al, '0'
je done
mov ah, 09h
lea dx, m6
int 21h
jmp repeat_prompt
done:
mov ah, 4Ch
int 21h
