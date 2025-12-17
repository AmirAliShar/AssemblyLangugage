.model small
.stack 100h
.code
    main proc
        mov ax,0B800h
        mov ds,ax
        mov cx,2000
        mov di,0
    FILL_BUF:  
        mov [di],1441h
        add di,2
        loop FILL_BUF
        
        
        mov ah,4ch
        
        int 21h
        
    endp 
    end main



