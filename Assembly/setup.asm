;Linux0.11 setup.s的大致代码（伪代码）
ASSUME CS:CODE
CODE SEGMENT
    MOV AX, #INITSEG
    MOV DS, AX

    MOV AH, 03H
    XOR BH, BH
    INT 10H
    MOV [0], DX ;读取光标参数

    MOV AH, 88H
    INT 15H
    MOV [2], AX
    ...
    CLI
    MOV AX, 0000H
    CLD
DO_MOVE:
    MOV ES, AX ;此时AX为0000H
    ADD AX, 1000H
    CMP AX, 9000H
    JZ END_MOVE
    MOV DS, AX
    SUB DI, DI
    SUB SI, SI
    MOV CX, 8000H ;将DS:SI(1000:0000)的内容复制到ES:DI(0000:0000)
    ;也就是将10000~18FFF的内容移动到00000~08FFF中
    REP MOVSW
    JMP DO_MOVE