;Write the program to print the integer 
.model small
.stack 100h
.data
    var1 db 9 
.code
main proc
    mov ax,@data ;Store the address of data into ax
    mov ds,ax ;store the address of ax into ds
    
    mov dl,var1  ; store the address of var1 into dl
    add dl,48
    
    mov ah,2   ;print the integer but for string use 9
    int 21h   
   
main endp



