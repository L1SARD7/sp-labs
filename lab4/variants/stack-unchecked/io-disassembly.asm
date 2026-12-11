 8000b24:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8000b26:	9100      	str	r1, [sp, #0]
 8000b28:	9201      	str	r2, [sp, #4]
 8000b2a:	001e      	movs	r6, r3
 8000b2c:	78c3      	ldrb	r3, [r0, #3]
 8000b2e:	2003      	movs	r0, #3
 8000b30:	2b00      	cmp	r3, #0
 8000b32:	d02a      	beq.n	8000b8a <spi_exchange+0x66>
 8000b34:	2301      	movs	r3, #1
 8000b36:	4f15      	ldr	r7, [pc, #84]	@ (8000b8c <spi_exchange+0x68>)
 8000b38:	1e30      	subs	r0, r6, #0
 8000b3a:	62bb      	str	r3, [r7, #40]	@ 0x28
 8000b3c:	d023      	beq.n	8000b86 <spi_exchange+0x62>
 8000b3e:	2380      	movs	r3, #128	@ 0x80
 8000b40:	4c13      	ldr	r4, [pc, #76]	@ (8000b90 <spi_exchange+0x6c>)
 8000b42:	015b      	lsls	r3, r3, #5
 8000b44:	6862      	ldr	r2, [r4, #4]
 8000b46:	2500      	movs	r5, #0
 8000b48:	4313      	orrs	r3, r2
 8000b4a:	6063      	str	r3, [r4, #4]
 8000b4c:	2340      	movs	r3, #64	@ 0x40
 8000b4e:	6822      	ldr	r2, [r4, #0]
 8000b50:	4313      	orrs	r3, r2
 8000b52:	6023      	str	r3, [r4, #0]
 8000b54:	2101      	movs	r1, #1
 8000b56:	2002      	movs	r0, #2
 8000b58:	f7ff ffc4 	bl	8000ae4 <wait_flag.constprop.0>
 8000b5c:	2800      	cmp	r0, #0
 8000b5e:	d112      	bne.n	8000b86 <spi_exchange+0x62>
 8000b60:	2101      	movs	r1, #1
 8000b62:	9b00      	ldr	r3, [sp, #0]
 8000b64:	0008      	movs	r0, r1
 8000b66:	5d5b      	ldrb	r3, [r3, r5]
 8000b68:	7323      	strb	r3, [r4, #12]
 8000b6a:	f7ff ffbb 	bl	8000ae4 <wait_flag.constprop.0>
 8000b6e:	2800      	cmp	r0, #0
 8000b70:	d109      	bne.n	8000b86 <spi_exchange+0x62>
 8000b72:	7b23      	ldrb	r3, [r4, #12]
 8000b74:	9a01      	ldr	r2, [sp, #4]
 8000b76:	5553      	strb	r3, [r2, r5]
 8000b78:	3501      	adds	r5, #1
 8000b7a:	42ae      	cmp	r6, r5
 8000b7c:	d1ea      	bne.n	8000b54 <spi_exchange+0x30>
 8000b7e:	0001      	movs	r1, r0
 8000b80:	3080      	adds	r0, #128	@ 0x80
 8000b82:	f7ff ffaf 	bl	8000ae4 <wait_flag.constprop.0>
 8000b86:	2301      	movs	r3, #1
 8000b88:	61bb      	str	r3, [r7, #24]
 8000b8a:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8000b8c:	50000400 	.word	0x50000400
 8000b90:	40013000 	.word	0x40013000

 8000ae4:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000ae6:	25b0      	movs	r5, #176	@ 0xb0
 8000ae8:	4c0c      	ldr	r4, [pc, #48]	@ (8000b1c <wait_flag.constprop.0+0x38>)
 8000aea:	006d      	lsls	r5, r5, #1
 8000aec:	6f66      	ldr	r6, [r4, #116]	@ 0x74
 8000aee:	4b0c      	ldr	r3, [pc, #48]	@ (8000b20 <wait_flag.constprop.0+0x3c>)
 8000af0:	6f62      	ldr	r2, [r4, #116]	@ 0x74
 8000af2:	689b      	ldr	r3, [r3, #8]
 8000af4:	1b92      	subs	r2, r2, r6
 8000af6:	001f      	movs	r7, r3
 8000af8:	402f      	ands	r7, r5
 8000afa:	46bc      	mov	ip, r7
 8000afc:	422b      	tst	r3, r5
 8000afe:	d108      	bne.n	8000b12 <wait_flag.constprop.0+0x2e>
 8000b00:	4003      	ands	r3, r0
 8000b02:	1e5f      	subs	r7, r3, #1
 8000b04:	41bb      	sbcs	r3, r7
 8000b06:	428b      	cmp	r3, r1
 8000b08:	d005      	beq.n	8000b16 <wait_flag.constprop.0+0x32>
 8000b0a:	2a0e      	cmp	r2, #14
 8000b0c:	d9ef      	bls.n	8000aee <wait_flag.constprop.0+0xa>
 8000b0e:	2002      	movs	r0, #2
 8000b10:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000b12:	2003      	movs	r0, #3
 8000b14:	e7fc      	b.n	8000b10 <wait_flag.constprop.0+0x2c>
 8000b16:	4660      	mov	r0, ip
 8000b18:	e7fa      	b.n	8000b10 <wait_flag.constprop.0+0x2c>
 8000b1a:	46c0      	nop			@ (mov r8, r8)
 8000b1c:	20000068 	.word	0x20000068
 8000b20:	40013000 	.word	0x40013000

