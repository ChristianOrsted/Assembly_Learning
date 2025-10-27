ASSUME CS:CODE, DS:DATA, SS:STACK
DATA SEGMENT
    DW 0A452H,0A8F5H,78E6H,0A8EH,8B7AH,54F6H,0F04H,671EH
    DW 0E71EH,0EF04H,54F6H,8B7AH,0A8EH,78E6H,58F5H,0452H
    ; 逆序存放处理更加简单，寄存器是16位的，因此每16位顺序存放
DATA ENDS
STACK SEGMENT
    DB 256 DUP (0)
STACK ENDS
CODE SEGMENT
ADD_128:
    PUSH AX
    PUSH CX
    PUSH SI
    PUSH DI ;将所需寄存器压栈，防止ADD_128发生不可预知的行为

    MOV SI, 0
    MOV DI, 16
    MOV CX, 8
    SUB AX, AX ;这里不可以是MOV AX, 0; 因为需要把CF标志位置0
S:
    MOV AX, DS:[SI]
    ADC AX, DS:[DI]
    MOV DS:[SI], AX
    INC DI
    INC DI
    INC SI
    INC SI ;同样是代码规范问题，INC指令不会影响CF标志位，但是ADD会影响，如果使用ADD SI, 2导致SI上溢出从而影响到CF标志位产生不可预知的后果
    LOOP S

    POP DI
    POP SI
    POP CX
    POP AX ; 压栈顺序逆序弹出
    RET

MAIN:
    MOV AX, DATA
    MOV DS, AX

    MOV AX, STACK
    MOV SS, AX
    MOV SP, 256

    CALL ADD_128

    MOV AX, 4C00H
    INT 21H
CODE ENDS
END MAIN
    
