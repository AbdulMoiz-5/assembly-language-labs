INCLUDE Irvine32.inc

.data
    ; Two arrays with 10 WORD elements each
    X1 WORD 10, 20, 30, 40, 50, 60, 70, 80, 90, 100 ,110,120,130,140,150,160,170,180,190,200
    X2 WORD 1, 2, 3, 4, 5, 6, 7, 8, 9, 10,11,12,13,14,15,16,17,18,19,20

    arraySize DWORD 20

    ; Messages for output
    msgBefore BYTE "===== BEFORE EXCHANGE =====", 0Dh, 0Ah, 0
    msgAfter  BYTE 0Dh, 0Ah, "===== AFTER EXCHANGE =====", 0Dh, 0Ah, 0
    msgX1     BYTE "X1: ", 0
    msgX2     BYTE "X2: ", 0
    msgSpace  BYTE " ", 0
    msgNewline BYTE 0Dh, 0Ah, 0
    msgExchanging BYTE 0Dh, 0Ah, "--- Swapping elements using XOR ---", 0Dh, 0Ah, 0

.code
main PROC
    ; ----- Display arrays BEFORE exchange -----
    mov edx, OFFSET msgBefore
    call WriteString
    call DisplayArrays

    ; ----- Display exchange message -----
    mov edx, OFFSET msgExchanging
    call WriteString

    ; ----- Exchange elements of X1 and X2 -----
    mov esi, OFFSET X1          ; ESI points to X1
    mov edi, OFFSET X2          ; EDI points to X2
    mov ecx, arraySize          ; ECX = loop counter

ExchangeLoop:
    mov ax, [esi]               ; AX = X1[i]
    mov bx, [edi]               ; BX = X2[i]
    xor ax, bx
    xor bx, ax
    xor ax, bx
    mov [esi], ax               ; X1[i] = new value
    mov [edi], bx               ; X2[i] = new value
    add esi, 2                  ; Move to next element
    add edi, 2
    loop ExchangeLoop

    ; ----- Display arrays AFTER exchange -----
    mov edx, OFFSET msgAfter
    call WriteString
    call DisplayArrays

    ; ----- Exit program -----
    call WaitMsg
    invoke ExitProcess, 0

main ENDP

; ===== Procedure: Display both arrays =====
DisplayArrays PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi

    ; Display X1 array
    mov edx, OFFSET msgX1
    call WriteString
    mov esi, OFFSET X1
    mov ecx, arraySize

DisplayX1Loop:
    movzx eax, WORD PTR [esi]
    call WriteDec
    mov edx, OFFSET msgSpace
    call WriteString
    add esi, 2
    loop DisplayX1Loop

    ; Display X2 array
    mov edx, OFFSET msgNewline
    call WriteString
    mov edx, OFFSET msgX2
    call WriteString
    mov esi, OFFSET X2
    mov ecx, arraySize

DisplayX2Loop:
    movzx eax, WORD PTR [esi]
    call WriteDec
    mov edx, OFFSET msgSpace
    call WriteString
    add esi, 2
    loop DisplayX2Loop

    mov edx, OFFSET msgNewline
    call WriteString
    mov edx, OFFSET msgNewline
    call WriteString

    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
DisplayArrays ENDP

END main
