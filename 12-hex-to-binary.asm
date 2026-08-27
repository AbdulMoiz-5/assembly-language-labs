INCLUDE Irvine32.inc

.data
prompt BYTE "Enter 2-digit Hex (00-FF): ",0
msg    BYTE "Binary: ",0

.code
main PROC

mov edx, OFFSET prompt
call WriteString

; Read first hex digit
call ReadChar
call WriteChar
mov bl, al

; Read second hex digit
call ReadChar
call WriteChar
mov bh, al
call Crlf

; Convert first digit
mov al, bl
call HexToNibble
shl al, 4
mov bl, al

; Convert second digit
mov al, bh
call HexToNibble
or bl, al

; Print binary
mov edx, OFFSET msg
call WriteString

mov ecx, 8
L1:
shl bl, 1
jc One
mov al, '0'
call WriteChar
jmp Next
One:
mov al, '1'
call WriteChar
Next:
loop L1

call Crlf
exit

; --------------------
HexToNibble PROC
cmp al, '9'
jbe Digit
sub al, 7
Digit:
sub al, '0'
ret
HexToNibble ENDP
; --------------------

main ENDP
END main
