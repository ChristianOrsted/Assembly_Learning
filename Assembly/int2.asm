ASSUME CS:CODE
CODE SEGMENT
START:
    MOV AX, CS
    MOV DS, AX
    MOV SI, OFFSET DO0
    MOV AX, 0000H
    MOV ES, AX
    MOV DI, 0200H
    ;此时DS=CS，ES=200H
    MOV CX, OFFSET DO0_END - OFFSET DO0
    CLD
    REP MOVSB
    ;此时源地址是DS:SI(CS:DO0)，目的第十是ES:DI(0000:0200)

    MOV AX, 0
    MOV ES, AX
    MOV WORD PTR ES:[0*4], 200H
    MOV WORD PTR ES:[0*4+2], 0
    ;设置中断表
    
DO0:
    JMP SHORT DO0_CODE ;2 BYTES ORDER
    STRING DB "Overflow!"
DO0_CODE:
    MOV AX, CS ;在执行中断时，CPU会从中断向量表寻找CS与IP；此时这里的CS就是CPU从中断向量表内寻找到的
    MOV DS, AX
    MOV SI, 0H
    MOV AX, 0B800H
    MOV ES, AX
    MOV DI, 12*160+2*40-4*2
    MOV CX, 9
S:
    MOV AL, STRING[SI]
    MOV ES:[DI], AL
    INC SI
    ADD DI, 2
    LOOP S

    MOV AH, 4CH
    INT 21H
    ;这里有一个小小的疑问还未解决，如果使用了IRET代替 MOV AH, 4CH INT 21H, 程序运行完后DOS命令行就失效了，不知原因。
DO0_END:
    NOP
    
CODE ENDS
END START