.model small 

    mov bh, 5       

fila:
    mov cx, 0
    mov cl, bh     

estrellas:
    mov dl, '*'
    mov ah, 02h
    int 21h
    loop estrellas

    
    mov dl, 0Dh
    mov ah, 02h
    int 21h
    mov dl, 0Ah
    int 21h

    dec bh
    cmp bh, 0
    jne fila

    mov ah, 4Ch
    int 21h