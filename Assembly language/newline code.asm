.model small
.stack 100h
.data
.code
     main proc  
        ;take input from the user
        mov ah,1
        int 21h
        
        ;Save the user input in the register
        mov bl,al
         
        ;new line code
        mov dl,0Ah
        mov ah,2
        int 21h
        
        ;carriage return
        mov dl, 0Dh
        mov ah,2
        int 21h
        
        
        mov dl,bl
        mov ah,2
        int 21h
        
        mov ah,4ch
        int 21h
     endp
     end main



