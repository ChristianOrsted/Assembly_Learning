ASSUME CS:CODE
CODE SEGMENT
MAIN:
    MOV AH, 2
    MOV AL, 5
    CALL SETSCREEN
    MOV AH, 4CH
    INT 21H
SETSCREEN:
    JMP SHORT SET
    TABLE DW SUB1, SUB2, SUB3, SUB4
SET:
    PUSH BX
    CMP AH, 3
    JA SRET ;越界保护
    MOV BL, AH
    MOV BH, 0
    ADD BX, BX ;字型table，翻倍才是其所在地址
    CALL WORD PTR TABLE[BX]
SRET:
    POP BX
    RET

SUB1:
    PUSH BX
    PUSH CX
    PUSH DI
    PUSH ES

    MOV BX, 0B800H
    MOV ES, BX
    MOV DI, 0
    MOV CX, 2000
S1:
    MOV BYTE PTR ES:[DI], ' '
    INC DI
    INC DI
    LOOP S1

    POP ES
    POP DI
    POP CX
    POP BX
    RET

SUB2:
    PUSH BX
    PUSH CX
    PUSH ES
    PUSH DI

    MOV BX, 0B800H
    MOV ES, BX
    MOV DI, 1
    MOV CX, 2000
S2:
    AND BYTE PTR ES:[DI], 11111000B
    OR ES:[DI], AL
    INC DI
    INC DI
    LOOP S2

    POP DI
    POP ES
    POP CX
    POP BX
    RET

SUB3:
    PUSH BX
    PUSH CX
    PUSH ES
    PUSH DI

    MOV CL, 4
    SHL AL, CL
    MOV BX, 0B800H
    MOV ES, BX
    MOV DI, 1
    MOV CX, 2000
S3:
    AND BYTE PTR ES:[DI], 10001111B
    OR ES:[DI], AL
    INC DI
    INC DI
    LOOP S3

    POP DI
    POP ES
    POP CX
    POP BX
    RET

SUB4:
    PUSH CX
    PUSH SI
    PUSH DI
    PUSH ES
    PUSH DS

    MOV SI, 0B800H
    MOV ES, SI
    MOV DS, SI
    MOV SI, 160
    MOV DI, 0
    CLD
    MOV CX, 24
    ;ES=B800H, SI=160, DI=0
S4:
    PUSH CX
    MOV CX, 160
    REP MOVSB
    POP CX
    LOOP S4

    MOV CX, 80
    MOV SI, 0
S5:
    MOV BYTE PTR ES:[160*24+SI], ' '
    ADD SI, 2
    LOOP S5

    POP DS
    POP ES
    POP DI
    POP SI
    POP CX
    RET

CODE ENDS
END MAIN
    
