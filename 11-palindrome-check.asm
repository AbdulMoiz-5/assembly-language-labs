INCLUDE Irvine32.inc

.data
prompt   BYTE "Enter a string: ",0
buffer   BYTE 100 DUP(0)
isPal    BYTE "Palindrome",0
notPal   BYTE "NOT Palindrome",0
len      DWORD ?

.code
main PROC

; ---------------------------
; Ask user for input
; ---------------------------
mov edx, OFFSET prompt
call WriteString

mov edx, OFFSET buffer
mov ecx, SIZEOF buffer
call ReadString
mov len, eax        ; number of characters

; ---------------------------
; Push lowercase chars to stack
; ---------------------------
mov ecx, len
mov esi, OFFSET buffer

PushLoop:
mov al, [esi]

; Convert uppercase to lowercase
cmp al, 'A'
jb SkipLower1
cmp al, 'Z'
ja SkipLower1
add al, 32

SkipLower1:
movzx eax, al
push eax
inc esi
loop PushLoop

; ---------------------------
; Compare with original string
; ---------------------------
mov ecx, len
mov esi, OFFSET buffer

CompareLoop:
pop eax
mov bl, [esi]

; Convert uppercase to lowercase
cmp bl, 'A'
jb SkipLower2
cmp bl, 'Z'
ja SkipLower2
add bl, 32

SkipLower2:
cmp al, bl
jne NotPalindrome
inc esi
loop CompareLoop

; ---------------------------
; If palindrome
; ---------------------------
mov edx, OFFSET isPal
call WriteString
jmp EndProg

NotPalindrome:
mov edx, OFFSET notPal
call WriteString

EndProg:
call Crlf
exit

main ENDP
END main
