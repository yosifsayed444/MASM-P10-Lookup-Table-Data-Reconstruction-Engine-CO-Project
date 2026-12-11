; T03 - Maximum accumulation
; Paste this over the .data block in Main.asm, then Rebuild Solution.
; Expected console output:
;   Relative byte offsets: 14 14 14 14 14 14
;   Decoded values: 65535 65535 65535 65535 65535 65535
;   Total value: 393210

.data
    titleText BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE",0
    statusLabel BYTE "Relative byte offsets: ",0
    statusText BYTE "Decoded values: ",0
    resultLabel BYTE "Total value: ",0
    checkValue DWORD ?

    lookupTable    WORD 65535,65535,65535,65535,65535,65535,65535,65535  ; entries 0,1,2,3,4,5,6 never read here - any value works
    encodedIndices BYTE 7,7,7,7,7,7
    decodedValues  WORD 6 DUP(?)
    byteOffsets    DWORD 6 DUP(?)
    totalValue     DWORD ?
