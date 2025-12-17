.model small 
.stack 100h
.data 
    msg1 db 10,13,"Enter the first number : $"
    msg2 db 10,13, "enter the second number $"
.code
main proc 
 main endp    
         
        mov ax,@data
        mov dx,ax
        
        mov dx,offset msg1
        mov ah,9
        int 21h
        
        mov ah,1
        int 21h
        
        mov dx,offset msg2
        mov ah,9
        int 21h
        
        mov ah,1
        int 21h
   


