# x86汇编语言寄存器与标志位参考文档（16-Bit Operation）

## 通用寄存器

| 寄存器 | 名称                     | 主要用途                                     |
|--------|--------------------------|---------------------------------------------|
| AX     | Accumulator Register     | 累加器，用于算术运算、I/O操作等核心操作       |
| BX     | Base Register            | 基址寄存器，常用于内存寻址（如 `[BX]`）         |
| CX     | Counter Register         | 计数器，控制循环（如 `LOOP`）或字符串操作      |
| DX     | Data Register            | 数据寄存器，用于I/O端口访问或大数运算辅助      |

## 段寄存器

| 寄存器 | 名称                     | 用途说明                   |
|--------|--------------------------|---------------------------|
| DS     | Data Segment Register    | 数据基段寄存器             |
| SS     | Stack Segment Register   | 栈基段寄存器              |
| ES     | Extra Segment Register   | 扩展段寄存器              |

## 指针与变址寄存器

| 寄存器 | 名称                     | 主要用途                                     |
|--------|--------------------------|---------------------------------------------|
| SP     | Stack Pointer            | 栈偏移寄存器                                 |
| BP     | Base Pointer Register    | 基址指针，默认使用SS作为基段                 |
| SI     | Source Index Register    | 读取源数据（如字符串复制、扫描）             |
| DI     | Destination Index Register| 写入目标数据（如字符串存储）                 |

## 标志寄存器 (FLAG)

### 标志位布局
| Bit | 15 | 14 | 13 | 12 | 11 | 10 | 09 | 08 | 07 | 06 | 05 | 04 | 03 | 02 | 01 | 00 |
|-----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
|     |    |    |    |    | OF | DF | IF | TF | SF | ZF |    | AF |    | PF |    | CF |
|     |    |    |    |    | NV | UP |    |    | PL | NZ |    |    |    | PO |    | NC |


### 标志位说明

| 标志 |  助记      | 值为1 | 值为0 | 意义                                |
|------|------------|-------|-------|-------------------------------------|
| OF   | Overflow   | OV    | NV    | 溢出|
| DF   | Direction  | DN    | UP    | 方向|
| SF   | Sign       | NG    | PL    | 符号|
| ZF   | Zero       | ZR    | NZ    | 零值|
| PF   | Parity     | PE    | PO    | 奇偶|
| CF   | Carry      | CY    | NC    | 进位/借位|

## 状态标志位

### OF (Overflow Flag)
- ​**OV** (Overflow): `1` = 溢出发生 (O像溢出的泡泡)
- ​**NV** (No Overflow): `0` = 无溢出

### DF (Direction Flag)
- ​**DN** (Down): `1` = 地址递减 (字符串操作从高到低)
- ​**UP**: `0` = 地址递增

### SF (Sign Flag)
- ​**NG** (Negative): `1` = 结果为负
- ​**PL** (Positive): `0` = 结果为正

### ZF (Zero Flag)
- ​**ZR** (ZeRo): `1` = 结果为零
- ​**NZ** (Not Zero): `0` = 结果非零

### PF (Parity Flag)
- ​**PE** (Parity Even): `1` = 偶数个1
- ​**PO** (Parity Odd): `0` = 奇数个1

### CF (Carry Flag)
- ​**CY** (Carry Yes): `1` = 有进位/借位
- ​**NC** (No Carry): `0` = 无进位

---

## 标志位详细说明

### ZF (Zero Flag)
- ​**功能**: 结果为零时置1 (`1`=真，`0`=假)
- ​**影响的指令**: ADD, SUB, MUL, DIV, AND, OR等算术和逻辑运算
- ​**不影响的指令**: MOV, PUSH, POR等数据传输指令

### PF (Parity Flag)
- ​**功能**: 结果的二进制位中1的个数为偶数时置1 (`1`=真，`0`=假)
- ​**示例**:
  - `0000 1011B` → PO (奇数个1)
  - `0000 0011B` → PE (偶数个1)

### SF (Sign Flag)
- ​**功能**: 结果为负数时置1 (`1`=真，`0`=假)，反映补码符号位状态
- ​**示例**:
  - `-5D` → `1111 1011B` → NG
- ​**注意**:
  - SF是CPU对有符号数运算结果的记录
  - 若不关注符号，SF无意义

### CF (Carry Flag)
- ​**功能**: 有进位或借位时置1 (`1`=真，`0`=假)
- ​**示例** (加法进位):
  ```asm
  MOV AL, 98H
  ADD AL, AL
  ; 执行后: (AL)=30H，CF=1 (最高有效位向更高位进位)
  MOV AL, 60H
  SBU AL, 98H
  ;执行后，(AL)=C8H，CF=1，CF记录了最高有效位相更高位的借位
  ```

### OF (Overflow Flag)
- ​**功能**: 有符号数操作指令后有溢出 （`1`=真，`0`=假）



## 有效内存寻址方式

### 正确的寄存器间接寻址组合
以下组合可用于 `MOV` 指令的内存访问：
```asm
MOV AX, [BX] ;寄存器寻址
MOV AX, [BX+SI] ;寄存器变址寻址
MOV AX, [BX+DI]
MOV AX, [BP]
MOV AX, [BP+SI]
MOV AX, [BP+DI]
MOV AX, [SI]
MOV AX, [DI]
```

以下组合不可用于 `MOV` 指令的内存访问：
```asm
MOV AX, [AX]
MOV AX, [CX]
MOV AX, [DX]
MOV AX, [DS]
MOV AX, [SI+DI]
MOV AX, [BP+BX]
```


# WORD PTR vs BYTE PTR

## WORD PTR 示例 (16-bit operations)

```assembly
MOV WORD PTR DS:[0], 1    ; Move value 1 into 16-bit word at DS:0
INC WORD PTR [BX]         ; Increment 16-bit word at address in BX register
INC WORD PTR DS:[0]       ; Increment 16-bit word at DS:0
ADD WORD PTR [BX], 2      ; Add 2 to 16-bit word at address in BX register
```
## BYTE PTR 示例 (16-bit operations)
```assembly
MOV BYTE PTR DS:[0], 1
INC BYTE PTR [BX]
INC BYTE PTR DS:[0]
ADD BYTE PTR [BX], 2
```