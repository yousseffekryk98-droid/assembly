; Computer Architecture - Section 4 | compare_digit_to_five
; Source: Section 4 PDF, page(s) 10-15
; 8086 real mode / EMU8086. One complete, independent program.
org 100h
.data
prompt db "Please enter a number: $"
above db 13,10,"The number is above five$"
below db 13,10,"The number is below five$"
equal db 13,10,"The number is equal to five$"
.code
mov ah, 09h
lea dx, prompt
int 21h
mov ah, 01h
int 21h
sub al, 30h
mov bl, al
cmp bl, 5
ja greater_than_five
jb less_than_five
mov ah, 09h
lea dx, equal
int 21h
jmp done
greater_than_five:
mov ah, 09h
lea dx, above
int 21h
jmp done
less_than_five:
mov ah, 09h
lea dx, below
int 21h
done:
mov ah, 4Ch
int 21h
