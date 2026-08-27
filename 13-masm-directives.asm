INCLUDE Irvine32.inc  
 
.data 
    ALIGN 4 
    myArr BYTE 20h,10h,40h 
 
    myWord LABEL WORD 
    myDword LABEL DWORD 
 
.code 
main PROC 
 
    ; OFFSET 
    mov eax, OFFSET myArr 
 
    ; PTR 
    mov bx, WORD PTR myArr 
    mov bl, BYTE PTR [myArr+1] 
 
    ; TYPE 
    mov ecx, TYPE myArr     ; =1 
 
    ; LENGTHOF 
    mov edx, LENGTHOF myArr ; =3 items 
 
    ; SIZEOF 
    mov esi, SIZEOF myArr   ; =3 bytes 
 
    ; LABEL usage 
    mov ax, myWord 
    mov eax, myDword 
 
    ret 
main ENDP 
END main 
