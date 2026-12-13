# Assignment 1: Numeric Inspector (x86-64 NASM)

## Overview
x86-64 NASM program (`src/numeric_inspector.asm`) built and run in **SASM**. It declares data of different sizes (`db`, `dw`, `dd`, `dq`) and constant `MULTIPLIER equ 3`, loads values into registers (`MOV`, `MOVZX`), saves them into `.bss`, and runs basic arithmetic (`ADD`, `SUB`, `IMUL`, `DIV`) plus signed addition (`-37 + 8`).

## Structure
- `src/numeric_inspector.asm` — NASM x86-64 source code
- `docs/screenshots/sasm_build_run.png` — Build and execution in SASM
- `docs/screenshots/sasm_gdb_registers.png` — Register inspection in SASM/GDB
- `README.md` — Report and notes

## Run & Results
Open `src/numeric_inspector.asm` in **SASM** (x86-64, NASM), press **F9** to build and run, and inspect registers/memory via debugger (`F8` / `info registers`).

![SASM Build and Run](docs/screenshots/sasm_build_run.png)
![SASM GDB Registers](docs/screenshots/sasm_gdb_registers.png)

| Operation | Expected | Result (SASM / GDB) | Notes |
| :--- | :--- | :--- | :--- |
| `125 + 8` (`ADD`) | `133` (`0x85`) | `133` (`0x85`) | Saved to `add_result` |
| `125 - 8` (`SUB`) | `117` (`0x75`) | `117` (`0x75`) | Saved to `sub_result` |
| `125 * 8` (`IMUL`) | `1000` (`0x3E8`) | `1000` (`0x3E8`) | Saved to `mul_result` |
| `125 / 8` (`DIV`) | `15` (`0x0F`) | `15` (`0x0F`) | Quotient in `RAX` (`div_quotient`), `RDX` zeroed first |
| `125 % 8` (`DIV`) | `5` (`0x05`) | `5` (`0x05`) | Remainder in `RDX` (`div_remainder`) |
| `-37 + 8` (`ADD`) | `-29` (`0xFFFFFFFFFFFFFFE3`) | `-29` (`0xFFFFFFFFFFFFFFE3`) | Signed two's complement in `signed_result` |

## Data & Questions
1. **Binary vs Decimal vs Hex:** Base 2 (`0–1`), base 10 (`0–9`), base 16 (`0–9`, `A–F`). Hex maps cleanly to 4 bits per digit.
2. **42 in binary & hex:** Binary `101010` (`00101010` in 8 bits), hex `0x2A`.
3. **Sizes:** `byte` = 8 bits, `word` = 16 bits, `dword` = 32 bits, `qword` = 64 bits.
4. **Signed vs Unsigned:** Unsigned covers non-negative values (`0+`); signed supports negative values as well.
5. **Two's complement:** Invert all bits of the magnitude and add `1`; MSB indicates sign for fixed width.
6. **Little-endian & `qword_value`:** Least significant byte sits at the lowest address. `0x1122334455667788` in memory is `88 77 66 55 44 33 22 11`.
7. **Register vs Memory:** Registers live inside the CPU and are fast (`RAX`, `RBX`, `R8`...); RAM is larger, slower, and addressed via memory locations.
8. **`MOVZX` into 64-bit:** Loads a smaller operand into the lower bits and zero-extends the upper bits.
9. **`MOV` vs `MOVZX`:** `MOV` copies matching sizes (and writing to a 32-bit register like `EAX` zeroes the upper 32 bits of `RAX`); `MOVZX` zero-extends smaller operands to a wider register.
10. **Instruction pointer & GPRs:** `RIP` points to the next instruction; general-purpose registers hold data, addresses, and intermediate values.

## Reflection
Working in NASM showed how closely instructions tie to hardware sizes, zeroing `RDX` before `DIV`, and tracking register overwrites (`mov rax, qword [first_number]` runs right before storing `saved_dword`). Compared to high-level languages, assembly gives direct control over registers and memory, but requires careful manual tracking at every step.