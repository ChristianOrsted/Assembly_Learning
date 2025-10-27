;将所有的数据行的第一个英文字母大写
ASSUME CS:CODE, DS:DATA
DATA SEGMENT
	DB '1. file         '
	DB '2. edit         '
	DB '4. view         '
	DB '5. option       '
	DB '6. help         '
DATA ENDS
CODE SEGMENT
START:
	MOV AX, DATA
	MOV DS, AX
	
	MOV CX, 6
	MOV BX, 0
S:
	MOV Al, DS:[BX+3]
	AND Al, 11011111B
	MOV DS:[BX+3], Al
	ADD BX, 16
	LOOP S
	
	MOV AX, 4C00H
	INT 21H
CODE ENDS
END START