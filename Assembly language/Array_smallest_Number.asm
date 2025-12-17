.model small
.stack 100h
.data
  arr db "6","4","3","7","8" 
  new_line db 0Dh,0Ah,"$"
  msg db "The smallest number is ",0Dh,0Ah,"$"
.code
    main proc
         mov ax,@data                                
         mov ds,ax
    
         mov cx,4
         lea si,arr
    
         mov al,[si]
 back:   inc si
         cmp al,[si] ;compare
         jc skip
         mov al,[si]
    
 skip:
        loop back
        mov bl,al
    
        lea dx,msg
        mov ah,9
        int 21h
    
        mov dl,bl
        mov ah,2
        int 21h
    
        mov ah,4ch
        int 21h
    
    
endp
end main




