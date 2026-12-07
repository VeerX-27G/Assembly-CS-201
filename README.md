# CS 201 SPIM Lab Programs

MIPS assembly programs written for the University of Regina CS 201 labs and run in the SPIM simulator. Each program prints its results to the SPIM console.

## Contents

| File | Lab | Description |
|---|---|---|
| `convert.s` | Control Flow, Program 1 | Asks for `C`/`c` or `F`/`f`, reads a temperature and converts it to the other scale. Any other letter prints `Wrong Letter!`. |
| `convertF2C.s` | Practice | Reads a Fahrenheit value and converts it to Celsius, then also converts 100, 0 and 70. |
| `equationLoop.s` | Control Flow, Program 2 | Loops 5 times, reading X and printing `A*X^2 + B*X + C` (A=3, B=4, C=5). |
| `num-vowel.s` | Procedure Calls | Counts the vowels and non-vowels in a string, using the procedure `vowelp` to test each character. |
| `loop1.s` | Addressing Modes, Program 1 | Sums the elements of an array (`3, 4, 2, 6`). |
| `loop2.s` | Addressing Modes, Program 2 | Sums only the array elements that are less than or equal to 1000 (`3, 1000, 2, 6, 3000`). |
| `Peter.s` | Practice | Asks for a name and an age, then prints `<name> is <age> years old.` |
| `MIPS sheet 1.6.pdf` | MIPS card | PDF of MIPS card |

## Running the programs

1. Install [SPIM or QtSpim](https://spimsimulator.sourceforge.net/).
2. Open SPIM and load a file with **File > Reload/Open** (or `load "file.s"` from the command-line version).
3. Run it with **Simulator > Run/Continue** (or `run`).
4. Type any input into the console window when prompted.

Most files start at the label `__start`, as in the CS 201 lab notes. If your version of SPIM reports that `main` is missing or `__start` is already defined, rename the entry label (and its `.globl` line) to match. `convert.s` and `num-vowel.s` are the files to check first.

## Expected results

**convert.s**

| Input | Output |
|---|---|
| `C`, `100` | 212 |
| `C`, `0` | 32 |
| `C`, `50` | 122 |
| `F`, `212` | 100 |
| `F`, `0` | -17 |
| `F`, `50` | 10 |
| `G` or `h` | Wrong Letter! |

All conversions use integer arithmetic, so results are truncated.

**equationLoop.s**

| X | Answer |
|---|---|
| 7 | 180 |
| 5 | 100 |
| 9 | 284 |
| 6 | 137 |
| 2 | 25 |

**num-vowel.s**: `Hello there!` gives 4 vowels and 8 non-vowels. Every non-vowel character is counted, including the space and `!`, but not the Enter key.

**loop1.s**: `sum = 15`

**loop2.s**: `sum = 1011`

## Notes

- Syscalls used: 1 (print integer), 4 (print string), 5 (read integer), 8 (read string), 10 (exit), 12 (read character).
- Division uses `div` followed by `mflo` to get the quotient.
- **Try to memorize and understand whole `MIPS sheet 1.6.pdf`. Very IMPORTANT!**
- Arrays are walked with a pointer that advances by 4 bytes per word.
- `vowelp` in `num-vowel.s` takes the character in `$a0` and returns 1 (vowel) or 0 in `$v0`.

## Academic integrity

These are course lab solutions. If you are taking CS 201, use them to check your understanding and write your own submission.
