
DATA SEGMENT
    PROMPT1 DB 'Please input (binary with b suffix or decimal with d suffix): $'
    PROMPT2 DB 0DH, 0AH, 'Result: $'
    BUFFER DB 20 DUP(0)     ; 输入缓冲区
    RESULT DB 20 DUP(0)     ; 输出缓冲区
    NEWLINE DB 0DH, 0AH, '$'
DATA ENDS

CODE SEGMENT
    ASSUME CS:CODE, DS:DATA

START:
    MOV AX, DATA
    MOV DS, AX

MAIN_LOOP:
    ; 显示提示信息
    LEA DX, PROMPT1
    MOV AH, 09H
    INT 21H
    
    ; 清空缓冲区
    LEA DI, BUFFER
    MOV CX, 20
    MOV AL, 0
    REP STOSB
    
    LEA DI, RESULT
    MOV CX, 20
    MOV AL, 0
    REP STOSB
    
    ; 读取输入
    LEA SI, BUFFER
    XOR CX, CX              ; CX用作计数器
    
INPUT_LOOP:
    MOV AH, 01H             ; 读取单个字符
    INT 21H
    
    CMP AL, 0DH             ; 检查是否为回车
    JE INPUT_DONE
    
    MOV [SI], AL            ; 存储字符
    INC SI
    INC CX
    JMP INPUT_LOOP
    
INPUT_DONE:
    ; 检查是否直接按回车（退出程序）
    CMP CX, 0
    JE EXIT_PROGRAM
    
    ; 判断输入类型（检查最后一个字符）
    DEC SI
    MOV AL, [SI]
    
    CMP AL, 'b'
    JE DO_BIN_TO_DEC
    
    CMP AL, 'd'
    JE DO_DEC_TO_BIN
    
    ; 如果既不是b也不是d，显示错误
    JMP SHOW_RESULT
    
DO_BIN_TO_DEC:
    CALL BIN_TO_DEC
    JMP SHOW_RESULT
    
DO_DEC_TO_BIN:
    CALL DEC_TO_BIN
    JMP SHOW_RESULT
    
SHOW_RESULT:
    ; 显示结果提示
    LEA DX, NEWLINE
    MOV AH, 09H
    INT 21H
    
    LEA DX, PROMPT2
    MOV AH, 09H
    INT 21H
    
    ; 显示结果
    LEA DX, RESULT
    MOV AH, 09H
    INT 21H
    
    ; 换行
    LEA DX, NEWLINE
    MOV AH, 09H
    INT 21H
    
    LEA DX, NEWLINE
    MOV AH, 09H
    INT 21H
    
    JMP MAIN_LOOP           ; 继续下一次循环
    
EXIT_PROGRAM:
    MOV AH, 4CH
    INT 21H

; 二进制转十进制子程序
BIN_TO_DEC PROC
    PUSH AX
    PUSH BX
    PUSH SI
    PUSH DI
    
    LEA SI, BUFFER      ; SI指向输入字符串起始
    XOR AX, AX          ; AX清零，用于存储结果
    XOR BX, BX          ; BX清零，用作临时存储
    
BINARY_LOOP:
    MOV BL, [SI]        ; 读取当前字符到BL
    
    CMP BL, 'b'
    JE BINARY_DONE      ; 如果是'b'，转换完成
    
    ; 检查是否是合法字符（'0'或'1'）
    CMP BL, '0'
    JL BINARY_ERROR     ; 小于'0'，错误
    CMP BL, '1'
    JG BINARY_ERROR     ; 大于'1'，错误
    
    ; 核心算法：result = result * 2 + digit
    SHL AX, 1           ; AX左移1位 (相当于 AX = AX * 2)
    SUB BL, '0'         ; 将ASCII字符转为数值 ('0'→0, '1'→1)
    ADD AX, BX          ; AX += 当前位的值
    
    INC SI              ; SI指向下一个字符
    JMP BINARY_LOOP     ; 继续循环
    
BINARY_ERROR:
    XOR AX, AX
    JMP BINARY_DONE
    
BINARY_DONE:
    ; 此时AX中存储了二进制转换后的十进制数值
    
    LEA DI, RESULT      ; DI指向输出缓冲区
    
    ; 特殊情况：如果AX=0
    CMP AX, 0
    JNE CONVERT_START
    MOV BYTE PTR [DI], '0'  ; 直接输出'0'
    INC DI
    JMP ADD_SUFFIX
    
CONVERT_START:
    ; 使用栈来倒序（除法产生的数字是从低位到高位）
    XOR CX, CX          ; CX用作计数器
    MOV BX, 10          ; 除数为10
    
DIVIDE_LOOP:
    XOR DX, DX          ; DX清零（DIV指令需要）
    DIV BX              ; AX / 10, 商在AX, 余数在DX
    
    ADD DL, '0'         ; 余数转为ASCII字符
    PUSH DX             ; 压栈保存
    INC CX              ; 计数+1
    
    CMP AX, 0           ; 商是否为0
    JNE DIVIDE_LOOP     ; 不为0继续除
    
    ; 从栈中弹出，倒序写入结果
POP_LOOP:
    POP DX              ; 弹出一个数字
    MOV [DI], DL        ; 写入结果缓冲区
    INC DI              ; DI指向下一个位置
    LOOP POP_LOOP       ; CX自动减1，不为0继续
    
ADD_SUFFIX:
    MOV BYTE PTR [DI], 'd'      ; 添加'd'
    INC DI
    MOV BYTE PTR [DI], '$'      ; 添加字符串结束符（用于显示）
    
    POP DI
    POP SI
    POP BX
    POP AX
    RET
BIN_TO_DEC ENDP

; 十进制转二进制子程序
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
    
    ; 核心算法：result = result * 10 + digit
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

CODE ENDS
    END START