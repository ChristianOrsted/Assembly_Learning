ASSUME CS:CODE
CODE SEGMENT
    MOV AH, 2 ;置光标功能
    MOV BH, 0 ;第0页
    MOV DH, 5 ;dh中放行号
    MOV DL, 12 ;dl中放列号
    INT 10H

    MOV AH, 9 ;显示字符功能
    MOV AL, 'a' ;字符
    MOV BL, 11001010B ;颜色属性
    MOV BH, 0 ;第0页
    MOV CX, 3 ;字符重复个数
    INT 10H

    MOV AH, 4CH
    MOV 21H
CODE ENDS
END