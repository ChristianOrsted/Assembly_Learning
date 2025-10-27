ASSUME CS:CODE
CODE SEGMENT
START:
    MOV AL, 2BH
    CALL SHOWBYTE
    MOV AH, 4CH
    INT 21H

SHOWBYTE:
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH ES

    MOV AH, AL
    MOV CL, 4
    SHR AH, CL     ; 高4位
    AND AL, 0FH    ; 低4位

    LEA BX, TABLE
    MOV AL, AH
    XLAT           ; 查高4位
    MOV AH, AL

    MOV BX, 0B800H
    MOV ES, BX
    MOV ES:[160 * 12+40 * 2], AH

    LEA BX, TABLE
    MOV AL, AL     ; 低4位已在AL
    XLAT
    MOV ES:[160 * 12+40 * 2+2], AL

    POP ES
    POP CX
    POP BX
    POP AX
    RET

TABLE DB '0123456789ABCDEF'  ; 数据表定义在过程外
CODE ENDS
END START