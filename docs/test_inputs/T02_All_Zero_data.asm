; T02 - All zero
; Paste this over the .data block in Main.asm, then Rebuild Solution.
; Expected console output:
;   Relative byte offsets: 0 0 0 0 0 0
;   Decoded values: 0 0 0 0 0 0
;   Total value: 0

.data
    titleText BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE",0
    statusLabel BYTE "Relative byte offsets: ",0
    statusText BYTE "Decoded values: ",0
    resultLabel BYTE "Total value: ",0
    checkValue DWORD ?

    lookupTable    WORD 0,0,0,0,0,0,0,0  ; entries 1,2,3,4,5,6,7 never read here - any value works
    encodedIndices BYTE 0,0,0,0,0,0
    decodedValues  WORD 6 DUP(?)
    byteOffsets    DWORD 6 DUP(?)
    totalValue     DWORD ?
