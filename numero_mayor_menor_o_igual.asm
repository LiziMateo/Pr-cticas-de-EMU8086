.model small 


.data    
msg0 db 0Dh, 0Dh, 0Ah,'Ingresa un numero(ingresa "q" para salir):  ', 24h  
msg1 db 0Dh, 0Dh, 0Ah, 'El numero es menor a 5', 24h 
msg2 db 0Dh, 0Dh, 0Ah, 'El numero es mayor a 5', 24h
msg3 db 0Dh, 0Dh, 0Ah, 'El numero es igual a 5', 24h 
msg4 db 0Dh, 0Dh, 0Ah, 0Ah, 0Ah, 'Programa finalizado',07h, 24h    
msg5 db 0Dh, 0Dh, 0Ah, 0Ah, 'El dato ingresado no es un numero',07h, 0ah, 24h


.code 
   
inicio:
mov ax, @data
mov ds, ax  
lea dx, msg0 
mov ah, 09h
int 21h   
                
mov ah, 01h
int 21h     
              
cmp al,'q'
je salir  
    
cmp al,39h                                     
ja error
cmp al,30h
jb error     
             
cmp al, '5'
je igual
ja mayor
jb menor
    

igual:        
lea dx, msg3
mov ah, 09h
int 21h  
jmp inicio
      
menor:  
lea dx, msg1 
mov ah, 09h
int 21h 
jmp inicio

mayor: 
lea dx, msg2 
mov ah, 09h
int 21h  
jmp inicio 

salir:
lea dx, msg4
mov ah, 09h
int 21h  
jmp fin 
     
error:
lea dx,msg5 
mov ah, 09h
int 21h  
jmp inicio
       
fin:  
mov ah, 4ch
int 21h      
                 
                 
                 
                 
             