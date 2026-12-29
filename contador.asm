.model small 


.code
inicio:
mov dl, 39h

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
dec dl
cmp dl, 2fh
jne menos

fin:
mov ah, 4ch
int 21h