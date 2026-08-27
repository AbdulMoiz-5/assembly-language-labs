INCLUDE Irvine32.inc

.data
prompt      BYTE "Enter a sentence: ",0
revMsg      BYTE "Reversed: ",0
vowelMsg    BYTE "Vowels: ",0
buffer      BYTE 100 DUP(0)
len         DWORD ?
vowelCount  DWORD 0

.code
main PROC

; Ask for sentence
mov edx, OFFSET prompt
call WriteString

mov edx, OFFSET buffer
mov ecx, SIZEOF buffer
call ReadString
mov len, eax

; Push characters + count vowels
mov ecx, len
mov esi, 0

L1:
mov al, buffer[esi]

; Check vowels
cmp al, 'A'
je Vowel
cmp al, 'E'
je Vowel
cmp al, 'I'
je Vowel
cmp al, 'O'
je Vowel
cmp al, 'U'
je Vowel
cmp al, 'a'
je Vowel
cmp al, 'e'
je Vowel
cmp al, 'i'
je Vowel
cmp al, 'o'
je Vowel
cmp al, 'u'
je Vowel
jmp SkipVowel

Vowel:
inc vowelCount

SkipVowel:
movzx eax, buffer[esi]
push eax
inc esi
loop L1

; Print reversed sentence
mov edx, OFFSET revMsg
call WriteString

mov ecx, len
L2:
pop eax
call WriteChar
loop L2

call Crlf

; Print vowel count
mov edx, OFFSET vowelMsg
call WriteString
mov eax, vowelCount
call WriteDec

call Crlf
exit

main ENDP
END main

