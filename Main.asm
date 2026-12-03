; Main.asm - MASM-P10: Lookup Table Data Reconstruction Engine.
; Replace only the sample declarations/computation/report for your assignment.
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    titleText BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE",0
    statusLabel BYTE "Relative byte offsets: ",0
    statusText BYTE "Decoded values: ",0
    resultLabel BYTE "Total value: ",0
    checkValue DWORD ?
    ; TODO: declare assigned inputs, constants and result variables.

    ; Eight WORD entries: each table element occupies 2 bytes.
    lookupTable WORD 10,20,30,40,100,200,300,65535
    ; Six zero-based BYTE indices into lookupTable.
    encodedIndices BYTE 7,0,3,7,1,2

    decodedValues WORD 6 DUP(?)
    byteOffsets DWORD 6 DUP(?)
    totalValue DWORD ?

.code
main PROC
    ; Stage 1: initialize registers, counters, and pointers as needed.
    ; Stage 2: implement your assigned computation here.
    mov totalValue,0
    mov esi,OFFSET encodedIndices
    mov edi,OFFSET byteOffsets
    mov ebp,OFFSET decodedValues
    mov ecx,LENGTHOF encodedIndices

processIndex:
    ; Read one unsigned BYTE index and calculate index * 2.
    movzx ebx,BYTE PTR [esi]
    mov eax,ebx
    add eax,eax
    mov [edi],eax

    ; Read the selected WORD using scaled indexed addressing.
    movzx edx,WORD PTR [lookupTable + ebx*2]
    mov [ebp],dx

    ; Add the decoded unsigned WORD to the 32-bit total.
    add totalValue,edx

    ; Move to the next input and output elements.
    inc esi
    add edi,TYPE byteOffsets
    add ebp,TYPE decodedValues
    loop processIndex

    ; Stage 3: store all required results.
    mov eax,totalValue
    mov checkValue,eax

resultsReady:
    nop                         ; breakpoint: inspect decodedValues, byteOffsets and totalValue

    ; Stage 4: display named computed results.
    mov edx,OFFSET titleText
    call WriteString
    call Crlf
    COA_PrintArray statusLabel,byteOffsets,LENGTHOF byteOffsets,TYPE byteOffsets,0,0
    COA_PrintArray statusText,decodedValues,LENGTHOF decodedValues,TYPE decodedValues,0,0
    COA_PrintArray resultLabel,totalValue,1,TYPE totalValue,0,0
    exit
main ENDP
END main
