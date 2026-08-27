INCLUDE Irvine32.inc

.data
num1 BYTE 25
num2 BYTE 25
isEqual DWORD ?

msgStart    BYTE "Comparing two numbers...", 0
msgEqual    BYTE "Numbers are equal.", 0
msgNotEqual BYTE "Numbers are NOT equal.", 0
msgResult   BYTE "Result (isEqual) = ", 0

.code
main PROC
    call Clrscr

    mov edx, OFFSET msgStart
    call WriteString
    call Crlf

    mov al, num1
    mov bl, num2
    cmp al, bl                ; Compare num1 and num2
    je EqualLabel
    jne NotEqualLabel

EqualLabel:
    mov isEqual, 1
    mov edx, OFFSET msgEqual
    call WriteString
    call Crlf
    jmp Done

NotEqualLabel:
    mov isEqual, 0
    mov edx, OFFSET msgNotEqual
    call WriteString
    call Crlf

Done:
    mov edx, OFFSET msgResult
    call WriteString
    mov eax, isEqual
    call WriteInt             ; Print the numeric result (1 or 0)
    call Crlf

    exit
main ENDP
END main
