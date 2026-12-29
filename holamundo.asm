.model small 
.data
msg db 48h, 6Fh, 6Ch, 61h, 20h, 58h, 44h, 24h
.code
MOV ax, @.data
MOV ds, ax
lea dx, msg
MOV ah, 09h
int 21h
MOV ah, 4Ch
int 21h
end