; =============================================
; DOSBox《小星星》演奏程序
; 使用INT 21H和INT 16H控制扬声器
; =============================================
.MODEL SMALL
.STACK 100H

.DATA
    ; 音符频率表（Hz）
    FREQ    DW 262, 262, 392, 392, 440, 440, 392  ; 小星星前两句
             DW 349, 349, 330, 330, 294, 294, 262
             DW 392, 392, 349, 349, 330, 330, 294
             DW 392, 392, 349, 349, 330, 330, 294
             DW 262, 262, 392, 392, 440, 440, 392
             DW 349, 349, 330, 330, 294, 294, 262
    
    ; 音符持续时间（单位：时钟滴答）
    DUR     DW 40, 40, 40, 40, 40, 40, 80        ; 与FREQ一一对应
             DW 40, 40, 40, 40, 40, 40, 80
             DW 40, 40, 40, 40, 40, 40, 80
             DW 40, 40, 40, 40, 40, 40, 80
             DW 40, 40, 40, 40, 40, 40, 80
             DW 40, 40, 40, 40, 40, 40, 80
    
    MSG     DB 'Playing "Twinkle Twinkle Little Star"... Press any key to stop.', 0DH, 0AH, '$'

.CODE
START:
    MOV AX, @DATA
    MOV DS, AX

    ; 显示提示信息
    MOV AH, 09H
    LEA DX, MSG
    INT 21H

    ; 开始演奏
    LEA SI, FREQ   ; 音符频率指针
    LEA DI, DUR    ; 音符时长指针
    MOV CX, 42     ; 总共42个音符

PLAY_LOOP:
    ; 检查按键（随时可中断）
    MOV AH, 01H
    INT 16H
    JNZ EXIT       ; 有按键则退出

    ; 播放当前音符
    MOV BX, [SI]   ; 获取频率
    CALL BEEP
    ADD SI, 2      ; 下一个频率
    ADD DI, 2      ; 下一个时长
    LOOP PLAY_LOOP

EXIT:
    ; 关闭扬声器
    IN AL, 61H
    AND AL, 0FCH
    OUT 61H, AL

    ; 退出程序
    MOV AH, 4CH
    INT 21H

; 子程序：播放指定频率的声音
; 输入：BX=频率（Hz），[DI]=持续时间
BEEP PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    ; 设置频率（1193180 / BX）
    MOV AX, 34DCH
    MOV DX, 12H
    DIV BX
    MOV BX, AX

    ; 开启扬声器
    IN AL, 61H
    OR AL, 03H
    OUT 61H, AL

    ; 设置PIT通道2的频率
    MOV AL, 0B6H
    OUT 43H, AL
    MOV AL, BL
    OUT 42H, AL
    MOV AL, BH
    OUT 42H, AL

    ; 延时
    MOV CX, [DI]
    CALL DELAY

    ; 关闭扬声器
    IN AL, 61H
    AND AL, 0FCH
    OUT 61H, AL

    POP DX
    POP CX
    POP BX
    POP AX
    RET
BEEP ENDP

; 子程序：简单延时
DELAY PROC
    PUSH AX
    MOV AH, 86H    ; INT 15H/AH=86H（微秒级延时）
    INT 15H
    POP AX
    RET
DELAY ENDP

END START