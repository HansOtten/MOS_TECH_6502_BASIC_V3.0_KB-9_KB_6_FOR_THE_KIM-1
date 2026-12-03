# MOS TECH 6502 BASIC V3.0 aka KB-6 and KB-9

For the KIM-1 with at least 12KB RAM above $2000 and a TTY terminal.

KB-6 has a 6 digit precision, KB-9 has 9 digits. 

# Improvements over the original KB-9 V1.1 

- Cold start at $2000
- Warm start at $2003, BASIC program still in memory
- Can be restarted after a reset, no more removing the startup code at the end of the program.
- The question Want SIN-ATN-COS is gone, always present.
- GET works.
- Backspace works.
- ROR instruction inserted for speedup and less room.
- Stack and decimal flag reset at start.

One source file, a mixture of the original MICROSOFT code and the reconstruction of Michael Steyl (pagetable.com)
Can be assembled with a simple MOS Technology syntax assembler such as ptasm. 

# Derived from:
```
https://github.com/microsoft/BASIC-M6502/blob/main/m6502.asm
https://github.com/mist64/msbasic
```
# Example session
```
KIM
0000 00 2000
2000 4C G
MEMORY SIZE?
TERMINAL WIDTH?

 48529 BYTES FREE

MOS TECH 6502 BASIC V3.0
COPYRIGHT 1977 BY MICROSOFT CO.

OK
10 PRINT "TEST", 1/3
OK
LIST

 10 PRINT "TEST", 1/3
OK
RUN
TEST           .333333333

OK
KIM
2000 4C 2003
2003 D8 G
OK
LIST

 10 PRINT "TEST", 1/3
OK
RUN
TEST           .333333333

OK
```
