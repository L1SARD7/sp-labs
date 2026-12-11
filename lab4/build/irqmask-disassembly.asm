<rtos_lock>:
 8005a54:	f3ef 8010 	mrs	r0, PRIMASK
 8005a58:	4a0a      	ldr	r2, [pc, #40]	@ (8005a84 <rtos_lock+0x30>)
 8005a5a:	2800      	cmp	r0, #0
 8005a5c:	d002      	beq.n	8005a64 <rtos_lock+0x10>
 8005a5e:	6813      	ldr	r3, [r2, #0]
 8005a60:	009b      	lsls	r3, r3, #2
 8005a62:	d00c      	beq.n	8005a7e <rtos_lock+0x2a>
 8005a64:	b672      	cpsid	i
 8005a66:	6813      	ldr	r3, [r2, #0]
 8005a68:	4a07      	ldr	r2, [pc, #28]	@ (8005a88 <rtos_lock+0x34>)
 8005a6a:	009b      	lsls	r3, r3, #2
 8005a6c:	089b      	lsrs	r3, r3, #2
 8005a6e:	67d3      	str	r3, [r2, #124]	@ 0x7c
 8005a70:	f3bf 8f4f 	dsb	sy
 8005a74:	f3bf 8f6f 	isb	sy
 8005a78:	07c0      	lsls	r0, r0, #31
 8005a7a:	4318      	orrs	r0, r3
 8005a7c:	4770      	bx	lr
 8005a7e:	2080      	movs	r0, #128	@ 0x80
 8005a80:	0600      	lsls	r0, r0, #24
 8005a82:	e7fb      	b.n	8005a7c <rtos_lock+0x28>
 8005a84:	e000e100 	.word	0xe000e100
 8005a88:	e000e104 	.word	0xe000e104


<rtos_unlock>:
 8005a8c:	f3bf 8f5f 	dmb	sy
 8005a90:	2380      	movs	r3, #128	@ 0x80
 8005a92:	061b      	lsls	r3, r3, #24
 8005a94:	4298      	cmp	r0, r3
 8005a96:	d01d      	beq.n	8005ad4 <rtos_unlock+0x48>
 8005a98:	4a0f      	ldr	r2, [pc, #60]	@ (8005ad8 <rtos_unlock+0x4c>)
 8005a9a:	0083      	lsls	r3, r0, #2
 8005a9c:	089b      	lsrs	r3, r3, #2
 8005a9e:	6013      	str	r3, [r2, #0]
 8005aa0:	0fc3      	lsrs	r3, r0, #31
 8005aa2:	f383 8810 	msr	PRIMASK, r3
 8005aa6:	f3bf 8f4f 	dsb	sy
 8005aaa:	f3bf 8f6f 	isb	sy
 8005aae:	2800      	cmp	r0, #0
 8005ab0:	db10      	blt.n	8005ad4 <rtos_unlock+0x48>
 8005ab2:	4b0a      	ldr	r3, [pc, #40]	@ (8005adc <rtos_unlock+0x50>)
 8005ab4:	681a      	ldr	r2, [r3, #0]
 8005ab6:	2a00      	cmp	r2, #0
 8005ab8:	d10c      	bne.n	8005ad4 <rtos_unlock+0x48>
 8005aba:	4b09      	ldr	r3, [pc, #36]	@ (8005ae0 <rtos_unlock+0x54>)
 8005abc:	6819      	ldr	r1, [r3, #0]
 8005abe:	2900      	cmp	r1, #0
 8005ac0:	d008      	beq.n	8005ad4 <rtos_unlock+0x48>
 8005ac2:	601a      	str	r2, [r3, #0]
 8005ac4:	2280      	movs	r2, #128	@ 0x80
 8005ac6:	4b07      	ldr	r3, [pc, #28]	@ (8005ae4 <rtos_unlock+0x58>)
 8005ac8:	0552      	lsls	r2, r2, #21
 8005aca:	605a      	str	r2, [r3, #4]
 8005acc:	f3bf 8f4f 	dsb	sy
 8005ad0:	f3bf 8f6f 	isb	sy
 8005ad4:	4770      	bx	lr
 8005ad6:	46c0      	nop			@ (mov r8, r8)
 8005ad8:	e000e100 	.word	0xe000e100
 8005adc:	2000000c 	.word	0x2000000c
 8005ae0:	20002b6c 	.word	0x20002b6c
 8005ae4:	e000ed00 	.word	0xe000ed00


<__wrap_vPortEnterCritical>:
 8005af8:	b510      	push	{r4, lr}
 8005afa:	f7ff ffab 	bl	8005a54 <rtos_lock>
 8005afe:	4a08      	ldr	r2, [pc, #32]	@ (8005b20 <__wrap_vPortEnterCritical+0x28>)
 8005b00:	0080      	lsls	r0, r0, #2
 8005b02:	6813      	ldr	r3, [r2, #0]
 8005b04:	0880      	lsrs	r0, r0, #2
 8005b06:	4303      	orrs	r3, r0
 8005b08:	6013      	str	r3, [r2, #0]
 8005b0a:	4b06      	ldr	r3, [pc, #24]	@ (8005b24 <__wrap_vPortEnterCritical+0x2c>)
 8005b0c:	681a      	ldr	r2, [r3, #0]
 8005b0e:	3201      	adds	r2, #1
 8005b10:	601a      	str	r2, [r3, #0]
 8005b12:	f3bf 8f5f 	dmb	sy
 8005b16:	681b      	ldr	r3, [r3, #0]
 8005b18:	2b00      	cmp	r3, #0
 8005b1a:	da00      	bge.n	8005b1e <__wrap_vPortEnterCritical+0x26>
 8005b1c:	b662      	cpsie	i
 8005b1e:	bd10      	pop	{r4, pc}
 8005b20:	20002b68 	.word	0x20002b68
 8005b24:	2000000c 	.word	0x2000000c


<__wrap_vPortExitCritical>:
 8005b28:	4a08      	ldr	r2, [pc, #32]	@ (8005b4c <__wrap_vPortExitCritical+0x24>)
 8005b2a:	b510      	push	{r4, lr}
 8005b2c:	6813      	ldr	r3, [r2, #0]
 8005b2e:	2b00      	cmp	r3, #0
 8005b30:	d101      	bne.n	8005b36 <__wrap_vPortExitCritical+0xe>
 8005b32:	f7fc fcab 	bl	800248c <rtos_assert>
 8005b36:	6813      	ldr	r3, [r2, #0]
 8005b38:	3b01      	subs	r3, #1
 8005b3a:	6013      	str	r3, [r2, #0]
 8005b3c:	2b00      	cmp	r3, #0
 8005b3e:	d104      	bne.n	8005b4a <__wrap_vPortExitCritical+0x22>
 8005b40:	4a03      	ldr	r2, [pc, #12]	@ (8005b50 <__wrap_vPortExitCritical+0x28>)
 8005b42:	6810      	ldr	r0, [r2, #0]
 8005b44:	6013      	str	r3, [r2, #0]
 8005b46:	f7ff ffa1 	bl	8005a8c <rtos_unlock>
 8005b4a:	bd10      	pop	{r4, pc}
 8005b4c:	2000000c 	.word	0x2000000c
 8005b50:	20002b68 	.word	0x20002b68


<rtos_mask_start>:
 8005b54:	b510      	push	{r4, lr}
 8005b56:	f7ff ff7d 	bl	8005a54 <rtos_lock>
 8005b5a:	4b07      	ldr	r3, [pc, #28]	@ (8005b78 <rtos_mask_start+0x24>)
 8005b5c:	4a07      	ldr	r2, [pc, #28]	@ (8005b7c <rtos_mask_start+0x28>)
 8005b5e:	6819      	ldr	r1, [r3, #0]
 8005b60:	4291      	cmp	r1, r2
 8005b62:	d001      	beq.n	8005b68 <rtos_mask_start+0x14>
 8005b64:	f7fc fc92 	bl	800248c <rtos_assert>
 8005b68:	2200      	movs	r2, #0
 8005b6a:	4905      	ldr	r1, [pc, #20]	@ (8005b80 <rtos_mask_start+0x2c>)
 8005b6c:	601a      	str	r2, [r3, #0]
 8005b6e:	6808      	ldr	r0, [r1, #0]
 8005b70:	600a      	str	r2, [r1, #0]
 8005b72:	f7ff ff8b 	bl	8005a8c <rtos_unlock>
 8005b76:	bd10      	pop	{r4, pc}
 8005b78:	2000000c 	.word	0x2000000c
 8005b7c:	aaaaaaaa 	.word	0xaaaaaaaa
 8005b80:	20002b68 	.word	0x20002b68


<__wrap_vTaskSwitchContext>:
 8005b84:	b510      	push	{r4, lr}
 8005b86:	f7ff ff65 	bl	8005a54 <rtos_lock>
 8005b8a:	0004      	movs	r4, r0
 8005b8c:	f7fe fe7e 	bl	800488c <vTaskSwitchContext>
 8005b90:	0020      	movs	r0, r4
 8005b92:	f7ff ff7b 	bl	8005a8c <rtos_unlock>
 8005b96:	bd10      	pop	{r4, pc}


<__wrap_PendSV_Handler>:
 8005b98:	f3ef 8010 	mrs	r0, PRIMASK
 8005b9c:	2800      	cmp	r0, #0
 8005b9e:	d105      	bne.n	8005bac <__wrap_PendSV_Handler+0x14>
 8005ba0:	4804      	ldr	r0, [pc, #16]	@ (8005bb4 <__wrap_PendSV_Handler+0x1c>)
 8005ba2:	6800      	ldr	r0, [r0, #0]
 8005ba4:	2800      	cmp	r0, #0
 8005ba6:	d101      	bne.n	8005bac <__wrap_PendSV_Handler+0x14>
 8005ba8:	4803      	ldr	r0, [pc, #12]	@ (8005bb8 <__wrap_PendSV_Handler+0x20>)
 8005baa:	4700      	bx	r0
 8005bac:	4803      	ldr	r0, [pc, #12]	@ (8005bbc <__wrap_PendSV_Handler+0x24>)
 8005bae:	2101      	movs	r1, #1
 8005bb0:	6001      	str	r1, [r0, #0]
 8005bb2:	4770      	bx	lr
 8005bb4:	2000000c 	.word	0x2000000c
 8005bb8:	08005d81 	.word	0x08005d81
 8005bbc:	20002b6c 	.word	0x20002b6c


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
 8005d9c:	f7ff fef2 	bl	8005b84 <__wrap_vTaskSwitchContext>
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
 8005bf8:	b510      	push	{r4, lr}
 8005bfa:	f7ff ff75 	bl	8005ae8 <__wrap_ulSetInterruptMask>
 8005bfe:	0004      	movs	r4, r0
 8005c00:	f7fd f830 	bl	8002c64 <xTaskIncrementTick>
 8005c04:	2800      	cmp	r0, #0
 8005c06:	d003      	beq.n	8005c10 <FreeRTOS_SysTick_Handler+0x18>
 8005c08:	2280      	movs	r2, #128	@ 0x80
 8005c0a:	4b03      	ldr	r3, [pc, #12]	@ (8005c18 <FreeRTOS_SysTick_Handler+0x20>)
 8005c0c:	0552      	lsls	r2, r2, #21
 8005c0e:	601a      	str	r2, [r3, #0]
 8005c10:	0020      	movs	r0, r4
 8005c12:	f7ff ff6d 	bl	8005af0 <__wrap_vClearInterruptMask>
 8005c16:	bd10      	pop	{r4, pc}
 8005c18:	e000ed04 	.word	0xe000ed04


<xPortStartScheduler>:
 8005cd4:	4b13      	ldr	r3, [pc, #76]	@ (8005d24 <xPortStartScheduler+0x50>)
 8005cd6:	b510      	push	{r4, lr}
 8005cd8:	681a      	ldr	r2, [r3, #0]
 8005cda:	4b13      	ldr	r3, [pc, #76]	@ (8005d28 <xPortStartScheduler+0x54>)
 8005cdc:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 8005cde:	4299      	cmp	r1, r3
 8005ce0:	d001      	beq.n	8005ce6 <xPortStartScheduler+0x12>
 8005ce2:	f7fc fbd3 	bl	800248c <rtos_assert>
 8005ce6:	4b11      	ldr	r3, [pc, #68]	@ (8005d2c <xPortStartScheduler+0x58>)
 8005ce8:	6b92      	ldr	r2, [r2, #56]	@ 0x38
 8005cea:	429a      	cmp	r2, r3
 8005cec:	d1f9      	bne.n	8005ce2 <xPortStartScheduler+0xe>
 8005cee:	22ff      	movs	r2, #255	@ 0xff
 8005cf0:	4b0f      	ldr	r3, [pc, #60]	@ (8005d30 <xPortStartScheduler+0x5c>)
 8005cf2:	0412      	lsls	r2, r2, #16
 8005cf4:	6819      	ldr	r1, [r3, #0]
 8005cf6:	2400      	movs	r4, #0
 8005cf8:	430a      	orrs	r2, r1
 8005cfa:	601a      	str	r2, [r3, #0]
 8005cfc:	22ff      	movs	r2, #255	@ 0xff
 8005cfe:	6819      	ldr	r1, [r3, #0]
 8005d00:	0612      	lsls	r2, r2, #24
 8005d02:	430a      	orrs	r2, r1
 8005d04:	601a      	str	r2, [r3, #0]
 8005d06:	4b0b      	ldr	r3, [pc, #44]	@ (8005d34 <xPortStartScheduler+0x60>)
 8005d08:	601c      	str	r4, [r3, #0]
 8005d0a:	f7fc fbad 	bl	8002468 <vPortSetupTimerInterrupt>
 8005d0e:	4b0a      	ldr	r3, [pc, #40]	@ (8005d38 <xPortStartScheduler+0x64>)
 8005d10:	601c      	str	r4, [r3, #0]
 8005d12:	f000 f82d 	bl	8005d70 <vStartFirstTask>
 8005d16:	f7ff ff35 	bl	8005b84 <__wrap_vTaskSwitchContext>
 8005d1a:	f7ff ff51 	bl	8005bc0 <prvTaskExitError>
 8005d1e:	0020      	movs	r0, r4
 8005d20:	bd10      	pop	{r4, pc}
 8005d22:	46c0      	nop			@ (mov r8, r8)
 8005d24:	e000ed08 	.word	0xe000ed08
 8005d28:	08005dd1 	.word	0x08005dd1
 8005d2c:	08005b99 	.word	0x08005b99
 8005d30:	e000ed20 	.word	0xe000ed20
 8005d34:	e000ed1c 	.word	0xe000ed1c
 8005d38:	20000010 	.word	0x20000010
 8005d3c:	00000000 	.word	0x00000000

