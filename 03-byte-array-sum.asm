INCLUDE Irvine32.inc

.data
byteArray BYTE 1,2,3,4,5,6,7,8,9,10
          BYTE 11,12,13,14,15,16,17,18,19,20
          BYTE 21,22,23,24,25,26,27,28,29,30
          BYTE 31,32,33,34,35,36,37,38,39,40
          BYTE 41,42,43,44,45,46,47,48,49,50
          BYTE 51,52,53,54,55,56,57,58,59,60
          BYTE 61,62,63,64,65,66,67,68,69,70
          BYTE 71,72,73,74,75,76,77,78,79,80
          BYTE 81,82,83,84,85,86,87,88,89,90
          BYTE 91,92,93,94,95,96,97,98,99,100

arraySize DWORD 100
sum DWORD ?

; Messages for display
msgHeader    BYTE "=== BYTE ARRAY SUM CALCULATOR ===",0Dh,0Ah,0
msgIntro     BYTE "Calculating the sum of 100 BYTE elements...",0Dh,0Ah,0
msgProcessing BYTE "Processing array using LOOP instruction...",0Dh,0Ah,0
msgResult    BYTE 0Dh,0Ah,"The total sum of the array is: ",0
msgEnd       BYTE 0Dh,0Ah,"--- Calculation Complete ---",0Dh,0Ah,0

.code
main PROC
    ; Print header
    mov edx, OFFSET msgHeader
    call WriteString

    ; Print intro
    mov edx, OFFSET msgIntro
    call WriteString

    ; Print processing message
    mov edx, OFFSET msgProcessing
    call WriteString

    ; ----- Sum calculation -----
    mov esi, OFFSET byteArray
    mov ecx, arraySize
    xor eax, eax           ; accumulator

SumLoop:
    movzx ebx, BYTE PTR [esi]
    add eax, ebx
    inc esi
    loop SumLoop

    mov sum, eax           ; store sum

    ; ----- Display sum -----
    mov edx, OFFSET msgResult
    call WriteString
    mov eax, sum
    call WriteDec
    call Crlf

    ; Print end message
    mov edx, OFFSET msgEnd
    call WriteString

    ; Exit program
    invoke ExitProcess,0
main ENDP
END main
