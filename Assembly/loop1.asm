;使用段前缀拷贝数据
;从ffff:0000-ffff:000b拷贝到0000:0200-0000:020b
assume cs:code
code segment
	mov ax, 0ffffh
	mov ds, ax
	mov ax, 0020h
	mov es, ax
	
	mov cx, 000bh
	mov bx, 0

s:  mov ax, [bx]
	mov es:[bx], ax
	inc bx
	loop s

	mov ax, 4c00h
	int 21h
code ends
end