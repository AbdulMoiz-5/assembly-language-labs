INCLUDE Irvine32.inc

.data
num DWORD ?
bin BYTE 32 DUP(?)
count DWORD 0
msg BYTE "Binary: ",0
prompt BYTE "Enter a decimal number: ",0

.code
main PROC

    ; ask user for input
    mov edx, OFFSET prompt
    call WriteString
    call ReadDec
    mov num, eax

    mov eax, num
    mov ebx, 2
    mov esi, 0
    mov count, 0        ; reset count

convert:
    cmp eax, 0
    je display

    xor edx, edx
    div ebx
    mov bin[esi], dl
    inc esi
    inc count
    jmp convert

display:
    mov edx, OFFSET msg
    call WriteString

    mov ecx, count
    dec esi

print:
    mov al, bin[esi]
    call WriteDec
    dec esi
    loop print

    call Crlf
    exit

main ENDP
END main

