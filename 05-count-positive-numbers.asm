INCLUDE Irvine32.inc

.data
numbers DWORD 10, -5, 20, -15, 30
count DWORD 5
positiveCount DWORD 0

msgStart  BYTE "Counting positive numbers in the array...", 0
msgPos    BYTE "Found positive number: ", 0
msgNeg    BYTE "Skipped negative number: ", 0
msgResult BYTE "Total positive numbers = ", 0

.code
main PROC
    call Clrscr

    mov edx, OFFSET msgStart
    call WriteString
    call Crlf

    mov esi, OFFSET numbers
    mov ecx, count
    mov eax, 0                  
    mov positiveCount, 0        

NextItem:
    mov ebx, [esi]              
    test ebx, ebx               
    jns CountPositive          
    jmp SkipNegative

CountPositive:
    mov edx, OFFSET msgPos
    call WriteString
    mov eax, ebx
    call WriteInt
    call Crlf

    inc positiveCount
    jmp ContinueLoop

SkipNegative:
    mov edx, OFFSET msgNeg
    call WriteString
    mov eax, ebx
    call WriteInt
    call Crlf

ContinueLoop:
    add esi, 4
    dec ecx                  
    jnz NextItem                

    mov edx, OFFSET msgResult
    call WriteString
    mov eax, positiveCount
    call WriteInt
    call Crlf

    exit
main ENDP
END main
