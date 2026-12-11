<rtos_lock>:
 8005a4c:	f3ef 8010 	mrs	r0, PRIMASK
 8005a50:	4a0a      	ldr	r2, [pc, #40]	@ (8005a7c <rtos_lock+0x30>)
 8005a52:	2800      	cmp	r0, #0
 8005a54:	d002      	beq.n	8005a5c <rtos_lock+0x10>
 8005a56:	6813      	ldr	r3, [r2, #0]
 8005a58:	009b      	lsls	r3, r3, #2
 8005a5a:	d00c      	beq.n	8005a76 <rtos_lock+0x2a>
 8005a5c:	b672      	cpsid	i
 8005a5e:	6813      	ldr	r3, [r2, #0]
 8005a60:	4a07      	ldr	r2, [pc, #28]	@ (8005a80 <rtos_lock+0x34>)
 8005a62:	009b      	lsls	r3, r3, #2
 8005a64:	089b      	lsrs	r3, r3, #2
 8005a66:	67d3      	str	r3, [r2, #124]	@ 0x7c
 8005a68:	f3bf 8f4f 	dsb	sy
 8005a6c:	f3bf 8f6f 	isb	sy
 8005a70:	07c0      	lsls	r0, r0, #31
 8005a72:	4318      	orrs	r0, r3
 8005a74:	4770      	bx	lr
 8005a76:	2080      	movs	r0, #128	@ 0x80
 8005a78:	0600      	lsls	r0, r0, #24
 8005a7a:	e7fb      	b.n	8005a74 <rtos_lock+0x28>
 8005a7c:	e000e100 	.word	0xe000e100
 8005a80:	e000e104 	.word	0xe000e104


<rtos_unlock>:
 8005a84:	f3bf 8f5f 	dmb	sy
 8005a88:	2380      	movs	r3, #128	@ 0x80
 8005a8a:	061b      	lsls	r3, r3, #24
 8005a8c:	4298      	cmp	r0, r3
 8005a8e:	d01d      	beq.n	8005acc <rtos_unlock+0x48>
 8005a90:	4a0f      	ldr	r2, [pc, #60]	@ (8005ad0 <rtos_unlock+0x4c>)
 8005a92:	0083      	lsls	r3, r0, #2
 8005a94:	089b      	lsrs	r3, r3, #2
 8005a96:	6013      	str	r3, [r2, #0]
 8005a98:	0fc3      	lsrs	r3, r0, #31
 8005a9a:	f383 8810 	msr	PRIMASK, r3
 8005a9e:	f3bf 8f4f 	dsb	sy
 8005aa2:	f3bf 8f6f 	isb	sy
 8005aa6:	2800      	cmp	r0, #0
 8005aa8:	db10      	blt.n	8005acc <rtos_unlock+0x48>
 8005aaa:	4b0a      	ldr	r3, [pc, #40]	@ (8005ad4 <rtos_unlock+0x50>)
 8005aac:	681a      	ldr	r2, [r3, #0]
 8005aae:	2a00      	cmp	r2, #0
 8005ab0:	d10c      	bne.n	8005acc <rtos_unlock+0x48>
 8005ab2:	4b09      	ldr	r3, [pc, #36]	@ (8005ad8 <rtos_unlock+0x54>)
 8005ab4:	6819      	ldr	r1, [r3, #0]
 8005ab6:	2900      	cmp	r1, #0
 8005ab8:	d008      	beq.n	8005acc <rtos_unlock+0x48>
 8005aba:	601a      	str	r2, [r3, #0]
 8005abc:	2280      	movs	r2, #128	@ 0x80
 8005abe:	4b07      	ldr	r3, [pc, #28]	@ (8005adc <rtos_unlock+0x58>)
 8005ac0:	0552      	lsls	r2, r2, #21
 8005ac2:	605a      	str	r2, [r3, #4]
 8005ac4:	f3bf 8f4f 	dsb	sy
 8005ac8:	f3bf 8f6f 	isb	sy
 8005acc:	4770      	bx	lr
 8005ace:	46c0      	nop			@ (mov r8, r8)
 8005ad0:	e000e100 	.word	0xe000e100
 8005ad4:	2000000c 	.word	0x2000000c
 8005ad8:	20002b6c 	.word	0x20002b6c
 8005adc:	e000ed00 	.word	0xe000ed00


<__wrap_vPortEnterCritical>:
 8005af0:	b510      	push	{r4, lr}
 8005af2:	f7ff ffab 	bl	8005a4c <rtos_lock>
 8005af6:	4a08      	ldr	r2, [pc, #32]	@ (8005b18 <__wrap_vPortEnterCritical+0x28>)
 8005af8:	0080      	lsls	r0, r0, #2
 8005afa:	6813      	ldr	r3, [r2, #0]
 8005afc:	0880      	lsrs	r0, r0, #2
 8005afe:	4303      	orrs	r3, r0
 8005b00:	6013      	str	r3, [r2, #0]
 8005b02:	4b06      	ldr	r3, [pc, #24]	@ (8005b1c <__wrap_vPortEnterCritical+0x2c>)
 8005b04:	681a      	ldr	r2, [r3, #0]
 8005b06:	3201      	adds	r2, #1
 8005b08:	601a      	str	r2, [r3, #0]
 8005b0a:	f3bf 8f5f 	dmb	sy
 8005b0e:	681b      	ldr	r3, [r3, #0]
 8005b10:	2b00      	cmp	r3, #0
 8005b12:	da00      	bge.n	8005b16 <__wrap_vPortEnterCritical+0x26>
 8005b14:	b662      	cpsie	i
 8005b16:	bd10      	pop	{r4, pc}
 8005b18:	20002b68 	.word	0x20002b68
 8005b1c:	2000000c 	.word	0x2000000c


<__wrap_vPortExitCritical>:
 8005b20:	4a08      	ldr	r2, [pc, #32]	@ (8005b44 <__wrap_vPortExitCritical+0x24>)
 8005b22:	b510      	push	{r4, lr}
 8005b24:	6813      	ldr	r3, [r2, #0]
 8005b26:	2b00      	cmp	r3, #0
 8005b28:	d101      	bne.n	8005b2e <__wrap_vPortExitCritical+0xe>
 8005b2a:	f7fc fcb1 	bl	8002490 <rtos_assert>
 8005b2e:	6813      	ldr	r3, [r2, #0]
 8005b30:	3b01      	subs	r3, #1
 8005b32:	6013      	str	r3, [r2, #0]
 8005b34:	2b00      	cmp	r3, #0
 8005b36:	d104      	bne.n	8005b42 <__wrap_vPortExitCritical+0x22>
 8005b38:	4a03      	ldr	r2, [pc, #12]	@ (8005b48 <__wrap_vPortExitCritical+0x28>)
 8005b3a:	6810      	ldr	r0, [r2, #0]
 8005b3c:	6013      	str	r3, [r2, #0]
 8005b3e:	f7ff ffa1 	bl	8005a84 <rtos_unlock>
 8005b42:	bd10      	pop	{r4, pc}
 8005b44:	2000000c 	.word	0x2000000c
 8005b48:	20002b68 	.word	0x20002b68


<rtos_mask_start>:
 8005b4c:	b510      	push	{r4, lr}
 8005b4e:	f7ff ff7d 	bl	8005a4c <rtos_lock>
 8005b52:	4b07      	ldr	r3, [pc, #28]	@ (8005b70 <rtos_mask_start+0x24>)
 8005b54:	4a07      	ldr	r2, [pc, #28]	@ (8005b74 <rtos_mask_start+0x28>)
 8005b56:	6819      	ldr	r1, [r3, #0]
 8005b58:	4291      	cmp	r1, r2
 8005b5a:	d001      	beq.n	8005b60 <rtos_mask_start+0x14>
 8005b5c:	f7fc fc98 	bl	8002490 <rtos_assert>
 8005b60:	2200      	movs	r2, #0
 8005b62:	4905      	ldr	r1, [pc, #20]	@ (8005b78 <rtos_mask_start+0x2c>)
 8005b64:	601a      	str	r2, [r3, #0]
 8005b66:	6808      	ldr	r0, [r1, #0]
 8005b68:	600a      	str	r2, [r1, #0]
 8005b6a:	f7ff ff8b 	bl	8005a84 <rtos_unlock>
 8005b6e:	bd10      	pop	{r4, pc}
 8005b70:	2000000c 	.word	0x2000000c
 8005b74:	aaaaaaaa 	.word	0xaaaaaaaa
 8005b78:	20002b68 	.word	0x20002b68


<__wrap_vTaskSwitchContext>:
 8005b7c:	b510      	push	{r4, lr}
 8005b7e:	f7ff ff65 	bl	8005a4c <rtos_lock>
 8005b82:	0004      	movs	r4, r0
 8005b84:	f7fe fe7e 	bl	8004884 <vTaskSwitchContext>
 8005b88:	0020      	movs	r0, r4
 8005b8a:	f7ff ff7b 	bl	8005a84 <rtos_unlock>
 8005b8e:	bd10      	pop	{r4, pc}


<__wrap_PendSV_Handler>:
 8005b90:	f3ef 8010 	mrs	r0, PRIMASK
 8005b94:	2800      	cmp	r0, #0
 8005b96:	d105      	bne.n	8005ba4 <__wrap_PendSV_Handler+0x14>
 8005b98:	4804      	ldr	r0, [pc, #16]	@ (8005bac <__wrap_PendSV_Handler+0x1c>)
 8005b9a:	6800      	ldr	r0, [r0, #0]
 8005b9c:	2800      	cmp	r0, #0
 8005b9e:	d101      	bne.n	8005ba4 <__wrap_PendSV_Handler+0x14>
 8005ba0:	4803      	ldr	r0, [pc, #12]	@ (8005bb0 <__wrap_PendSV_Handler+0x20>)
 8005ba2:	4700      	bx	r0
 8005ba4:	4803      	ldr	r0, [pc, #12]	@ (8005bb4 <__wrap_PendSV_Handler+0x24>)
 8005ba6:	2101      	movs	r1, #1
 8005ba8:	6001      	str	r1, [r0, #0]
 8005baa:	4770      	bx	lr
 8005bac:	2000000c 	.word	0x2000000c
 8005bb0:	08005d81 	.word	0x08005d81
 8005bb4:	20002b6c 	.word	0x20002b6c


<PendSV_Handler>:
 8005d80:	f3ef 8009 	mrs	r0, PSP
 8005d84:	4a0e      	ldr	r2, [pc, #56]	@ (8005dc0 <PendSV_Handler+0x40>)
 8005d86:	6811      	ldr	r1, [r2, #0]
 8005d88:	3824      	subs	r0, #36	@ 0x24
 8005d8a:	6008      	str	r0, [r1, #0]
 8005d8c:	4673      	mov	r3, lr
 8005d8e:	c0f8      	stmia	r0!, {r3, r4, r5, r6, r7}
 8005d90:	4644      	mov	r4, r8
 8005d92:	464d      	mov	r5, r9
 8005d94:	4656      	mov	r6, sl
 8005d96:	465f      	mov	r7, fp
 8005d98:	c0f0      	stmia	r0!, {r4, r5, r6, r7}
 8005d9a:	b672      	cpsid	i
 8005d9c:	f7ff feee 	bl	8005b7c <__wrap_vTaskSwitchContext>
 8005da0:	b662      	cpsie	i
 8005da2:	4a07      	ldr	r2, [pc, #28]	@ (8005dc0 <PendSV_Handler+0x40>)
 8005da4:	6811      	ldr	r1, [r2, #0]
 8005da6:	6808      	ldr	r0, [r1, #0]
 8005da8:	3014      	adds	r0, #20
 8005daa:	c8f0      	ldmia	r0!, {r4, r5, r6, r7}
 8005dac:	46a0      	mov	r8, r4
 8005dae:	46a9      	mov	r9, r5
 8005db0:	46b2      	mov	sl, r6
 8005db2:	46bb      	mov	fp, r7
 8005db4:	f380 8809 	msr	PSP, r0
 8005db8:	3824      	subs	r0, #36	@ 0x24
 8005dba:	c8f8      	ldmia	r0!, {r3, r4, r5, r6, r7}
 8005dbc:	4718      	bx	r3
 8005dbe:	46c0      	nop			@ (mov r8, r8)
 8005dc0:	200000e4 	.word	0x200000e4
	...


<FreeRTOS_SysTick_Handler>:
 8005bf0:	b510      	push	{r4, lr}
 8005bf2:	f7ff ff75 	bl	8005ae0 <__wrap_ulSetInterruptMask>
 8005bf6:	0004      	movs	r4, r0
 8005bf8:	f7fd f836 	bl	8002c68 <xTaskIncrementTick>
 8005bfc:	2800      	cmp	r0, #0
 8005bfe:	d003      	beq.n	8005c08 <FreeRTOS_SysTick_Handler+0x18>
 8005c00:	2280      	movs	r2, #128	@ 0x80
 8005c02:	4b03      	ldr	r3, [pc, #12]	@ (8005c10 <FreeRTOS_SysTick_Handler+0x20>)
 8005c04:	0552      	lsls	r2, r2, #21
 8005c06:	601a      	str	r2, [r3, #0]
 8005c08:	0020      	movs	r0, r4
 8005c0a:	f7ff ff6d 	bl	8005ae8 <__wrap_vClearInterruptMask>
 8005c0e:	bd10      	pop	{r4, pc}
 8005c10:	e000ed04 	.word	0xe000ed04


<xPortStartScheduler>:
 8005ccc:	4b13      	ldr	r3, [pc, #76]	@ (8005d1c <xPortStartScheduler+0x50>)
 8005cce:	b510      	push	{r4, lr}
 8005cd0:	681a      	ldr	r2, [r3, #0]
 8005cd2:	4b13      	ldr	r3, [pc, #76]	@ (8005d20 <xPortStartScheduler+0x54>)
 8005cd4:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 8005cd6:	4299      	cmp	r1, r3
 8005cd8:	d001      	beq.n	8005cde <xPortStartScheduler+0x12>
 8005cda:	f7fc fbd9 	bl	8002490 <rtos_assert>
 8005cde:	4b11      	ldr	r3, [pc, #68]	@ (8005d24 <xPortStartScheduler+0x58>)
 8005ce0:	6b92      	ldr	r2, [r2, #56]	@ 0x38
 8005ce2:	429a      	cmp	r2, r3
 8005ce4:	d1f9      	bne.n	8005cda <xPortStartScheduler+0xe>
 8005ce6:	22ff      	movs	r2, #255	@ 0xff
 8005ce8:	4b0f      	ldr	r3, [pc, #60]	@ (8005d28 <xPortStartScheduler+0x5c>)
 8005cea:	0412      	lsls	r2, r2, #16
 8005cec:	6819      	ldr	r1, [r3, #0]
 8005cee:	2400      	movs	r4, #0
 8005cf0:	430a      	orrs	r2, r1
 8005cf2:	601a      	str	r2, [r3, #0]
 8005cf4:	22ff      	movs	r2, #255	@ 0xff
 8005cf6:	6819      	ldr	r1, [r3, #0]
 8005cf8:	0612      	lsls	r2, r2, #24
 8005cfa:	430a      	orrs	r2, r1
 8005cfc:	601a      	str	r2, [r3, #0]
 8005cfe:	4b0b      	ldr	r3, [pc, #44]	@ (8005d2c <xPortStartScheduler+0x60>)
 8005d00:	601c      	str	r4, [r3, #0]
 8005d02:	f7fc fbb3 	bl	800246c <vPortSetupTimerInterrupt>
 8005d06:	4b0a      	ldr	r3, [pc, #40]	@ (8005d30 <xPortStartScheduler+0x64>)
 8005d08:	601c      	str	r4, [r3, #0]
 8005d0a:	f000 f831 	bl	8005d70 <vStartFirstTask>
 8005d0e:	f7ff ff35 	bl	8005b7c <__wrap_vTaskSwitchContext>
 8005d12:	f7ff ff51 	bl	8005bb8 <prvTaskExitError>
 8005d16:	0020      	movs	r0, r4
 8005d18:	bd10      	pop	{r4, pc}
 8005d1a:	46c0      	nop			@ (mov r8, r8)
 8005d1c:	e000ed08 	.word	0xe000ed08
 8005d20:	08005dd1 	.word	0x08005dd1
 8005d24:	08005b91 	.word	0x08005b91
 8005d28:	e000ed20 	.word	0xe000ed20
 8005d2c:	e000ed1c 	.word	0xe000ed1c
 8005d30:	20000010 	.word	0x20000010
	...

