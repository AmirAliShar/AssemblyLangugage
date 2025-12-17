org 100h
mov ah,09h ;function to display string message
mov dx,offset message;offet of the string message

int 21h;DOS interrupt
mov ah, 4ch ; function to terminate 
int 21h ;DOS interrupt

endp    

message db "hello world $"
end main


ret




