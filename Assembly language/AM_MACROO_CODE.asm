
.model small
.stack 100h

.data
msg1 db "hello $"
msg2 db "how are you $"
msg3 db "good to see you $"

.code
enterkey PROC
    MOV dx, 10
    MOV ah, 2
    int 21h 
    Mov dx,13
    Mov ah,2
    int 21h
    RET
enterkey ENDP

main PROC
    MOV ax, @data
    MOV ds, ax

    MOV dx, offset msg1
    MOV ah, 9
    int 21h
    CALL enterkey

    MOV dx, offset msg2
    MOV ah, 9
    int 21h
    CALL enterkey   
               
               
    Mov ax,@data
    Mov Ds, ax
    MOV dx, offset msg3
    MOV ah, 9
    int 21h

    endp
end main




