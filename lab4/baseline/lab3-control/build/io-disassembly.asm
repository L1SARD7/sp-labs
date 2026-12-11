 8000d34:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8000d36:	9100      	str	r1, [sp, #0]
 8000d38:	9201      	str	r2, [sp, #4]
 8000d3a:	001e      	movs	r6, r3
 8000d3c:	78c3      	ldrb	r3, [r0, #3]
 8000d3e:	2003      	movs	r0, #3
 8000d40:	2b00      	cmp	r3, #0
 8000d42:	d02a      	beq.n	8000d9a <spi_exchange+0x66>
 8000d44:	2301      	movs	r3, #1
 8000d46:	4f15      	ldr	r7, [pc, #84]	@ (8000d9c <spi_exchange+0x68>)
 8000d48:	1e30      	subs	r0, r6, #0
 8000d4a:	62bb      	str	r3, [r7, #40]	@ 0x28
 8000d4c:	d023      	beq.n	8000d96 <spi_exchange+0x62>
 8000d4e:	2380      	movs	r3, #128	@ 0x80
 8000d50:	4c13      	ldr	r4, [pc, #76]	@ (8000da0 <spi_exchange+0x6c>)
 8000d52:	015b      	lsls	r3, r3, #5
 8000d54:	6862      	ldr	r2, [r4, #4]
 8000d56:	2500      	movs	r5, #0
 8000d58:	4313      	orrs	r3, r2
 8000d5a:	6063      	str	r3, [r4, #4]
 8000d5c:	2340      	movs	r3, #64	@ 0x40
 8000d5e:	6822      	ldr	r2, [r4, #0]
 8000d60:	4313      	orrs	r3, r2
 8000d62:	6023      	str	r3, [r4, #0]
 8000d64:	2101      	movs	r1, #1
 8000d66:	2002      	movs	r0, #2
 8000d68:	f7ff ffc4 	bl	8000cf4 <wait_flag.constprop.0>
 8000d6c:	2800      	cmp	r0, #0
 8000d6e:	d112      	bne.n	8000d96 <spi_exchange+0x62>
 8000d70:	2101      	movs	r1, #1
 8000d72:	9b00      	ldr	r3, [sp, #0]
 8000d74:	0008      	movs	r0, r1
 8000d76:	5d5b      	ldrb	r3, [r3, r5]
 8000d78:	7323      	strb	r3, [r4, #12]
 8000d7a:	f7ff ffbb 	bl	8000cf4 <wait_flag.constprop.0>
 8000d7e:	2800      	cmp	r0, #0
 8000d80:	d109      	bne.n	8000d96 <spi_exchange+0x62>
 8000d82:	7b23      	ldrb	r3, [r4, #12]
 8000d84:	9a01      	ldr	r2, [sp, #4]
 8000d86:	5553      	strb	r3, [r2, r5]
 8000d88:	3501      	adds	r5, #1
 8000d8a:	42ae      	cmp	r6, r5
 8000d8c:	d1ea      	bne.n	8000d64 <spi_exchange+0x30>
 8000d8e:	0001      	movs	r1, r0
 8000d90:	3080      	adds	r0, #128	@ 0x80
 8000d92:	f7ff ffaf 	bl	8000cf4 <wait_flag.constprop.0>
 8000d96:	2301      	movs	r3, #1
 8000d98:	61bb      	str	r3, [r7, #24]
 8000d9a:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8000d9c:	50000400 	.word	0x50000400
 8000da0:	40013000 	.word	0x40013000

 8000cf4:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000cf6:	25b0      	movs	r5, #176	@ 0xb0
 8000cf8:	4c0c      	ldr	r4, [pc, #48]	@ (8000d2c <wait_flag.constprop.0+0x38>)
 8000cfa:	006d      	lsls	r5, r5, #1
 8000cfc:	68e6      	ldr	r6, [r4, #12]
 8000cfe:	4b0c      	ldr	r3, [pc, #48]	@ (8000d30 <wait_flag.constprop.0+0x3c>)
 8000d00:	68e2      	ldr	r2, [r4, #12]
 8000d02:	689b      	ldr	r3, [r3, #8]
 8000d04:	1b92      	subs	r2, r2, r6
 8000d06:	001f      	movs	r7, r3
 8000d08:	402f      	ands	r7, r5
 8000d0a:	46bc      	mov	ip, r7
 8000d0c:	422b      	tst	r3, r5
 8000d0e:	d108      	bne.n	8000d22 <wait_flag.constprop.0+0x2e>
 8000d10:	4003      	ands	r3, r0
 8000d12:	1e5f      	subs	r7, r3, #1
 8000d14:	41bb      	sbcs	r3, r7
 8000d16:	428b      	cmp	r3, r1
 8000d18:	d005      	beq.n	8000d26 <wait_flag.constprop.0+0x32>
 8000d1a:	2a0e      	cmp	r2, #14
 8000d1c:	d9ef      	bls.n	8000cfe <wait_flag.constprop.0+0xa>
 8000d1e:	2002      	movs	r0, #2
 8000d20:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000d22:	2003      	movs	r0, #3
 8000d24:	e7fc      	b.n	8000d20 <wait_flag.constprop.0+0x2c>
 8000d26:	4660      	mov	r0, ip
 8000d28:	e7fa      	b.n	8000d20 <wait_flag.constprop.0+0x2c>
 8000d2a:	46c0      	nop			@ (mov r8, r8)
 8000d2c:	200000d8 	.word	0x200000d8
 8000d30:	40013000 	.word	0x40013000

