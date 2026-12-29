.model small

.code

inicio:
mov ax, 0013h
int 10h

mov ah, 0Ch
mov al, 04h
mov bh, 00h
mov dx, 50
mov bx, 1

fila:
mov cx, 50
mov si, bx

pixel:
int 10h
inc cx
dec si
jnz pixel

inc dx
inc bx
cmp bx, 21
jne fila

mov ah, 00h
int 16h

mov ax, 0003h
int 10h
mov ax, 4C00h
int 21h


