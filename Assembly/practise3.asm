ASSUME CS:CODE, SS:STACK
STACK SEGMENT
    DB 16 DUP (0)
STACK ENDS
CODE SEGMENT
MY_ADD:
    PUSH CX       ; 保存CX寄存器
    MOV CX, 4     ; 设置循环次数
    JCXZ RETURN   ; 如果CX为0则直接返回
LOOP_START:
    ADD AX, AX    ; AX = AX * 2
    LOOP LOOP_START  ; CX--, 如果CX!=0则跳转到LOOP_START
RETURN:
    POP CX        ; 恢复CX寄存器
    RET

MAIN:
    MOV AX, STACK
    MOV SS, AX
    MOV SP, 16    ; 设置堆栈指针为堆栈大小

    MOV AX, 2
    CALL MY_ADD

    MOV AX, 4C00H
    INT 21H
CODE ENDS
END MAIN