<rtos_lock>:
 80043cc:	f3ef 8010 	mrs	r0, PRIMASK
 80043d0:	4a0a      	ldr	r2, [pc, #40]	@ (80043fc <rtos_lock+0x30>)
 80043d2:	2800      	cmp	r0, #0
 80043d4:	d002      	beq.n	80043dc <rtos_lock+0x10>
 80043d6:	6813      	ldr	r3, [r2, #0]
 80043d8:	009b      	lsls	r3, r3, #2
 80043da:	d00c      	beq.n	80043f6 <rtos_lock+0x2a>
 80043dc:	b672      	cpsid	i
 80043de:	6813      	ldr	r3, [r2, #0]
 80043e0:	4a07      	ldr	r2, [pc, #28]	@ (8004400 <rtos_lock+0x34>)
 80043e2:	009b      	lsls	r3, r3, #2
 80043e4:	089b      	lsrs	r3, r3, #2
 80043e6:	67d3      	str	r3, [r2, #124]	@ 0x7c
 80043e8:	f3bf 8f4f 	dsb	sy
 80043ec:	f3bf 8f6f 	isb	sy
 80043f0:	07c0      	lsls	r0, r0, #31
 80043f2:	4318      	orrs	r0, r3
 80043f4:	4770      	bx	lr
 80043f6:	2080      	movs	r0, #128	@ 0x80
 80043f8:	0600      	lsls	r0, r0, #24
 80043fa:	e7fb      	b.n	80043f4 <rtos_lock+0x28>
 80043fc:	e000e100 	.word	0xe000e100
 8004400:	e000e104 	.word	0xe000e104


<rtos_unlock>:
 8004404:	f3bf 8f5f 	dmb	sy
 8004408:	2380      	movs	r3, #128	@ 0x80
 800440a:	061b      	lsls	r3, r3, #24
 800440c:	4298      	cmp	r0, r3
 800440e:	d01d      	beq.n	800444c <rtos_unlock+0x48>
 8004410:	4a0f      	ldr	r2, [pc, #60]	@ (8004450 <rtos_unlock+0x4c>)
 8004412:	0083      	lsls	r3, r0, #2
 8004414:	089b      	lsrs	r3, r3, #2
 8004416:	6013      	str	r3, [r2, #0]
 8004418:	0fc3      	lsrs	r3, r0, #31
 800441a:	f383 8810 	msr	PRIMASK, r3
 800441e:	f3bf 8f4f 	dsb	sy
 8004422:	f3bf 8f6f 	isb	sy
 8004426:	2800      	cmp	r0, #0
 8004428:	db10      	blt.n	800444c <rtos_unlock+0x48>
 800442a:	4b0a      	ldr	r3, [pc, #40]	@ (8004454 <rtos_unlock+0x50>)
 800442c:	681a      	ldr	r2, [r3, #0]
 800442e:	2a00      	cmp	r2, #0
 8004430:	d10c      	bne.n	800444c <rtos_unlock+0x48>
 8004432:	4b09      	ldr	r3, [pc, #36]	@ (8004458 <rtos_unlock+0x54>)
 8004434:	6819      	ldr	r1, [r3, #0]
 8004436:	2900      	cmp	r1, #0
 8004438:	d008      	beq.n	800444c <rtos_unlock+0x48>
 800443a:	601a      	str	r2, [r3, #0]
 800443c:	2280      	movs	r2, #128	@ 0x80
 800443e:	4b07      	ldr	r3, [pc, #28]	@ (800445c <rtos_unlock+0x58>)
 8004440:	0552      	lsls	r2, r2, #21
 8004442:	605a      	str	r2, [r3, #4]
 8004444:	f3bf 8f4f 	dsb	sy
 8004448:	f3bf 8f6f 	isb	sy
 800444c:	4770      	bx	lr
 800444e:	46c0      	nop			@ (mov r8, r8)
 8004450:	e000e100 	.word	0xe000e100
 8004454:	2000000c 	.word	0x2000000c
 8004458:	20002b8c 	.word	0x20002b8c
 800445c:	e000ed00 	.word	0xe000ed00


<__wrap_vPortEnterCritical>:
 8004470:	b510      	push	{r4, lr}
 8004472:	f7ff ffab 	bl	80043cc <rtos_lock>
 8004476:	4a08      	ldr	r2, [pc, #32]	@ (8004498 <__wrap_vPortEnterCritical+0x28>)
 8004478:	0080      	lsls	r0, r0, #2
 800447a:	6813      	ldr	r3, [r2, #0]
 800447c:	0880      	lsrs	r0, r0, #2
 800447e:	4303      	orrs	r3, r0
 8004480:	6013      	str	r3, [r2, #0]
 8004482:	4b06      	ldr	r3, [pc, #24]	@ (800449c <__wrap_vPortEnterCritical+0x2c>)
 8004484:	681a      	ldr	r2, [r3, #0]
 8004486:	3201      	adds	r2, #1
 8004488:	601a      	str	r2, [r3, #0]
 800448a:	f3bf 8f5f 	dmb	sy
 800448e:	681b      	ldr	r3, [r3, #0]
 8004490:	2b00      	cmp	r3, #0
 8004492:	da00      	bge.n	8004496 <__wrap_vPortEnterCritical+0x26>
 8004494:	b662      	cpsie	i
 8004496:	bd10      	pop	{r4, pc}
 8004498:	20002b88 	.word	0x20002b88
 800449c:	2000000c 	.word	0x2000000c


<__wrap_vPortExitCritical>:
 80044a0:	4a08      	ldr	r2, [pc, #32]	@ (80044c4 <__wrap_vPortExitCritical+0x24>)
 80044a2:	b510      	push	{r4, lr}
 80044a4:	6813      	ldr	r3, [r2, #0]
 80044a6:	2b00      	cmp	r3, #0
 80044a8:	d101      	bne.n	80044ae <__wrap_vPortExitCritical+0xe>
 80044aa:	f7fc ff03 	bl	80012b4 <rtos_assert>
 80044ae:	6813      	ldr	r3, [r2, #0]
 80044b0:	3b01      	subs	r3, #1
 80044b2:	6013      	str	r3, [r2, #0]
 80044b4:	2b00      	cmp	r3, #0
 80044b6:	d104      	bne.n	80044c2 <__wrap_vPortExitCritical+0x22>
 80044b8:	4a03      	ldr	r2, [pc, #12]	@ (80044c8 <__wrap_vPortExitCritical+0x28>)
 80044ba:	6810      	ldr	r0, [r2, #0]
 80044bc:	6013      	str	r3, [r2, #0]
 80044be:	f7ff ffa1 	bl	8004404 <rtos_unlock>
 80044c2:	bd10      	pop	{r4, pc}
 80044c4:	2000000c 	.word	0x2000000c
 80044c8:	20002b88 	.word	0x20002b88


<rtos_mask_start>:
 80044cc:	b510      	push	{r4, lr}
 80044ce:	f7ff ff7d 	bl	80043cc <rtos_lock>
 80044d2:	4b07      	ldr	r3, [pc, #28]	@ (80044f0 <rtos_mask_start+0x24>)
 80044d4:	4a07      	ldr	r2, [pc, #28]	@ (80044f4 <rtos_mask_start+0x28>)
 80044d6:	6819      	ldr	r1, [r3, #0]
 80044d8:	4291      	cmp	r1, r2
 80044da:	d001      	beq.n	80044e0 <rtos_mask_start+0x14>
 80044dc:	f7fc feea 	bl	80012b4 <rtos_assert>
 80044e0:	2200      	movs	r2, #0
 80044e2:	4905      	ldr	r1, [pc, #20]	@ (80044f8 <rtos_mask_start+0x2c>)
 80044e4:	601a      	str	r2, [r3, #0]
 80044e6:	6808      	ldr	r0, [r1, #0]
 80044e8:	600a      	str	r2, [r1, #0]
 80044ea:	f7ff ff8b 	bl	8004404 <rtos_unlock>
 80044ee:	bd10      	pop	{r4, pc}
 80044f0:	2000000c 	.word	0x2000000c
 80044f4:	aaaaaaaa 	.word	0xaaaaaaaa
 80044f8:	20002b88 	.word	0x20002b88


<__wrap_vTaskSwitchContext>:
 80044fc:	b510      	push	{r4, lr}
 80044fe:	f7ff ff65 	bl	80043cc <rtos_lock>
 8004502:	0004      	movs	r4, r0
 8004504:	f7fe fed0 	bl	80032a8 <vTaskSwitchContext>
 8004508:	0020      	movs	r0, r4
 800450a:	f7ff ff7b 	bl	8004404 <rtos_unlock>
 800450e:	bd10      	pop	{r4, pc}


<__wrap_PendSV_Handler>:
 8004510:	f3ef 8010 	mrs	r0, PRIMASK
 8004514:	2800      	cmp	r0, #0
 8004516:	d105      	bne.n	8004524 <__wrap_PendSV_Handler+0x14>
 8004518:	4804      	ldr	r0, [pc, #16]	@ (800452c <__wrap_PendSV_Handler+0x1c>)
 800451a:	6800      	ldr	r0, [r0, #0]
 800451c:	2800      	cmp	r0, #0
 800451e:	d101      	bne.n	8004524 <__wrap_PendSV_Handler+0x14>
 8004520:	4803      	ldr	r0, [pc, #12]	@ (8004530 <__wrap_PendSV_Handler+0x20>)
 8004522:	4700      	bx	r0
 8004524:	4803      	ldr	r0, [pc, #12]	@ (8004534 <__wrap_PendSV_Handler+0x24>)
 8004526:	2101      	movs	r1, #1
 8004528:	6001      	str	r1, [r0, #0]
 800452a:	4770      	bx	lr
 800452c:	2000000c 	.word	0x2000000c
 8004530:	08004701 	.word	0x08004701
 8004534:	20002b8c 	.word	0x20002b8c


<PendSV_Handler>:
 8004700:	f3ef 8009 	mrs	r0, PSP
 8004704:	4a0e      	ldr	r2, [pc, #56]	@ (8004740 <PendSV_Handler+0x40>)
 8004706:	6811      	ldr	r1, [r2, #0]
 8004708:	3824      	subs	r0, #36	@ 0x24
 800470a:	6008      	str	r0, [r1, #0]
 800470c:	4673      	mov	r3, lr
 800470e:	c0f8      	stmia	r0!, {r3, r4, r5, r6, r7}
 8004710:	4644      	mov	r4, r8
 8004712:	464d      	mov	r5, r9
 8004714:	4656      	mov	r6, sl
 8004716:	465f      	mov	r7, fp
 8004718:	c0f0      	stmia	r0!, {r4, r5, r6, r7}
 800471a:	b672      	cpsid	i
 800471c:	f7ff feee 	bl	80044fc <__wrap_vTaskSwitchContext>
 8004720:	b662      	cpsie	i
 8004722:	4a07      	ldr	r2, [pc, #28]	@ (8004740 <PendSV_Handler+0x40>)
 8004724:	6811      	ldr	r1, [r2, #0]
 8004726:	6808      	ldr	r0, [r1, #0]
 8004728:	3014      	adds	r0, #20
 800472a:	c8f0      	ldmia	r0!, {r4, r5, r6, r7}
 800472c:	46a0      	mov	r8, r4
 800472e:	46a9      	mov	r9, r5
 8004730:	46b2      	mov	sl, r6
 8004732:	46bb      	mov	fp, r7
 8004734:	f380 8809 	msr	PSP, r0
 8004738:	3824      	subs	r0, #36	@ 0x24
 800473a:	c8f8      	ldmia	r0!, {r3, r4, r5, r6, r7}
 800473c:	4718      	bx	r3
 800473e:	46c0      	nop			@ (mov r8, r8)
 8004740:	200000e4 	.word	0x200000e4
	...


<FreeRTOS_SysTick_Handler>:
 8004570:	b510      	push	{r4, lr}
 8004572:	f7ff ff75 	bl	8004460 <__wrap_ulSetInterruptMask>
 8004576:	0004      	movs	r4, r0
 8004578:	f7fd faec 	bl	8001b54 <xTaskIncrementTick>
 800457c:	2800      	cmp	r0, #0
 800457e:	d003      	beq.n	8004588 <FreeRTOS_SysTick_Handler+0x18>
 8004580:	2280      	movs	r2, #128	@ 0x80
 8004582:	4b03      	ldr	r3, [pc, #12]	@ (8004590 <FreeRTOS_SysTick_Handler+0x20>)
 8004584:	0552      	lsls	r2, r2, #21
 8004586:	601a      	str	r2, [r3, #0]
 8004588:	0020      	movs	r0, r4
 800458a:	f7ff ff6d 	bl	8004468 <__wrap_vClearInterruptMask>
 800458e:	bd10      	pop	{r4, pc}
 8004590:	e000ed04 	.word	0xe000ed04


<xPortStartScheduler>:
 800464c:	4b13      	ldr	r3, [pc, #76]	@ (800469c <xPortStartScheduler+0x50>)
 800464e:	b510      	push	{r4, lr}
 8004650:	681a      	ldr	r2, [r3, #0]
 8004652:	4b13      	ldr	r3, [pc, #76]	@ (80046a0 <xPortStartScheduler+0x54>)
 8004654:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 8004656:	4299      	cmp	r1, r3
 8004658:	d001      	beq.n	800465e <xPortStartScheduler+0x12>
 800465a:	f7fc fe2b 	bl	80012b4 <rtos_assert>
 800465e:	4b11      	ldr	r3, [pc, #68]	@ (80046a4 <xPortStartScheduler+0x58>)
 8004660:	6b92      	ldr	r2, [r2, #56]	@ 0x38
 8004662:	429a      	cmp	r2, r3
 8004664:	d1f9      	bne.n	800465a <xPortStartScheduler+0xe>
 8004666:	22ff      	movs	r2, #255	@ 0xff
 8004668:	4b0f      	ldr	r3, [pc, #60]	@ (80046a8 <xPortStartScheduler+0x5c>)
 800466a:	0412      	lsls	r2, r2, #16
 800466c:	6819      	ldr	r1, [r3, #0]
 800466e:	2400      	movs	r4, #0
 8004670:	430a      	orrs	r2, r1
 8004672:	601a      	str	r2, [r3, #0]
 8004674:	22ff      	movs	r2, #255	@ 0xff
 8004676:	6819      	ldr	r1, [r3, #0]
 8004678:	0612      	lsls	r2, r2, #24
 800467a:	430a      	orrs	r2, r1
 800467c:	601a      	str	r2, [r3, #0]
 800467e:	4b0b      	ldr	r3, [pc, #44]	@ (80046ac <xPortStartScheduler+0x60>)
 8004680:	601c      	str	r4, [r3, #0]
 8004682:	f7fc fe05 	bl	8001290 <vPortSetupTimerInterrupt>
 8004686:	4b0a      	ldr	r3, [pc, #40]	@ (80046b0 <xPortStartScheduler+0x64>)
 8004688:	601c      	str	r4, [r3, #0]
 800468a:	f000 f831 	bl	80046f0 <vStartFirstTask>
 800468e:	f7ff ff35 	bl	80044fc <__wrap_vTaskSwitchContext>
 8004692:	f7ff ff51 	bl	8004538 <prvTaskExitError>
 8004696:	0020      	movs	r0, r4
 8004698:	bd10      	pop	{r4, pc}
 800469a:	46c0      	nop			@ (mov r8, r8)
 800469c:	e000ed08 	.word	0xe000ed08
 80046a0:	08004751 	.word	0x08004751
 80046a4:	08004511 	.word	0x08004511
 80046a8:	e000ed20 	.word	0xe000ed20
 80046ac:	e000ed1c 	.word	0xe000ed1c
 80046b0:	20000010 	.word	0x20000010
	...

