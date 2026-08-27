INCLUDE Irvine32.inc

.data
FibArray DWORD 1, 1, 0, 0, 0, 0, 0  ; Array to store 7 Fibonacci numbers
count DWORD 5                        ; Remaining numbers to calculate
index DWORD 2                        ; Start filling from index 2

.code
main PROC

    mov ebx , offset FibArray
    mov ecx, 5
    loop1:
    mov eax , [ebx]
    mov edx , [ebx + 4]
    add ebx,4
    add eax , edx
    mov [ebx+4] ,eax
    loop loop1 
    mov ecx , 7
    mov ebx , offset FibArray
    loop2:
    ;mov ebx , offset FibArray
    mov eax , [ebx]
    add ebx,4
    call writedec
    call crLf
    loop loop2 

main ENDP
END main
