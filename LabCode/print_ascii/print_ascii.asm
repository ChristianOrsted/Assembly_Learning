; ASCII字符表格显示程序
; 功能：按10行×10列显示ASCII码20H-7EH的字符
; 每行10个字符，字符间用空格隔开，最后一行显示学号
ASSUME CS:CODE, DS:DATA

DATA SEGMENT
    NEWLINE DB 0DH, 0AH, '$'       ; 回车换行符
    STUDENT_ID DB '请修改为你的学号', 0DH, 0AH, '$'  ; 学号，需要修改
DATA ENDS

CODE SEGMENT
START:
    ; 初始化数据段
    MOV AX, DATA
    MOV DS, AX
    
    ; 初始化
    MOV CX, 95                      ; 总共95个字符 (7EH - 20H + 1)
    MOV AL, 20H                     ; 起始ASCII码
    MOV BL, 0                       ; 列计数器
    
DISPLAY_LOOP:
    ; 显示当前字符
    MOV DL, AL
    MOV AH, 02H                     ; DOS功能：显示字符
    INT 21H
    
    INC BL                          ; 列计数器加1
    INC AL                          ; ASCII码加1
    
    ; 判断是否需要换行（每10个字符一行）
    CMP BL, 10
    JE NEW_LINE
    
    ; 不换行，显示空格
    PUSH AX                         ; 保存当前ASCII码
    MOV DL, ' '                     ; 空格符
    MOV AH, 02H
    INT 21H
    POP AX                          ; 恢复ASCII码
    
    LOOP DISPLAY_LOOP
    JMP DISPLAY_STUDENT_ID
    
NEW_LINE:
    ; 换行
    PUSH AX                         ; 保存寄存器
    PUSH DX
    LEA DX, NEWLINE
    MOV AH, 09H                     ; DOS功能：显示字符串
    INT 21H
    POP DX
    POP AX
    
    MOV BL, 0                       ; 重置列计数器
    LOOP DISPLAY_LOOP
    
DISPLAY_STUDENT_ID:
    ; 显示学号
    LEA DX, NEWLINE
    MOV AH, 09H
    INT 21H
    
    LEA DX, STUDENT_ID
    MOV AH, 09H
    INT 21H
    
    ; 程序结束
    MOV AH, 4CH
    INT 21H
    
CODE ENDS
END START
