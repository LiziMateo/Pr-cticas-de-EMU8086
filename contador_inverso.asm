.model small
.code

inicio:
mov dl, 48

menos:
mov ah, 02h
int 21h

mov bl, dl

mov dl, 0dh
mov ah, 02h
int 21h

mov dl, 0ah
mov ah, 02h
int 21h

mov dl, bl
inc dl
cmp dl, 58
jne menos

fin:
mov ah, 4ch
int 21h
