<vTaskSwitchContext>:
 8004b60:	b5f0      	push	{r4, r5, r6, r7, lr}
 8004b62:	4c5d      	ldr	r4, [pc, #372]	@ (8004cd8 <vTaskSwitchContext+0x178>)
 8004b64:	4b5d      	ldr	r3, [pc, #372]	@ (8004cdc <vTaskSwitchContext+0x17c>)
 8004b66:	6fa5      	ldr	r5, [r4, #120]	@ 0x78
 8004b68:	b085      	sub	sp, #20
 8004b6a:	2d00      	cmp	r5, #0
 8004b6c:	d003      	beq.n	8004b76 <vTaskSwitchContext+0x16>
 8004b6e:	2201      	movs	r2, #1
 8004b70:	669a      	str	r2, [r3, #104]	@ 0x68
 8004b72:	b005      	add	sp, #20
 8004b74:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8004b76:	669d      	str	r5, [r3, #104]	@ 0x68
 8004b78:	6961      	ldr	r1, [r4, #20]
 8004b7a:	7c23      	ldrb	r3, [r4, #16]
 8004b7c:	2b00      	cmp	r3, #0
 8004b7e:	d02c      	beq.n	8004bda <vTaskSwitchContext+0x7a>
 8004b80:	2204      	movs	r2, #4
 8004b82:	a803      	add	r0, sp, #12
 8004b84:	f002 fc70 	bl	8007468 <memcpy>
 8004b88:	9b03      	ldr	r3, [sp, #12]
 8004b8a:	681b      	ldr	r3, [r3, #0]
 8004b8c:	3303      	adds	r3, #3
 8004b8e:	d003      	beq.n	8004b98 <vTaskSwitchContext+0x38>
 8004b90:	0029      	movs	r1, r5
 8004b92:	4853      	ldr	r0, [pc, #332]	@ (8004ce0 <vTaskSwitchContext+0x180>)
 8004b94:	f7fd fde6 	bl	8002764 <fatal>
 8004b98:	f7fb ff8a 	bl	8000ab0 <now>
 8004b9c:	4f51      	ldr	r7, [pc, #324]	@ (8004ce4 <vTaskSwitchContext+0x184>)
 8004b9e:	9000      	str	r0, [sp, #0]
 8004ba0:	687e      	ldr	r6, [r7, #4]
 8004ba2:	9101      	str	r1, [sp, #4]
 8004ba4:	2e00      	cmp	r6, #0
 8004ba6:	db10      	blt.n	8004bca <vTaskSwitchContext+0x6a>
 8004ba8:	6d23      	ldr	r3, [r4, #80]	@ 0x50
 8004baa:	2b00      	cmp	r3, #0
 8004bac:	d10d      	bne.n	8004bca <vTaskSwitchContext+0x6a>
 8004bae:	6da0      	ldr	r0, [r4, #88]	@ 0x58
 8004bb0:	6de1      	ldr	r1, [r4, #92]	@ 0x5c
 8004bb2:	00f6      	lsls	r6, r6, #3
 8004bb4:	19a6      	adds	r6, r4, r6
 8004bb6:	6a32      	ldr	r2, [r6, #32]
 8004bb8:	6a73      	ldr	r3, [r6, #36]	@ 0x24
 8004bba:	1a12      	subs	r2, r2, r0
 8004bbc:	418b      	sbcs	r3, r1
 8004bbe:	9800      	ldr	r0, [sp, #0]
 8004bc0:	9901      	ldr	r1, [sp, #4]
 8004bc2:	1812      	adds	r2, r2, r0
 8004bc4:	414b      	adcs	r3, r1
 8004bc6:	6232      	str	r2, [r6, #32]
 8004bc8:	6273      	str	r3, [r6, #36]	@ 0x24
 8004bca:	9900      	ldr	r1, [sp, #0]
 8004bcc:	9a01      	ldr	r2, [sp, #4]
 8004bce:	2301      	movs	r3, #1
 8004bd0:	425b      	negs	r3, r3
 8004bd2:	607b      	str	r3, [r7, #4]
 8004bd4:	4b41      	ldr	r3, [pc, #260]	@ (8004cdc <vTaskSwitchContext+0x17c>)
 8004bd6:	6419      	str	r1, [r3, #64]	@ 0x40
 8004bd8:	645a      	str	r2, [r3, #68]	@ 0x44
 8004bda:	2000      	movs	r0, #0
 8004bdc:	f7fb fa70 	bl	80000c0 <metrics_now_us>
 8004be0:	0006      	movs	r6, r0
 8004be2:	000f      	movs	r7, r1
 8004be4:	4b40      	ldr	r3, [pc, #256]	@ (8004ce8 <vTaskSwitchContext+0x188>)
 8004be6:	651e      	str	r6, [r3, #80]	@ 0x50
 8004be8:	655f      	str	r7, [r3, #84]	@ 0x54
 8004bea:	6d9e      	ldr	r6, [r3, #88]	@ 0x58
 8004bec:	6ddf      	ldr	r7, [r3, #92]	@ 0x5c
 8004bee:	6d18      	ldr	r0, [r3, #80]	@ 0x50
 8004bf0:	6d59      	ldr	r1, [r3, #84]	@ 0x54
 8004bf2:	42b9      	cmp	r1, r7
 8004bf4:	d802      	bhi.n	8004bfc <vTaskSwitchContext+0x9c>
 8004bf6:	d110      	bne.n	8004c1a <vTaskSwitchContext+0xba>
 8004bf8:	42b0      	cmp	r0, r6
 8004bfa:	d90e      	bls.n	8004c1a <vTaskSwitchContext+0xba>
 8004bfc:	6d19      	ldr	r1, [r3, #80]	@ 0x50
 8004bfe:	6d5a      	ldr	r2, [r3, #84]	@ 0x54
 8004c00:	9100      	str	r1, [sp, #0]
 8004c02:	9201      	str	r2, [sp, #4]
 8004c04:	6962      	ldr	r2, [r4, #20]
 8004c06:	6d10      	ldr	r0, [r2, #80]	@ 0x50
 8004c08:	6d51      	ldr	r1, [r2, #84]	@ 0x54
 8004c0a:	1b80      	subs	r0, r0, r6
 8004c0c:	41b9      	sbcs	r1, r7
 8004c0e:	9e00      	ldr	r6, [sp, #0]
 8004c10:	9f01      	ldr	r7, [sp, #4]
 8004c12:	1980      	adds	r0, r0, r6
 8004c14:	4179      	adcs	r1, r7
 8004c16:	6510      	str	r0, [r2, #80]	@ 0x50
 8004c18:	6551      	str	r1, [r2, #84]	@ 0x54
 8004c1a:	6d18      	ldr	r0, [r3, #80]	@ 0x50
 8004c1c:	6d59      	ldr	r1, [r3, #84]	@ 0x54
 8004c1e:	6598      	str	r0, [r3, #88]	@ 0x58
 8004c20:	65d9      	str	r1, [r3, #92]	@ 0x5c
 8004c22:	6963      	ldr	r3, [r4, #20]
 8004c24:	4931      	ldr	r1, [pc, #196]	@ (8004cec <vTaskSwitchContext+0x18c>)
 8004c26:	6b1b      	ldr	r3, [r3, #48]	@ 0x30
 8004c28:	681a      	ldr	r2, [r3, #0]
 8004c2a:	428a      	cmp	r2, r1
 8004c2c:	d108      	bne.n	8004c40 <vTaskSwitchContext+0xe0>
 8004c2e:	6859      	ldr	r1, [r3, #4]
 8004c30:	4291      	cmp	r1, r2
 8004c32:	d105      	bne.n	8004c40 <vTaskSwitchContext+0xe0>
 8004c34:	689a      	ldr	r2, [r3, #8]
 8004c36:	428a      	cmp	r2, r1
 8004c38:	d102      	bne.n	8004c40 <vTaskSwitchContext+0xe0>
 8004c3a:	68db      	ldr	r3, [r3, #12]
 8004c3c:	4293      	cmp	r3, r2
 8004c3e:	d004      	beq.n	8004c4a <vTaskSwitchContext+0xea>
 8004c40:	6961      	ldr	r1, [r4, #20]
 8004c42:	482b      	ldr	r0, [pc, #172]	@ (8004cf0 <vTaskSwitchContext+0x190>)
 8004c44:	6963      	ldr	r3, [r4, #20]
 8004c46:	3134      	adds	r1, #52	@ 0x34
 8004c48:	e7a4      	b.n	8004b94 <vTaskSwitchContext+0x34>
 8004c4a:	4a2a      	ldr	r2, [pc, #168]	@ (8004cf4 <vTaskSwitchContext+0x194>)
 8004c4c:	68d1      	ldr	r1, [r2, #12]
 8004c4e:	f3ef 8010 	mrs	r0, PRIMASK
 8004c52:	4b29      	ldr	r3, [pc, #164]	@ (8004cf8 <vTaskSwitchContext+0x198>)
 8004c54:	0200      	lsls	r0, r0, #8
 8004c56:	681b      	ldr	r3, [r3, #0]
 8004c58:	0c1b      	lsrs	r3, r3, #16
 8004c5a:	041b      	lsls	r3, r3, #16
 8004c5c:	430b      	orrs	r3, r1
 8004c5e:	4303      	orrs	r3, r0
 8004c60:	4826      	ldr	r0, [pc, #152]	@ (8004cfc <vTaskSwitchContext+0x19c>)
 8004c62:	6003      	str	r3, [r0, #0]
 8004c64:	2900      	cmp	r1, #0
 8004c66:	d104      	bne.n	8004c72 <vTaskSwitchContext+0x112>
 8004c68:	20ff      	movs	r0, #255	@ 0xff
 8004c6a:	0200      	lsls	r0, r0, #8
 8004c6c:	f7fd fd9c 	bl	80027a8 <rtos_ready_failure>
 8004c70:	3501      	adds	r5, #1
 8004c72:	0849      	lsrs	r1, r1, #1
 8004c74:	d1fc      	bne.n	8004c70 <vTaskSwitchContext+0x110>
 8004c76:	2314      	movs	r3, #20
 8004c78:	436b      	muls	r3, r5
 8004c7a:	4921      	ldr	r1, [pc, #132]	@ (8004d00 <vTaskSwitchContext+0x1a0>)
 8004c7c:	18c8      	adds	r0, r1, r3
 8004c7e:	6886      	ldr	r6, [r0, #8]
 8004c80:	2e00      	cmp	r6, #0
 8004c82:	d101      	bne.n	8004c88 <vTaskSwitchContext+0x128>
 8004c84:	f7fd fe04 	bl	8002890 <rtos_assert>
 8004c88:	68c6      	ldr	r6, [r0, #12]
 8004c8a:	18cb      	adds	r3, r1, r3
 8004c8c:	6876      	ldr	r6, [r6, #4]
 8004c8e:	3310      	adds	r3, #16
 8004c90:	60c6      	str	r6, [r0, #12]
 8004c92:	429e      	cmp	r6, r3
 8004c94:	d101      	bne.n	8004c9a <vTaskSwitchContext+0x13a>
 8004c96:	6943      	ldr	r3, [r0, #20]
 8004c98:	60c3      	str	r3, [r0, #12]
 8004c9a:	2014      	movs	r0, #20
 8004c9c:	4345      	muls	r5, r0
 8004c9e:	194d      	adds	r5, r1, r5
 8004ca0:	68eb      	ldr	r3, [r5, #12]
 8004ca2:	3108      	adds	r1, #8
 8004ca4:	68db      	ldr	r3, [r3, #12]
 8004ca6:	6163      	str	r3, [r4, #20]
 8004ca8:	6963      	ldr	r3, [r4, #20]
 8004caa:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8004cac:	3301      	adds	r3, #1
 8004cae:	2b04      	cmp	r3, #4
 8004cb0:	d904      	bls.n	8004cbc <vTaskSwitchContext+0x15c>
 8004cb2:	6960      	ldr	r0, [r4, #20]
 8004cb4:	f7fd fe0c 	bl	80028d0 <rtos_trace_in>
 8004cb8:	6963      	ldr	r3, [r4, #20]
 8004cba:	e75a      	b.n	8004b72 <vTaskSwitchContext+0x12>
 8004cbc:	0005      	movs	r5, r0
 8004cbe:	435d      	muls	r5, r3
 8004cc0:	586d      	ldr	r5, [r5, r1]
 8004cc2:	2d00      	cmp	r5, #0
 8004cc4:	d005      	beq.n	8004cd2 <vTaskSwitchContext+0x172>
 8004cc6:	6961      	ldr	r1, [r4, #20]
 8004cc8:	68d3      	ldr	r3, [r2, #12]
 8004cca:	6ac8      	ldr	r0, [r1, #44]	@ 0x2c
 8004ccc:	0200      	lsls	r0, r0, #8
 8004cce:	4318      	orrs	r0, r3
 8004cd0:	e7cc      	b.n	8004c6c <vTaskSwitchContext+0x10c>
 8004cd2:	3301      	adds	r3, #1
 8004cd4:	e7eb      	b.n	8004cae <vTaskSwitchContext+0x14e>
 8004cd6:	46c0      	nop			@ (mov r8, r8)
 8004cd8:	200000e0 	.word	0x200000e0
 8004cdc:	20000260 	.word	0x20000260
 8004ce0:	08007e70 	.word	0x08007e70
 8004ce4:	20000000 	.word	0x20000000
 8004ce8:	200003e0 	.word	0x200003e0
 8004cec:	a5a5a5a5 	.word	0xa5a5a5a5
 8004cf0:	08007e74 	.word	0x08007e74
 8004cf4:	20000160 	.word	0x20000160
 8004cf8:	e000ed20 	.word	0xe000ed20
 8004cfc:	20002bc4 	.word	0x20002bc4
 8004d00:	200001e0 	.word	0x200001e0
