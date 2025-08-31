## 设计概述

实现的指令（24 条）：

add\addi\sub\lui\and\andi\or\ori\xor\xori\sll\slli\srl\srli\sra\srai\lw\sw\beq\bne\blt\bge\jal\jalr

流水线 cpu 的频率：100MHz（没试过更高的）

## 流水线CPU数据通路

![image-20250831222402999](assets/image-20250831222402999.png)

（1） NPC

​	接收 pc 和跳转后的 pc_jump，根据控制信号 op 选择是否跳转，输出下一条指令的地址 npc 和pc4. 

（2） PC

​	更新 pc，如果接收到流水线暂停信号，则保持 pc 不变。

（3） IROM

​	根据输入的指令地址输出指令。

（4） IF/ID REG

​	存储 ID 需要用到的 IF 中的信号。如果接受到刷新信号则将所有信号置 0. 

（5） Controller

​	根据指令的 opcode 和 funct7，funct3，输出控制个模块工作的控制信号。

（6） RF

​	根据指令获得要读取的寄存器 rs1 和 rs2 并输出 rs1 和 rs2 中存储的数据，获取要写回的寄存器 rd，接收要写回的数据并根据 we 控制信号判断是否要写入寄存器。RF 之前的多路选择器根据控制器的 rf_wsel 信号选择要输入 RF 的写回数据。

（7） SEXT

​	根据指令的 31:7 位和指令类型 op 解析指令，输出指令中的立即数。

（8） ID/EX REG

​	存储 EX 需要用到的 ID 中的信号。完成前递。如果接受到刷新信号则将所有信号置 0. 

（9） ALU（-MUX）

​	根据控制器的计算控制信号 alu_op，接收运算数 A 和 B 进行运算并输出 B 型指令跳转信号 alu_f和运算结果 alu_c。ALU 前的 MUX 根据 alub_sel 信号选择 rD2 或者立即数 ext 作为 ALU 的运算数输入 B。

（10） jump_action

​	判断是否需要跳转，并输出要跳转的目的地址。

（11） EX/MEM REG

​	存储 EX 需要用到的 ID 中的信号。

（12） DRAM

​	接收数据地址 adr 和要写入的数据 wdin，根据控制器的控制信号 ram_we 决定是否要写入DRAM，输出读到的数据 rdo。

（13） MEM/WB REG

​	存储 MEM 需要用到的 WB 中的信号。

（14） data_hazard_detection

​	检测是否发生数据冒险，并输出刷新信号和暂停信号。

（15） control_hazard_detection

​	检测是否发生控制冒险，输出刷新信号。