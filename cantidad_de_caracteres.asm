
.model small 

.data
msg1 db 'Escribe un texto: $'
msg2 db 13,10,'Cantidad de caracteres: $'
texto db 100 DUP('$')
contador db 0

.code
inicio:
mov ax, @data
mov ds, ax 

mov ah, 09h 
lea dx, msg1
int 21h 

leer: 
mov ah, 01h 
int 21h 

cmp al, 13
je mostrar 

inc contador 
jmp leer 

mostrar: 
mov ah, 09h 
lea dx, msg2 
int 21h 

mov dl, contador
add dl, '0'

mov ah, 02h 
int 21h 

mov ah, 4ch
int 21h 


