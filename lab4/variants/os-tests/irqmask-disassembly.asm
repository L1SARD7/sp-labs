<rtos_lock>:
 8004268:	f3ef 8010 	mrs	r0, PRIMASK
 800426c:	4a0a      	ldr	r2, [pc, #40]	@ (8004298 <rtos_lock+0x30>)
 800426e:	2800      	cmp	r0, #0
 8004270:	d002      	beq.n	8004278 <rtos_lock+0x10>
 8004272:	6813      	ldr	r3, [r2, #0]
 8004274:	009b      	lsls	r3, r3, #2
 8004276:	d00c      	beq.n	8004292 <rtos_lock+0x2a>
 8004278:	b672      	cpsid	i
 800427a:	6813      	ldr	r3, [r2, #0]
 800427c:	4a07      	ldr	r2, [pc, #28]	@ (800429c <rtos_lock+0x34>)
 800427e:	009b      	lsls	r3, r3, #2
 8004280:	089b      	lsrs	r3, r3, #2
 8004282:	67d3      	str	r3, [r2, #124]	@ 0x7c
 8004284:	f3bf 8f4f 	dsb	sy
 8004288:	f3bf 8f6f 	isb	sy
 800428c:	07c0      	lsls	r0, r0, #31
 800428e:	4318      	orrs	r0, r3
 8004290:	4770      	bx	lr
 8004292:	2080      	movs	r0, #128	@ 0x80
 8004294:	0600      	lsls	r0, r0, #24
 8004296:	e7fb      	b.n	8004290 <rtos_lock+0x28>
 8004298:	e000e100 	.word	0xe000e100
 800429c:	e000e104 	.word	0xe000e104


<rtos_unlock>:
 80042a0:	f3bf 8f5f 	dmb	sy
 80042a4:	2380      	movs	r3, #128	@ 0x80
 80042a6:	061b      	lsls	r3, r3, #24
 80042a8:	4298      	cmp	r0, r3
 80042aa:	d01d      	beq.n	80042e8 <rtos_unlock+0x48>
 80042ac:	4a0f      	ldr	r2, [pc, #60]	@ (80042ec <rtos_unlock+0x4c>)
 80042ae:	0083      	lsls	r3, r0, #2
 80042b0:	089b      	lsrs	r3, r3, #2
 80042b2:	6013      	str	r3, [r2, #0]
 80042b4:	0fc3      	lsrs	r3, r0, #31
 80042b6:	f383 8810 	msr	PRIMASK, r3
 80042ba:	f3bf 8f4f 	dsb	sy
 80042be:	f3bf 8f6f 	isb	sy
 80042c2:	2800      	cmp	r0, #0
 80042c4:	db10      	blt.n	80042e8 <rtos_unlock+0x48>
 80042c6:	4b0a      	ldr	r3, [pc, #40]	@ (80042f0 <rtos_unlock+0x50>)
 80042c8:	681a      	ldr	r2, [r3, #0]
 80042ca:	2a00      	cmp	r2, #0
 80042cc:	d10c      	bne.n	80042e8 <rtos_unlock+0x48>
 80042ce:	4b09      	ldr	r3, [pc, #36]	@ (80042f4 <rtos_unlock+0x54>)
 80042d0:	6819      	ldr	r1, [r3, #0]
 80042d2:	2900      	cmp	r1, #0
 80042d4:	d008      	beq.n	80042e8 <rtos_unlock+0x48>
 80042d6:	601a      	str	r2, [r3, #0]
 80042d8:	2280      	movs	r2, #128	@ 0x80
 80042da:	4b07      	ldr	r3, [pc, #28]	@ (80042f8 <rtos_unlock+0x58>)
 80042dc:	0552      	lsls	r2, r2, #21
 80042de:	605a      	str	r2, [r3, #4]
 80042e0:	f3bf 8f4f 	dsb	sy
 80042e4:	f3bf 8f6f 	isb	sy
 80042e8:	4770      	bx	lr
 80042ea:	46c0      	nop			@ (mov r8, r8)
 80042ec:	e000e100 	.word	0xe000e100
 80042f0:	2000000c 	.word	0x2000000c
 80042f4:	20002b34 	.word	0x20002b34
 80042f8:	e000ed00 	.word	0xe000ed00


<__wrap_vPortEnterCritical>:
 800430c:	b510      	push	{r4, lr}
 800430e:	f7ff ffab 	bl	8004268 <rtos_lock>
 8004312:	4a08      	ldr	r2, [pc, #32]	@ (8004334 <__wrap_vPortEnterCritical+0x28>)
 8004314:	0080      	lsls	r0, r0, #2
 8004316:	6813      	ldr	r3, [r2, #0]
 8004318:	0880      	lsrs	r0, r0, #2
 800431a:	4303      	orrs	r3, r0
 800431c:	6013      	str	r3, [r2, #0]
 800431e:	4b06      	ldr	r3, [pc, #24]	@ (8004338 <__wrap_vPortEnterCritical+0x2c>)
 8004320:	681a      	ldr	r2, [r3, #0]
 8004322:	3201      	adds	r2, #1
 8004324:	601a      	str	r2, [r3, #0]
 8004326:	f3bf 8f5f 	dmb	sy
 800432a:	681b      	ldr	r3, [r3, #0]
 800432c:	2b00      	cmp	r3, #0
 800432e:	da00      	bge.n	8004332 <__wrap_vPortEnterCritical+0x26>
 8004330:	b662      	cpsie	i
 8004332:	bd10      	pop	{r4, pc}
 8004334:	20002b30 	.word	0x20002b30
 8004338:	2000000c 	.word	0x2000000c


<__wrap_vPortExitCritical>:
 800433c:	4a08      	ldr	r2, [pc, #32]	@ (8004360 <__wrap_vPortExitCritical+0x24>)
 800433e:	b510      	push	{r4, lr}
 8004340:	6813      	ldr	r3, [r2, #0]
 8004342:	2b00      	cmp	r3, #0
 8004344:	d101      	bne.n	800434a <__wrap_vPortExitCritical+0xe>
 8004346:	f7fc ffb5 	bl	80012b4 <rtos_assert>
 800434a:	6813      	ldr	r3, [r2, #0]
 800434c:	3b01      	subs	r3, #1
 800434e:	6013      	str	r3, [r2, #0]
 8004350:	2b00      	cmp	r3, #0
 8004352:	d104      	bne.n	800435e <__wrap_vPortExitCritical+0x22>
 8004354:	4a03      	ldr	r2, [pc, #12]	@ (8004364 <__wrap_vPortExitCritical+0x28>)
 8004356:	6810      	ldr	r0, [r2, #0]
 8004358:	6013      	str	r3, [r2, #0]
 800435a:	f7ff ffa1 	bl	80042a0 <rtos_unlock>
 800435e:	bd10      	pop	{r4, pc}
 8004360:	2000000c 	.word	0x2000000c
 8004364:	20002b30 	.word	0x20002b30


<rtos_mask_start>:
 8004368:	b510      	push	{r4, lr}
 800436a:	f7ff ff7d 	bl	8004268 <rtos_lock>
 800436e:	4b07      	ldr	r3, [pc, #28]	@ (800438c <rtos_mask_start+0x24>)
 8004370:	4a07      	ldr	r2, [pc, #28]	@ (8004390 <rtos_mask_start+0x28>)
 8004372:	6819      	ldr	r1, [r3, #0]
 8004374:	4291      	cmp	r1, r2
 8004376:	d001      	beq.n	800437c <rtos_mask_start+0x14>
 8004378:	f7fc ff9c 	bl	80012b4 <rtos_assert>
 800437c:	2200      	movs	r2, #0
 800437e:	4905      	ldr	r1, [pc, #20]	@ (8004394 <rtos_mask_start+0x2c>)
 8004380:	601a      	str	r2, [r3, #0]
 8004382:	6808      	ldr	r0, [r1, #0]
 8004384:	600a      	str	r2, [r1, #0]
 8004386:	f7ff ff8b 	bl	80042a0 <rtos_unlock>
 800438a:	bd10      	pop	{r4, pc}
 800438c:	2000000c 	.word	0x2000000c
 8004390:	aaaaaaaa 	.word	0xaaaaaaaa
 8004394:	20002b30 	.word	0x20002b30


<__wrap_vTaskSwitchContext>:
 8004398:	b510      	push	{r4, lr}
 800439a:	f7ff ff65 	bl	8004268 <rtos_lock>
 800439e:	0004      	movs	r4, r0
 80043a0:	f7fe ff78 	bl	8003294 <vTaskSwitchContext>
 80043a4:	0020      	movs	r0, r4
 80043a6:	f7ff ff7b 	bl	80042a0 <rtos_unlock>
 80043aa:	bd10      	pop	{r4, pc}


<__wrap_PendSV_Handler>:
 80043ac:	f3ef 8010 	mrs	r0, PRIMASK
 80043b0:	2800      	cmp	r0, #0
 80043b2:	d105      	bne.n	80043c0 <__wrap_PendSV_Handler+0x14>
 80043b4:	4804      	ldr	r0, [pc, #16]	@ (80043c8 <__wrap_PendSV_Handler+0x1c>)
 80043b6:	6800      	ldr	r0, [r0, #0]
 80043b8:	2800      	cmp	r0, #0
 80043ba:	d101      	bne.n	80043c0 <__wrap_PendSV_Handler+0x14>
 80043bc:	4803      	ldr	r0, [pc, #12]	@ (80043cc <__wrap_PendSV_Handler+0x20>)
 80043be:	4700      	bx	r0
 80043c0:	4803      	ldr	r0, [pc, #12]	@ (80043d0 <__wrap_PendSV_Handler+0x24>)
 80043c2:	2101      	movs	r1, #1
 80043c4:	6001      	str	r1, [r0, #0]
 80043c6:	4770      	bx	lr
 80043c8:	2000000c 	.word	0x2000000c
 80043cc:	08004591 	.word	0x08004591
 80043d0:	20002b34 	.word	0x20002b34


<PendSV_Handler>:
 8004590:	f3ef 8009 	mrs	r0, PSP
 8004594:	4a0e      	ldr	r2, [pc, #56]	@ (80045d0 <PendSV_Handler+0x40>)
 8004596:	6811      	ldr	r1, [r2, #0]
 8004598:	3824      	subs	r0, #36	@ 0x24
 800459a:	6008      	str	r0, [r1, #0]
 800459c:	4673      	mov	r3, lr
 800459e:	c0f8      	stmia	r0!, {r3, r4, r5, r6, r7}
 80045a0:	4644      	mov	r4, r8
 80045a2:	464d      	mov	r5, r9
 80045a4:	4656      	mov	r6, sl
 80045a6:	465f      	mov	r7, fp
 80045a8:	c0f0      	stmia	r0!, {r4, r5, r6, r7}
 80045aa:	b672      	cpsid	i
 80045ac:	f7ff fef4 	bl	8004398 <__wrap_vTaskSwitchContext>
 80045b0:	b662      	cpsie	i
 80045b2:	4a07      	ldr	r2, [pc, #28]	@ (80045d0 <PendSV_Handler+0x40>)
 80045b4:	6811      	ldr	r1, [r2, #0]
 80045b6:	6808      	ldr	r0, [r1, #0]
 80045b8:	3014      	adds	r0, #20
 80045ba:	c8f0      	ldmia	r0!, {r4, r5, r6, r7}
 80045bc:	46a0      	mov	r8, r4
 80045be:	46a9      	mov	r9, r5
 80045c0:	46b2      	mov	sl, r6
 80045c2:	46bb      	mov	fp, r7
 80045c4:	f380 8809 	msr	PSP, r0
 80045c8:	3824      	subs	r0, #36	@ 0x24
 80045ca:	c8f8      	ldmia	r0!, {r3, r4, r5, r6, r7}
 80045cc:	4718      	bx	r3
 80045ce:	46c0      	nop			@ (mov r8, r8)
 80045d0:	200000e4 	.word	0x200000e4
	...


<FreeRTOS_SysTick_Handler>:
 800440c:	b510      	push	{r4, lr}
 800440e:	f7ff ff75 	bl	80042fc <__wrap_ulSetInterruptMask>
 8004412:	0004      	movs	r4, r0
 8004414:	f7fd fb9a 	bl	8001b4c <xTaskIncrementTick>
 8004418:	2800      	cmp	r0, #0
 800441a:	d003      	beq.n	8004424 <FreeRTOS_SysTick_Handler+0x18>
 800441c:	2280      	movs	r2, #128	@ 0x80
 800441e:	4b03      	ldr	r3, [pc, #12]	@ (800442c <FreeRTOS_SysTick_Handler+0x20>)
 8004420:	0552      	lsls	r2, r2, #21
 8004422:	601a      	str	r2, [r3, #0]
 8004424:	0020      	movs	r0, r4
 8004426:	f7ff ff6d 	bl	8004304 <__wrap_vClearInterruptMask>
 800442a:	bd10      	pop	{r4, pc}
 800442c:	e000ed04 	.word	0xe000ed04


<xPortStartScheduler>:
 80044e8:	4b13      	ldr	r3, [pc, #76]	@ (8004538 <xPortStartScheduler+0x50>)
 80044ea:	b510      	push	{r4, lr}
 80044ec:	681a      	ldr	r2, [r3, #0]
 80044ee:	4b13      	ldr	r3, [pc, #76]	@ (800453c <xPortStartScheduler+0x54>)
 80044f0:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 80044f2:	4299      	cmp	r1, r3
 80044f4:	d001      	beq.n	80044fa <xPortStartScheduler+0x12>
 80044f6:	f7fc fedd 	bl	80012b4 <rtos_assert>
 80044fa:	4b11      	ldr	r3, [pc, #68]	@ (8004540 <xPortStartScheduler+0x58>)
 80044fc:	6b92      	ldr	r2, [r2, #56]	@ 0x38
 80044fe:	429a      	cmp	r2, r3
 8004500:	d1f9      	bne.n	80044f6 <xPortStartScheduler+0xe>
 8004502:	22ff      	movs	r2, #255	@ 0xff
 8004504:	4b0f      	ldr	r3, [pc, #60]	@ (8004544 <xPortStartScheduler+0x5c>)
 8004506:	0412      	lsls	r2, r2, #16
 8004508:	6819      	ldr	r1, [r3, #0]
 800450a:	2400      	movs	r4, #0
 800450c:	430a      	orrs	r2, r1
 800450e:	601a      	str	r2, [r3, #0]
 8004510:	22ff      	movs	r2, #255	@ 0xff
 8004512:	6819      	ldr	r1, [r3, #0]
 8004514:	0612      	lsls	r2, r2, #24
 8004516:	430a      	orrs	r2, r1
 8004518:	601a      	str	r2, [r3, #0]
 800451a:	4b0b      	ldr	r3, [pc, #44]	@ (8004548 <xPortStartScheduler+0x60>)
 800451c:	601c      	str	r4, [r3, #0]
 800451e:	f7fc feb7 	bl	8001290 <vPortSetupTimerInterrupt>
 8004522:	4b0a      	ldr	r3, [pc, #40]	@ (800454c <xPortStartScheduler+0x64>)
 8004524:	601c      	str	r4, [r3, #0]
 8004526:	f000 f82b 	bl	8004580 <vStartFirstTask>
 800452a:	f7ff ff35 	bl	8004398 <__wrap_vTaskSwitchContext>
 800452e:	f7ff ff51 	bl	80043d4 <prvTaskExitError>
 8004532:	0020      	movs	r0, r4
 8004534:	bd10      	pop	{r4, pc}
 8004536:	46c0      	nop			@ (mov r8, r8)
 8004538:	e000ed08 	.word	0xe000ed08
 800453c:	080045e1 	.word	0x080045e1
 8004540:	080043ad 	.word	0x080043ad
 8004544:	e000ed20 	.word	0xe000ed20
 8004548:	e000ed1c 	.word	0xe000ed1c
 800454c:	20000010 	.word	0x20000010

