MEMORY {
  dram_space (rwx) : ORIGIN = 0x00000000, LENGTH = 128
}

SECTIONS {
  .text : {
    main.o(.text.bios)
  } > dram_space
}
