mov ax, 0013h 
int 10h 

mov bx, 0
mov si, 100
mov di, 80  

fila: 
mov bp, 0

columna:

cmp bp, 0
je dibujar
cmp bp, 19
je dibujar
cmp bx, 0
je dibujar
cmp bx, 19
je dibujar
jmp saltar

dibujar:
mov cx, si
add cx, bp
mov dx, di
add dx, bx

mov ah, 0Ch
mov al, 02h
mov bh, 00h
int 10h

saltar:
inc bp
cmp bp, 20
jne columna

inc bx 
cmp bx, 20
jne fila

mov ah, 00h 
int 16h

mov ax, 0003h
int 10h