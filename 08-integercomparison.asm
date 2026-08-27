INCLUDE Irvine32.inc 
 
.data 
    xPrompt BYTE "Enter value for x: ", 0 
    yPrompt BYTE "Enter value for y: ", 0 
    greaterMsg BYTE "x is greater than y", 0Dh, 0Ah, 0 
    lessMsg BYTE "x is less than y", 0Dh, 0Ah, 0 
    equalMsg BYTE "x is equal to y", 0Dh, 0Ah, 0 
    continueMsg BYTE "Continue? (y/n): ", 0 
    x DWORD ? 
    y DWORD ? 
 
.code 
main PROC 
startLoop: 
    ; Get x value 
    mov edx, OFFSET xPrompt 
    call WriteString 
    call ReadInt 
    mov x, eax 
     
    ; Get y value 
    mov edx, OFFSET yPrompt 
    call WriteString 
    call ReadInt 
    mov y, eax 
     
    ; Compare x and y 
    mov eax, x 
    cmp eax, y 
    jg greater 
    jl less 
     
    ; x equals y 
    mov edx, OFFSET equalMsg 
    call WriteString 
    jmp askContinue 
     
greater: 
    mov edx, OFFSET greaterMsg 
    call WriteString 
    jmp askContinue 
     
less: 
 
    mov edx, OFFSET lessMsg 
    call WriteString 
     
askContinue: 
    ; Ask to continue 
    mov edx, OFFSET continueMsg 
    call WriteString 
    call ReadChar 
    call Crlf 
     
    cmp al, 'y' 
    je startLoop 
    cmp al, 'Y' 
    je startLoop 
     
    exit 
main ENDP 
END main 
