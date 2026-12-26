#!/bin/bash
set -e
# install the following:
# $ apt-get install -y binutils-riscv64-linux-gnu

if [ "$1" = "qemu" ]
then
  echo "Running for 'qemu'. Once finished, run the following to run in qemu"
  echo "qemu-system-riscv64 -machine virt -bios main"
  echo "remember to change the 'view' to 'console', this will not by the default"
  LINKER="linker_qemu.d"
else
  LINKER="linker_raw.d"
fi

riscv64-linux-gnu-as -march=rv32i -mabi=ilp32 main.s -o main.o

riscv64-linux-gnu-ld -m elf32lriscv_ilp32f -T ${LINKER} -o main main.o
riscv64-linux-gnu-objcopy -O binary main main_stripped

if [ $? -eq 0 ]
then
  riscv64-linux-gnu-objdump -d main
  od -v -t x1 -w1 -A n main_stripped > main_hex.txt
fi
