.model small
.code
mov ah, 01h
int 21h
sub al, 30h
mov bl, al

mov dl, 0dh
mov ah, 02h
int 21h
mov dl, 0ah
int 21h

mov ah, 01h
int 21h
sub al, 30h
add bl, al

add bl, 30h

mov dl, 0dh
mov ah, 02h
int 21h
mov dl, 0ah
int 21h

mov dl, bl
mov ah, 02h
int 21h

mov ah, 4ch
int 21h