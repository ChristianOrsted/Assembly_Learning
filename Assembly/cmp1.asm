; CMP指令只是将两个数相减，虽然不会对寄存器的值产生影响，但是会对FLAG寄存器产生影响
; CMP operand1, operand2实际执行的操作是：operand1 - operand2，但不将结果存储回 operand1
; 