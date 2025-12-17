.model small
.stack 100h
.data
string1 db 'Hello$'
string2 db 5 DUP (?), '$'

.code
    main proc
        mov ax, @data
        mov ds, ax
        mov es, ax
        lea si, string1
        lea di, string2
        cld 
        
        mov cx, 5
        rep movsb
       
        
        
        mov dx, offset string1
        mov ah, 9
        int 21h
        
        mov dx, 10
        mov ah, 2
        int 21h
        
        mov dx, 13
        mov ah, 2
        int 21h
        mov dx, offset string2
        mov ah, 9
        int 21h
        
        mov ah, 4ch
        int 21h
        
    endp
    end main