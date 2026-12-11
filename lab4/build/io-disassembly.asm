 8000de8:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8000dea:	9100      	str	r1, [sp, #0]
 8000dec:	9201      	str	r2, [sp, #4]
 8000dee:	001e      	movs	r6, r3
 8000df0:	78c3      	ldrb	r3, [r0, #3]
 8000df2:	2003      	movs	r0, #3
 8000df4:	2b00      	cmp	r3, #0
 8000df6:	d02a      	beq.n	8000e4e <spi_exchange+0x66>
 8000df8:	2301      	movs	r3, #1
 8000dfa:	4f15      	ldr	r7, [pc, #84]	@ (8000e50 <spi_exchange+0x68>)
 8000dfc:	1e30      	subs	r0, r6, #0
 8000dfe:	62bb      	str	r3, [r7, #40]	@ 0x28
 8000e00:	d023      	beq.n	8000e4a <spi_exchange+0x62>
 8000e02:	2380      	movs	r3, #128	@ 0x80
 8000e04:	4c13      	ldr	r4, [pc, #76]	@ (8000e54 <spi_exchange+0x6c>)
 8000e06:	015b      	lsls	r3, r3, #5
 8000e08:	6862      	ldr	r2, [r4, #4]
 8000e0a:	2500      	movs	r5, #0
 8000e0c:	4313      	orrs	r3, r2
 8000e0e:	6063      	str	r3, [r4, #4]
 8000e10:	2340      	movs	r3, #64	@ 0x40
 8000e12:	6822      	ldr	r2, [r4, #0]
 8000e14:	4313      	orrs	r3, r2
 8000e16:	6023      	str	r3, [r4, #0]
 8000e18:	2101      	movs	r1, #1
 8000e1a:	2002      	movs	r0, #2
 8000e1c:	f7ff ffc4 	bl	8000da8 <wait_flag.constprop.0>
 8000e20:	2800      	cmp	r0, #0
 8000e22:	d112      	bne.n	8000e4a <spi_exchange+0x62>
 8000e24:	2101      	movs	r1, #1
 8000e26:	9b00      	ldr	r3, [sp, #0]
 8000e28:	0008      	movs	r0, r1
 8000e2a:	5d5b      	ldrb	r3, [r3, r5]
 8000e2c:	7323      	strb	r3, [r4, #12]
 8000e2e:	f7ff ffbb 	bl	8000da8 <wait_flag.constprop.0>
 8000e32:	2800      	cmp	r0, #0
 8000e34:	d109      	bne.n	8000e4a <spi_exchange+0x62>
 8000e36:	7b23      	ldrb	r3, [r4, #12]
 8000e38:	9a01      	ldr	r2, [sp, #4]
 8000e3a:	5553      	strb	r3, [r2, r5]
 8000e3c:	3501      	adds	r5, #1
 8000e3e:	42ae      	cmp	r6, r5
 8000e40:	d1ea      	bne.n	8000e18 <spi_exchange+0x30>
 8000e42:	0001      	movs	r1, r0
 8000e44:	3080      	adds	r0, #128	@ 0x80
 8000e46:	f7ff ffaf 	bl	8000da8 <wait_flag.constprop.0>
 8000e4a:	2301      	movs	r3, #1
 8000e4c:	61bb      	str	r3, [r7, #24]
 8000e4e:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8000e50:	50000400 	.word	0x50000400
 8000e54:	40013000 	.word	0x40013000

 8000da8:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000daa:	25b0      	movs	r5, #176	@ 0xb0
 8000dac:	4c0c      	ldr	r4, [pc, #48]	@ (8000de0 <wait_flag.constprop.0+0x38>)
 8000dae:	006d      	lsls	r5, r5, #1
 8000db0:	6f66      	ldr	r6, [r4, #116]	@ 0x74
 8000db2:	4b0c      	ldr	r3, [pc, #48]	@ (8000de4 <wait_flag.constprop.0+0x3c>)
 8000db4:	6f62      	ldr	r2, [r4, #116]	@ 0x74
 8000db6:	689b      	ldr	r3, [r3, #8]
 8000db8:	1b92      	subs	r2, r2, r6
 8000dba:	001f      	movs	r7, r3
 8000dbc:	402f      	ands	r7, r5
 8000dbe:	46bc      	mov	ip, r7
 8000dc0:	422b      	tst	r3, r5
 8000dc2:	d108      	bne.n	8000dd6 <wait_flag.constprop.0+0x2e>
 8000dc4:	4003      	ands	r3, r0
 8000dc6:	1e5f      	subs	r7, r3, #1
 8000dc8:	41bb      	sbcs	r3, r7
 8000dca:	428b      	cmp	r3, r1
 8000dcc:	d005      	beq.n	8000dda <wait_flag.constprop.0+0x32>
 8000dce:	2a0e      	cmp	r2, #14
 8000dd0:	d9ef      	bls.n	8000db2 <wait_flag.constprop.0+0xa>
 8000dd2:	2002      	movs	r0, #2
 8000dd4:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000dd6:	2003      	movs	r0, #3
 8000dd8:	e7fc      	b.n	8000dd4 <wait_flag.constprop.0+0x2c>
 8000dda:	4660      	mov	r0, ip
 8000ddc:	e7fa      	b.n	8000dd4 <wait_flag.constprop.0+0x2c>
 8000dde:	46c0      	nop			@ (mov r8, r8)
 8000de0:	20000068 	.word	0x20000068
 8000de4:	40013000 	.word	0x40013000

