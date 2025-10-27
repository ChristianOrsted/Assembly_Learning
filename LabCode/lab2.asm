ASSUME CS:CODE, DS:DATA
DATA SEGMENT
    MSG1 DB 0DH, 0AH, 'Please enter a number less than 10: $'
    MSG2 DB 0DH, 0AH, 'Please enter another number less than 10: $'
    MSG_SUM DB 0DH, 0AH, 'The sum of the two numbers is: $'
    MSG_ERR DB 0DH, 0AH, 'Invalid input, input again...$'
    MSG_BIG DB 0DH, 0AH, 'The sum of the two numbers is greater than 10, input again...$'
    MSG_ESC DB 0DH, 0AH, 'My number is 23122778$'

    NUM1 DB ?
    NUM2 DB ?
    SUM DB ?
DATA ENDS

CODE SEGMENT
START:
    MOV AX, DATA
    MOV DS, AX

MAIN_LOOP:
    ; 输入第一个数
INPUT_FIRST:
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    
    CMP AL, 1BH         ; ASCII(ESC) = 1BH
    JE SHOW_ESC
    
    CMP AL, '0'         ; 检查是否小于 '0'
    JB INPUT_ERR1
    CMP AL, '9'         ; 检查是否大于 '9'
    JA INPUT_ERR1
    
    MOV NUM1, AL        ; 保存第一个数

    ; 输入第二个数
INPUT_SECOND:
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    
    CMP AL, 1BH         ; 检查是否按 ESC
    JE SHOW_ESC
    
    CMP AL, '0'         ; 检查是否小于 '0'
    JB INPUT_ERR2
    CMP AL, '9'         ; 检查是否大于 '9'
    JA INPUT_ERR2
    
    MOV NUM2, AL        ; 保存第二个数

    ; 计算和
    MOV AL, NUM1
    SUB AL, '0'         ; 转换为数值
    MOV BL, NUM2
    SUB BL, '0'         ; 转换为数值
    ADD AL, BL          ; 相加
    MOV SUM, AL         ; 保存结果

    ; 检查和是否大于 10
    CMP AL, 10
    JA SUM_TOO_BIG

    ; 输出结果
    LEA DX, MSG_SUM
    MOV AH, 09H
    INT 21H

    MOV AH, 02H
    MOV DL, SUM
    ADD DL, '0'         ; 转换为 ASCII
    INT 21H

    JMP NEAR PTR MAIN_LOOP

INPUT_ERR1:
    LEA DX, MSG_ERR
    MOV AH, 09H
    INT 21H
    JMP NEAR PTR INPUT_FIRST

INPUT_ERR2:
    LEA DX, MSG_ERR
    MOV AH, 09H
    INT 21H
    JMP NEAR PTR INPUT_SECOND

SUM_TOO_BIG:
    LEA DX, MSG_BIG
    MOV AH, 09H
    INT 21H
    JMP NEAR PTR MAIN_LOOP

SHOW_ESC:
    LEA DX, MSG_ESC
    MOV AH, 09H
    INT 21H

    MOV AH, 4CH         ; 退出程序
    INT 21H

CODE ENDS
END START