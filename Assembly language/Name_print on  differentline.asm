.model small
.stack 100h
.data 
  names db "Amir ali$"
  rollnumber db "22CS057 $"
  
  newline db 10,13,"$"
.code
main proc 
    ;initialize data segment
    mov ax,@data
    mov ds ,ax
              
    ; print the name          
    lea dx,names
    mov ah,9
    int 21h 
    
    ; newline code
    lea dx,newline
    mov ah,9
    int 21h
     ; print roll number 
    lea dx,rollnumber
    mov ah,9
    int 21h
    
                               
endp
end main