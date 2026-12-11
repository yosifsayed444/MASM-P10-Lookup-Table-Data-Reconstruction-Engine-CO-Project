; T08 - Repeated nonsequential access
; Paste this over the .data block in Main.asm, then Rebuild Solution.
; Expected console output:
;   Relative byte offsets: 6 6 0 14 6 2
;   Decoded values: 400 400 100 800 400 200
;   Total value: 2300

.data
    titleText BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE",0
    statusLabel BYTE "Relative byte offsets: ",0
    statusText BYTE "Decoded values: ",0
    resultLabel BYTE "Total value: ",0
    checkValue DWORD ?

    lookupTable    WORD 100, 200, 300, 400, 500, 600, 700, 800 
    encodedIndices BYTE 3, 3, 0, 7, 3, 1 
    decodedValues  WORD 6 DUP(?)
    byteOffsets    DWORD 6 DUP(?)
    totalValue     DWORD ?
