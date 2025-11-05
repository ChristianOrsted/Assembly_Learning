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
    
    ;result = result * 2 + digit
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