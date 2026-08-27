INCLUDE Irvine32.inc

.data
    var1 WORD 08A9h        ; First variable with value 8A9h (2217 decimal)
    var2 WORD 08B9h        ; Second variable with value 8B9h (2233 decimal)

    ; Messages for output
    msgBefore BYTE "===== BEFORE EXCHANGE =====", 0Dh, 0Ah, 0
    msgAfter  BYTE 0Dh, 0Ah, "===== AFTER EXCHANGE =====", 0Dh, 0Ah, 0
    msgVar1   BYTE "var1 = ", 0
    msgVar2   BYTE "var2 = ", 0
    msgHexEnd BYTE "h", 0Dh, 0Ah, 0

.code
main PROC
    ; ----- Display values BEFORE exchange -----
    mov edx, OFFSET msgBefore
    call WriteString

    mov edx, OFFSET msgVar1
    call WriteString
    movzx eax, var1
    call WriteHex
    mov edx, OFFSET msgHexEnd
    call WriteString

    mov edx, OFFSET msgVar2
    call WriteString
    movzx eax, var2
    call WriteHex
    mov edx, OFFSET msgHexEnd
    call WriteString

    ; ----- Exchange values using XOR method -----
    mov ax, var1
    mov bx, var2
    xor ax, bx
    xor bx, ax
    xor ax, bx
    mov var1, ax
    mov var2, bx

    ; ----- Display values AFTER exchange -----
    mov edx, OFFSET msgAfter
    call WriteString

    mov edx, OFFSET msgVar1
    call WriteString
    movzx eax, var1
    call WriteHex
    mov edx, OFFSET msgHexEnd
    call WriteString

    mov edx, OFFSET msgVar2
    call WriteString
    movzx eax, var2
    call WriteHex
    mov edx, OFFSET msgHexEnd
    call WriteString

    ; ----- Exit program -----
    call WaitMsg
    invoke ExitProcess, 0
main ENDP
END main

