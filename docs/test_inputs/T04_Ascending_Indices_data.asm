; T04 - Ascending indices
; Paste this over the .data block in Main.asm, then Rebuild Solution.
; Expected console output:
;   Relative byte offsets: 0 2 4 6 8 10
;   Decoded values: 1 2 3 4 5 6
;   Total value: 21

.data
    titleText BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE",0
    statusLabel BYTE "Relative byte offsets: ",0
    statusText BYTE "Decoded values: ",0
    resultLabel BYTE "Total value: ",0
    checkValue DWORD ?

    lookupTable    WORD 1,2,3,4,5,6,7,8 ; entries 6,7 never read here - any value works
    encodedIndices BYTE 0,1,2,3,4,5
    decodedValues  WORD 6 DUP(?)
    byteOffsets    DWORD 6 DUP(?)
    totalValue     DWORD ?
