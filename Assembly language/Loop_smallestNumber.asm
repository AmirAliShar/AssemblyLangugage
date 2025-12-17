.model small
.stack 100h
.data   
     msg db 0Dh,0Ah, "Enter the number",0Dh,0Ah,"$"
     msg1 db "The smallest number",0Dh,0Ah,"$" 
     
    
.code
main proc
    mov ax,@data
    mov ds,ax
    mov cx,3 ;repeat untill 4 time
    
    lea dx,msg
    mov ah,9
    int 21h
    
    mov ah,1
    int 21h
    
    mov bl,al
    
Repeat:
      lea dx,msg
      mov ah,9
      int 21h
      
      mov ah,1
      int 21h
      
      cmp Al,bl
      jc swap 
      jmp endl
      
swap:
     mov bl,al
endl:
    Loop Repeat 
    lea dx,msg1
    mov ah,9
    int 21h
    
    mov dl,bl
    mov ah,2
      int 21h
endp
end main

  
first:
      lea dx,msg3
      mov ah,9
      int 21h
      
endl:
    mov ah,4ch
    
        