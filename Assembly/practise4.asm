; 8086汇编简易计算器程序
; 功能：支持加减乘除运算（格式如 2+3, 5 * 6），输出结果
; 使用DOS功能调用（INT 21H）

DATA SEGMENT
    MSG_INPUT   DB 'Input expression (e.g. 2+3): $'
    MSG_RESULT  DB 'Result: $'
    BUFFER      DB 10 DUP(0)    ; 输入缓冲区
    NUM1        DW 0            ; 第一个操作数
    NUM2        DW 0            ; 第二个操作数
    OPERATOR    DB ?            ; 运算符
    RESULT      DW 0            ; 计算结果
DATA ENDS

CODE SEGMENT
    ASSUME CS:CODE, DS:DATA

START:
    MOV AX, DATA
    MOV DS, AX

    ; 显示输入提示
    MOV AH, 09H
    LEA DX, MSG_INPUT
    INT 21H

    ; 读取用户输入
    MOV AH, 0AH
    LEA DX, BUFFER
    INT 21H

    ; 解析输入
    CALL PARSE_INPUT

    ; 执行计算
    CALL CALCULATE

    ; 显示结果
    MOV AH, 09H
    LEA DX, MSG_RESULT
    INT 21H

    ; 打印结果数值
    MOV AX, RESULT
    CALL PRINT_NUMBER

    ; 程序结束
    MOV AH, 4CH
    INT 21H

; 子程序：解析输入字符串
PARSE_INPUT PROC
    LEA SI, BUFFER + 2      ; 跳过长度字节
    MOV DI, 0               ; 数字缓冲区索引

    ; 解析第一个数字
    CALL READ_NUMBER
    MOV NUM1, BX

    ; 获取运算符
    MOV AL, [SI]
    MOV OPERATOR, AL
    INC SI

    ; 解析第二个数字
    CALL READ_NUMBER
    MOV NUM2, BX
    RET
PARSE_INPUT ENDP

; 子程序：从SI读取数字到BX
READ_NUMBER PROC
    XOR BX, BX              ; 清零BX
    MOV CX, 10              ; 十进制基数

READ_LOOP:
    MOV AL, [SI]
    CMP AL, '0'
    JB END_READ
    CMP AL, '9'
    JA END_READ

    SUB AL, '0'             ; ASCII转数字
    XOR AH, AH

    XCHG AX, BX             ; BX = BX * 10 + AL
    MUL CX
    ADD BX, AX

    INC SI
    JMP READ_LOOP

END_READ:
    RET
READ_NUMBER ENDP

; 子程序：执行计算
CALCULATE PROC
    MOV AX, NUM1
    MOV BX, NUM2

    CMP OPERATOR, '+'
    JE ADD_OP
    CMP OPERATOR, '-'
    JE SUB_OP
    CMP OPERATOR, '*'
    JE MUL_OP
    CMP OPERATOR, '/'
    JE DIV_OP

    JMP CALC_DONE

ADD_OP:
    ADD AX, BX
    JMP CALC_DONE

SUB_OP:
    SUB AX, BX
    JMP CALC_DONE

MUL_OP:
    MUL BX
    JMP CALC_DONE

DIV_OP:
    XOR DX, DX
    DIV BX

CALC_DONE:
    MOV RESULT, AX
    RET
CALCULATE ENDP

; 子程序：打印AX中的数字
PRINT_NUMBER PROC
    MOV CX, 0               ; 计数器清零
    MOV BX, 10              ; 除数

PUSH_LOOP:
    XOR DX, DX
    DIV BX                  ; AX/10, 余数在DX
    PUSH DX                 ; 保存余数
    INC CX
    CMP AX, 0
    JNE PUSH_LOOP

POP_LOOP:
    POP DX                  ; 取出数字
    ADD DL, '0'             ; 转为ASCII
    MOV AH, 02H             ; 显示字符
    INT 21H
    LOOP POP_LOOP

    ; 打印换行
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    RET
PRINT_NUMBER ENDP

CODE ENDS
END START