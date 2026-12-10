# MASM-P10 — Lookup Table Data Reconstruction Engine

**Course:** Computer Organization and Architecture — Fall 2026  
**Language:** 32-bit x86 Assembly (MASM)  
**IDE:** Visual Studio (Debug / Win32)  
**Library:** Irvine32

## 1. Project Overview

The program reconstructs values from a lookup table using a list of encoded indices. For each index, it calculates the relative byte offset, reads the corresponding table value, stores the decoded value, and adds it to a 32-bit total.

**Objectives**

- Work with registers, memory, arrays, and different data sizes.
- Practice loops, pointers, and scaled indexed addressing.
- Understand zero extension, unsigned arithmetic, and little-endian storage.
- Inspect program state using Visual Studio debugger.

## 2. Project Files and Requirements

| File                                    | Purpose                                     |
| --------------------------------------- | ------------------------------------------- |
| `Main.asm`                              | Data declarations and main processing logic |
| `COAOutput.inc`                         | Output macros                               |
| `COA_MASM_Starter.sln`                  | Visual Studio solution                      |
| `.vcxproj`                              | Project configuration                       |
| `COA.Build.props` / `COA.Build.targets` | Build settings                              |
| `README.md`                             | Setup instructions                          |
| `docs`                                  | documentation&coversheet                    |
| `screenshots`                           | debugging and testcases screenshots         |

Required environment: Windows, Visual Studio with Desktop development with C++, x86 build tools, Windows SDK, and the 32-bit Irvine32 package.

## 3. Data Representation

```asm
lookupTable     WORD 10,20,30,40,100,200,300,65535
encodedIndices BYTE 7,0,3,7,1,2
decodedValues  WORD 6 DUP(?)
byteOffsets    DWORD 6 DUP(?)
totalValue     DWORD ?
```

| Variable         |  Type |    Size | Count | Purpose               |
| ---------------- | ----: | ------: | ----: | --------------------- |
| `lookupTable`    |  WORD | 2 bytes |     8 | Original values       |
| `encodedIndices` |  BYTE |  1 byte |     6 | Input indices         |
| `decodedValues`  |  WORD | 2 bytes |     6 | Decoded output        |
| `byteOffsets`    | DWORD | 4 bytes |     6 | Relative byte offsets |
| `totalValue`     | DWORD | 4 bytes |     1 | Sum of decoded values |

The table values are unsigned and range up to 65535. The total requires a DWORD because it can exceed 65535.

## 4. Algorithm

For each of the six indices, the program:

1. Reads the BYTE index and zero-extends it to 32 bits.
2. Calculates `index × 2`, since each table entry is a WORD.
3. Stores the relative byte offset.
4. Reads the selected WORD using scaled indexed addressing.
5. Stores the decoded value.
6. Adds the value to the DWORD total.
7. Advances the pointers and repeats.

### Main Loop

```asm
processIndex:
    movzx ebx, BYTE PTR [esi]
    mov eax, ebx
    add eax, eax
    mov [edi], eax
    movzx edx, WORD PTR [lookupTable + ebx*2]
    mov [ebp], dx
    add totalValue, edx
    inc esi
    add edi, TYPE byteOffsets
    add ebp, TYPE decodedValues
    loop processIndex
```

### Register Usage

| Register | Purpose                         |
| -------- | ------------------------------- |
| `ECX`    | Loop counter                    |
| `ESI`    | Pointer to current input index  |
| `EDI`    | Pointer to current DWORD offset |
| `EBP`    | Pointer to current WORD output  |
| `EBX`    | Current index                   |
| `EAX`    | Calculated byte offset          |
| `EDX`    | Decoded value                   |

`EBP` is used as a general pointer in this program.

## 5. Important Concepts

- **`MOVZX`:** Extends an unsigned value by filling upper bits with zeros. `MOVSX` would interpret `FFFFh` as -1, which is incorrect here.
- **Byte offset:** A WORD occupies 2 bytes, so the offset is `index × 2`.
- **Scaled addressing:** `[lookupTable + ebx*2]` accesses the selected WORD directly.
- **DWORD accumulator:** Prevents overflow when the sum exceeds 65535.
- **`TYPE`:** Advances pointers by the size of their array element.
- **Little-endian:** x86 stores the least significant byte first. For example, `00020062h` is stored as `62 00 02 00`.

## 6. Default Execution

**Input indices:** `7, 0, 3, 7, 1, 2`

| Step | Index | Offset | Decoded value | Running total |
| ---: | ----: | -----: | ------------: | ------------: |
|    1 |     7 |     14 |         65535 |         65535 |
|    2 |     0 |      0 |            10 |         65545 |
|    3 |     3 |      6 |            40 |         65585 |
|    4 |     7 |     14 |         65535 |        131120 |
|    5 |     1 |      2 |            20 |        131140 |
|    6 |     2 |      4 |            30 |        131170 |

**Expected output**

```text
Relative byte offsets: 14 0 6 14 2 4
Decoded values: 65535 10 40 65535 20 30
Total value: 131170
```

## 7. Output and Memory

The project uses `COA_PrintArray` and `COA_PrintText` from `COAOutput.inc` to display results. The array macro reads elements according to their sizes and prints unsigned decimal values when configured accordingly.

Expected memory contents for the default input:

| Variable         | Bytes (hexadecimal, little-endian)                                        |
| ---------------- | ------------------------------------------------------------------------- |
| `lookupTable`    | `0A 00 14 00 1E 00 28 00 64 00 C8 00 2C 01 FF FF`                         |
| `encodedIndices` | `07 00 03 07 01 02`                                                       |
| `decodedValues`  | `FF FF 0A 00 28 00 FF FF 14 00 1E 00`                                     |
| `byteOffsets`    | `0E 00 00 00 00 00 00 00 06 00 00 00 0E 00 00 00 02 00 00 00 04 00 00 00` |
| `totalValue`     | `62 00 02 00`                                                             |

The input arrays must not be modified.

## 8. Build and Run

1. Extract the project to a normal folder.
2. Install/configure the 32-bit Irvine32 package.
3. Open `COA_MASM_Starter.sln`.
4. Select **Debug** and **Win32**.
5. Choose **Build → Rebuild Solution**.
6. Press **Ctrl+F5** to run.
7. For debugging, set a breakpoint at `resultsReady`, press **F5**, and inspect registers and memory. Use **F10** to step through the code.

The executable is normally generated under `bin\\Win32\\Debug\\COA_MASM_Starter.exe`.

## 9. Public Test Cases (All passed succesfully and attached in the screenshot folder)

| Test | Purpose                       | Expected decoded values               | Expected offsets    |  Total |
| ---- | ----------------------------- | ------------------------------------- | ------------------- | -----: |
| T01  | Normal input                  | `65535,10,40,65535,20,30`             | `14,0,6,14,2,4`     | 131170 |
| T02  | All zero                      | `0,0,0,0,0,0`                         | `0,0,0,0,0,0`       |      0 |
| T03  | Maximum accumulation          | `65535,65535,65535,65535,65535,65535` | `14,14,14,14,14,14` | 393210 |
| T04  | Ascending indices             | `1,2,3,4,5,6`                         | `0,2,4,6,8,10`      |     21 |
| T05  | Descending indices            | `8,7,6,5,4,3`                         | `14,12,10,8,6,4`    |     33 |
| T06  | Repeated table values         | `9,9,9,9,9,9`                         | `0,14,2,12,4,10`    |     54 |
| T07  | Mixed boundary values         | `0,65535,0,65535,0,65535`             | `0,2,4,6,8,10`      | 196605 |
| T08  | Repeated nonsequential access | `400,400,100,800,400,200`             | `6,6,0,14,6,2`      |   2300 |

## 10. Team Contributions

1. Data declarations and BYTE / WORD / DWORD representation.
2. Index reading, zero extension, and byte-offset calculation.
3. Lookup-table addressing and decoded-value storage.
4. 32-bit accumulation and output formatting.
5. Project requirements review and design.
6. Testing, debugging, memory inspection, and report preparation.

## 11. AI Declaration

AI assistance (chat gpt only) was used to help explain assembly-language concepts and support the preparation/review of project documentation
