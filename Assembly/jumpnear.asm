ASSUME CS:CODE
CODE SEGMENT
START:
    MOV AX, 0
    JMP NEAR PTR S ;S和前面的ADD指令小于32K字节，所以可以使用近跳转，可以直接写为jmp S
    ;但是编译器在jmp指令后添加了一条nop指令，暂时并未搞懂其意义所在
    ADD AX, 1
S:
    INC AX

    MOV AX, 4C00H
    INT 21H
CODE ENDS
END START