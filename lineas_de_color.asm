.model small 

.data 
msg0 db 'Elige una opcion: ', 13,10
     db '1. Linea roja', 13,10
     db '2. Linea verde', 13,10
     db '3. Linea azul', 13,10
     db 'Opcion: $'

.code 
inicio: 
mov ax, @data
mov ds, ax 

mov ah, 09h 
lea dx, msg0 
int 21h 

mov ah, 01h 
int 21h 

mov bl, al 

mov ah, 00h 
mov al, 13h 
int 10h 

cmp bl, '1'
je Linea_roja

cmp bl, '2'
je Linea_verde 

cmp bl, '3'
je Linea_azul 

jmp fin 

Linea_roja: 
mov al, 04h 
mov cx, 100 
mov dx, 100 

dibujar1:
mov ah, 0ch 
int 10h
inc cx 
cmp cx, 200 
jne dibujar1
jmp esperar  

Linea_verde: 
mov al, 02h 
mov cx, 100 
mov dx, 100 

dibujar2: 
mov ah, 0ch  
int 10h 
inc cx
cmp cx, 220 
jne dibujar2
jmp esperar 

Linea_azul: 
mov al, 01h 
mov cx, 50 
mov dx, 100 

dibujar3:
mov ah, 0ch
int 10h 
inc cx
cmp cx, 270 
jne dibujar3

esperar: 
mov ah, 00h 
int 16h 

fin: 
mov ah, 00h 
mov al, 03h
int 10h 

mov ah, 4ch 
int 21h 


