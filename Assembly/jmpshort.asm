ASSUME CS:CODE
CODE SEGMENT
START:
    MOV AX, 0
    JMP SHORT S ;S和前面的ADD指令之间的距离小于127字节，所以可以使用短跳转
    ;在此程序中，JMP SHORT S被编译为了EB 03，也就是说只要在ADD AX，1加上3个字节就可以跳转到S标签处，是位移长度
    ADD AX, 1
S:
    INC AX

    MOV AX, 4C00H
    INT 21H
CODE ENDS
END START