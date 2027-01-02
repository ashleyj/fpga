#!/bin/bash
set -e
# install the following:
# $ apt-get install -y binutils-riscv64-linux-gnu

TARGET_QEMU=0
if [ "$1" = "qemu" ]
then
  echo "Running for 'qemu'. Once finished, run the following to run in qemu"
  echo "qemu-system-riscv64 -machine virt -bios main"
  echo "remember to change the 'view' to 'console', this will not by the default"
  LINKER="linker_qemu.d"
  riscv64-linux-gnu-as --defsym TARGET_QEMU=1 -march=rv32i -mabi=ilp32 main.s -o main.o
else
  LINKER="linker_raw.d"
  riscv64-linux-gnu-as -march=rv32i -mabi=ilp32 main.s -o main.o
fi


riscv64-linux-gnu-ld -m elf32lriscv_ilp32f -T ${LINKER} -o main main.o
riscv64-linux-gnu-objcopy -O binary main main_stripped

if [ $? -eq 0 ]
then
  riscv64-linux-gnu-objdump -d main
  od -v -t x1 -A n main_stripped > main_hex.txt
fi
