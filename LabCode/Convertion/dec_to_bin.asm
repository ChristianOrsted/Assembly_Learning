DEC_TO_BIN PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    
    LEA SI, BUFFER      ; SI指向输入字符串
    XOR AX, AX          ; AX清零，用于存储结果
    XOR BX, BX          ; BX清零
    
DECIMAL_LOOP:
    MOV BL, [SI]        ; 读取当前字符
    
    ; 检查是否到达结束符'd'
    CMP BL, 'd'
    JE DECIMAL_DONE
    
    ; 检查是否是合法数字（'0'-'9'）
    CMP BL, '0'
    JL DECIMAL_ERROR
    CMP BL, '9'
    JG DECIMAL_ERROR
    
    ;result = result * 10 + digit
    MOV DX, 10
    MUL DX              ; AX = AX * 10 (DX:AX = AX * DX)
    
    SUB BL, '0'         ; ASCII转数值
    ADD AX, BX          ; AX += 当前数字
    
    INC SI              ; SI指向下一个字符
    JMP DECIMAL_LOOP
    
DECIMAL_ERROR:
    XOR AX, AX          ; 出错返回0
    JMP DECIMAL_DONE
    
DECIMAL_DONE:
    LEA DI, RESULT      ; DI指向输出缓冲区
    MOV CX, 16          ; 处理16位
    XOR BX, BX          ; BX=0 标记是否已开始输出（用于跳过前导0）
    
BINARY_CONVERT_LOOP:
    SHL AX, 1           ; AX左移1位，最高位进入CF（进位标志）
    JC OUTPUT_ONE       ; 如果CF=1，输出'1'
    
    ; CF=0的情况
    CMP BX, 1           ; 检查是否已经开始输出
    JE OUTPUT_ZERO      ; 如果已开始，输出'0'
    JMP NEXT_BIT        ; 否则跳过（不输出前导0）
    
OUTPUT_ONE:
    MOV BYTE PTR [DI], '1'
    MOV BX, 1           ; 标记已开始输出
    INC DI
    JMP NEXT_BIT
    
OUTPUT_ZERO:
    MOV BYTE PTR [DI], '0'
    INC DI
    
NEXT_BIT:
    LOOP BINARY_CONVERT_LOOP
    
    ; 特殊情况：如果输入是0（BX还是0，说明没输出过任何位）
    CMP BX, 0
    JNE ADD_B_SUFFIX
    MOV BYTE PTR [DI], '0'
    INC DI

ADD_B_SUFFIX:
    MOV BYTE PTR [DI], 'b'
    INC DI
    MOV BYTE PTR [DI], '$'  ; 字符串结束符
    
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DEC_TO_BIN ENDP