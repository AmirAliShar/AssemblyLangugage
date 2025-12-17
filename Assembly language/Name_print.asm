.model small
.stack 100h
.data
.code           
     main proc  
        
        mov dl,41h
        mov ah,2
        int 21h 
        
         mov dl,"m"
        mov ah,2
        int 21h
        
        
         mov dl,"i"
        mov ah,2
        int 21h
                    
              
         mov dl,"r"
        mov ah,2
        int 21h
        
        
        




