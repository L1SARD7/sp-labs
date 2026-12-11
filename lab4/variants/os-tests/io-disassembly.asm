 8000c4c:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8000c4e:	9100      	str	r1, [sp, #0]
 8000c50:	9201      	str	r2, [sp, #4]
 8000c52:	001e      	movs	r6, r3
 8000c54:	78c3      	ldrb	r3, [r0, #3]
 8000c56:	2003      	movs	r0, #3
 8000c58:	2b00      	cmp	r3, #0
 8000c5a:	d02a      	beq.n	8000cb2 <spi_exchange+0x66>
 8000c5c:	2301      	movs	r3, #1
 8000c5e:	4f15      	ldr	r7, [pc, #84]	@ (8000cb4 <spi_exchange+0x68>)
 8000c60:	1e30      	subs	r0, r6, #0
 8000c62:	62bb      	str	r3, [r7, #40]	@ 0x28
 8000c64:	d023      	beq.n	8000cae <spi_exchange+0x62>
 8000c66:	2380      	movs	r3, #128	@ 0x80
 8000c68:	4c13      	ldr	r4, [pc, #76]	@ (8000cb8 <spi_exchange+0x6c>)
 8000c6a:	015b      	lsls	r3, r3, #5
 8000c6c:	6862      	ldr	r2, [r4, #4]
 8000c6e:	2500      	movs	r5, #0
 8000c70:	4313      	orrs	r3, r2
 8000c72:	6063      	str	r3, [r4, #4]
 8000c74:	2340      	movs	r3, #64	@ 0x40
 8000c76:	6822      	ldr	r2, [r4, #0]
 8000c78:	4313      	orrs	r3, r2
 8000c7a:	6023      	str	r3, [r4, #0]
 8000c7c:	2101      	movs	r1, #1
 8000c7e:	2002      	movs	r0, #2
 8000c80:	f7ff ffc4 	bl	8000c0c <wait_flag.constprop.0>
 8000c84:	2800      	cmp	r0, #0
 8000c86:	d112      	bne.n	8000cae <spi_exchange+0x62>
 8000c88:	2101      	movs	r1, #1
 8000c8a:	9b00      	ldr	r3, [sp, #0]
 8000c8c:	0008      	movs	r0, r1
 8000c8e:	5d5b      	ldrb	r3, [r3, r5]
 8000c90:	7323      	strb	r3, [r4, #12]
 8000c92:	f7ff ffbb 	bl	8000c0c <wait_flag.constprop.0>
 8000c96:	2800      	cmp	r0, #0
 8000c98:	d109      	bne.n	8000cae <spi_exchange+0x62>
 8000c9a:	7b23      	ldrb	r3, [r4, #12]
 8000c9c:	9a01      	ldr	r2, [sp, #4]
 8000c9e:	5553      	strb	r3, [r2, r5]
 8000ca0:	3501      	adds	r5, #1
 8000ca2:	42ae      	cmp	r6, r5
 8000ca4:	d1ea      	bne.n	8000c7c <spi_exchange+0x30>
 8000ca6:	0001      	movs	r1, r0
 8000ca8:	3080      	adds	r0, #128	@ 0x80
 8000caa:	f7ff ffaf 	bl	8000c0c <wait_flag.constprop.0>
 8000cae:	2301      	movs	r3, #1
 8000cb0:	61bb      	str	r3, [r7, #24]
 8000cb2:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8000cb4:	50000400 	.word	0x50000400
 8000cb8:	40013000 	.word	0x40013000

 8000c0c:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000c0e:	25b0      	movs	r5, #176	@ 0xb0
 8000c10:	4c0c      	ldr	r4, [pc, #48]	@ (8000c44 <wait_flag.constprop.0+0x38>)
 8000c12:	006d      	lsls	r5, r5, #1
 8000c14:	6f66      	ldr	r6, [r4, #116]	@ 0x74
 8000c16:	4b0c      	ldr	r3, [pc, #48]	@ (8000c48 <wait_flag.constprop.0+0x3c>)
 8000c18:	6f62      	ldr	r2, [r4, #116]	@ 0x74
 8000c1a:	689b      	ldr	r3, [r3, #8]
 8000c1c:	1b92      	subs	r2, r2, r6
 8000c1e:	001f      	movs	r7, r3
 8000c20:	402f      	ands	r7, r5
 8000c22:	46bc      	mov	ip, r7
 8000c24:	422b      	tst	r3, r5
 8000c26:	d108      	bne.n	8000c3a <wait_flag.constprop.0+0x2e>
 8000c28:	4003      	ands	r3, r0
 8000c2a:	1e5f      	subs	r7, r3, #1
 8000c2c:	41bb      	sbcs	r3, r7
 8000c2e:	428b      	cmp	r3, r1
 8000c30:	d005      	beq.n	8000c3e <wait_flag.constprop.0+0x32>
 8000c32:	2a0e      	cmp	r2, #14
 8000c34:	d9ef      	bls.n	8000c16 <wait_flag.constprop.0+0xa>
 8000c36:	2002      	movs	r0, #2
 8000c38:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000c3a:	2003      	movs	r0, #3
 8000c3c:	e7fc      	b.n	8000c38 <wait_flag.constprop.0+0x2c>
 8000c3e:	4660      	mov	r0, ip
 8000c40:	e7fa      	b.n	8000c38 <wait_flag.constprop.0+0x2c>
 8000c42:	46c0      	nop			@ (mov r8, r8)
 8000c44:	20000068 	.word	0x20000068
 8000c48:	40013000 	.word	0x40013000

