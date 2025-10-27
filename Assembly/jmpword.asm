ASSUME CS:CODE
CODE SEGMENT
START:
;JMP WORD PTR
    MOV AX, 0123H
    MOV DS:[0], AX
    JMP WORD PTR DS:[0]
;或
    MOV AX, 0123H
    MOV [BX], AX
    JMP WORD PTR [BX]
;执行后，(IP)=0123H

;JMP DWORD PTR
;高位存放段地址，低位存放偏移地址
    MOV AX, 0123H
    MOV DS:[0], AX
    MOV WORD PTR DS:[2], 0
    JMP DWORD PTR DS:[0] ;DS:[0]存放的是偏移地址，DS:[2]存放的是段地址
;或
    MOV AX, 0123H
    MOV [BX], AX
    MOV [BX+2], 0
    JMP DWORD PTR [BX] ;[BX]存放的是偏移地址，[BX+2]存放的是段地址
;执行后(CS)=0000, (IP)=0123H

;注意：源程序不支持“jmp 2000:0100”，因为jmp指令的操作数只能是寄存器或内存地址，不能是立即数。
CODE ENDS
END START