.model small 
.code
mov ax, 0005h
inicio:
dec ax
cmp ax, 0000h
jbe final 
jmp inicio
final:
end