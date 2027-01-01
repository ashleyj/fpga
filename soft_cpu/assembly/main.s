.global _start
	
.section .text.bios

_start:	

.ifdef TARGET_QEMU
  li a1 , 0x10000000
.endif
.ifndef TARGET_QEMU
  li a1 , 0x100
.endif

loop:
  addi a0 , x0 , 0x68
    
  sb a0 , (a1) # 'h'
  addi a0 , x0 , 0x65
    
  sb a0 , ( a1) # 'e'
    
  addi a0 , x0 , 0x6C
    
  sb a0 , ( a1) # 'l'
    
  addi a0 , x0 , 0x6C
    
  sb a0 , ( a1) # 'l'
    
  addi a0 , x0 , 0x6F
    
  sb a0 , ( a1) # 'o'

  addi a0 , x0 , 0x0D
	
  sb a0 , ( a1) # '\r'

  addi a0 , x0 , 0x0A
    
  sb a0 , ( a1) # '\n'

  j loop
