Soft CPU (RISC-V) -- supports enough instructions  to print 'hello' via UART


# Running
1. generate the assembly hex by running `assembly/generate.sh`
2. upload with apio: `apio upload`


The assembly file referenced in `generate.sh` is located in `assembly/main.s`. Essentially
it loads the relevant ASCII into registers, then loads the register values into memory at 0x100. The memory router
then routes these writes to UART to display to console. This is similar to how qemu works with the RISC emulator, however
the address is slightly higher.

This is by no means a complete or even half implementation of RISC-V, it's literally just enough to get this example working
