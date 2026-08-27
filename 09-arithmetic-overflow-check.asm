INCLUDE Irvine32.inc 
 
.data 
    prompt1 BYTE "Enter first number: ", 0 
    prompt2 BYTE "Enter second number: ", 0 
    resultMsg BYTE "Product (lower 32 bits): ", 0 
    overflowMsg BYTE "Upper half has significant digits (overflow)", 0Dh, 0Ah, 
0 
    noOverflowMsg BYTE "No significant digits in upper half", 0Dh, 0Ah, 0 
    num1 DWORD ? 
    num2 DWORD ? 
    upperHalf DWORD ? 
 
.code 
main PROC 
    ; Get first number 
    mov edx, OFFSET prompt1 
    call WriteString 
    call ReadInt 
    mov num1, eax 
     
    ; Get second number 
    mov edx, OFFSET prompt2 
    call WriteString 
    call ReadInt 
    mov num2, eax 
     
    ; Multiply the numbers 
    mov eax, num1 
    mul num2        ; EDX:EAX = EAX * num2 
     
    ; Save upper half immediately 
    mov upperHalf, edx 
     
    ; Display lower 32 bits 
    mov edx, OFFSET resultMsg 
    call WriteString 
    call WriteDec 
    call Crlf 
     
    ; Check if upper half has any value 
    mov eax, upperHalf 
    cmp eax, 0 
    jne hasOverflow 
    ; No overflow 
    mov edx, OFFSET noOverflowMsg 
    call WriteString 
    jmp done 
     
hasOverflow: 
    mov edx, OFFSET overflowMsg 
    call WriteString 
     
done: 
    exit 
main ENDP 
END main 
