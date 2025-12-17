  
;Declare the variable

.model small
.stack 100h
.data 
 Var1 db 6
.code
main proc
    mov dl,Var1 
    ; Convert the number to its ASCII representation
    add dl,48 ; 0=48 48+6=54 -->54-->6
    
    mov ah,2
    int 21h
    
endp
end main
 