MAIN:
	lui	s1, 0xFFFFF	#数码管地址
	#BUTTON:
	#lw	s0, 0x78(s1)	# Read Buttons
	#sw 	s0, 0x60(s1)	# Write LEDs
	#bne 	s0, x0, BUTTON
	lw	s0, 0x70(s1)    # Read switches
    	sw	s0, 0x60(s1)    # Write LEDs
    	
    	andi s2, s0, 0xFF	# 操作数B
    	andi s3, s0, 0xF	# 小数部分
    	srli s0, s0, 4
    	andi s4, s0, 0xF	# 整数部分
    	srli s0, s0, 4
    	
    	andi s5, s0, 0xFF	# 操作数A
    	andi s6, s0, 0xF	# 小数部分
    	srli s0, s0, 4
    	andi s7, s0, 0xF	# 整数部分
    	srli s0, s0, 9
    	
	addi	a1, x0, 1
	addi	a2, x0, 2
	addi	a3, x0, 3
	addi	a4, x0, 4
	addi	a5, x0, 5
    	
    	addi s9, x0, 0
    	andi s8, s0, 0x7	# 运算操作选择
    	beq s8, zero, OP_NULL
    	beq s8, a1, OP_ADD
    	beq s8, a2, OP_SUB
    	beq s8, a3, OP_MUL
    	beq s8, a4, OP_DIV
    	beq s8, a5, OP_RANDOM

OP_NULL:
	sw zero, 0(s1)
	jal x0, MAIN
OP_ADD:
	add s10, s6, s3	# 小数部分
	addi s11, s10, -10
	blt s11, x0, INTEGER_ADD
	addi s10, s10, -10
	addi s4, s4, 1
	INTEGER_ADD:
	add s9, s7, s4 	# 整数部分
	jal x0, DISPLAY
OP_SUB:
	bge s2, s5, ELSE
	sub s9, s5, s2	# 整个数
	bge s6, s3, RIGHT
	addi s9, s9, -6
	jal x0, RIGHT
	ELSE:
	sub s9, s2, s5
	bge s3, s6, RIGHT
	addi s9, s9, -6
	RIGHT:
	andi s10, s9, 0xF	# 小数部分
	srli s9, s9, 4
	jal x0, DISPLAY
OP_MUL:
	bge x0, s2, MUL_END
	addi s2, s2, -1
	slli s5, s5, 1
	andi t1, s5, 0x10	# 然后判断是否需要进位
	andi s10, s5, 0xF	# 最后四位
	addi s10, s10, -10
	blt s10, x0, CHECK
	addi s5, s5, 6
	CHECK:
	beq t1, x0, OP_MUL
	addi s5, s5, 6	
	jal x0, OP_MUL
	MUL_END:
	andi s10, s5, 0xF
	srli s9, s5, 4
	jal x0, DISPLAY
OP_DIV:
	bge x0, s2, DIV_END
	addi s2, s2, -1
	srli s5, s5, 1
	andi t1, s5, 0x08
	beq t1, x0, OP_DIV
	addi s5, s5, -3
	jal x0, OP_DIV
	DIV_END:
	andi s10, s5, 0xF
	srli s9, s5, 4
	jal x0, DISPLAY
OP_RANDOM:
	or	s9, s9, s2
	slli	s5, s5, 8
	or	s9, s9, s5
	slli	s2, s2, 16
	or	s9, s9, s2
	slli	s5, s5, 16
	or	s9, s9, s5 	# s9 = {A,B,A,B}
	addi 	t5, x0, 32
	addi 	t6, x0, 0
	 	
	LFSR_LOOP:
	bge	t6, t5, LFSR_END
	andi	a0, s9, 0x1
	srli	s10, s9, 1
	andi	a1, s10, 0x1
	srli	s10, s10, 20
	andi	a2, s10, 0x1
	srli	s10, s10, 10
	andi	a3, s10, 0x1
	
	xor	a0, a0, a1
	xor	a0, a0, a2
	xor	a0, a0, a3
	addi	t6, t6, 1
	
	slli	s9, s9, 1
	beq	a0, x0, LFSR_DISPLAY
	addi	s9, s9, 1
	
	LFSR_DISPLAY:
	sw		s9, 0x00(s1)
	lw		s0, 0x70(s1)	# Read switches
    	sw		s0, 0x60(s1)    # Write LEDs

	srli	s0, s0, 21
	andi	s8, s0, 0x7

	beq		a5, s8, LFSR_LOOP
	LFSR_END:
	addi	t5, x0, 90
	addi 	t6, x0, 0
	COUNT:
	addi 	t6, t6, 1
	blt	t6, t5, COUNT
	jal		x0, MAIN
DISPLAY:
	addi a4, x0, 0
	addi a3, x0, 0
	addi a2, x0, 0
	addi a1, x0, 0
	addi t0, x0, 1000
	THOUSAND:
	blt s9, t0, HUNDRED
	sub s9, s9, t0
	addi a4, a4, 1
	bge s9, t0, THOUSAND
	
	HUNDRED:
	addi t0, x0, 100
	blt s9, t0, TEN
	sub s9, s9, t0
	addi a3, a3, 1
	bge s9, t0, HUNDRED

	TEN:
	addi t0, x0, 10
	blt s9, t0, ONE
	sub s9, s9, t0
	addi a2, a2, 1
	bge s9, t0, TEN
	
	ONE:
	addi a1, s9, 0
	
	slli a1, a1, 16
	slli a2, a2, 20
	slli a3, a3, 24
	slli a4, a4, 28
	
	addi s9, x0, 0
	or s9, s9, a0
	or s9, s9, a1
	or s9, s9, a2
	or s9, s9, a3
	or s9, s9, a4
	add s9, s9, s10
	
RETURN:
	sw s9, 0(s1)
	jal MAIN
