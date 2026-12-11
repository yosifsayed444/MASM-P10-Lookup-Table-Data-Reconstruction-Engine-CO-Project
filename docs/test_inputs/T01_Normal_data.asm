; T01 - Normal input
; Paste this over the .data block in Main.asm, then Rebuild Solution.
; Expected console output:
;   Relative byte offsets: 14 0 6 14 2 4
;   Decoded values: 65535 10 40 65535 20 30
;   Total value: 131170

.data
    titleText BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE",0
    statusLabel BYTE "Relative byte offsets: ",0
    statusText BYTE "Decoded values: ",0
    resultLabel BYTE "Total value: ",0
    checkValue DWORD ?

    lookupTable    WORD 10,20,30,40,100,200,300,65535  ; entries 4,5,6 never read here - any value works
    encodedIndices BYTE 7,0,3,7,1,2
    decodedValues  WORD 6 DUP(?)
    byteOffsets    DWORD 6 DUP(?)
    totalValue     DWORD ?
