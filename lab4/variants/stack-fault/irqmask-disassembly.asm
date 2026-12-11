<rtos_lock>:
 80032c8:	f3ef 8010 	mrs	r0, PRIMASK
 80032cc:	4a0a      	ldr	r2, [pc, #40]	@ (80032f8 <rtos_lock+0x30>)
 80032ce:	2800      	cmp	r0, #0
 80032d0:	d002      	beq.n	80032d8 <rtos_lock+0x10>
 80032d2:	6813      	ldr	r3, [r2, #0]
 80032d4:	009b      	lsls	r3, r3, #2
 80032d6:	d00c      	beq.n	80032f2 <rtos_lock+0x2a>
 80032d8:	b672      	cpsid	i
 80032da:	6813      	ldr	r3, [r2, #0]
 80032dc:	4a07      	ldr	r2, [pc, #28]	@ (80032fc <rtos_lock+0x34>)
 80032de:	009b      	lsls	r3, r3, #2
 80032e0:	089b      	lsrs	r3, r3, #2
 80032e2:	67d3      	str	r3, [r2, #124]	@ 0x7c
 80032e4:	f3bf 8f4f 	dsb	sy
 80032e8:	f3bf 8f6f 	isb	sy
 80032ec:	07c0      	lsls	r0, r0, #31
 80032ee:	4318      	orrs	r0, r3
 80032f0:	4770      	bx	lr
 80032f2:	2080      	movs	r0, #128	@ 0x80
 80032f4:	0600      	lsls	r0, r0, #24
 80032f6:	e7fb      	b.n	80032f0 <rtos_lock+0x28>
 80032f8:	e000e100 	.word	0xe000e100
 80032fc:	e000e104 	.word	0xe000e104


<rtos_unlock>:
 8003300:	f3bf 8f5f 	dmb	sy
 8003304:	2380      	movs	r3, #128	@ 0x80
 8003306:	061b      	lsls	r3, r3, #24
 8003308:	4298      	cmp	r0, r3
 800330a:	d01d      	beq.n	8003348 <rtos_unlock+0x48>
 800330c:	4a0f      	ldr	r2, [pc, #60]	@ (800334c <rtos_unlock+0x4c>)
 800330e:	0083      	lsls	r3, r0, #2
 8003310:	089b      	lsrs	r3, r3, #2
 8003312:	6013      	str	r3, [r2, #0]
 8003314:	0fc3      	lsrs	r3, r0, #31
 8003316:	f383 8810 	msr	PRIMASK, r3
 800331a:	f3bf 8f4f 	dsb	sy
 800331e:	f3bf 8f6f 	isb	sy
 8003322:	2800      	cmp	r0, #0
 8003324:	db10      	blt.n	8003348 <rtos_unlock+0x48>
 8003326:	4b0a      	ldr	r3, [pc, #40]	@ (8003350 <rtos_unlock+0x50>)
 8003328:	681a      	ldr	r2, [r3, #0]
 800332a:	2a00      	cmp	r2, #0
 800332c:	d10c      	bne.n	8003348 <rtos_unlock+0x48>
 800332e:	4b09      	ldr	r3, [pc, #36]	@ (8003354 <rtos_unlock+0x54>)
 8003330:	6819      	ldr	r1, [r3, #0]
 8003332:	2900      	cmp	r1, #0
 8003334:	d008      	beq.n	8003348 <rtos_unlock+0x48>
 8003336:	601a      	str	r2, [r3, #0]
 8003338:	2280      	movs	r2, #128	@ 0x80
 800333a:	4b07      	ldr	r3, [pc, #28]	@ (8003358 <rtos_unlock+0x58>)
 800333c:	0552      	lsls	r2, r2, #21
 800333e:	605a      	str	r2, [r3, #4]
 8003340:	f3bf 8f4f 	dsb	sy
 8003344:	f3bf 8f6f 	isb	sy
 8003348:	4770      	bx	lr
 800334a:	46c0      	nop			@ (mov r8, r8)
 800334c:	e000e100 	.word	0xe000e100
 8003350:	2000000c 	.word	0x2000000c
 8003354:	20002474 	.word	0x20002474
 8003358:	e000ed00 	.word	0xe000ed00


<__wrap_vPortEnterCritical>:
 800336c:	b510      	push	{r4, lr}
 800336e:	f7ff ffab 	bl	80032c8 <rtos_lock>
 8003372:	4a08      	ldr	r2, [pc, #32]	@ (8003394 <__wrap_vPortEnterCritical+0x28>)
 8003374:	0080      	lsls	r0, r0, #2
 8003376:	6813      	ldr	r3, [r2, #0]
 8003378:	0880      	lsrs	r0, r0, #2
 800337a:	4303      	orrs	r3, r0
 800337c:	6013      	str	r3, [r2, #0]
 800337e:	4b06      	ldr	r3, [pc, #24]	@ (8003398 <__wrap_vPortEnterCritical+0x2c>)
 8003380:	681a      	ldr	r2, [r3, #0]
 8003382:	3201      	adds	r2, #1
 8003384:	601a      	str	r2, [r3, #0]
 8003386:	f3bf 8f5f 	dmb	sy
 800338a:	681b      	ldr	r3, [r3, #0]
 800338c:	2b00      	cmp	r3, #0
 800338e:	da00      	bge.n	8003392 <__wrap_vPortEnterCritical+0x26>
 8003390:	b662      	cpsie	i
 8003392:	bd10      	pop	{r4, pc}
 8003394:	20002470 	.word	0x20002470
 8003398:	2000000c 	.word	0x2000000c


<__wrap_vPortExitCritical>:
 800339c:	4a08      	ldr	r2, [pc, #32]	@ (80033c0 <__wrap_vPortExitCritical+0x24>)
 800339e:	b510      	push	{r4, lr}
 80033a0:	6813      	ldr	r3, [r2, #0]
 80033a2:	2b00      	cmp	r3, #0
 80033a4:	d101      	bne.n	80033aa <__wrap_vPortExitCritical+0xe>
 80033a6:	f7fd fecd 	bl	8001144 <rtos_assert>
 80033aa:	6813      	ldr	r3, [r2, #0]
 80033ac:	3b01      	subs	r3, #1
 80033ae:	6013      	str	r3, [r2, #0]
 80033b0:	2b00      	cmp	r3, #0
 80033b2:	d104      	bne.n	80033be <__wrap_vPortExitCritical+0x22>
 80033b4:	4a03      	ldr	r2, [pc, #12]	@ (80033c4 <__wrap_vPortExitCritical+0x28>)
 80033b6:	6810      	ldr	r0, [r2, #0]
 80033b8:	6013      	str	r3, [r2, #0]
 80033ba:	f7ff ffa1 	bl	8003300 <rtos_unlock>
 80033be:	bd10      	pop	{r4, pc}
 80033c0:	2000000c 	.word	0x2000000c
 80033c4:	20002470 	.word	0x20002470


<rtos_mask_start>:
 80033c8:	b510      	push	{r4, lr}
 80033ca:	f7ff ff7d 	bl	80032c8 <rtos_lock>
 80033ce:	4b07      	ldr	r3, [pc, #28]	@ (80033ec <rtos_mask_start+0x24>)
 80033d0:	4a07      	ldr	r2, [pc, #28]	@ (80033f0 <rtos_mask_start+0x28>)
 80033d2:	6819      	ldr	r1, [r3, #0]
 80033d4:	4291      	cmp	r1, r2
 80033d6:	d001      	beq.n	80033dc <rtos_mask_start+0x14>
 80033d8:	f7fd feb4 	bl	8001144 <rtos_assert>
 80033dc:	2200      	movs	r2, #0
 80033de:	4905      	ldr	r1, [pc, #20]	@ (80033f4 <rtos_mask_start+0x2c>)
 80033e0:	601a      	str	r2, [r3, #0]
 80033e2:	6808      	ldr	r0, [r1, #0]
 80033e4:	600a      	str	r2, [r1, #0]
 80033e6:	f7ff ff8b 	bl	8003300 <rtos_unlock>
 80033ea:	bd10      	pop	{r4, pc}
 80033ec:	2000000c 	.word	0x2000000c
 80033f0:	aaaaaaaa 	.word	0xaaaaaaaa
 80033f4:	20002470 	.word	0x20002470


<__wrap_vTaskSwitchContext>:
 80033f8:	b510      	push	{r4, lr}
 80033fa:	f7ff ff65 	bl	80032c8 <rtos_lock>
 80033fe:	0004      	movs	r4, r0
 8003400:	f7fe fd6c 	bl	8001edc <vTaskSwitchContext>
 8003404:	0020      	movs	r0, r4
 8003406:	f7ff ff7b 	bl	8003300 <rtos_unlock>
 800340a:	bd10      	pop	{r4, pc}


<__wrap_PendSV_Handler>:
 800340c:	f3ef 8010 	mrs	r0, PRIMASK
 8003410:	2800      	cmp	r0, #0
 8003412:	d105      	bne.n	8003420 <__wrap_PendSV_Handler+0x14>
 8003414:	4804      	ldr	r0, [pc, #16]	@ (8003428 <__wrap_PendSV_Handler+0x1c>)
 8003416:	6800      	ldr	r0, [r0, #0]
 8003418:	2800      	cmp	r0, #0
 800341a:	d101      	bne.n	8003420 <__wrap_PendSV_Handler+0x14>
 800341c:	4803      	ldr	r0, [pc, #12]	@ (800342c <__wrap_PendSV_Handler+0x20>)
 800341e:	4700      	bx	r0
 8003420:	4803      	ldr	r0, [pc, #12]	@ (8003430 <__wrap_PendSV_Handler+0x24>)
 8003422:	2101      	movs	r1, #1
 8003424:	6001      	str	r1, [r0, #0]
 8003426:	4770      	bx	lr
 8003428:	2000000c 	.word	0x2000000c
 800342c:	080035f1 	.word	0x080035f1
 8003430:	20002474 	.word	0x20002474


<PendSV_Handler>:
 80035f0:	f3ef 8009 	mrs	r0, PSP
 80035f4:	4a0e      	ldr	r2, [pc, #56]	@ (8003630 <PendSV_Handler+0x40>)
 80035f6:	6811      	ldr	r1, [r2, #0]
 80035f8:	3824      	subs	r0, #36	@ 0x24
 80035fa:	6008      	str	r0, [r1, #0]
 80035fc:	4673      	mov	r3, lr
 80035fe:	c0f8      	stmia	r0!, {r3, r4, r5, r6, r7}
 8003600:	4644      	mov	r4, r8
 8003602:	464d      	mov	r5, r9
 8003604:	4656      	mov	r6, sl
 8003606:	465f      	mov	r7, fp
 8003608:	c0f0      	stmia	r0!, {r4, r5, r6, r7}
 800360a:	b672      	cpsid	i
 800360c:	f7ff fef4 	bl	80033f8 <__wrap_vTaskSwitchContext>
 8003610:	b662      	cpsie	i
 8003612:	4a07      	ldr	r2, [pc, #28]	@ (8003630 <PendSV_Handler+0x40>)
 8003614:	6811      	ldr	r1, [r2, #0]
 8003616:	6808      	ldr	r0, [r1, #0]
 8003618:	3014      	adds	r0, #20
 800361a:	c8f0      	ldmia	r0!, {r4, r5, r6, r7}
 800361c:	46a0      	mov	r8, r4
 800361e:	46a9      	mov	r9, r5
 8003620:	46b2      	mov	sl, r6
 8003622:	46bb      	mov	fp, r7
 8003624:	f380 8809 	msr	PSP, r0
 8003628:	3824      	subs	r0, #36	@ 0x24
 800362a:	c8f8      	ldmia	r0!, {r3, r4, r5, r6, r7}
 800362c:	4718      	bx	r3
 800362e:	46c0      	nop			@ (mov r8, r8)
 8003630:	200000f4 	.word	0x200000f4
	...


<FreeRTOS_SysTick_Handler>:
 800346c:	b510      	push	{r4, lr}
 800346e:	f7ff ff75 	bl	800335c <__wrap_ulSetInterruptMask>
 8003472:	0004      	movs	r4, r0
 8003474:	f7fe f9e8 	bl	8001848 <xTaskIncrementTick>
 8003478:	2800      	cmp	r0, #0
 800347a:	d003      	beq.n	8003484 <FreeRTOS_SysTick_Handler+0x18>
 800347c:	2280      	movs	r2, #128	@ 0x80
 800347e:	4b03      	ldr	r3, [pc, #12]	@ (800348c <FreeRTOS_SysTick_Handler+0x20>)
 8003480:	0552      	lsls	r2, r2, #21
 8003482:	601a      	str	r2, [r3, #0]
 8003484:	0020      	movs	r0, r4
 8003486:	f7ff ff6d 	bl	8003364 <__wrap_vClearInterruptMask>
 800348a:	bd10      	pop	{r4, pc}
 800348c:	e000ed04 	.word	0xe000ed04


<xPortStartScheduler>:
 8003548:	4b13      	ldr	r3, [pc, #76]	@ (8003598 <xPortStartScheduler+0x50>)
 800354a:	b510      	push	{r4, lr}
 800354c:	681a      	ldr	r2, [r3, #0]
 800354e:	4b13      	ldr	r3, [pc, #76]	@ (800359c <xPortStartScheduler+0x54>)
 8003550:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 8003552:	4299      	cmp	r1, r3
 8003554:	d001      	beq.n	800355a <xPortStartScheduler+0x12>
 8003556:	f7fd fdf5 	bl	8001144 <rtos_assert>
 800355a:	4b11      	ldr	r3, [pc, #68]	@ (80035a0 <xPortStartScheduler+0x58>)
 800355c:	6b92      	ldr	r2, [r2, #56]	@ 0x38
 800355e:	429a      	cmp	r2, r3
 8003560:	d1f9      	bne.n	8003556 <xPortStartScheduler+0xe>
 8003562:	22ff      	movs	r2, #255	@ 0xff
 8003564:	4b0f      	ldr	r3, [pc, #60]	@ (80035a4 <xPortStartScheduler+0x5c>)
 8003566:	0412      	lsls	r2, r2, #16
 8003568:	6819      	ldr	r1, [r3, #0]
 800356a:	2400      	movs	r4, #0
 800356c:	430a      	orrs	r2, r1
 800356e:	601a      	str	r2, [r3, #0]
 8003570:	22ff      	movs	r2, #255	@ 0xff
 8003572:	6819      	ldr	r1, [r3, #0]
 8003574:	0612      	lsls	r2, r2, #24
 8003576:	430a      	orrs	r2, r1
 8003578:	601a      	str	r2, [r3, #0]
 800357a:	4b0b      	ldr	r3, [pc, #44]	@ (80035a8 <xPortStartScheduler+0x60>)
 800357c:	601c      	str	r4, [r3, #0]
 800357e:	f7fd fdcf 	bl	8001120 <vPortSetupTimerInterrupt>
 8003582:	4b0a      	ldr	r3, [pc, #40]	@ (80035ac <xPortStartScheduler+0x64>)
 8003584:	601c      	str	r4, [r3, #0]
 8003586:	f000 f82b 	bl	80035e0 <vStartFirstTask>
 800358a:	f7ff ff35 	bl	80033f8 <__wrap_vTaskSwitchContext>
 800358e:	f7ff ff51 	bl	8003434 <prvTaskExitError>
 8003592:	0020      	movs	r0, r4
 8003594:	bd10      	pop	{r4, pc}
 8003596:	46c0      	nop			@ (mov r8, r8)
 8003598:	e000ed08 	.word	0xe000ed08
 800359c:	08003641 	.word	0x08003641
 80035a0:	0800340d 	.word	0x0800340d
 80035a4:	e000ed20 	.word	0xe000ed20
 80035a8:	e000ed1c 	.word	0xe000ed1c
 80035ac:	20000010 	.word	0x20000010

