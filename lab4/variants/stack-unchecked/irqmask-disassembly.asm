<rtos_lock>:
 8003268:	f3ef 8010 	mrs	r0, PRIMASK
 800326c:	4a0a      	ldr	r2, [pc, #40]	@ (8003298 <rtos_lock+0x30>)
 800326e:	2800      	cmp	r0, #0
 8003270:	d002      	beq.n	8003278 <rtos_lock+0x10>
 8003272:	6813      	ldr	r3, [r2, #0]
 8003274:	009b      	lsls	r3, r3, #2
 8003276:	d00c      	beq.n	8003292 <rtos_lock+0x2a>
 8003278:	b672      	cpsid	i
 800327a:	6813      	ldr	r3, [r2, #0]
 800327c:	4a07      	ldr	r2, [pc, #28]	@ (800329c <rtos_lock+0x34>)
 800327e:	009b      	lsls	r3, r3, #2
 8003280:	089b      	lsrs	r3, r3, #2
 8003282:	67d3      	str	r3, [r2, #124]	@ 0x7c
 8003284:	f3bf 8f4f 	dsb	sy
 8003288:	f3bf 8f6f 	isb	sy
 800328c:	07c0      	lsls	r0, r0, #31
 800328e:	4318      	orrs	r0, r3
 8003290:	4770      	bx	lr
 8003292:	2080      	movs	r0, #128	@ 0x80
 8003294:	0600      	lsls	r0, r0, #24
 8003296:	e7fb      	b.n	8003290 <rtos_lock+0x28>
 8003298:	e000e100 	.word	0xe000e100
 800329c:	e000e104 	.word	0xe000e104


<rtos_unlock>:
 80032a0:	f3bf 8f5f 	dmb	sy
 80032a4:	2380      	movs	r3, #128	@ 0x80
 80032a6:	061b      	lsls	r3, r3, #24
 80032a8:	4298      	cmp	r0, r3
 80032aa:	d01d      	beq.n	80032e8 <rtos_unlock+0x48>
 80032ac:	4a0f      	ldr	r2, [pc, #60]	@ (80032ec <rtos_unlock+0x4c>)
 80032ae:	0083      	lsls	r3, r0, #2
 80032b0:	089b      	lsrs	r3, r3, #2
 80032b2:	6013      	str	r3, [r2, #0]
 80032b4:	0fc3      	lsrs	r3, r0, #31
 80032b6:	f383 8810 	msr	PRIMASK, r3
 80032ba:	f3bf 8f4f 	dsb	sy
 80032be:	f3bf 8f6f 	isb	sy
 80032c2:	2800      	cmp	r0, #0
 80032c4:	db10      	blt.n	80032e8 <rtos_unlock+0x48>
 80032c6:	4b0a      	ldr	r3, [pc, #40]	@ (80032f0 <rtos_unlock+0x50>)
 80032c8:	681a      	ldr	r2, [r3, #0]
 80032ca:	2a00      	cmp	r2, #0
 80032cc:	d10c      	bne.n	80032e8 <rtos_unlock+0x48>
 80032ce:	4b09      	ldr	r3, [pc, #36]	@ (80032f4 <rtos_unlock+0x54>)
 80032d0:	6819      	ldr	r1, [r3, #0]
 80032d2:	2900      	cmp	r1, #0
 80032d4:	d008      	beq.n	80032e8 <rtos_unlock+0x48>
 80032d6:	601a      	str	r2, [r3, #0]
 80032d8:	2280      	movs	r2, #128	@ 0x80
 80032da:	4b07      	ldr	r3, [pc, #28]	@ (80032f8 <rtos_unlock+0x58>)
 80032dc:	0552      	lsls	r2, r2, #21
 80032de:	605a      	str	r2, [r3, #4]
 80032e0:	f3bf 8f4f 	dsb	sy
 80032e4:	f3bf 8f6f 	isb	sy
 80032e8:	4770      	bx	lr
 80032ea:	46c0      	nop			@ (mov r8, r8)
 80032ec:	e000e100 	.word	0xe000e100
 80032f0:	2000000c 	.word	0x2000000c
 80032f4:	20002474 	.word	0x20002474
 80032f8:	e000ed00 	.word	0xe000ed00


<__wrap_vPortEnterCritical>:
 800330c:	b510      	push	{r4, lr}
 800330e:	f7ff ffab 	bl	8003268 <rtos_lock>
 8003312:	4a08      	ldr	r2, [pc, #32]	@ (8003334 <__wrap_vPortEnterCritical+0x28>)
 8003314:	0080      	lsls	r0, r0, #2
 8003316:	6813      	ldr	r3, [r2, #0]
 8003318:	0880      	lsrs	r0, r0, #2
 800331a:	4303      	orrs	r3, r0
 800331c:	6013      	str	r3, [r2, #0]
 800331e:	4b06      	ldr	r3, [pc, #24]	@ (8003338 <__wrap_vPortEnterCritical+0x2c>)
 8003320:	681a      	ldr	r2, [r3, #0]
 8003322:	3201      	adds	r2, #1
 8003324:	601a      	str	r2, [r3, #0]
 8003326:	f3bf 8f5f 	dmb	sy
 800332a:	681b      	ldr	r3, [r3, #0]
 800332c:	2b00      	cmp	r3, #0
 800332e:	da00      	bge.n	8003332 <__wrap_vPortEnterCritical+0x26>
 8003330:	b662      	cpsie	i
 8003332:	bd10      	pop	{r4, pc}
 8003334:	20002470 	.word	0x20002470
 8003338:	2000000c 	.word	0x2000000c


<__wrap_vPortExitCritical>:
 800333c:	4a08      	ldr	r2, [pc, #32]	@ (8003360 <__wrap_vPortExitCritical+0x24>)
 800333e:	b510      	push	{r4, lr}
 8003340:	6813      	ldr	r3, [r2, #0]
 8003342:	2b00      	cmp	r3, #0
 8003344:	d101      	bne.n	800334a <__wrap_vPortExitCritical+0xe>
 8003346:	f7fd feef 	bl	8001128 <rtos_assert>
 800334a:	6813      	ldr	r3, [r2, #0]
 800334c:	3b01      	subs	r3, #1
 800334e:	6013      	str	r3, [r2, #0]
 8003350:	2b00      	cmp	r3, #0
 8003352:	d104      	bne.n	800335e <__wrap_vPortExitCritical+0x22>
 8003354:	4a03      	ldr	r2, [pc, #12]	@ (8003364 <__wrap_vPortExitCritical+0x28>)
 8003356:	6810      	ldr	r0, [r2, #0]
 8003358:	6013      	str	r3, [r2, #0]
 800335a:	f7ff ffa1 	bl	80032a0 <rtos_unlock>
 800335e:	bd10      	pop	{r4, pc}
 8003360:	2000000c 	.word	0x2000000c
 8003364:	20002470 	.word	0x20002470


<rtos_mask_start>:
 8003368:	b510      	push	{r4, lr}
 800336a:	f7ff ff7d 	bl	8003268 <rtos_lock>
 800336e:	4b07      	ldr	r3, [pc, #28]	@ (800338c <rtos_mask_start+0x24>)
 8003370:	4a07      	ldr	r2, [pc, #28]	@ (8003390 <rtos_mask_start+0x28>)
 8003372:	6819      	ldr	r1, [r3, #0]
 8003374:	4291      	cmp	r1, r2
 8003376:	d001      	beq.n	800337c <rtos_mask_start+0x14>
 8003378:	f7fd fed6 	bl	8001128 <rtos_assert>
 800337c:	2200      	movs	r2, #0
 800337e:	4905      	ldr	r1, [pc, #20]	@ (8003394 <rtos_mask_start+0x2c>)
 8003380:	601a      	str	r2, [r3, #0]
 8003382:	6808      	ldr	r0, [r1, #0]
 8003384:	600a      	str	r2, [r1, #0]
 8003386:	f7ff ff8b 	bl	80032a0 <rtos_unlock>
 800338a:	bd10      	pop	{r4, pc}
 800338c:	2000000c 	.word	0x2000000c
 8003390:	aaaaaaaa 	.word	0xaaaaaaaa
 8003394:	20002470 	.word	0x20002470


<__wrap_vTaskSwitchContext>:
 8003398:	b510      	push	{r4, lr}
 800339a:	f7ff ff65 	bl	8003268 <rtos_lock>
 800339e:	0004      	movs	r4, r0
 80033a0:	f7fe fd88 	bl	8001eb4 <vTaskSwitchContext>
 80033a4:	0020      	movs	r0, r4
 80033a6:	f7ff ff7b 	bl	80032a0 <rtos_unlock>
 80033aa:	bd10      	pop	{r4, pc}


<__wrap_PendSV_Handler>:
 80033ac:	f3ef 8010 	mrs	r0, PRIMASK
 80033b0:	2800      	cmp	r0, #0
 80033b2:	d105      	bne.n	80033c0 <__wrap_PendSV_Handler+0x14>
 80033b4:	4804      	ldr	r0, [pc, #16]	@ (80033c8 <__wrap_PendSV_Handler+0x1c>)
 80033b6:	6800      	ldr	r0, [r0, #0]
 80033b8:	2800      	cmp	r0, #0
 80033ba:	d101      	bne.n	80033c0 <__wrap_PendSV_Handler+0x14>
 80033bc:	4803      	ldr	r0, [pc, #12]	@ (80033cc <__wrap_PendSV_Handler+0x20>)
 80033be:	4700      	bx	r0
 80033c0:	4803      	ldr	r0, [pc, #12]	@ (80033d0 <__wrap_PendSV_Handler+0x24>)
 80033c2:	2101      	movs	r1, #1
 80033c4:	6001      	str	r1, [r0, #0]
 80033c6:	4770      	bx	lr
 80033c8:	2000000c 	.word	0x2000000c
 80033cc:	08003591 	.word	0x08003591
 80033d0:	20002474 	.word	0x20002474


<PendSV_Handler>:
 8003590:	f3ef 8009 	mrs	r0, PSP
 8003594:	4a0e      	ldr	r2, [pc, #56]	@ (80035d0 <PendSV_Handler+0x40>)
 8003596:	6811      	ldr	r1, [r2, #0]
 8003598:	3824      	subs	r0, #36	@ 0x24
 800359a:	6008      	str	r0, [r1, #0]
 800359c:	4673      	mov	r3, lr
 800359e:	c0f8      	stmia	r0!, {r3, r4, r5, r6, r7}
 80035a0:	4644      	mov	r4, r8
 80035a2:	464d      	mov	r5, r9
 80035a4:	4656      	mov	r6, sl
 80035a6:	465f      	mov	r7, fp
 80035a8:	c0f0      	stmia	r0!, {r4, r5, r6, r7}
 80035aa:	b672      	cpsid	i
 80035ac:	f7ff fef4 	bl	8003398 <__wrap_vTaskSwitchContext>
 80035b0:	b662      	cpsie	i
 80035b2:	4a07      	ldr	r2, [pc, #28]	@ (80035d0 <PendSV_Handler+0x40>)
 80035b4:	6811      	ldr	r1, [r2, #0]
 80035b6:	6808      	ldr	r0, [r1, #0]
 80035b8:	3014      	adds	r0, #20
 80035ba:	c8f0      	ldmia	r0!, {r4, r5, r6, r7}
 80035bc:	46a0      	mov	r8, r4
 80035be:	46a9      	mov	r9, r5
 80035c0:	46b2      	mov	sl, r6
 80035c2:	46bb      	mov	fp, r7
 80035c4:	f380 8809 	msr	PSP, r0
 80035c8:	3824      	subs	r0, #36	@ 0x24
 80035ca:	c8f8      	ldmia	r0!, {r3, r4, r5, r6, r7}
 80035cc:	4718      	bx	r3
 80035ce:	46c0      	nop			@ (mov r8, r8)
 80035d0:	200000f4 	.word	0x200000f4
	...


<FreeRTOS_SysTick_Handler>:
 800340c:	b510      	push	{r4, lr}
 800340e:	f7ff ff75 	bl	80032fc <__wrap_ulSetInterruptMask>
 8003412:	0004      	movs	r4, r0
 8003414:	f7fe fa06 	bl	8001824 <xTaskIncrementTick>
 8003418:	2800      	cmp	r0, #0
 800341a:	d003      	beq.n	8003424 <FreeRTOS_SysTick_Handler+0x18>
 800341c:	2280      	movs	r2, #128	@ 0x80
 800341e:	4b03      	ldr	r3, [pc, #12]	@ (800342c <FreeRTOS_SysTick_Handler+0x20>)
 8003420:	0552      	lsls	r2, r2, #21
 8003422:	601a      	str	r2, [r3, #0]
 8003424:	0020      	movs	r0, r4
 8003426:	f7ff ff6d 	bl	8003304 <__wrap_vClearInterruptMask>
 800342a:	bd10      	pop	{r4, pc}
 800342c:	e000ed04 	.word	0xe000ed04


<xPortStartScheduler>:
 80034e8:	4b13      	ldr	r3, [pc, #76]	@ (8003538 <xPortStartScheduler+0x50>)
 80034ea:	b510      	push	{r4, lr}
 80034ec:	681a      	ldr	r2, [r3, #0]
 80034ee:	4b13      	ldr	r3, [pc, #76]	@ (800353c <xPortStartScheduler+0x54>)
 80034f0:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 80034f2:	4299      	cmp	r1, r3
 80034f4:	d001      	beq.n	80034fa <xPortStartScheduler+0x12>
 80034f6:	f7fd fe17 	bl	8001128 <rtos_assert>
 80034fa:	4b11      	ldr	r3, [pc, #68]	@ (8003540 <xPortStartScheduler+0x58>)
 80034fc:	6b92      	ldr	r2, [r2, #56]	@ 0x38
 80034fe:	429a      	cmp	r2, r3
 8003500:	d1f9      	bne.n	80034f6 <xPortStartScheduler+0xe>
 8003502:	22ff      	movs	r2, #255	@ 0xff
 8003504:	4b0f      	ldr	r3, [pc, #60]	@ (8003544 <xPortStartScheduler+0x5c>)
 8003506:	0412      	lsls	r2, r2, #16
 8003508:	6819      	ldr	r1, [r3, #0]
 800350a:	2400      	movs	r4, #0
 800350c:	430a      	orrs	r2, r1
 800350e:	601a      	str	r2, [r3, #0]
 8003510:	22ff      	movs	r2, #255	@ 0xff
 8003512:	6819      	ldr	r1, [r3, #0]
 8003514:	0612      	lsls	r2, r2, #24
 8003516:	430a      	orrs	r2, r1
 8003518:	601a      	str	r2, [r3, #0]
 800351a:	4b0b      	ldr	r3, [pc, #44]	@ (8003548 <xPortStartScheduler+0x60>)
 800351c:	601c      	str	r4, [r3, #0]
 800351e:	f7fd fdf1 	bl	8001104 <vPortSetupTimerInterrupt>
 8003522:	4b0a      	ldr	r3, [pc, #40]	@ (800354c <xPortStartScheduler+0x64>)
 8003524:	601c      	str	r4, [r3, #0]
 8003526:	f000 f82b 	bl	8003580 <vStartFirstTask>
 800352a:	f7ff ff35 	bl	8003398 <__wrap_vTaskSwitchContext>
 800352e:	f7ff ff51 	bl	80033d4 <prvTaskExitError>
 8003532:	0020      	movs	r0, r4
 8003534:	bd10      	pop	{r4, pc}
 8003536:	46c0      	nop			@ (mov r8, r8)
 8003538:	e000ed08 	.word	0xe000ed08
 800353c:	080035e1 	.word	0x080035e1
 8003540:	080033ad 	.word	0x080033ad
 8003544:	e000ed20 	.word	0xe000ed20
 8003548:	e000ed1c 	.word	0xe000ed1c
 800354c:	20000010 	.word	0x20000010

