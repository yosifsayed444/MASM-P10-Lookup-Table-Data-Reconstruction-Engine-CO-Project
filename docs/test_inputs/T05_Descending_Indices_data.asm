; T05 - Descending indices
; Paste this over the .data block in Main.asm, then Rebuild Solution.
; Expected console output:
;   Relative byte offsets: 14 12 10 8 6 4
;   Decoded values: 8 7 6 5 4 3
;   Total value: 33

.data
    titleText BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE",0
    statusLabel BYTE "Relative byte offsets: ",0
    statusText BYTE "Decoded values: ",0
    resultLabel BYTE "Total value: ",0
    checkValue DWORD ?

    lookupTable    WORD 1, 2, 3, 4, 5, 6, 7, 8 
    encodedIndices BYTE 7, 6, 5, 4, 3, 2 
    decodedValues  WORD 6 DUP(?)
    byteOffsets    DWORD 6 DUP(?)
    totalValue     DWORD ?
