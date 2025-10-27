# DF标志和串传送指令

## 1. DF标志位（Direction Flag）
- **位置**：标志寄存器（FLAGS）的第10位（DF位）。
- **功能**：控制串操作指令（如MOVSB、MOVSW）中源索引寄存器（SI）和目标索引寄存器（DI）的增减方向。
  - **DF=0（默认）**：每次操作后，SI和DI递增（正向传输）。
  - **DF=1**：每次操作后，SI和DI递减（反向传输）。
- **相关指令**：
  - `CLD`：清除DF（DF=0，递增）。
  - `STD`：设置DF（DF=1，递减）。

## 2. 串传送指令

### （1）MOVSB（字节传输）
- **功能**：将1字节数据从`DS:SI`指向的内存复制到`ES:DI`指向的内存。
- **指针变化**：
  - **DF=0**：`SI += 1`，`DI += 1`
  - **DF=1**：`SI -= 1`，`DI -= 1`
- **等效操作**：
  ```assembly
  MOV AL, [SI]    ; 从DS:SI读取字节
  MOV [DI], AL    ; 写入ES:DI
  ADD/SUB SI, 1   ; 根据DF增减
  ADD/SUB DI, 1
  ```
  ### （2）MOVSW（字传输）​
- **功能**：将2字节数据从`DS:SI`指向的内存复制到`ES:DI`指向的内存。
- **指针变化**：
  - **DF=0**：`SI += 2`，`DI += 2`
  - **DF=1**：`SI -= 2`，`DI -= 2`
- **等效操作**：
  ```assembly
  MOV AX, [SI]    ; 从DS:SI读取字
  MOV [DI], AX    ; 写入ES:DI
  ADD/SUB SI, 2   ; 根据DF增减
  ADD/SUB DI, 2
  ```