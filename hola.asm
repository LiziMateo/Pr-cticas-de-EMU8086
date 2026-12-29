.model small 

.code
mov dl, 48h
mov ah, 02h
int 21h
        
mov dl, 6Fh
mov ah, 02h
int 21h
       
mov dl, 6Ch
mov ah, 02h
int 21h  

mov dl, 61h
mov ah, 02h
int 21h

mov dl, 4Dh
mov ah, 02h
int 21h

mov dl, 75h
mov ah, 02h 
int 21h

mov dl, 6Eh
mov ah, 02h
int 21h

mov dl, 64h
mov ah, 02h
int 21h

mov dl, 6Fh
mov ah, 02h 
int 21h     
        
mov ah, 4Ch
int 21h



end 
