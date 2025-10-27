ASSUME CS:CODE
CODE SEGMENT
    A DB 1,2,3,4,5,6,7,8
    B DW 0
START:
    MOV SI, 0
    MOV CX, 8
S:
    MOV AL, A[SI]
    MOV AH, 0
    ADD B, AX
    INC SI
    LOOP S

    MOV AH, 4CH
    INT 21H
CODE ENDS
END START
;数据标号描述内存的地址和单元长度