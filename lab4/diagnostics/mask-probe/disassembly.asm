
/workspace/scratch/b468c4ec11a2/lr4_project/LR4_STM32_FreeRTOS/diagnostics/mask-probe/firmware.elf:     file format elf32-littlearm


Disassembly of section .text:

080000c0 <__udivsi3>:
 80000c0:	2200      	movs	r2, #0
 80000c2:	0843      	lsrs	r3, r0, #1
 80000c4:	428b      	cmp	r3, r1
 80000c6:	d374      	bcc.n	80001b2 <__udivsi3+0xf2>
 80000c8:	0903      	lsrs	r3, r0, #4
 80000ca:	428b      	cmp	r3, r1
 80000cc:	d35f      	bcc.n	800018e <__udivsi3+0xce>
 80000ce:	0a03      	lsrs	r3, r0, #8
 80000d0:	428b      	cmp	r3, r1
 80000d2:	d344      	bcc.n	800015e <__udivsi3+0x9e>
 80000d4:	0b03      	lsrs	r3, r0, #12
 80000d6:	428b      	cmp	r3, r1
 80000d8:	d328      	bcc.n	800012c <__udivsi3+0x6c>
 80000da:	0c03      	lsrs	r3, r0, #16
 80000dc:	428b      	cmp	r3, r1
 80000de:	d30d      	bcc.n	80000fc <__udivsi3+0x3c>
 80000e0:	22ff      	movs	r2, #255	@ 0xff
 80000e2:	0209      	lsls	r1, r1, #8
 80000e4:	ba12      	rev	r2, r2
 80000e6:	0c03      	lsrs	r3, r0, #16
 80000e8:	428b      	cmp	r3, r1
 80000ea:	d302      	bcc.n	80000f2 <__udivsi3+0x32>
 80000ec:	1212      	asrs	r2, r2, #8
 80000ee:	0209      	lsls	r1, r1, #8
 80000f0:	d065      	beq.n	80001be <__udivsi3+0xfe>
 80000f2:	0b03      	lsrs	r3, r0, #12
 80000f4:	428b      	cmp	r3, r1
 80000f6:	d319      	bcc.n	800012c <__udivsi3+0x6c>
 80000f8:	e000      	b.n	80000fc <__udivsi3+0x3c>
 80000fa:	0a09      	lsrs	r1, r1, #8
 80000fc:	0bc3      	lsrs	r3, r0, #15
 80000fe:	428b      	cmp	r3, r1
 8000100:	d301      	bcc.n	8000106 <__udivsi3+0x46>
 8000102:	03cb      	lsls	r3, r1, #15
 8000104:	1ac0      	subs	r0, r0, r3
 8000106:	4152      	adcs	r2, r2
 8000108:	0b83      	lsrs	r3, r0, #14
 800010a:	428b      	cmp	r3, r1
 800010c:	d301      	bcc.n	8000112 <__udivsi3+0x52>
 800010e:	038b      	lsls	r3, r1, #14
 8000110:	1ac0      	subs	r0, r0, r3
 8000112:	4152      	adcs	r2, r2
 8000114:	0b43      	lsrs	r3, r0, #13
 8000116:	428b      	cmp	r3, r1
 8000118:	d301      	bcc.n	800011e <__udivsi3+0x5e>
 800011a:	034b      	lsls	r3, r1, #13
 800011c:	1ac0      	subs	r0, r0, r3
 800011e:	4152      	adcs	r2, r2
 8000120:	0b03      	lsrs	r3, r0, #12
 8000122:	428b      	cmp	r3, r1
 8000124:	d301      	bcc.n	800012a <__udivsi3+0x6a>
 8000126:	030b      	lsls	r3, r1, #12
 8000128:	1ac0      	subs	r0, r0, r3
 800012a:	4152      	adcs	r2, r2
 800012c:	0ac3      	lsrs	r3, r0, #11
 800012e:	428b      	cmp	r3, r1
 8000130:	d301      	bcc.n	8000136 <__udivsi3+0x76>
 8000132:	02cb      	lsls	r3, r1, #11
 8000134:	1ac0      	subs	r0, r0, r3
 8000136:	4152      	adcs	r2, r2
 8000138:	0a83      	lsrs	r3, r0, #10
 800013a:	428b      	cmp	r3, r1
 800013c:	d301      	bcc.n	8000142 <__udivsi3+0x82>
 800013e:	028b      	lsls	r3, r1, #10
 8000140:	1ac0      	subs	r0, r0, r3
 8000142:	4152      	adcs	r2, r2
 8000144:	0a43      	lsrs	r3, r0, #9
 8000146:	428b      	cmp	r3, r1
 8000148:	d301      	bcc.n	800014e <__udivsi3+0x8e>
 800014a:	024b      	lsls	r3, r1, #9
 800014c:	1ac0      	subs	r0, r0, r3
 800014e:	4152      	adcs	r2, r2
 8000150:	0a03      	lsrs	r3, r0, #8
 8000152:	428b      	cmp	r3, r1
 8000154:	d301      	bcc.n	800015a <__udivsi3+0x9a>
 8000156:	020b      	lsls	r3, r1, #8
 8000158:	1ac0      	subs	r0, r0, r3
 800015a:	4152      	adcs	r2, r2
 800015c:	d2cd      	bcs.n	80000fa <__udivsi3+0x3a>
 800015e:	09c3      	lsrs	r3, r0, #7
 8000160:	428b      	cmp	r3, r1
 8000162:	d301      	bcc.n	8000168 <__udivsi3+0xa8>
 8000164:	01cb      	lsls	r3, r1, #7
 8000166:	1ac0      	subs	r0, r0, r3
 8000168:	4152      	adcs	r2, r2
 800016a:	0983      	lsrs	r3, r0, #6
 800016c:	428b      	cmp	r3, r1
 800016e:	d301      	bcc.n	8000174 <__udivsi3+0xb4>
 8000170:	018b      	lsls	r3, r1, #6
 8000172:	1ac0      	subs	r0, r0, r3
 8000174:	4152      	adcs	r2, r2
 8000176:	0943      	lsrs	r3, r0, #5
 8000178:	428b      	cmp	r3, r1
 800017a:	d301      	bcc.n	8000180 <__udivsi3+0xc0>
 800017c:	014b      	lsls	r3, r1, #5
 800017e:	1ac0      	subs	r0, r0, r3
 8000180:	4152      	adcs	r2, r2
 8000182:	0903      	lsrs	r3, r0, #4
 8000184:	428b      	cmp	r3, r1
 8000186:	d301      	bcc.n	800018c <__udivsi3+0xcc>
 8000188:	010b      	lsls	r3, r1, #4
 800018a:	1ac0      	subs	r0, r0, r3
 800018c:	4152      	adcs	r2, r2
 800018e:	08c3      	lsrs	r3, r0, #3
 8000190:	428b      	cmp	r3, r1
 8000192:	d301      	bcc.n	8000198 <__udivsi3+0xd8>
 8000194:	00cb      	lsls	r3, r1, #3
 8000196:	1ac0      	subs	r0, r0, r3
 8000198:	4152      	adcs	r2, r2
 800019a:	0883      	lsrs	r3, r0, #2
 800019c:	428b      	cmp	r3, r1
 800019e:	d301      	bcc.n	80001a4 <__udivsi3+0xe4>
 80001a0:	008b      	lsls	r3, r1, #2
 80001a2:	1ac0      	subs	r0, r0, r3
 80001a4:	4152      	adcs	r2, r2
 80001a6:	0843      	lsrs	r3, r0, #1
 80001a8:	428b      	cmp	r3, r1
 80001aa:	d301      	bcc.n	80001b0 <__udivsi3+0xf0>
 80001ac:	004b      	lsls	r3, r1, #1
 80001ae:	1ac0      	subs	r0, r0, r3
 80001b0:	4152      	adcs	r2, r2
 80001b2:	1a41      	subs	r1, r0, r1
 80001b4:	d200      	bcs.n	80001b8 <__udivsi3+0xf8>
 80001b6:	4601      	mov	r1, r0
 80001b8:	4152      	adcs	r2, r2
 80001ba:	4610      	mov	r0, r2
 80001bc:	4770      	bx	lr
 80001be:	e7ff      	b.n	80001c0 <__udivsi3+0x100>
 80001c0:	b501      	push	{r0, lr}
 80001c2:	2000      	movs	r0, #0
 80001c4:	f000 f806 	bl	80001d4 <__aeabi_idiv0>
 80001c8:	bd02      	pop	{r1, pc}
 80001ca:	46c0      	nop			@ (mov r8, r8)

080001cc <__aeabi_uidivmod>:
 80001cc:	2900      	cmp	r1, #0
 80001ce:	d0f7      	beq.n	80001c0 <__udivsi3+0x100>
 80001d0:	e776      	b.n	80000c0 <__udivsi3>
 80001d2:	4770      	bx	lr

080001d4 <__aeabi_idiv0>:
 80001d4:	4770      	bx	lr
 80001d6:	46c0      	nop			@ (mov r8, r8)

080001d8 <deregister_tm_clones>:
 80001d8:	4804      	ldr	r0, [pc, #16]	@ (80001ec <deregister_tm_clones+0x14>)
 80001da:	4b05      	ldr	r3, [pc, #20]	@ (80001f0 <deregister_tm_clones+0x18>)
 80001dc:	b510      	push	{r4, lr}
 80001de:	4283      	cmp	r3, r0
 80001e0:	d003      	beq.n	80001ea <deregister_tm_clones+0x12>
 80001e2:	4b04      	ldr	r3, [pc, #16]	@ (80001f4 <deregister_tm_clones+0x1c>)
 80001e4:	2b00      	cmp	r3, #0
 80001e6:	d000      	beq.n	80001ea <deregister_tm_clones+0x12>
 80001e8:	4798      	blx	r3
 80001ea:	bd10      	pop	{r4, pc}
 80001ec:	2000000c 	.word	0x2000000c
 80001f0:	2000000c 	.word	0x2000000c
 80001f4:	00000000 	.word	0x00000000

080001f8 <register_tm_clones>:
 80001f8:	4806      	ldr	r0, [pc, #24]	@ (8000214 <register_tm_clones+0x1c>)
 80001fa:	4907      	ldr	r1, [pc, #28]	@ (8000218 <register_tm_clones+0x20>)
 80001fc:	1a09      	subs	r1, r1, r0
 80001fe:	108b      	asrs	r3, r1, #2
 8000200:	0fc9      	lsrs	r1, r1, #31
 8000202:	18c9      	adds	r1, r1, r3
 8000204:	b510      	push	{r4, lr}
 8000206:	1049      	asrs	r1, r1, #1
 8000208:	d003      	beq.n	8000212 <register_tm_clones+0x1a>
 800020a:	4b04      	ldr	r3, [pc, #16]	@ (800021c <register_tm_clones+0x24>)
 800020c:	2b00      	cmp	r3, #0
 800020e:	d000      	beq.n	8000212 <register_tm_clones+0x1a>
 8000210:	4798      	blx	r3
 8000212:	bd10      	pop	{r4, pc}
 8000214:	2000000c 	.word	0x2000000c
 8000218:	2000000c 	.word	0x2000000c
 800021c:	00000000 	.word	0x00000000

08000220 <__do_global_dtors_aux>:
 8000220:	b510      	push	{r4, lr}
 8000222:	4c07      	ldr	r4, [pc, #28]	@ (8000240 <__do_global_dtors_aux+0x20>)
 8000224:	7823      	ldrb	r3, [r4, #0]
 8000226:	2b00      	cmp	r3, #0
 8000228:	d109      	bne.n	800023e <__do_global_dtors_aux+0x1e>
 800022a:	f7ff ffd5 	bl	80001d8 <deregister_tm_clones>
 800022e:	4b05      	ldr	r3, [pc, #20]	@ (8000244 <__do_global_dtors_aux+0x24>)
 8000230:	2b00      	cmp	r3, #0
 8000232:	d002      	beq.n	800023a <__do_global_dtors_aux+0x1a>
 8000234:	4804      	ldr	r0, [pc, #16]	@ (8000248 <__do_global_dtors_aux+0x28>)
 8000236:	e000      	b.n	800023a <__do_global_dtors_aux+0x1a>
 8000238:	bf00      	nop
 800023a:	2301      	movs	r3, #1
 800023c:	7023      	strb	r3, [r4, #0]
 800023e:	bd10      	pop	{r4, pc}
 8000240:	20000010 	.word	0x20000010
 8000244:	00000000 	.word	0x00000000
 8000248:	08001088 	.word	0x08001088

0800024c <frame_dummy>:
 800024c:	4b05      	ldr	r3, [pc, #20]	@ (8000264 <frame_dummy+0x18>)
 800024e:	b510      	push	{r4, lr}
 8000250:	2b00      	cmp	r3, #0
 8000252:	d003      	beq.n	800025c <frame_dummy+0x10>
 8000254:	4904      	ldr	r1, [pc, #16]	@ (8000268 <frame_dummy+0x1c>)
 8000256:	4805      	ldr	r0, [pc, #20]	@ (800026c <frame_dummy+0x20>)
 8000258:	e000      	b.n	800025c <frame_dummy+0x10>
 800025a:	bf00      	nop
 800025c:	f7ff ffcc 	bl	80001f8 <register_tm_clones>
 8000260:	bd10      	pop	{r4, pc}
 8000262:	46c0      	nop			@ (mov r8, r8)
 8000264:	00000000 	.word	0x00000000
 8000268:	20000014 	.word	0x20000014
 800026c:	08001088 	.word	0x08001088

08000270 <entered>:
 8000270:	f3ef 8210 	mrs	r2, PRIMASK
 8000274:	4b05      	ldr	r3, [pc, #20]	@ (800028c <entered+0x1c>)
 8000276:	601a      	str	r2, [r3, #0]
 8000278:	f3ef 8205 	mrs	r2, IPSR
 800027c:	4b04      	ldr	r3, [pc, #16]	@ (8000290 <entered+0x20>)
 800027e:	601a      	str	r2, [r3, #0]
 8000280:	4a04      	ldr	r2, [pc, #16]	@ (8000294 <entered+0x24>)
 8000282:	6813      	ldr	r3, [r2, #0]
 8000284:	3301      	adds	r3, #1
 8000286:	6013      	str	r3, [r2, #0]
 8000288:	4770      	bx	lr
 800028a:	46c0      	nop			@ (mov r8, r8)
 800028c:	2000035c 	.word	0x2000035c
 8000290:	20000358 	.word	0x20000358
 8000294:	20000360 	.word	0x20000360

08000298 <put>:
 8000298:	2180      	movs	r1, #128	@ 0x80
 800029a:	b510      	push	{r4, lr}
 800029c:	4a05      	ldr	r2, [pc, #20]	@ (80002b4 <put+0x1c>)
 800029e:	7803      	ldrb	r3, [r0, #0]
 80002a0:	2b00      	cmp	r3, #0
 80002a2:	d100      	bne.n	80002a6 <put+0xe>
 80002a4:	bd10      	pop	{r4, pc}
 80002a6:	69d4      	ldr	r4, [r2, #28]
 80002a8:	420c      	tst	r4, r1
 80002aa:	d0fc      	beq.n	80002a6 <put+0xe>
 80002ac:	3001      	adds	r0, #1
 80002ae:	6293      	str	r3, [r2, #40]	@ 0x28
 80002b0:	e7f5      	b.n	800029e <put+0x6>
 80002b2:	46c0      	nop			@ (mov r8, r8)
 80002b4:	40004400 	.word	0x40004400

080002b8 <field>:
 80002b8:	b5f0      	push	{r4, r5, r6, r7, lr}
 80002ba:	b085      	sub	sp, #20
 80002bc:	000d      	movs	r5, r1
 80002be:	2400      	movs	r4, #0
 80002c0:	f7ff ffea 	bl	8000298 <put>
 80002c4:	260a      	movs	r6, #10
 80002c6:	466b      	mov	r3, sp
 80002c8:	0028      	movs	r0, r5
 80002ca:	3303      	adds	r3, #3
 80002cc:	0031      	movs	r1, r6
 80002ce:	3401      	adds	r4, #1
 80002d0:	18e7      	adds	r7, r4, r3
 80002d2:	f7ff ff7b 	bl	80001cc <__aeabi_uidivmod>
 80002d6:	3130      	adds	r1, #48	@ 0x30
 80002d8:	7039      	strb	r1, [r7, #0]
 80002da:	0028      	movs	r0, r5
 80002dc:	0031      	movs	r1, r6
 80002de:	f7ff feef 	bl	80000c0 <__udivsi3>
 80002e2:	002f      	movs	r7, r5
 80002e4:	0005      	movs	r5, r0
 80002e6:	2f09      	cmp	r7, #9
 80002e8:	d8ed      	bhi.n	80002c6 <field+0xe>
 80002ea:	466a      	mov	r2, sp
 80002ec:	3c01      	subs	r4, #1
 80002ee:	ab01      	add	r3, sp, #4
 80002f0:	5ce3      	ldrb	r3, [r4, r3]
 80002f2:	4668      	mov	r0, sp
 80002f4:	7013      	strb	r3, [r2, #0]
 80002f6:	2300      	movs	r3, #0
 80002f8:	7053      	strb	r3, [r2, #1]
 80002fa:	f7ff ffcd 	bl	8000298 <put>
 80002fe:	2c00      	cmp	r4, #0
 8000300:	d1f3      	bne.n	80002ea <field+0x32>
 8000302:	b005      	add	sp, #20
 8000304:	bdf0      	pop	{r4, r5, r6, r7, pc}
	...

08000308 <matrix_on_psp>:
 8000308:	b510      	push	{r4, lr}
 800030a:	f3ef 8408 	mrs	r4, MSP
 800030e:	480a      	ldr	r0, [pc, #40]	@ (8000338 <matrix_on_psp+0x30>)
 8000310:	21c0      	movs	r1, #192	@ 0xc0
 8000312:	0089      	lsls	r1, r1, #2
 8000314:	1840      	adds	r0, r0, r1
 8000316:	f380 8809 	msr	PSP, r0
 800031a:	2002      	movs	r0, #2
 800031c:	f380 8814 	msr	CONTROL, r0
 8000320:	f3bf 8f6f 	isb	sy
 8000324:	f000 f9d0 	bl	80006c8 <probe_matrix>
 8000328:	2000      	movs	r0, #0
 800032a:	f380 8814 	msr	CONTROL, r0
 800032e:	f3bf 8f6f 	isb	sy
 8000332:	f384 8808 	msr	MSP, r4
 8000336:	bd10      	pop	{r4, pc}
 8000338:	20000050 	.word	0x20000050

0800033c <__NVIC_SetPriority>:
 800033c:	b510      	push	{r4, lr}
 800033e:	24ff      	movs	r4, #255	@ 0xff
 8000340:	2203      	movs	r2, #3
 8000342:	0023      	movs	r3, r4
 8000344:	4002      	ands	r2, r0
 8000346:	00d2      	lsls	r2, r2, #3
 8000348:	4093      	lsls	r3, r2
 800034a:	0189      	lsls	r1, r1, #6
 800034c:	4021      	ands	r1, r4
 800034e:	43db      	mvns	r3, r3
 8000350:	4091      	lsls	r1, r2
 8000352:	2800      	cmp	r0, #0
 8000354:	db0a      	blt.n	800036c <__NVIC_SetPriority+0x30>
 8000356:	24c0      	movs	r4, #192	@ 0xc0
 8000358:	4a07      	ldr	r2, [pc, #28]	@ (8000378 <__NVIC_SetPriority+0x3c>)
 800035a:	0880      	lsrs	r0, r0, #2
 800035c:	0080      	lsls	r0, r0, #2
 800035e:	1880      	adds	r0, r0, r2
 8000360:	00a4      	lsls	r4, r4, #2
 8000362:	5902      	ldr	r2, [r0, r4]
 8000364:	4013      	ands	r3, r2
 8000366:	430b      	orrs	r3, r1
 8000368:	5103      	str	r3, [r0, r4]
 800036a:	bd10      	pop	{r4, pc}
 800036c:	4a03      	ldr	r2, [pc, #12]	@ (800037c <__NVIC_SetPriority+0x40>)
 800036e:	6a10      	ldr	r0, [r2, #32]
 8000370:	4003      	ands	r3, r0
 8000372:	430b      	orrs	r3, r1
 8000374:	6213      	str	r3, [r2, #32]
 8000376:	e7f8      	b.n	800036a <__NVIC_SetPriority+0x2e>
 8000378:	e000e100 	.word	0xe000e100
 800037c:	e000ed00 	.word	0xe000ed00

08000380 <target_entered>:
 8000380:	4b08      	ldr	r3, [pc, #32]	@ (80003a4 <target_entered+0x24>)
 8000382:	b510      	push	{r4, lr}
 8000384:	781b      	ldrb	r3, [r3, #0]
 8000386:	2b00      	cmp	r3, #0
 8000388:	d008      	beq.n	800039c <target_entered+0x1c>
 800038a:	4a07      	ldr	r2, [pc, #28]	@ (80003a8 <target_entered+0x28>)
 800038c:	6813      	ldr	r3, [r2, #0]
 800038e:	3301      	adds	r3, #1
 8000390:	6013      	str	r3, [r2, #0]
 8000392:	f3ef 8210 	mrs	r2, PRIMASK
 8000396:	4b05      	ldr	r3, [pc, #20]	@ (80003ac <target_entered+0x2c>)
 8000398:	601a      	str	r2, [r3, #0]
 800039a:	bd10      	pop	{r4, pc}
 800039c:	f7ff ff68 	bl	8000270 <entered>
 80003a0:	e7fb      	b.n	800039a <target_entered+0x1a>
 80003a2:	46c0      	nop			@ (mov r8, r8)
 80003a4:	2000004d 	.word	0x2000004d
 80003a8:	20000044 	.word	0x20000044
 80003ac:	20000034 	.word	0x20000034

080003b0 <one>:
 80003b0:	b5f0      	push	{r4, r5, r6, r7, lr}
 80003b2:	b08b      	sub	sp, #44	@ 0x2c
 80003b4:	0004      	movs	r4, r0
 80003b6:	4d74      	ldr	r5, [pc, #464]	@ (8000588 <one+0x1d8>)
 80003b8:	9106      	str	r1, [sp, #24]
 80003ba:	9207      	str	r2, [sp, #28]
 80003bc:	2801      	cmp	r0, #1
 80003be:	d103      	bne.n	80003c8 <one+0x18>
 80003c0:	2340      	movs	r3, #64	@ 0x40
 80003c2:	69ea      	ldr	r2, [r5, #28]
 80003c4:	421a      	tst	r2, r3
 80003c6:	d0fc      	beq.n	80003c2 <one+0x12>
 80003c8:	b672      	cpsid	i
 80003ca:	22c0      	movs	r2, #192	@ 0xc0
 80003cc:	682b      	ldr	r3, [r5, #0]
 80003ce:	496f      	ldr	r1, [pc, #444]	@ (800058c <one+0x1dc>)
 80003d0:	4393      	bics	r3, r2
 80003d2:	602b      	str	r3, [r5, #0]
 80003d4:	2280      	movs	r2, #128	@ 0x80
 80003d6:	23c0      	movs	r3, #192	@ 0xc0
 80003d8:	0552      	lsls	r2, r2, #21
 80003da:	005b      	lsls	r3, r3, #1
 80003dc:	50ca      	str	r2, [r1, r3]
 80003de:	23a0      	movs	r3, #160	@ 0xa0
 80003e0:	4e6b      	ldr	r6, [pc, #428]	@ (8000590 <one+0x1e0>)
 80003e2:	051b      	lsls	r3, r3, #20
 80003e4:	6073      	str	r3, [r6, #4]
 80003e6:	231c      	movs	r3, #28
 80003e8:	9301      	str	r3, [sp, #4]
 80003ea:	2c01      	cmp	r4, #1
 80003ec:	d904      	bls.n	80003f8 <one+0x48>
 80003ee:	1ea3      	subs	r3, r4, #2
 80003f0:	1e5a      	subs	r2, r3, #1
 80003f2:	4193      	sbcs	r3, r2
 80003f4:	3b02      	subs	r3, #2
 80003f6:	9301      	str	r3, [sp, #4]
 80003f8:	9906      	ldr	r1, [sp, #24]
 80003fa:	9801      	ldr	r0, [sp, #4]
 80003fc:	f7ff ff9e 	bl	800033c <__NVIC_SetPriority>
 8000400:	9b07      	ldr	r3, [sp, #28]
 8000402:	2b00      	cmp	r3, #0
 8000404:	d00c      	beq.n	8000420 <one+0x70>
 8000406:	1ea3      	subs	r3, r4, #2
 8000408:	1e5a      	subs	r2, r3, #1
 800040a:	4193      	sbcs	r3, r2
 800040c:	4a61      	ldr	r2, [pc, #388]	@ (8000594 <one+0x1e4>)
 800040e:	425b      	negs	r3, r3
 8000410:	4013      	ands	r3, r2
 8000412:	22ff      	movs	r2, #255	@ 0xff
 8000414:	4960      	ldr	r1, [pc, #384]	@ (8000598 <one+0x1e8>)
 8000416:	0412      	lsls	r2, r2, #16
 8000418:	189b      	adds	r3, r3, r2
 800041a:	680a      	ldr	r2, [r1, #0]
 800041c:	4313      	orrs	r3, r2
 800041e:	600b      	str	r3, [r1, #0]
 8000420:	2200      	movs	r2, #0
 8000422:	2163      	movs	r1, #99	@ 0x63
 8000424:	4b5d      	ldr	r3, [pc, #372]	@ (800059c <one+0x1ec>)
 8000426:	601a      	str	r2, [r3, #0]
 8000428:	4a5d      	ldr	r2, [pc, #372]	@ (80005a0 <one+0x1f0>)
 800042a:	6011      	str	r1, [r2, #0]
 800042c:	4a5d      	ldr	r2, [pc, #372]	@ (80005a4 <one+0x1f4>)
 800042e:	6011      	str	r1, [r2, #0]
 8000430:	f3ef 8210 	mrs	r2, PRIMASK
 8000434:	f382 8810 	msr	PRIMASK, r2
 8000438:	f3bf 8f5f 	dmb	sy
 800043c:	2c00      	cmp	r4, #0
 800043e:	d000      	beq.n	8000442 <one+0x92>
 8000440:	e076      	b.n	8000530 <one+0x180>
 8000442:	2180      	movs	r1, #128	@ 0x80
 8000444:	4a58      	ldr	r2, [pc, #352]	@ (80005a8 <one+0x1f8>)
 8000446:	0549      	lsls	r1, r1, #21
 8000448:	6051      	str	r1, [r2, #4]
 800044a:	f3bf 8f4f 	dsb	sy
 800044e:	f3bf 8f6f 	isb	sy
 8000452:	2200      	movs	r2, #0
 8000454:	9208      	str	r2, [sp, #32]
 8000456:	9a08      	ldr	r2, [sp, #32]
 8000458:	2a7f      	cmp	r2, #127	@ 0x7f
 800045a:	d800      	bhi.n	800045e <one+0xae>
 800045c:	e077      	b.n	800054e <one+0x19e>
 800045e:	681a      	ldr	r2, [r3, #0]
 8000460:	9202      	str	r2, [sp, #8]
 8000462:	f3ef 8710 	mrs	r7, PRIMASK
 8000466:	2200      	movs	r2, #0
 8000468:	f382 8810 	msr	PRIMASK, r2
 800046c:	f3bf 8f6f 	isb	sy
 8000470:	494e      	ldr	r1, [pc, #312]	@ (80005ac <one+0x1fc>)
 8000472:	9209      	str	r2, [sp, #36]	@ 0x24
 8000474:	9a09      	ldr	r2, [sp, #36]	@ 0x24
 8000476:	428a      	cmp	r2, r1
 8000478:	d800      	bhi.n	800047c <one+0xcc>
 800047a:	e06c      	b.n	8000556 <one+0x1a6>
 800047c:	b672      	cpsid	i
 800047e:	22c0      	movs	r2, #192	@ 0xc0
 8000480:	681b      	ldr	r3, [r3, #0]
 8000482:	4942      	ldr	r1, [pc, #264]	@ (800058c <one+0x1dc>)
 8000484:	9303      	str	r3, [sp, #12]
 8000486:	4b46      	ldr	r3, [pc, #280]	@ (80005a0 <one+0x1f0>)
 8000488:	681b      	ldr	r3, [r3, #0]
 800048a:	9304      	str	r3, [sp, #16]
 800048c:	4b45      	ldr	r3, [pc, #276]	@ (80005a4 <one+0x1f4>)
 800048e:	681b      	ldr	r3, [r3, #0]
 8000490:	9305      	str	r3, [sp, #20]
 8000492:	682b      	ldr	r3, [r5, #0]
 8000494:	4393      	bics	r3, r2
 8000496:	602b      	str	r3, [r5, #0]
 8000498:	2280      	movs	r2, #128	@ 0x80
 800049a:	23c0      	movs	r3, #192	@ 0xc0
 800049c:	0552      	lsls	r2, r2, #21
 800049e:	005b      	lsls	r3, r3, #1
 80004a0:	50ca      	str	r2, [r1, r3]
 80004a2:	23a0      	movs	r3, #160	@ 0xa0
 80004a4:	051b      	lsls	r3, r3, #20
 80004a6:	6073      	str	r3, [r6, #4]
 80004a8:	b662      	cpsie	i
 80004aa:	2500      	movs	r5, #0
 80004ac:	2f01      	cmp	r7, #1
 80004ae:	d05b      	beq.n	8000568 <one+0x1b8>
 80004b0:	4a3f      	ldr	r2, [pc, #252]	@ (80005b0 <one+0x200>)
 80004b2:	6813      	ldr	r3, [r2, #0]
 80004b4:	3301      	adds	r3, #1
 80004b6:	6013      	str	r3, [r2, #0]
 80004b8:	2d00      	cmp	r5, #0
 80004ba:	d103      	bne.n	80004c4 <one+0x114>
 80004bc:	4a3d      	ldr	r2, [pc, #244]	@ (80005b4 <one+0x204>)
 80004be:	6813      	ldr	r3, [r2, #0]
 80004c0:	3301      	adds	r3, #1
 80004c2:	6013      	str	r3, [r2, #0]
 80004c4:	483c      	ldr	r0, [pc, #240]	@ (80005b8 <one+0x208>)
 80004c6:	f7ff fee7 	bl	8000298 <put>
 80004ca:	483c      	ldr	r0, [pc, #240]	@ (80005bc <one+0x20c>)
 80004cc:	2c02      	cmp	r4, #2
 80004ce:	d802      	bhi.n	80004d6 <one+0x126>
 80004d0:	4b3b      	ldr	r3, [pc, #236]	@ (80005c0 <one+0x210>)
 80004d2:	00a4      	lsls	r4, r4, #2
 80004d4:	58e0      	ldr	r0, [r4, r3]
 80004d6:	f7ff fedf 	bl	8000298 <put>
 80004da:	f3ef 8114 	mrs	r1, CONTROL
 80004de:	0789      	lsls	r1, r1, #30
 80004e0:	4838      	ldr	r0, [pc, #224]	@ (80005c4 <one+0x214>)
 80004e2:	0fc9      	lsrs	r1, r1, #31
 80004e4:	f7ff fee8 	bl	80002b8 <field>
 80004e8:	4837      	ldr	r0, [pc, #220]	@ (80005c8 <one+0x218>)
 80004ea:	9906      	ldr	r1, [sp, #24]
 80004ec:	f7ff fee4 	bl	80002b8 <field>
 80004f0:	4836      	ldr	r0, [pc, #216]	@ (80005cc <one+0x21c>)
 80004f2:	9907      	ldr	r1, [sp, #28]
 80004f4:	f7ff fee0 	bl	80002b8 <field>
 80004f8:	0039      	movs	r1, r7
 80004fa:	4835      	ldr	r0, [pc, #212]	@ (80005d0 <one+0x220>)
 80004fc:	f7ff fedc 	bl	80002b8 <field>
 8000500:	4834      	ldr	r0, [pc, #208]	@ (80005d4 <one+0x224>)
 8000502:	9902      	ldr	r1, [sp, #8]
 8000504:	f7ff fed8 	bl	80002b8 <field>
 8000508:	4833      	ldr	r0, [pc, #204]	@ (80005d8 <one+0x228>)
 800050a:	9903      	ldr	r1, [sp, #12]
 800050c:	f7ff fed4 	bl	80002b8 <field>
 8000510:	4832      	ldr	r0, [pc, #200]	@ (80005dc <one+0x22c>)
 8000512:	9904      	ldr	r1, [sp, #16]
 8000514:	f7ff fed0 	bl	80002b8 <field>
 8000518:	4831      	ldr	r0, [pc, #196]	@ (80005e0 <one+0x230>)
 800051a:	9905      	ldr	r1, [sp, #20]
 800051c:	f7ff fecc 	bl	80002b8 <field>
 8000520:	4830      	ldr	r0, [pc, #192]	@ (80005e4 <one+0x234>)
 8000522:	2d00      	cmp	r5, #0
 8000524:	d000      	beq.n	8000528 <one+0x178>
 8000526:	4830      	ldr	r0, [pc, #192]	@ (80005e8 <one+0x238>)
 8000528:	f7ff feb6 	bl	8000298 <put>
 800052c:	b00b      	add	sp, #44	@ 0x2c
 800052e:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000530:	2c01      	cmp	r4, #1
 8000532:	d104      	bne.n	800053e <one+0x18e>
 8000534:	2280      	movs	r2, #128	@ 0x80
 8000536:	6829      	ldr	r1, [r5, #0]
 8000538:	430a      	orrs	r2, r1
 800053a:	602a      	str	r2, [r5, #0]
 800053c:	e785      	b.n	800044a <one+0x9a>
 800053e:	2280      	movs	r2, #128	@ 0x80
 8000540:	2c02      	cmp	r4, #2
 8000542:	d102      	bne.n	800054a <one+0x19a>
 8000544:	0552      	lsls	r2, r2, #21
 8000546:	6072      	str	r2, [r6, #4]
 8000548:	e77f      	b.n	800044a <one+0x9a>
 800054a:	04d2      	lsls	r2, r2, #19
 800054c:	e7fb      	b.n	8000546 <one+0x196>
 800054e:	46c0      	nop			@ (mov r8, r8)
 8000550:	9a08      	ldr	r2, [sp, #32]
 8000552:	3201      	adds	r2, #1
 8000554:	e77e      	b.n	8000454 <one+0xa4>
 8000556:	681a      	ldr	r2, [r3, #0]
 8000558:	2a00      	cmp	r2, #0
 800055a:	d000      	beq.n	800055e <one+0x1ae>
 800055c:	e78e      	b.n	800047c <one+0xcc>
 800055e:	46c0      	nop			@ (mov r8, r8)
 8000560:	9a09      	ldr	r2, [sp, #36]	@ 0x24
 8000562:	3201      	adds	r2, #1
 8000564:	9209      	str	r2, [sp, #36]	@ 0x24
 8000566:	e785      	b.n	8000474 <one+0xc4>
 8000568:	9b03      	ldr	r3, [sp, #12]
 800056a:	2b01      	cmp	r3, #1
 800056c:	d1a0      	bne.n	80004b0 <one+0x100>
 800056e:	9b02      	ldr	r3, [sp, #8]
 8000570:	9a04      	ldr	r2, [sp, #16]
 8000572:	4313      	orrs	r3, r2
 8000574:	42ab      	cmp	r3, r5
 8000576:	d19b      	bne.n	80004b0 <one+0x100>
 8000578:	9d01      	ldr	r5, [sp, #4]
 800057a:	9b05      	ldr	r3, [sp, #20]
 800057c:	3510      	adds	r5, #16
 800057e:	1aed      	subs	r5, r5, r3
 8000580:	426b      	negs	r3, r5
 8000582:	415d      	adcs	r5, r3
 8000584:	e794      	b.n	80004b0 <one+0x100>
 8000586:	46c0      	nop			@ (mov r8, r8)
 8000588:	40004400 	.word	0x40004400
 800058c:	e000e100 	.word	0xe000e100
 8000590:	e000ed00 	.word	0xe000ed00
 8000594:	fe010000 	.word	0xfe010000
 8000598:	e000ed20 	.word	0xe000ed20
 800059c:	20000360 	.word	0x20000360
 80005a0:	2000035c 	.word	0x2000035c
 80005a4:	20000358 	.word	0x20000358
 80005a8:	e000e1fc 	.word	0xe000e1fc
 80005ac:	0001869f 	.word	0x0001869f
 80005b0:	20000354 	.word	0x20000354
 80005b4:	20000350 	.word	0x20000350
 80005b8:	080010c6 	.word	0x080010c6
 80005bc:	080010a0 	.word	0x080010a0
 80005c0:	0800125c 	.word	0x0800125c
 80005c4:	080010d6 	.word	0x080010d6
 80005c8:	080010e3 	.word	0x080010e3
 80005cc:	080010ee 	.word	0x080010ee
 80005d0:	080010f7 	.word	0x080010f7
 80005d4:	08001101 	.word	0x08001101
 80005d8:	08001110 	.word	0x08001110
 80005dc:	08001120 	.word	0x08001120
 80005e0:	08001132 	.word	0x08001132
 80005e4:	080010b7 	.word	0x080010b7
 80005e8:	080010a8 	.word	0x080010a8

080005ec <PendSV_Handler>:
 80005ec:	b510      	push	{r4, lr}
 80005ee:	f7ff fec7 	bl	8000380 <target_entered>
 80005f2:	bd10      	pop	{r4, pc}

080005f4 <USART2_IRQHandler>:
 80005f4:	b507      	push	{r0, r1, r2, lr}
 80005f6:	21c0      	movs	r1, #192	@ 0xc0
 80005f8:	4a23      	ldr	r2, [pc, #140]	@ (8000688 <USART2_IRQHandler+0x94>)
 80005fa:	6813      	ldr	r3, [r2, #0]
 80005fc:	438b      	bics	r3, r1
 80005fe:	6013      	str	r3, [r2, #0]
 8000600:	4b22      	ldr	r3, [pc, #136]	@ (800068c <USART2_IRQHandler+0x98>)
 8000602:	781b      	ldrb	r3, [r3, #0]
 8000604:	2b00      	cmp	r3, #0
 8000606:	d03b      	beq.n	8000680 <USART2_IRQHandler+0x8c>
 8000608:	2301      	movs	r3, #1
 800060a:	4a21      	ldr	r2, [pc, #132]	@ (8000690 <USART2_IRQHandler+0x9c>)
 800060c:	6013      	str	r3, [r2, #0]
 800060e:	b672      	cpsid	i
 8000610:	f3ef 8310 	mrs	r3, PRIMASK
 8000614:	f383 8810 	msr	PRIMASK, r3
 8000618:	4b1e      	ldr	r3, [pc, #120]	@ (8000694 <USART2_IRQHandler+0xa0>)
 800061a:	781b      	ldrb	r3, [r3, #0]
 800061c:	4259      	negs	r1, r3
 800061e:	414b      	adcs	r3, r1
 8000620:	21c0      	movs	r1, #192	@ 0xc0
 8000622:	425b      	negs	r3, r3
 8000624:	0509      	lsls	r1, r1, #20
 8000626:	400b      	ands	r3, r1
 8000628:	2180      	movs	r1, #128	@ 0x80
 800062a:	04c9      	lsls	r1, r1, #19
 800062c:	185b      	adds	r3, r3, r1
 800062e:	491a      	ldr	r1, [pc, #104]	@ (8000698 <USART2_IRQHandler+0xa4>)
 8000630:	604b      	str	r3, [r1, #4]
 8000632:	f3bf 8f4f 	dsb	sy
 8000636:	f3bf 8f6f 	isb	sy
 800063a:	2300      	movs	r3, #0
 800063c:	9300      	str	r3, [sp, #0]
 800063e:	9b00      	ldr	r3, [sp, #0]
 8000640:	2b7f      	cmp	r3, #127	@ 0x7f
 8000642:	d915      	bls.n	8000670 <USART2_IRQHandler+0x7c>
 8000644:	4915      	ldr	r1, [pc, #84]	@ (800069c <USART2_IRQHandler+0xa8>)
 8000646:	4b16      	ldr	r3, [pc, #88]	@ (80006a0 <USART2_IRQHandler+0xac>)
 8000648:	6808      	ldr	r0, [r1, #0]
 800064a:	6018      	str	r0, [r3, #0]
 800064c:	b662      	cpsie	i
 800064e:	f3bf 8f6f 	isb	sy
 8000652:	2300      	movs	r3, #0
 8000654:	9301      	str	r3, [sp, #4]
 8000656:	9b01      	ldr	r3, [sp, #4]
 8000658:	2b7f      	cmp	r3, #127	@ 0x7f
 800065a:	d90d      	bls.n	8000678 <USART2_IRQHandler+0x84>
 800065c:	6809      	ldr	r1, [r1, #0]
 800065e:	4b11      	ldr	r3, [pc, #68]	@ (80006a4 <USART2_IRQHandler+0xb0>)
 8000660:	6019      	str	r1, [r3, #0]
 8000662:	f3ef 8105 	mrs	r1, IPSR
 8000666:	4b10      	ldr	r3, [pc, #64]	@ (80006a8 <USART2_IRQHandler+0xb4>)
 8000668:	6019      	str	r1, [r3, #0]
 800066a:	2302      	movs	r3, #2
 800066c:	6013      	str	r3, [r2, #0]
 800066e:	bd07      	pop	{r0, r1, r2, pc}
 8000670:	46c0      	nop			@ (mov r8, r8)
 8000672:	9b00      	ldr	r3, [sp, #0]
 8000674:	3301      	adds	r3, #1
 8000676:	e7e1      	b.n	800063c <USART2_IRQHandler+0x48>
 8000678:	46c0      	nop			@ (mov r8, r8)
 800067a:	9b01      	ldr	r3, [sp, #4]
 800067c:	3301      	adds	r3, #1
 800067e:	e7e9      	b.n	8000654 <USART2_IRQHandler+0x60>
 8000680:	f7ff fdf6 	bl	8000270 <entered>
 8000684:	e7f3      	b.n	800066e <USART2_IRQHandler+0x7a>
 8000686:	46c0      	nop			@ (mov r8, r8)
 8000688:	40004400 	.word	0x40004400
 800068c:	2000004d 	.word	0x2000004d
 8000690:	20000048 	.word	0x20000048
 8000694:	2000004c 	.word	0x2000004c
 8000698:	e000ed00 	.word	0xe000ed00
 800069c:	20000044 	.word	0x20000044
 80006a0:	20000040 	.word	0x20000040
 80006a4:	2000003c 	.word	0x2000003c
 80006a8:	20000038 	.word	0x20000038

080006ac <SysTick_Handler>:
 80006ac:	4b05      	ldr	r3, [pc, #20]	@ (80006c4 <SysTick_Handler+0x18>)
 80006ae:	b510      	push	{r4, lr}
 80006b0:	781b      	ldrb	r3, [r3, #0]
 80006b2:	2b00      	cmp	r3, #0
 80006b4:	d002      	beq.n	80006bc <SysTick_Handler+0x10>
 80006b6:	f7ff fe63 	bl	8000380 <target_entered>
 80006ba:	bd10      	pop	{r4, pc}
 80006bc:	f000 fa5a 	bl	8000b74 <HAL_IncTick>
 80006c0:	e7fb      	b.n	80006ba <SysTick_Handler+0xe>
 80006c2:	46c0      	nop			@ (mov r8, r8)
 80006c4:	20000364 	.word	0x20000364

080006c8 <probe_matrix>:
 80006c8:	b5f0      	push	{r4, r5, r6, r7, lr}
 80006ca:	2500      	movs	r5, #0
 80006cc:	b08d      	sub	sp, #52	@ 0x34
 80006ce:	2400      	movs	r4, #0
 80006d0:	0021      	movs	r1, r4
 80006d2:	2200      	movs	r2, #0
 80006d4:	0028      	movs	r0, r5
 80006d6:	3401      	adds	r4, #1
 80006d8:	f7ff fe6a 	bl	80003b0 <one>
 80006dc:	2c04      	cmp	r4, #4
 80006de:	d1f7      	bne.n	80006d0 <probe_matrix+0x8>
 80006e0:	3501      	adds	r5, #1
 80006e2:	2d04      	cmp	r5, #4
 80006e4:	d1f3      	bne.n	80006ce <probe_matrix+0x6>
 80006e6:	2201      	movs	r2, #1
 80006e8:	2103      	movs	r1, #3
 80006ea:	2002      	movs	r0, #2
 80006ec:	f7ff fe60 	bl	80003b0 <one>
 80006f0:	2103      	movs	r1, #3
 80006f2:	2201      	movs	r2, #1
 80006f4:	0008      	movs	r0, r1
 80006f6:	f7ff fe5b 	bl	80003b0 <one>
 80006fa:	2300      	movs	r3, #0
 80006fc:	2701      	movs	r7, #1
 80006fe:	9301      	str	r3, [sp, #4]
 8000700:	9b01      	ldr	r3, [sp, #4]
 8000702:	425b      	negs	r3, r3
 8000704:	001a      	movs	r2, r3
 8000706:	403a      	ands	r2, r7
 8000708:	9207      	str	r2, [sp, #28]
 800070a:	423b      	tst	r3, r7
 800070c:	d100      	bne.n	8000710 <probe_matrix+0x48>
 800070e:	e0c0      	b.n	8000892 <probe_matrix+0x1ca>
 8000710:	23ff      	movs	r3, #255	@ 0xff
 8000712:	061b      	lsls	r3, r3, #24
 8000714:	9308      	str	r3, [sp, #32]
 8000716:	4b62      	ldr	r3, [pc, #392]	@ (80008a0 <probe_matrix+0x1d8>)
 8000718:	2400      	movs	r4, #0
 800071a:	0026      	movs	r6, r4
 800071c:	9309      	str	r3, [sp, #36]	@ 0x24
 800071e:	b672      	cpsid	i
 8000720:	23a0      	movs	r3, #160	@ 0xa0
 8000722:	22c0      	movs	r2, #192	@ 0xc0
 8000724:	2180      	movs	r1, #128	@ 0x80
 8000726:	4d5f      	ldr	r5, [pc, #380]	@ (80008a4 <probe_matrix+0x1dc>)
 8000728:	051b      	lsls	r3, r3, #20
 800072a:	606b      	str	r3, [r5, #4]
 800072c:	4b5e      	ldr	r3, [pc, #376]	@ (80008a8 <probe_matrix+0x1e0>)
 800072e:	0549      	lsls	r1, r1, #21
 8000730:	0052      	lsls	r2, r2, #1
 8000732:	5099      	str	r1, [r3, r2]
 8000734:	0039      	movs	r1, r7
 8000736:	2c02      	cmp	r4, #2
 8000738:	d100      	bne.n	800073c <probe_matrix+0x74>
 800073a:	2103      	movs	r1, #3
 800073c:	201c      	movs	r0, #28
 800073e:	f7ff fdfd 	bl	800033c <__NVIC_SetPriority>
 8000742:	9b07      	ldr	r3, [sp, #28]
 8000744:	2103      	movs	r1, #3
 8000746:	1e98      	subs	r0, r3, #2
 8000748:	b240      	sxtb	r0, r0
 800074a:	2c02      	cmp	r4, #2
 800074c:	d100      	bne.n	8000750 <probe_matrix+0x88>
 800074e:	0039      	movs	r1, r7
 8000750:	f7ff fdf4 	bl	800033c <__NVIC_SetPriority>
 8000754:	2c01      	cmp	r4, #1
 8000756:	d104      	bne.n	8000762 <probe_matrix+0x9a>
 8000758:	4a54      	ldr	r2, [pc, #336]	@ (80008ac <probe_matrix+0x1e4>)
 800075a:	9908      	ldr	r1, [sp, #32]
 800075c:	6813      	ldr	r3, [r2, #0]
 800075e:	430b      	orrs	r3, r1
 8000760:	6013      	str	r3, [r2, #0]
 8000762:	9a07      	ldr	r2, [sp, #28]
 8000764:	4b52      	ldr	r3, [pc, #328]	@ (80008b0 <probe_matrix+0x1e8>)
 8000766:	4853      	ldr	r0, [pc, #332]	@ (80008b4 <probe_matrix+0x1ec>)
 8000768:	701a      	strb	r2, [r3, #0]
 800076a:	2363      	movs	r3, #99	@ 0x63
 800076c:	4952      	ldr	r1, [pc, #328]	@ (80008b8 <probe_matrix+0x1f0>)
 800076e:	4a53      	ldr	r2, [pc, #332]	@ (80008bc <probe_matrix+0x1f4>)
 8000770:	600e      	str	r6, [r1, #0]
 8000772:	6016      	str	r6, [r2, #0]
 8000774:	6003      	str	r3, [r0, #0]
 8000776:	4852      	ldr	r0, [pc, #328]	@ (80008c0 <probe_matrix+0x1f8>)
 8000778:	6003      	str	r3, [r0, #0]
 800077a:	4852      	ldr	r0, [pc, #328]	@ (80008c4 <probe_matrix+0x1fc>)
 800077c:	6003      	str	r3, [r0, #0]
 800077e:	4852      	ldr	r0, [pc, #328]	@ (80008c8 <probe_matrix+0x200>)
 8000780:	6003      	str	r3, [r0, #0]
 8000782:	2080      	movs	r0, #128	@ 0x80
 8000784:	4b51      	ldr	r3, [pc, #324]	@ (80008cc <probe_matrix+0x204>)
 8000786:	0540      	lsls	r0, r0, #21
 8000788:	701f      	strb	r7, [r3, #0]
 800078a:	4b51      	ldr	r3, [pc, #324]	@ (80008d0 <probe_matrix+0x208>)
 800078c:	6058      	str	r0, [r3, #4]
 800078e:	b662      	cpsie	i
 8000790:	f3bf 8f6f 	isb	sy
 8000794:	484f      	ldr	r0, [pc, #316]	@ (80008d4 <probe_matrix+0x20c>)
 8000796:	960b      	str	r6, [sp, #44]	@ 0x2c
 8000798:	9b0b      	ldr	r3, [sp, #44]	@ 0x2c
 800079a:	4283      	cmp	r3, r0
 800079c:	d805      	bhi.n	80007aa <probe_matrix+0xe2>
 800079e:	680b      	ldr	r3, [r1, #0]
 80007a0:	2b02      	cmp	r3, #2
 80007a2:	d171      	bne.n	8000888 <probe_matrix+0x1c0>
 80007a4:	6813      	ldr	r3, [r2, #0]
 80007a6:	2b00      	cmp	r3, #0
 80007a8:	d06e      	beq.n	8000888 <probe_matrix+0x1c0>
 80007aa:	b672      	cpsid	i
 80007ac:	6813      	ldr	r3, [r2, #0]
 80007ae:	4a47      	ldr	r2, [pc, #284]	@ (80008cc <probe_matrix+0x204>)
 80007b0:	9302      	str	r3, [sp, #8]
 80007b2:	4b40      	ldr	r3, [pc, #256]	@ (80008b4 <probe_matrix+0x1ec>)
 80007b4:	21c0      	movs	r1, #192	@ 0xc0
 80007b6:	681b      	ldr	r3, [r3, #0]
 80007b8:	2080      	movs	r0, #128	@ 0x80
 80007ba:	9303      	str	r3, [sp, #12]
 80007bc:	4b40      	ldr	r3, [pc, #256]	@ (80008c0 <probe_matrix+0x1f8>)
 80007be:	0049      	lsls	r1, r1, #1
 80007c0:	681b      	ldr	r3, [r3, #0]
 80007c2:	0540      	lsls	r0, r0, #21
 80007c4:	9304      	str	r3, [sp, #16]
 80007c6:	4b3f      	ldr	r3, [pc, #252]	@ (80008c4 <probe_matrix+0x1fc>)
 80007c8:	681b      	ldr	r3, [r3, #0]
 80007ca:	9305      	str	r3, [sp, #20]
 80007cc:	4b3e      	ldr	r3, [pc, #248]	@ (80008c8 <probe_matrix+0x200>)
 80007ce:	681b      	ldr	r3, [r3, #0]
 80007d0:	9306      	str	r3, [sp, #24]
 80007d2:	4b39      	ldr	r3, [pc, #228]	@ (80008b8 <probe_matrix+0x1f0>)
 80007d4:	681b      	ldr	r3, [r3, #0]
 80007d6:	7016      	strb	r6, [r2, #0]
 80007d8:	22a0      	movs	r2, #160	@ 0xa0
 80007da:	0512      	lsls	r2, r2, #20
 80007dc:	606a      	str	r2, [r5, #4]
 80007de:	4a32      	ldr	r2, [pc, #200]	@ (80008a8 <probe_matrix+0x1e0>)
 80007e0:	5050      	str	r0, [r2, r1]
 80007e2:	b662      	cpsie	i
 80007e4:	2500      	movs	r5, #0
 80007e6:	2b02      	cmp	r3, #2
 80007e8:	d110      	bne.n	800080c <probe_matrix+0x144>
 80007ea:	9b02      	ldr	r3, [sp, #8]
 80007ec:	2b01      	cmp	r3, #1
 80007ee:	d10d      	bne.n	800080c <probe_matrix+0x144>
 80007f0:	1ea3      	subs	r3, r4, #2
 80007f2:	425a      	negs	r2, r3
 80007f4:	4153      	adcs	r3, r2
 80007f6:	9a04      	ldr	r2, [sp, #16]
 80007f8:	429a      	cmp	r2, r3
 80007fa:	d107      	bne.n	800080c <probe_matrix+0x144>
 80007fc:	9b05      	ldr	r3, [sp, #20]
 80007fe:	2b2c      	cmp	r3, #44	@ 0x2c
 8000800:	d104      	bne.n	800080c <probe_matrix+0x144>
 8000802:	9b06      	ldr	r3, [sp, #24]
 8000804:	9d03      	ldr	r5, [sp, #12]
 8000806:	431d      	orrs	r5, r3
 8000808:	426b      	negs	r3, r5
 800080a:	415d      	adcs	r5, r3
 800080c:	4a32      	ldr	r2, [pc, #200]	@ (80008d8 <probe_matrix+0x210>)
 800080e:	6813      	ldr	r3, [r2, #0]
 8000810:	3301      	adds	r3, #1
 8000812:	6013      	str	r3, [r2, #0]
 8000814:	2d00      	cmp	r5, #0
 8000816:	d103      	bne.n	8000820 <probe_matrix+0x158>
 8000818:	4a30      	ldr	r2, [pc, #192]	@ (80008dc <probe_matrix+0x214>)
 800081a:	6813      	ldr	r3, [r2, #0]
 800081c:	3301      	adds	r3, #1
 800081e:	6013      	str	r3, [r2, #0]
 8000820:	482f      	ldr	r0, [pc, #188]	@ (80008e0 <probe_matrix+0x218>)
 8000822:	f7ff fd39 	bl	8000298 <put>
 8000826:	9809      	ldr	r0, [sp, #36]	@ 0x24
 8000828:	f7ff fd36 	bl	8000298 <put>
 800082c:	f3ef 8114 	mrs	r1, CONTROL
 8000830:	0849      	lsrs	r1, r1, #1
 8000832:	482c      	ldr	r0, [pc, #176]	@ (80008e4 <probe_matrix+0x21c>)
 8000834:	4039      	ands	r1, r7
 8000836:	f7ff fd3f 	bl	80002b8 <field>
 800083a:	0021      	movs	r1, r4
 800083c:	482a      	ldr	r0, [pc, #168]	@ (80008e8 <probe_matrix+0x220>)
 800083e:	f7ff fd3b 	bl	80002b8 <field>
 8000842:	482a      	ldr	r0, [pc, #168]	@ (80008ec <probe_matrix+0x224>)
 8000844:	9903      	ldr	r1, [sp, #12]
 8000846:	f7ff fd37 	bl	80002b8 <field>
 800084a:	4829      	ldr	r0, [pc, #164]	@ (80008f0 <probe_matrix+0x228>)
 800084c:	9904      	ldr	r1, [sp, #16]
 800084e:	f7ff fd33 	bl	80002b8 <field>
 8000852:	4828      	ldr	r0, [pc, #160]	@ (80008f4 <probe_matrix+0x22c>)
 8000854:	9902      	ldr	r1, [sp, #8]
 8000856:	f7ff fd2f 	bl	80002b8 <field>
 800085a:	4827      	ldr	r0, [pc, #156]	@ (80008f8 <probe_matrix+0x230>)
 800085c:	9905      	ldr	r1, [sp, #20]
 800085e:	f7ff fd2b 	bl	80002b8 <field>
 8000862:	4826      	ldr	r0, [pc, #152]	@ (80008fc <probe_matrix+0x234>)
 8000864:	9906      	ldr	r1, [sp, #24]
 8000866:	f7ff fd27 	bl	80002b8 <field>
 800086a:	4825      	ldr	r0, [pc, #148]	@ (8000900 <probe_matrix+0x238>)
 800086c:	2d00      	cmp	r5, #0
 800086e:	d000      	beq.n	8000872 <probe_matrix+0x1aa>
 8000870:	4824      	ldr	r0, [pc, #144]	@ (8000904 <probe_matrix+0x23c>)
 8000872:	3401      	adds	r4, #1
 8000874:	f7ff fd10 	bl	8000298 <put>
 8000878:	2c03      	cmp	r4, #3
 800087a:	d000      	beq.n	800087e <probe_matrix+0x1b6>
 800087c:	e74f      	b.n	800071e <probe_matrix+0x56>
 800087e:	9b01      	ldr	r3, [sp, #4]
 8000880:	2b00      	cmp	r3, #0
 8000882:	d10b      	bne.n	800089c <probe_matrix+0x1d4>
 8000884:	9701      	str	r7, [sp, #4]
 8000886:	e73b      	b.n	8000700 <probe_matrix+0x38>
 8000888:	46c0      	nop			@ (mov r8, r8)
 800088a:	9b0b      	ldr	r3, [sp, #44]	@ 0x2c
 800088c:	3301      	adds	r3, #1
 800088e:	930b      	str	r3, [sp, #44]	@ 0x2c
 8000890:	e782      	b.n	8000798 <probe_matrix+0xd0>
 8000892:	23ff      	movs	r3, #255	@ 0xff
 8000894:	041b      	lsls	r3, r3, #16
 8000896:	9308      	str	r3, [sp, #32]
 8000898:	4b1b      	ldr	r3, [pc, #108]	@ (8000908 <probe_matrix+0x240>)
 800089a:	e73d      	b.n	8000718 <probe_matrix+0x50>
 800089c:	b00d      	add	sp, #52	@ 0x34
 800089e:	bdf0      	pop	{r4, r5, r6, r7, pc}
 80008a0:	080010a0 	.word	0x080010a0
 80008a4:	e000ed00 	.word	0xe000ed00
 80008a8:	e000e100 	.word	0xe000e100
 80008ac:	e000ed20 	.word	0xe000ed20
 80008b0:	2000004c 	.word	0x2000004c
 80008b4:	20000040 	.word	0x20000040
 80008b8:	20000048 	.word	0x20000048
 80008bc:	20000044 	.word	0x20000044
 80008c0:	2000003c 	.word	0x2000003c
 80008c4:	20000038 	.word	0x20000038
 80008c8:	20000034 	.word	0x20000034
 80008cc:	2000004d 	.word	0x2000004d
 80008d0:	e000e1fc 	.word	0xe000e1fc
 80008d4:	0001869f 	.word	0x0001869f
 80008d8:	20000030 	.word	0x20000030
 80008dc:	2000002c 	.word	0x2000002c
 80008e0:	08001141 	.word	0x08001141
 80008e4:	080010d6 	.word	0x080010d6
 80008e8:	08001153 	.word	0x08001153
 80008ec:	08001101 	.word	0x08001101
 80008f0:	08001161 	.word	0x08001161
 80008f4:	08001176 	.word	0x08001176
 80008f8:	08001185 	.word	0x08001185
 80008fc:	08001191 	.word	0x08001191
 8000900:	080010b7 	.word	0x080010b7
 8000904:	080010a8 	.word	0x080010a8
 8000908:	080011a2 	.word	0x080011a2

0800090c <main>:
 800090c:	b5f0      	push	{r4, r5, r6, r7, lr}
 800090e:	b091      	sub	sp, #68	@ 0x44
 8000910:	f000 f91c 	bl	8000b4c <HAL_Init>
 8000914:	2218      	movs	r2, #24
 8000916:	2100      	movs	r1, #0
 8000918:	a80a      	add	r0, sp, #40	@ 0x28
 800091a:	f000 fbad 	bl	8001078 <memset>
 800091e:	2302      	movs	r3, #2
 8000920:	2400      	movs	r4, #0
 8000922:	9309      	str	r3, [sp, #36]	@ 0x24
 8000924:	33fe      	adds	r3, #254	@ 0xfe
 8000926:	930c      	str	r3, [sp, #48]	@ 0x30
 8000928:	3bc0      	subs	r3, #192	@ 0xc0
 800092a:	930e      	str	r3, [sp, #56]	@ 0x38
 800092c:	a809      	add	r0, sp, #36	@ 0x24
 800092e:	3b39      	subs	r3, #57	@ 0x39
 8000930:	9304      	str	r3, [sp, #16]
 8000932:	9405      	str	r4, [sp, #20]
 8000934:	9406      	str	r4, [sp, #24]
 8000936:	9407      	str	r4, [sp, #28]
 8000938:	9408      	str	r4, [sp, #32]
 800093a:	f000 f971 	bl	8000c20 <HAL_RCC_OscConfig>
 800093e:	9401      	str	r4, [sp, #4]
 8000940:	42a0      	cmp	r0, r4
 8000942:	d106      	bne.n	8000952 <main+0x46>
 8000944:	2101      	movs	r1, #1
 8000946:	a804      	add	r0, sp, #16
 8000948:	f000 fac6 	bl	8000ed8 <HAL_RCC_ClockConfig>
 800094c:	4242      	negs	r2, r0
 800094e:	4142      	adcs	r2, r0
 8000950:	9201      	str	r2, [sp, #4]
 8000952:	2701      	movs	r7, #1
 8000954:	2180      	movs	r1, #128	@ 0x80
 8000956:	4b3c      	ldr	r3, [pc, #240]	@ (8000a48 <main+0x13c>)
 8000958:	0289      	lsls	r1, r1, #10
 800095a:	6b5a      	ldr	r2, [r3, #52]	@ 0x34
 800095c:	2500      	movs	r5, #0
 800095e:	433a      	orrs	r2, r7
 8000960:	635a      	str	r2, [r3, #52]	@ 0x34
 8000962:	6b5a      	ldr	r2, [r3, #52]	@ 0x34
 8000964:	4c39      	ldr	r4, [pc, #228]	@ (8000a4c <main+0x140>)
 8000966:	403a      	ands	r2, r7
 8000968:	9202      	str	r2, [sp, #8]
 800096a:	9a02      	ldr	r2, [sp, #8]
 800096c:	6bda      	ldr	r2, [r3, #60]	@ 0x3c
 800096e:	4e38      	ldr	r6, [pc, #224]	@ (8000a50 <main+0x144>)
 8000970:	430a      	orrs	r2, r1
 8000972:	63da      	str	r2, [r3, #60]	@ 0x3c
 8000974:	6bdb      	ldr	r3, [r3, #60]	@ 0x3c
 8000976:	2230      	movs	r2, #48	@ 0x30
 8000978:	400b      	ands	r3, r1
 800097a:	9303      	str	r3, [sp, #12]
 800097c:	9b03      	ldr	r3, [sp, #12]
 800097e:	23a0      	movs	r3, #160	@ 0xa0
 8000980:	05db      	lsls	r3, r3, #23
 8000982:	6819      	ldr	r1, [r3, #0]
 8000984:	4391      	bics	r1, r2
 8000986:	3a10      	subs	r2, #16
 8000988:	430a      	orrs	r2, r1
 800098a:	601a      	str	r2, [r3, #0]
 800098c:	6a19      	ldr	r1, [r3, #32]
 800098e:	4a31      	ldr	r2, [pc, #196]	@ (8000a54 <main+0x148>)
 8000990:	4011      	ands	r1, r2
 8000992:	2280      	movs	r2, #128	@ 0x80
 8000994:	0052      	lsls	r2, r2, #1
 8000996:	430a      	orrs	r2, r1
 8000998:	621a      	str	r2, [r3, #32]
 800099a:	23e1      	movs	r3, #225	@ 0xe1
 800099c:	21e1      	movs	r1, #225	@ 0xe1
 800099e:	6025      	str	r5, [r4, #0]
 80009a0:	6065      	str	r5, [r4, #4]
 80009a2:	60a5      	str	r5, [r4, #8]
 80009a4:	6830      	ldr	r0, [r6, #0]
 80009a6:	021b      	lsls	r3, r3, #8
 80009a8:	18c0      	adds	r0, r0, r3
 80009aa:	0249      	lsls	r1, r1, #9
 80009ac:	f7ff fb88 	bl	80000c0 <__udivsi3>
 80009b0:	2309      	movs	r3, #9
 80009b2:	60e0      	str	r0, [r4, #12]
 80009b4:	6023      	str	r3, [r4, #0]
 80009b6:	4b28      	ldr	r3, [pc, #160]	@ (8000a58 <main+0x14c>)
 80009b8:	601d      	str	r5, [r3, #0]
 80009ba:	4b28      	ldr	r3, [pc, #160]	@ (8000a5c <main+0x150>)
 80009bc:	701f      	strb	r7, [r3, #0]
 80009be:	2280      	movs	r2, #128	@ 0x80
 80009c0:	4b27      	ldr	r3, [pc, #156]	@ (8000a60 <main+0x154>)
 80009c2:	0552      	lsls	r2, r2, #21
 80009c4:	601a      	str	r2, [r3, #0]
 80009c6:	4827      	ldr	r0, [pc, #156]	@ (8000a64 <main+0x158>)
 80009c8:	f7ff fc66 	bl	8000298 <put>
 80009cc:	4826      	ldr	r0, [pc, #152]	@ (8000a68 <main+0x15c>)
 80009ce:	6831      	ldr	r1, [r6, #0]
 80009d0:	f7ff fc72 	bl	80002b8 <field>
 80009d4:	4825      	ldr	r0, [pc, #148]	@ (8000a6c <main+0x160>)
 80009d6:	9901      	ldr	r1, [sp, #4]
 80009d8:	f7ff fc6e 	bl	80002b8 <field>
 80009dc:	4f24      	ldr	r7, [pc, #144]	@ (8000a70 <main+0x164>)
 80009de:	0038      	movs	r0, r7
 80009e0:	f7ff fc5a 	bl	8000298 <put>
 80009e4:	9b01      	ldr	r3, [sp, #4]
 80009e6:	4d23      	ldr	r5, [pc, #140]	@ (8000a74 <main+0x168>)
 80009e8:	2b00      	cmp	r3, #0
 80009ea:	d003      	beq.n	80009f4 <main+0xe8>
 80009ec:	4b22      	ldr	r3, [pc, #136]	@ (8000a78 <main+0x16c>)
 80009ee:	6832      	ldr	r2, [r6, #0]
 80009f0:	429a      	cmp	r2, r3
 80009f2:	d002      	beq.n	80009fa <main+0xee>
 80009f4:	682b      	ldr	r3, [r5, #0]
 80009f6:	3301      	adds	r3, #1
 80009f8:	602b      	str	r3, [r5, #0]
 80009fa:	f7ff fe65 	bl	80006c8 <probe_matrix>
 80009fe:	f7ff fc83 	bl	8000308 <matrix_on_psp>
 8000a02:	4b1e      	ldr	r3, [pc, #120]	@ (8000a7c <main+0x170>)
 8000a04:	481e      	ldr	r0, [pc, #120]	@ (8000a80 <main+0x174>)
 8000a06:	6819      	ldr	r1, [r3, #0]
 8000a08:	f7ff fc56 	bl	80002b8 <field>
 8000a0c:	4b1d      	ldr	r3, [pc, #116]	@ (8000a84 <main+0x178>)
 8000a0e:	6829      	ldr	r1, [r5, #0]
 8000a10:	001d      	movs	r5, r3
 8000a12:	0018      	movs	r0, r3
 8000a14:	f7ff fc50 	bl	80002b8 <field>
 8000a18:	0038      	movs	r0, r7
 8000a1a:	f7ff fc3d 	bl	8000298 <put>
 8000a1e:	4b1a      	ldr	r3, [pc, #104]	@ (8000a88 <main+0x17c>)
 8000a20:	481a      	ldr	r0, [pc, #104]	@ (8000a8c <main+0x180>)
 8000a22:	6819      	ldr	r1, [r3, #0]
 8000a24:	f7ff fc48 	bl	80002b8 <field>
 8000a28:	4b19      	ldr	r3, [pc, #100]	@ (8000a90 <main+0x184>)
 8000a2a:	0028      	movs	r0, r5
 8000a2c:	6819      	ldr	r1, [r3, #0]
 8000a2e:	f7ff fc43 	bl	80002b8 <field>
 8000a32:	4818      	ldr	r0, [pc, #96]	@ (8000a94 <main+0x188>)
 8000a34:	f7ff fc30 	bl	8000298 <put>
 8000a38:	2340      	movs	r3, #64	@ 0x40
 8000a3a:	69e2      	ldr	r2, [r4, #28]
 8000a3c:	421a      	tst	r2, r3
 8000a3e:	d0fc      	beq.n	8000a3a <main+0x12e>
 8000a40:	b672      	cpsid	i
 8000a42:	46c0      	nop			@ (mov r8, r8)
 8000a44:	e7fd      	b.n	8000a42 <main+0x136>
 8000a46:	46c0      	nop			@ (mov r8, r8)
 8000a48:	40021000 	.word	0x40021000
 8000a4c:	40004400 	.word	0x40004400
 8000a50:	20000000 	.word	0x20000000
 8000a54:	fffff0ff 	.word	0xfffff0ff
 8000a58:	e000e010 	.word	0xe000e010
 8000a5c:	20000364 	.word	0x20000364
 8000a60:	e000e100 	.word	0xe000e100
 8000a64:	080011a9 	.word	0x080011a9
 8000a68:	080011e7 	.word	0x080011e7
 8000a6c:	080011fa 	.word	0x080011fa
 8000a70:	08001246 	.word	0x08001246
 8000a74:	20000350 	.word	0x20000350
 8000a78:	02dc6c00 	.word	0x02dc6c00
 8000a7c:	20000354 	.word	0x20000354
 8000a80:	08001205 	.word	0x08001205
 8000a84:	08001219 	.word	0x08001219
 8000a88:	20000030 	.word	0x20000030
 8000a8c:	08001222 	.word	0x08001222
 8000a90:	2000002c 	.word	0x2000002c
 8000a94:	08001236 	.word	0x08001236

08000a98 <SystemInit>:
 8000a98:	2280      	movs	r2, #128	@ 0x80
 8000a9a:	4b02      	ldr	r3, [pc, #8]	@ (8000aa4 <SystemInit+0xc>)
 8000a9c:	0512      	lsls	r2, r2, #20
 8000a9e:	609a      	str	r2, [r3, #8]
 8000aa0:	4770      	bx	lr
 8000aa2:	46c0      	nop			@ (mov r8, r8)
 8000aa4:	e000ed00 	.word	0xe000ed00

08000aa8 <Reset_Handler>:
 8000aa8:	480d      	ldr	r0, [pc, #52]	@ (8000ae0 <LoopForever+0x2>)
 8000aaa:	4685      	mov	sp, r0
 8000aac:	f7ff fff4 	bl	8000a98 <SystemInit>
 8000ab0:	2100      	movs	r1, #0
 8000ab2:	e003      	b.n	8000abc <LoopCopyDataInit>

08000ab4 <CopyDataInit>:
 8000ab4:	4b0b      	ldr	r3, [pc, #44]	@ (8000ae4 <LoopForever+0x6>)
 8000ab6:	585b      	ldr	r3, [r3, r1]
 8000ab8:	5043      	str	r3, [r0, r1]
 8000aba:	3104      	adds	r1, #4

08000abc <LoopCopyDataInit>:
 8000abc:	480a      	ldr	r0, [pc, #40]	@ (8000ae8 <LoopForever+0xa>)
 8000abe:	4b0b      	ldr	r3, [pc, #44]	@ (8000aec <LoopForever+0xe>)
 8000ac0:	1842      	adds	r2, r0, r1
 8000ac2:	429a      	cmp	r2, r3
 8000ac4:	d3f6      	bcc.n	8000ab4 <CopyDataInit>
 8000ac6:	4a0a      	ldr	r2, [pc, #40]	@ (8000af0 <LoopForever+0x12>)
 8000ac8:	e002      	b.n	8000ad0 <LoopFillZerobss>

08000aca <FillZerobss>:
 8000aca:	2300      	movs	r3, #0
 8000acc:	6013      	str	r3, [r2, #0]
 8000ace:	3204      	adds	r2, #4

08000ad0 <LoopFillZerobss>:
 8000ad0:	4b08      	ldr	r3, [pc, #32]	@ (8000af4 <LoopForever+0x16>)
 8000ad2:	429a      	cmp	r2, r3
 8000ad4:	d3f9      	bcc.n	8000aca <FillZerobss>
 8000ad6:	f000 faab 	bl	8001030 <__libc_init_array>
 8000ada:	f7ff ff17 	bl	800090c <main>

08000ade <LoopForever>:
 8000ade:	e7fe      	b.n	8000ade <LoopForever>
 8000ae0:	20003000 	.word	0x20003000
 8000ae4:	080012b0 	.word	0x080012b0
 8000ae8:	20000000 	.word	0x20000000
 8000aec:	2000000c 	.word	0x2000000c
 8000af0:	20000010 	.word	0x20000010
 8000af4:	2000036c 	.word	0x2000036c

08000af8 <ADC1_IRQHandler>:
 8000af8:	e7fe      	b.n	8000af8 <ADC1_IRQHandler>

08000afa <HAL_MspInit>:
 8000afa:	4770      	bx	lr

08000afc <HAL_InitTick>:
 8000afc:	b570      	push	{r4, r5, r6, lr}
 8000afe:	4b10      	ldr	r3, [pc, #64]	@ (8000b40 <HAL_InitTick+0x44>)
 8000b00:	0005      	movs	r5, r0
 8000b02:	7819      	ldrb	r1, [r3, #0]
 8000b04:	2900      	cmp	r1, #0
 8000b06:	d101      	bne.n	8000b0c <HAL_InitTick+0x10>
 8000b08:	2001      	movs	r0, #1
 8000b0a:	bd70      	pop	{r4, r5, r6, pc}
 8000b0c:	20fa      	movs	r0, #250	@ 0xfa
 8000b0e:	0080      	lsls	r0, r0, #2
 8000b10:	f7ff fad6 	bl	80000c0 <__udivsi3>
 8000b14:	4c0b      	ldr	r4, [pc, #44]	@ (8000b44 <HAL_InitTick+0x48>)
 8000b16:	0001      	movs	r1, r0
 8000b18:	6820      	ldr	r0, [r4, #0]
 8000b1a:	f7ff fad1 	bl	80000c0 <__udivsi3>
 8000b1e:	f000 f865 	bl	8000bec <HAL_SYSTICK_Config>
 8000b22:	1e04      	subs	r4, r0, #0
 8000b24:	d1f0      	bne.n	8000b08 <HAL_InitTick+0xc>
 8000b26:	2d03      	cmp	r5, #3
 8000b28:	d8ee      	bhi.n	8000b08 <HAL_InitTick+0xc>
 8000b2a:	0002      	movs	r2, r0
 8000b2c:	2001      	movs	r0, #1
 8000b2e:	0029      	movs	r1, r5
 8000b30:	4240      	negs	r0, r0
 8000b32:	f000 f831 	bl	8000b98 <HAL_NVIC_SetPriority>
 8000b36:	4b04      	ldr	r3, [pc, #16]	@ (8000b48 <HAL_InitTick+0x4c>)
 8000b38:	0020      	movs	r0, r4
 8000b3a:	601d      	str	r5, [r3, #0]
 8000b3c:	e7e5      	b.n	8000b0a <HAL_InitTick+0xe>
 8000b3e:	46c0      	nop			@ (mov r8, r8)
 8000b40:	20000004 	.word	0x20000004
 8000b44:	20000000 	.word	0x20000000
 8000b48:	20000008 	.word	0x20000008

08000b4c <HAL_Init>:
 8000b4c:	2380      	movs	r3, #128	@ 0x80
 8000b4e:	4a08      	ldr	r2, [pc, #32]	@ (8000b70 <HAL_Init+0x24>)
 8000b50:	005b      	lsls	r3, r3, #1
 8000b52:	6811      	ldr	r1, [r2, #0]
 8000b54:	b510      	push	{r4, lr}
 8000b56:	430b      	orrs	r3, r1
 8000b58:	2003      	movs	r0, #3
 8000b5a:	6013      	str	r3, [r2, #0]
 8000b5c:	f7ff ffce 	bl	8000afc <HAL_InitTick>
 8000b60:	1e04      	subs	r4, r0, #0
 8000b62:	d103      	bne.n	8000b6c <HAL_Init+0x20>
 8000b64:	f7ff ffc9 	bl	8000afa <HAL_MspInit>
 8000b68:	0020      	movs	r0, r4
 8000b6a:	bd10      	pop	{r4, pc}
 8000b6c:	2401      	movs	r4, #1
 8000b6e:	e7fb      	b.n	8000b68 <HAL_Init+0x1c>
 8000b70:	40022000 	.word	0x40022000

08000b74 <HAL_IncTick>:
 8000b74:	4a03      	ldr	r2, [pc, #12]	@ (8000b84 <HAL_IncTick+0x10>)
 8000b76:	4b04      	ldr	r3, [pc, #16]	@ (8000b88 <HAL_IncTick+0x14>)
 8000b78:	6811      	ldr	r1, [r2, #0]
 8000b7a:	781b      	ldrb	r3, [r3, #0]
 8000b7c:	185b      	adds	r3, r3, r1
 8000b7e:	6013      	str	r3, [r2, #0]
 8000b80:	4770      	bx	lr
 8000b82:	46c0      	nop			@ (mov r8, r8)
 8000b84:	20000368 	.word	0x20000368
 8000b88:	20000004 	.word	0x20000004

08000b8c <HAL_GetTick>:
 8000b8c:	4b01      	ldr	r3, [pc, #4]	@ (8000b94 <HAL_GetTick+0x8>)
 8000b8e:	6818      	ldr	r0, [r3, #0]
 8000b90:	4770      	bx	lr
 8000b92:	46c0      	nop			@ (mov r8, r8)
 8000b94:	20000368 	.word	0x20000368

08000b98 <HAL_NVIC_SetPriority>:
 8000b98:	b510      	push	{r4, lr}
 8000b9a:	24ff      	movs	r4, #255	@ 0xff
 8000b9c:	2203      	movs	r2, #3
 8000b9e:	000b      	movs	r3, r1
 8000ba0:	0021      	movs	r1, r4
 8000ba2:	4002      	ands	r2, r0
 8000ba4:	00d2      	lsls	r2, r2, #3
 8000ba6:	4091      	lsls	r1, r2
 8000ba8:	019b      	lsls	r3, r3, #6
 8000baa:	4023      	ands	r3, r4
 8000bac:	43c9      	mvns	r1, r1
 8000bae:	4093      	lsls	r3, r2
 8000bb0:	2800      	cmp	r0, #0
 8000bb2:	db0a      	blt.n	8000bca <HAL_NVIC_SetPriority+0x32>
 8000bb4:	24c0      	movs	r4, #192	@ 0xc0
 8000bb6:	4a0b      	ldr	r2, [pc, #44]	@ (8000be4 <HAL_NVIC_SetPriority+0x4c>)
 8000bb8:	0880      	lsrs	r0, r0, #2
 8000bba:	0080      	lsls	r0, r0, #2
 8000bbc:	1880      	adds	r0, r0, r2
 8000bbe:	00a4      	lsls	r4, r4, #2
 8000bc0:	5902      	ldr	r2, [r0, r4]
 8000bc2:	400a      	ands	r2, r1
 8000bc4:	4313      	orrs	r3, r2
 8000bc6:	5103      	str	r3, [r0, r4]
 8000bc8:	bd10      	pop	{r4, pc}
 8000bca:	220f      	movs	r2, #15
 8000bcc:	4010      	ands	r0, r2
 8000bce:	3808      	subs	r0, #8
 8000bd0:	4a05      	ldr	r2, [pc, #20]	@ (8000be8 <HAL_NVIC_SetPriority+0x50>)
 8000bd2:	0880      	lsrs	r0, r0, #2
 8000bd4:	0080      	lsls	r0, r0, #2
 8000bd6:	1880      	adds	r0, r0, r2
 8000bd8:	69c2      	ldr	r2, [r0, #28]
 8000bda:	4011      	ands	r1, r2
 8000bdc:	4319      	orrs	r1, r3
 8000bde:	61c1      	str	r1, [r0, #28]
 8000be0:	e7f2      	b.n	8000bc8 <HAL_NVIC_SetPriority+0x30>
 8000be2:	46c0      	nop			@ (mov r8, r8)
 8000be4:	e000e100 	.word	0xe000e100
 8000be8:	e000ed00 	.word	0xe000ed00

08000bec <HAL_SYSTICK_Config>:
 8000bec:	2280      	movs	r2, #128	@ 0x80
 8000bee:	1e43      	subs	r3, r0, #1
 8000bf0:	0452      	lsls	r2, r2, #17
 8000bf2:	2001      	movs	r0, #1
 8000bf4:	4293      	cmp	r3, r2
 8000bf6:	d20d      	bcs.n	8000c14 <HAL_SYSTICK_Config+0x28>
 8000bf8:	21c0      	movs	r1, #192	@ 0xc0
 8000bfa:	4a07      	ldr	r2, [pc, #28]	@ (8000c18 <HAL_SYSTICK_Config+0x2c>)
 8000bfc:	4807      	ldr	r0, [pc, #28]	@ (8000c1c <HAL_SYSTICK_Config+0x30>)
 8000bfe:	6053      	str	r3, [r2, #4]
 8000c00:	6a03      	ldr	r3, [r0, #32]
 8000c02:	0609      	lsls	r1, r1, #24
 8000c04:	021b      	lsls	r3, r3, #8
 8000c06:	0a1b      	lsrs	r3, r3, #8
 8000c08:	430b      	orrs	r3, r1
 8000c0a:	6203      	str	r3, [r0, #32]
 8000c0c:	2000      	movs	r0, #0
 8000c0e:	2307      	movs	r3, #7
 8000c10:	6090      	str	r0, [r2, #8]
 8000c12:	6013      	str	r3, [r2, #0]
 8000c14:	4770      	bx	lr
 8000c16:	46c0      	nop			@ (mov r8, r8)
 8000c18:	e000e010 	.word	0xe000e010
 8000c1c:	e000ed00 	.word	0xe000ed00

08000c20 <HAL_RCC_OscConfig>:
 8000c20:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8000c22:	1e05      	subs	r5, r0, #0
 8000c24:	d101      	bne.n	8000c2a <HAL_RCC_OscConfig+0xa>
 8000c26:	2001      	movs	r0, #1
 8000c28:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8000c2a:	6803      	ldr	r3, [r0, #0]
 8000c2c:	07db      	lsls	r3, r3, #31
 8000c2e:	d40d      	bmi.n	8000c4c <HAL_RCC_OscConfig+0x2c>
 8000c30:	682b      	ldr	r3, [r5, #0]
 8000c32:	079b      	lsls	r3, r3, #30
 8000c34:	d44f      	bmi.n	8000cd6 <HAL_RCC_OscConfig+0xb6>
 8000c36:	682b      	ldr	r3, [r5, #0]
 8000c38:	071b      	lsls	r3, r3, #28
 8000c3a:	d500      	bpl.n	8000c3e <HAL_RCC_OscConfig+0x1e>
 8000c3c:	e0a4      	b.n	8000d88 <HAL_RCC_OscConfig+0x168>
 8000c3e:	2204      	movs	r2, #4
 8000c40:	682b      	ldr	r3, [r5, #0]
 8000c42:	4213      	tst	r3, r2
 8000c44:	d000      	beq.n	8000c48 <HAL_RCC_OscConfig+0x28>
 8000c46:	e0cf      	b.n	8000de8 <HAL_RCC_OscConfig+0x1c8>
 8000c48:	2000      	movs	r0, #0
 8000c4a:	e7ed      	b.n	8000c28 <HAL_RCC_OscConfig+0x8>
 8000c4c:	2138      	movs	r1, #56	@ 0x38
 8000c4e:	4c85      	ldr	r4, [pc, #532]	@ (8000e64 <HAL_RCC_OscConfig+0x244>)
 8000c50:	6843      	ldr	r3, [r0, #4]
 8000c52:	68a2      	ldr	r2, [r4, #8]
 8000c54:	400a      	ands	r2, r1
 8000c56:	2a08      	cmp	r2, #8
 8000c58:	d102      	bne.n	8000c60 <HAL_RCC_OscConfig+0x40>
 8000c5a:	2b00      	cmp	r3, #0
 8000c5c:	d1e8      	bne.n	8000c30 <HAL_RCC_OscConfig+0x10>
 8000c5e:	e7e2      	b.n	8000c26 <HAL_RCC_OscConfig+0x6>
 8000c60:	2280      	movs	r2, #128	@ 0x80
 8000c62:	0252      	lsls	r2, r2, #9
 8000c64:	4293      	cmp	r3, r2
 8000c66:	d111      	bne.n	8000c8c <HAL_RCC_OscConfig+0x6c>
 8000c68:	6822      	ldr	r2, [r4, #0]
 8000c6a:	4313      	orrs	r3, r2
 8000c6c:	6023      	str	r3, [r4, #0]
 8000c6e:	f7ff ff8d 	bl	8000b8c <HAL_GetTick>
 8000c72:	2780      	movs	r7, #128	@ 0x80
 8000c74:	0006      	movs	r6, r0
 8000c76:	02bf      	lsls	r7, r7, #10
 8000c78:	6823      	ldr	r3, [r4, #0]
 8000c7a:	423b      	tst	r3, r7
 8000c7c:	d1d8      	bne.n	8000c30 <HAL_RCC_OscConfig+0x10>
 8000c7e:	f7ff ff85 	bl	8000b8c <HAL_GetTick>
 8000c82:	1b80      	subs	r0, r0, r6
 8000c84:	2864      	cmp	r0, #100	@ 0x64
 8000c86:	d9f7      	bls.n	8000c78 <HAL_RCC_OscConfig+0x58>
 8000c88:	2003      	movs	r0, #3
 8000c8a:	e7cd      	b.n	8000c28 <HAL_RCC_OscConfig+0x8>
 8000c8c:	21a0      	movs	r1, #160	@ 0xa0
 8000c8e:	02c9      	lsls	r1, r1, #11
 8000c90:	428b      	cmp	r3, r1
 8000c92:	d108      	bne.n	8000ca6 <HAL_RCC_OscConfig+0x86>
 8000c94:	2380      	movs	r3, #128	@ 0x80
 8000c96:	6821      	ldr	r1, [r4, #0]
 8000c98:	02db      	lsls	r3, r3, #11
 8000c9a:	430b      	orrs	r3, r1
 8000c9c:	6023      	str	r3, [r4, #0]
 8000c9e:	6823      	ldr	r3, [r4, #0]
 8000ca0:	431a      	orrs	r2, r3
 8000ca2:	6022      	str	r2, [r4, #0]
 8000ca4:	e7e3      	b.n	8000c6e <HAL_RCC_OscConfig+0x4e>
 8000ca6:	6822      	ldr	r2, [r4, #0]
 8000ca8:	496f      	ldr	r1, [pc, #444]	@ (8000e68 <HAL_RCC_OscConfig+0x248>)
 8000caa:	400a      	ands	r2, r1
 8000cac:	6022      	str	r2, [r4, #0]
 8000cae:	6822      	ldr	r2, [r4, #0]
 8000cb0:	496e      	ldr	r1, [pc, #440]	@ (8000e6c <HAL_RCC_OscConfig+0x24c>)
 8000cb2:	400a      	ands	r2, r1
 8000cb4:	6022      	str	r2, [r4, #0]
 8000cb6:	2b00      	cmp	r3, #0
 8000cb8:	d1d9      	bne.n	8000c6e <HAL_RCC_OscConfig+0x4e>
 8000cba:	f7ff ff67 	bl	8000b8c <HAL_GetTick>
 8000cbe:	2780      	movs	r7, #128	@ 0x80
 8000cc0:	0006      	movs	r6, r0
 8000cc2:	02bf      	lsls	r7, r7, #10
 8000cc4:	6823      	ldr	r3, [r4, #0]
 8000cc6:	423b      	tst	r3, r7
 8000cc8:	d0b2      	beq.n	8000c30 <HAL_RCC_OscConfig+0x10>
 8000cca:	f7ff ff5f 	bl	8000b8c <HAL_GetTick>
 8000cce:	1b80      	subs	r0, r0, r6
 8000cd0:	2864      	cmp	r0, #100	@ 0x64
 8000cd2:	d9f7      	bls.n	8000cc4 <HAL_RCC_OscConfig+0xa4>
 8000cd4:	e7d8      	b.n	8000c88 <HAL_RCC_OscConfig+0x68>
 8000cd6:	2238      	movs	r2, #56	@ 0x38
 8000cd8:	4c62      	ldr	r4, [pc, #392]	@ (8000e64 <HAL_RCC_OscConfig+0x244>)
 8000cda:	68eb      	ldr	r3, [r5, #12]
 8000cdc:	68a1      	ldr	r1, [r4, #8]
 8000cde:	4211      	tst	r1, r2
 8000ce0:	d11c      	bne.n	8000d1c <HAL_RCC_OscConfig+0xfc>
 8000ce2:	2b00      	cmp	r3, #0
 8000ce4:	d09f      	beq.n	8000c26 <HAL_RCC_OscConfig+0x6>
 8000ce6:	6862      	ldr	r2, [r4, #4]
 8000ce8:	696b      	ldr	r3, [r5, #20]
 8000cea:	4961      	ldr	r1, [pc, #388]	@ (8000e70 <HAL_RCC_OscConfig+0x250>)
 8000cec:	021b      	lsls	r3, r3, #8
 8000cee:	400a      	ands	r2, r1
 8000cf0:	4313      	orrs	r3, r2
 8000cf2:	6063      	str	r3, [r4, #4]
 8000cf4:	6823      	ldr	r3, [r4, #0]
 8000cf6:	4a5f      	ldr	r2, [pc, #380]	@ (8000e74 <HAL_RCC_OscConfig+0x254>)
 8000cf8:	495f      	ldr	r1, [pc, #380]	@ (8000e78 <HAL_RCC_OscConfig+0x258>)
 8000cfa:	4013      	ands	r3, r2
 8000cfc:	692a      	ldr	r2, [r5, #16]
 8000cfe:	4313      	orrs	r3, r2
 8000d00:	6023      	str	r3, [r4, #0]
 8000d02:	6823      	ldr	r3, [r4, #0]
 8000d04:	4a5d      	ldr	r2, [pc, #372]	@ (8000e7c <HAL_RCC_OscConfig+0x25c>)
 8000d06:	049b      	lsls	r3, r3, #18
 8000d08:	0f5b      	lsrs	r3, r3, #29
 8000d0a:	40da      	lsrs	r2, r3
 8000d0c:	4b5c      	ldr	r3, [pc, #368]	@ (8000e80 <HAL_RCC_OscConfig+0x260>)
 8000d0e:	600a      	str	r2, [r1, #0]
 8000d10:	6818      	ldr	r0, [r3, #0]
 8000d12:	f7ff fef3 	bl	8000afc <HAL_InitTick>
 8000d16:	2800      	cmp	r0, #0
 8000d18:	d08d      	beq.n	8000c36 <HAL_RCC_OscConfig+0x16>
 8000d1a:	e784      	b.n	8000c26 <HAL_RCC_OscConfig+0x6>
 8000d1c:	2b00      	cmp	r3, #0
 8000d1e:	d020      	beq.n	8000d62 <HAL_RCC_OscConfig+0x142>
 8000d20:	6823      	ldr	r3, [r4, #0]
 8000d22:	4a54      	ldr	r2, [pc, #336]	@ (8000e74 <HAL_RCC_OscConfig+0x254>)
 8000d24:	2780      	movs	r7, #128	@ 0x80
 8000d26:	4013      	ands	r3, r2
 8000d28:	692a      	ldr	r2, [r5, #16]
 8000d2a:	00ff      	lsls	r7, r7, #3
 8000d2c:	4313      	orrs	r3, r2
 8000d2e:	6023      	str	r3, [r4, #0]
 8000d30:	2380      	movs	r3, #128	@ 0x80
 8000d32:	6822      	ldr	r2, [r4, #0]
 8000d34:	005b      	lsls	r3, r3, #1
 8000d36:	4313      	orrs	r3, r2
 8000d38:	6023      	str	r3, [r4, #0]
 8000d3a:	f7ff ff27 	bl	8000b8c <HAL_GetTick>
 8000d3e:	0006      	movs	r6, r0
 8000d40:	6823      	ldr	r3, [r4, #0]
 8000d42:	423b      	tst	r3, r7
 8000d44:	d007      	beq.n	8000d56 <HAL_RCC_OscConfig+0x136>
 8000d46:	6862      	ldr	r2, [r4, #4]
 8000d48:	696b      	ldr	r3, [r5, #20]
 8000d4a:	4949      	ldr	r1, [pc, #292]	@ (8000e70 <HAL_RCC_OscConfig+0x250>)
 8000d4c:	021b      	lsls	r3, r3, #8
 8000d4e:	400a      	ands	r2, r1
 8000d50:	4313      	orrs	r3, r2
 8000d52:	6063      	str	r3, [r4, #4]
 8000d54:	e76f      	b.n	8000c36 <HAL_RCC_OscConfig+0x16>
 8000d56:	f7ff ff19 	bl	8000b8c <HAL_GetTick>
 8000d5a:	1b80      	subs	r0, r0, r6
 8000d5c:	2802      	cmp	r0, #2
 8000d5e:	d9ef      	bls.n	8000d40 <HAL_RCC_OscConfig+0x120>
 8000d60:	e792      	b.n	8000c88 <HAL_RCC_OscConfig+0x68>
 8000d62:	6823      	ldr	r3, [r4, #0]
 8000d64:	4a47      	ldr	r2, [pc, #284]	@ (8000e84 <HAL_RCC_OscConfig+0x264>)
 8000d66:	2780      	movs	r7, #128	@ 0x80
 8000d68:	4013      	ands	r3, r2
 8000d6a:	6023      	str	r3, [r4, #0]
 8000d6c:	f7ff ff0e 	bl	8000b8c <HAL_GetTick>
 8000d70:	0006      	movs	r6, r0
 8000d72:	00ff      	lsls	r7, r7, #3
 8000d74:	6823      	ldr	r3, [r4, #0]
 8000d76:	423b      	tst	r3, r7
 8000d78:	d100      	bne.n	8000d7c <HAL_RCC_OscConfig+0x15c>
 8000d7a:	e75c      	b.n	8000c36 <HAL_RCC_OscConfig+0x16>
 8000d7c:	f7ff ff06 	bl	8000b8c <HAL_GetTick>
 8000d80:	1b80      	subs	r0, r0, r6
 8000d82:	2802      	cmp	r0, #2
 8000d84:	d9f6      	bls.n	8000d74 <HAL_RCC_OscConfig+0x154>
 8000d86:	e77f      	b.n	8000c88 <HAL_RCC_OscConfig+0x68>
 8000d88:	2138      	movs	r1, #56	@ 0x38
 8000d8a:	4c36      	ldr	r4, [pc, #216]	@ (8000e64 <HAL_RCC_OscConfig+0x244>)
 8000d8c:	69aa      	ldr	r2, [r5, #24]
 8000d8e:	68a3      	ldr	r3, [r4, #8]
 8000d90:	400b      	ands	r3, r1
 8000d92:	2b18      	cmp	r3, #24
 8000d94:	d103      	bne.n	8000d9e <HAL_RCC_OscConfig+0x17e>
 8000d96:	2a00      	cmp	r2, #0
 8000d98:	d000      	beq.n	8000d9c <HAL_RCC_OscConfig+0x17c>
 8000d9a:	e750      	b.n	8000c3e <HAL_RCC_OscConfig+0x1e>
 8000d9c:	e743      	b.n	8000c26 <HAL_RCC_OscConfig+0x6>
 8000d9e:	2301      	movs	r3, #1
 8000da0:	2a00      	cmp	r2, #0
 8000da2:	d010      	beq.n	8000dc6 <HAL_RCC_OscConfig+0x1a6>
 8000da4:	6e22      	ldr	r2, [r4, #96]	@ 0x60
 8000da6:	2702      	movs	r7, #2
 8000da8:	4313      	orrs	r3, r2
 8000daa:	6623      	str	r3, [r4, #96]	@ 0x60
 8000dac:	f7ff feee 	bl	8000b8c <HAL_GetTick>
 8000db0:	0006      	movs	r6, r0
 8000db2:	6e23      	ldr	r3, [r4, #96]	@ 0x60
 8000db4:	423b      	tst	r3, r7
 8000db6:	d000      	beq.n	8000dba <HAL_RCC_OscConfig+0x19a>
 8000db8:	e741      	b.n	8000c3e <HAL_RCC_OscConfig+0x1e>
 8000dba:	f7ff fee7 	bl	8000b8c <HAL_GetTick>
 8000dbe:	1b80      	subs	r0, r0, r6
 8000dc0:	2802      	cmp	r0, #2
 8000dc2:	d9f6      	bls.n	8000db2 <HAL_RCC_OscConfig+0x192>
 8000dc4:	e760      	b.n	8000c88 <HAL_RCC_OscConfig+0x68>
 8000dc6:	6e22      	ldr	r2, [r4, #96]	@ 0x60
 8000dc8:	2702      	movs	r7, #2
 8000dca:	439a      	bics	r2, r3
 8000dcc:	6622      	str	r2, [r4, #96]	@ 0x60
 8000dce:	f7ff fedd 	bl	8000b8c <HAL_GetTick>
 8000dd2:	0006      	movs	r6, r0
 8000dd4:	6e23      	ldr	r3, [r4, #96]	@ 0x60
 8000dd6:	423b      	tst	r3, r7
 8000dd8:	d100      	bne.n	8000ddc <HAL_RCC_OscConfig+0x1bc>
 8000dda:	e730      	b.n	8000c3e <HAL_RCC_OscConfig+0x1e>
 8000ddc:	f7ff fed6 	bl	8000b8c <HAL_GetTick>
 8000de0:	1b80      	subs	r0, r0, r6
 8000de2:	2802      	cmp	r0, #2
 8000de4:	d9f6      	bls.n	8000dd4 <HAL_RCC_OscConfig+0x1b4>
 8000de6:	e74f      	b.n	8000c88 <HAL_RCC_OscConfig+0x68>
 8000de8:	2138      	movs	r1, #56	@ 0x38
 8000dea:	4c1e      	ldr	r4, [pc, #120]	@ (8000e64 <HAL_RCC_OscConfig+0x244>)
 8000dec:	68a8      	ldr	r0, [r5, #8]
 8000dee:	68a3      	ldr	r3, [r4, #8]
 8000df0:	400b      	ands	r3, r1
 8000df2:	2b20      	cmp	r3, #32
 8000df4:	d103      	bne.n	8000dfe <HAL_RCC_OscConfig+0x1de>
 8000df6:	4243      	negs	r3, r0
 8000df8:	4158      	adcs	r0, r3
 8000dfa:	b2c0      	uxtb	r0, r0
 8000dfc:	e714      	b.n	8000c28 <HAL_RCC_OscConfig+0x8>
 8000dfe:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8000e00:	2801      	cmp	r0, #1
 8000e02:	d110      	bne.n	8000e26 <HAL_RCC_OscConfig+0x206>
 8000e04:	4303      	orrs	r3, r0
 8000e06:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000e08:	f7ff fec0 	bl	8000b8c <HAL_GetTick>
 8000e0c:	2602      	movs	r6, #2
 8000e0e:	0005      	movs	r5, r0
 8000e10:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8000e12:	4233      	tst	r3, r6
 8000e14:	d000      	beq.n	8000e18 <HAL_RCC_OscConfig+0x1f8>
 8000e16:	e717      	b.n	8000c48 <HAL_RCC_OscConfig+0x28>
 8000e18:	f7ff feb8 	bl	8000b8c <HAL_GetTick>
 8000e1c:	4b1a      	ldr	r3, [pc, #104]	@ (8000e88 <HAL_RCC_OscConfig+0x268>)
 8000e1e:	1b40      	subs	r0, r0, r5
 8000e20:	4298      	cmp	r0, r3
 8000e22:	d9f5      	bls.n	8000e10 <HAL_RCC_OscConfig+0x1f0>
 8000e24:	e730      	b.n	8000c88 <HAL_RCC_OscConfig+0x68>
 8000e26:	2805      	cmp	r0, #5
 8000e28:	d105      	bne.n	8000e36 <HAL_RCC_OscConfig+0x216>
 8000e2a:	4313      	orrs	r3, r2
 8000e2c:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000e2e:	2301      	movs	r3, #1
 8000e30:	6de2      	ldr	r2, [r4, #92]	@ 0x5c
 8000e32:	4313      	orrs	r3, r2
 8000e34:	e7e7      	b.n	8000e06 <HAL_RCC_OscConfig+0x1e6>
 8000e36:	2101      	movs	r1, #1
 8000e38:	438b      	bics	r3, r1
 8000e3a:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000e3c:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8000e3e:	4393      	bics	r3, r2
 8000e40:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000e42:	2800      	cmp	r0, #0
 8000e44:	d1e0      	bne.n	8000e08 <HAL_RCC_OscConfig+0x1e8>
 8000e46:	f7ff fea1 	bl	8000b8c <HAL_GetTick>
 8000e4a:	2602      	movs	r6, #2
 8000e4c:	0005      	movs	r5, r0
 8000e4e:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8000e50:	4233      	tst	r3, r6
 8000e52:	d100      	bne.n	8000e56 <HAL_RCC_OscConfig+0x236>
 8000e54:	e6f8      	b.n	8000c48 <HAL_RCC_OscConfig+0x28>
 8000e56:	f7ff fe99 	bl	8000b8c <HAL_GetTick>
 8000e5a:	4b0b      	ldr	r3, [pc, #44]	@ (8000e88 <HAL_RCC_OscConfig+0x268>)
 8000e5c:	1b40      	subs	r0, r0, r5
 8000e5e:	4298      	cmp	r0, r3
 8000e60:	d9f5      	bls.n	8000e4e <HAL_RCC_OscConfig+0x22e>
 8000e62:	e711      	b.n	8000c88 <HAL_RCC_OscConfig+0x68>
 8000e64:	40021000 	.word	0x40021000
 8000e68:	fffeffff 	.word	0xfffeffff
 8000e6c:	fffbffff 	.word	0xfffbffff
 8000e70:	ffff80ff 	.word	0xffff80ff
 8000e74:	ffffc7ff 	.word	0xffffc7ff
 8000e78:	20000000 	.word	0x20000000
 8000e7c:	02dc6c00 	.word	0x02dc6c00
 8000e80:	20000008 	.word	0x20000008
 8000e84:	fffffeff 	.word	0xfffffeff
 8000e88:	00001388 	.word	0x00001388

08000e8c <HAL_RCC_GetSysClockFreq>:
 8000e8c:	2238      	movs	r2, #56	@ 0x38
 8000e8e:	4b0f      	ldr	r3, [pc, #60]	@ (8000ecc <HAL_RCC_GetSysClockFreq+0x40>)
 8000e90:	6899      	ldr	r1, [r3, #8]
 8000e92:	4211      	tst	r1, r2
 8000e94:	d105      	bne.n	8000ea2 <HAL_RCC_GetSysClockFreq+0x16>
 8000e96:	681b      	ldr	r3, [r3, #0]
 8000e98:	480d      	ldr	r0, [pc, #52]	@ (8000ed0 <HAL_RCC_GetSysClockFreq+0x44>)
 8000e9a:	049b      	lsls	r3, r3, #18
 8000e9c:	0f5b      	lsrs	r3, r3, #29
 8000e9e:	40d8      	lsrs	r0, r3
 8000ea0:	4770      	bx	lr
 8000ea2:	6899      	ldr	r1, [r3, #8]
 8000ea4:	4011      	ands	r1, r2
 8000ea6:	2908      	cmp	r1, #8
 8000ea8:	d00b      	beq.n	8000ec2 <HAL_RCC_GetSysClockFreq+0x36>
 8000eaa:	6899      	ldr	r1, [r3, #8]
 8000eac:	4011      	ands	r1, r2
 8000eae:	2920      	cmp	r1, #32
 8000eb0:	d009      	beq.n	8000ec6 <HAL_RCC_GetSysClockFreq+0x3a>
 8000eb2:	689b      	ldr	r3, [r3, #8]
 8000eb4:	2000      	movs	r0, #0
 8000eb6:	4013      	ands	r3, r2
 8000eb8:	2b18      	cmp	r3, #24
 8000eba:	d1f1      	bne.n	8000ea0 <HAL_RCC_GetSysClockFreq+0x14>
 8000ebc:	20fa      	movs	r0, #250	@ 0xfa
 8000ebe:	01c0      	lsls	r0, r0, #7
 8000ec0:	e7ee      	b.n	8000ea0 <HAL_RCC_GetSysClockFreq+0x14>
 8000ec2:	4804      	ldr	r0, [pc, #16]	@ (8000ed4 <HAL_RCC_GetSysClockFreq+0x48>)
 8000ec4:	e7ec      	b.n	8000ea0 <HAL_RCC_GetSysClockFreq+0x14>
 8000ec6:	2080      	movs	r0, #128	@ 0x80
 8000ec8:	0200      	lsls	r0, r0, #8
 8000eca:	e7e9      	b.n	8000ea0 <HAL_RCC_GetSysClockFreq+0x14>
 8000ecc:	40021000 	.word	0x40021000
 8000ed0:	02dc6c00 	.word	0x02dc6c00
 8000ed4:	016e3600 	.word	0x016e3600

08000ed8 <HAL_RCC_ClockConfig>:
 8000ed8:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8000eda:	0004      	movs	r4, r0
 8000edc:	000d      	movs	r5, r1
 8000ede:	2800      	cmp	r0, #0
 8000ee0:	d101      	bne.n	8000ee6 <HAL_RCC_ClockConfig+0xe>
 8000ee2:	2001      	movs	r0, #1
 8000ee4:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8000ee6:	2707      	movs	r7, #7
 8000ee8:	4e48      	ldr	r6, [pc, #288]	@ (800100c <HAL_RCC_ClockConfig+0x134>)
 8000eea:	6833      	ldr	r3, [r6, #0]
 8000eec:	403b      	ands	r3, r7
 8000eee:	428b      	cmp	r3, r1
 8000ef0:	d32a      	bcc.n	8000f48 <HAL_RCC_ClockConfig+0x70>
 8000ef2:	6822      	ldr	r2, [r4, #0]
 8000ef4:	0793      	lsls	r3, r2, #30
 8000ef6:	d43b      	bmi.n	8000f70 <HAL_RCC_ClockConfig+0x98>
 8000ef8:	07d2      	lsls	r2, r2, #31
 8000efa:	d44a      	bmi.n	8000f92 <HAL_RCC_ClockConfig+0xba>
 8000efc:	2707      	movs	r7, #7
 8000efe:	6833      	ldr	r3, [r6, #0]
 8000f00:	403b      	ands	r3, r7
 8000f02:	42ab      	cmp	r3, r5
 8000f04:	d90a      	bls.n	8000f1c <HAL_RCC_ClockConfig+0x44>
 8000f06:	6833      	ldr	r3, [r6, #0]
 8000f08:	43bb      	bics	r3, r7
 8000f0a:	432b      	orrs	r3, r5
 8000f0c:	6033      	str	r3, [r6, #0]
 8000f0e:	f7ff fe3d 	bl	8000b8c <HAL_GetTick>
 8000f12:	9001      	str	r0, [sp, #4]
 8000f14:	6833      	ldr	r3, [r6, #0]
 8000f16:	403b      	ands	r3, r7
 8000f18:	42ab      	cmp	r3, r5
 8000f1a:	d167      	bne.n	8000fec <HAL_RCC_ClockConfig+0x114>
 8000f1c:	6823      	ldr	r3, [r4, #0]
 8000f1e:	4d3c      	ldr	r5, [pc, #240]	@ (8001010 <HAL_RCC_ClockConfig+0x138>)
 8000f20:	075b      	lsls	r3, r3, #29
 8000f22:	d46b      	bmi.n	8000ffc <HAL_RCC_ClockConfig+0x124>
 8000f24:	f7ff ffb2 	bl	8000e8c <HAL_RCC_GetSysClockFreq>
 8000f28:	68ab      	ldr	r3, [r5, #8]
 8000f2a:	493a      	ldr	r1, [pc, #232]	@ (8001014 <HAL_RCC_ClockConfig+0x13c>)
 8000f2c:	051b      	lsls	r3, r3, #20
 8000f2e:	0f1b      	lsrs	r3, r3, #28
 8000f30:	009b      	lsls	r3, r3, #2
 8000f32:	585b      	ldr	r3, [r3, r1]
 8000f34:	211f      	movs	r1, #31
 8000f36:	400b      	ands	r3, r1
 8000f38:	40d8      	lsrs	r0, r3
 8000f3a:	4a37      	ldr	r2, [pc, #220]	@ (8001018 <HAL_RCC_ClockConfig+0x140>)
 8000f3c:	4b37      	ldr	r3, [pc, #220]	@ (800101c <HAL_RCC_ClockConfig+0x144>)
 8000f3e:	6010      	str	r0, [r2, #0]
 8000f40:	6818      	ldr	r0, [r3, #0]
 8000f42:	f7ff fddb 	bl	8000afc <HAL_InitTick>
 8000f46:	e7cd      	b.n	8000ee4 <HAL_RCC_ClockConfig+0xc>
 8000f48:	6833      	ldr	r3, [r6, #0]
 8000f4a:	43bb      	bics	r3, r7
 8000f4c:	430b      	orrs	r3, r1
 8000f4e:	6033      	str	r3, [r6, #0]
 8000f50:	f7ff fe1c 	bl	8000b8c <HAL_GetTick>
 8000f54:	9001      	str	r0, [sp, #4]
 8000f56:	6833      	ldr	r3, [r6, #0]
 8000f58:	403b      	ands	r3, r7
 8000f5a:	42ab      	cmp	r3, r5
 8000f5c:	d0c9      	beq.n	8000ef2 <HAL_RCC_ClockConfig+0x1a>
 8000f5e:	f7ff fe15 	bl	8000b8c <HAL_GetTick>
 8000f62:	9b01      	ldr	r3, [sp, #4]
 8000f64:	1ac0      	subs	r0, r0, r3
 8000f66:	4b2e      	ldr	r3, [pc, #184]	@ (8001020 <HAL_RCC_ClockConfig+0x148>)
 8000f68:	4298      	cmp	r0, r3
 8000f6a:	d9f4      	bls.n	8000f56 <HAL_RCC_ClockConfig+0x7e>
 8000f6c:	2003      	movs	r0, #3
 8000f6e:	e7b9      	b.n	8000ee4 <HAL_RCC_ClockConfig+0xc>
 8000f70:	4927      	ldr	r1, [pc, #156]	@ (8001010 <HAL_RCC_ClockConfig+0x138>)
 8000f72:	0753      	lsls	r3, r2, #29
 8000f74:	d506      	bpl.n	8000f84 <HAL_RCC_ClockConfig+0xac>
 8000f76:	6888      	ldr	r0, [r1, #8]
 8000f78:	4b2a      	ldr	r3, [pc, #168]	@ (8001024 <HAL_RCC_ClockConfig+0x14c>)
 8000f7a:	4018      	ands	r0, r3
 8000f7c:	23b0      	movs	r3, #176	@ 0xb0
 8000f7e:	011b      	lsls	r3, r3, #4
 8000f80:	4303      	orrs	r3, r0
 8000f82:	608b      	str	r3, [r1, #8]
 8000f84:	688b      	ldr	r3, [r1, #8]
 8000f86:	4828      	ldr	r0, [pc, #160]	@ (8001028 <HAL_RCC_ClockConfig+0x150>)
 8000f88:	4003      	ands	r3, r0
 8000f8a:	68e0      	ldr	r0, [r4, #12]
 8000f8c:	4303      	orrs	r3, r0
 8000f8e:	608b      	str	r3, [r1, #8]
 8000f90:	e7b2      	b.n	8000ef8 <HAL_RCC_ClockConfig+0x20>
 8000f92:	6862      	ldr	r2, [r4, #4]
 8000f94:	4f1e      	ldr	r7, [pc, #120]	@ (8001010 <HAL_RCC_ClockConfig+0x138>)
 8000f96:	2a01      	cmp	r2, #1
 8000f98:	d119      	bne.n	8000fce <HAL_RCC_ClockConfig+0xf6>
 8000f9a:	683b      	ldr	r3, [r7, #0]
 8000f9c:	039b      	lsls	r3, r3, #14
 8000f9e:	d5a0      	bpl.n	8000ee2 <HAL_RCC_ClockConfig+0xa>
 8000fa0:	2107      	movs	r1, #7
 8000fa2:	68bb      	ldr	r3, [r7, #8]
 8000fa4:	438b      	bics	r3, r1
 8000fa6:	4313      	orrs	r3, r2
 8000fa8:	60bb      	str	r3, [r7, #8]
 8000faa:	f7ff fdef 	bl	8000b8c <HAL_GetTick>
 8000fae:	9001      	str	r0, [sp, #4]
 8000fb0:	2338      	movs	r3, #56	@ 0x38
 8000fb2:	68ba      	ldr	r2, [r7, #8]
 8000fb4:	401a      	ands	r2, r3
 8000fb6:	6863      	ldr	r3, [r4, #4]
 8000fb8:	00db      	lsls	r3, r3, #3
 8000fba:	429a      	cmp	r2, r3
 8000fbc:	d09e      	beq.n	8000efc <HAL_RCC_ClockConfig+0x24>
 8000fbe:	f7ff fde5 	bl	8000b8c <HAL_GetTick>
 8000fc2:	9b01      	ldr	r3, [sp, #4]
 8000fc4:	1ac0      	subs	r0, r0, r3
 8000fc6:	4b16      	ldr	r3, [pc, #88]	@ (8001020 <HAL_RCC_ClockConfig+0x148>)
 8000fc8:	4298      	cmp	r0, r3
 8000fca:	d9f1      	bls.n	8000fb0 <HAL_RCC_ClockConfig+0xd8>
 8000fcc:	e7ce      	b.n	8000f6c <HAL_RCC_ClockConfig+0x94>
 8000fce:	2a00      	cmp	r2, #0
 8000fd0:	d103      	bne.n	8000fda <HAL_RCC_ClockConfig+0x102>
 8000fd2:	683b      	ldr	r3, [r7, #0]
 8000fd4:	055b      	lsls	r3, r3, #21
 8000fd6:	d4e3      	bmi.n	8000fa0 <HAL_RCC_ClockConfig+0xc8>
 8000fd8:	e783      	b.n	8000ee2 <HAL_RCC_ClockConfig+0xa>
 8000fda:	2302      	movs	r3, #2
 8000fdc:	2a03      	cmp	r2, #3
 8000fde:	d103      	bne.n	8000fe8 <HAL_RCC_ClockConfig+0x110>
 8000fe0:	6e39      	ldr	r1, [r7, #96]	@ 0x60
 8000fe2:	4219      	tst	r1, r3
 8000fe4:	d1dc      	bne.n	8000fa0 <HAL_RCC_ClockConfig+0xc8>
 8000fe6:	e77c      	b.n	8000ee2 <HAL_RCC_ClockConfig+0xa>
 8000fe8:	6df9      	ldr	r1, [r7, #92]	@ 0x5c
 8000fea:	e7fa      	b.n	8000fe2 <HAL_RCC_ClockConfig+0x10a>
 8000fec:	f7ff fdce 	bl	8000b8c <HAL_GetTick>
 8000ff0:	9b01      	ldr	r3, [sp, #4]
 8000ff2:	1ac0      	subs	r0, r0, r3
 8000ff4:	4b0a      	ldr	r3, [pc, #40]	@ (8001020 <HAL_RCC_ClockConfig+0x148>)
 8000ff6:	4298      	cmp	r0, r3
 8000ff8:	d98c      	bls.n	8000f14 <HAL_RCC_ClockConfig+0x3c>
 8000ffa:	e7b7      	b.n	8000f6c <HAL_RCC_ClockConfig+0x94>
 8000ffc:	68ab      	ldr	r3, [r5, #8]
 8000ffe:	4a0b      	ldr	r2, [pc, #44]	@ (800102c <HAL_RCC_ClockConfig+0x154>)
 8001000:	4013      	ands	r3, r2
 8001002:	6922      	ldr	r2, [r4, #16]
 8001004:	4313      	orrs	r3, r2
 8001006:	60ab      	str	r3, [r5, #8]
 8001008:	e78c      	b.n	8000f24 <HAL_RCC_ClockConfig+0x4c>
 800100a:	46c0      	nop			@ (mov r8, r8)
 800100c:	40022000 	.word	0x40022000
 8001010:	40021000 	.word	0x40021000
 8001014:	08001268 	.word	0x08001268
 8001018:	20000000 	.word	0x20000000
 800101c:	20000008 	.word	0x20000008
 8001020:	00001388 	.word	0x00001388
 8001024:	ffff84ff 	.word	0xffff84ff
 8001028:	fffff0ff 	.word	0xfffff0ff
 800102c:	ffff8fff 	.word	0xffff8fff

08001030 <__libc_init_array>:
 8001030:	b570      	push	{r4, r5, r6, lr}
 8001032:	2600      	movs	r6, #0
 8001034:	4c0c      	ldr	r4, [pc, #48]	@ (8001068 <__libc_init_array+0x38>)
 8001036:	4d0d      	ldr	r5, [pc, #52]	@ (800106c <__libc_init_array+0x3c>)
 8001038:	1b64      	subs	r4, r4, r5
 800103a:	10a4      	asrs	r4, r4, #2
 800103c:	42a6      	cmp	r6, r4
 800103e:	d109      	bne.n	8001054 <__libc_init_array+0x24>
 8001040:	2600      	movs	r6, #0
 8001042:	f000 f821 	bl	8001088 <_init>
 8001046:	4c0a      	ldr	r4, [pc, #40]	@ (8001070 <__libc_init_array+0x40>)
 8001048:	4d0a      	ldr	r5, [pc, #40]	@ (8001074 <__libc_init_array+0x44>)
 800104a:	1b64      	subs	r4, r4, r5
 800104c:	10a4      	asrs	r4, r4, #2
 800104e:	42a6      	cmp	r6, r4
 8001050:	d105      	bne.n	800105e <__libc_init_array+0x2e>
 8001052:	bd70      	pop	{r4, r5, r6, pc}
 8001054:	00b3      	lsls	r3, r6, #2
 8001056:	58eb      	ldr	r3, [r5, r3]
 8001058:	4798      	blx	r3
 800105a:	3601      	adds	r6, #1
 800105c:	e7ee      	b.n	800103c <__libc_init_array+0xc>
 800105e:	00b3      	lsls	r3, r6, #2
 8001060:	58eb      	ldr	r3, [r5, r3]
 8001062:	4798      	blx	r3
 8001064:	3601      	adds	r6, #1
 8001066:	e7f2      	b.n	800104e <__libc_init_array+0x1e>
 8001068:	080012a8 	.word	0x080012a8
 800106c:	080012a8 	.word	0x080012a8
 8001070:	080012ac 	.word	0x080012ac
 8001074:	080012a8 	.word	0x080012a8

08001078 <memset>:
 8001078:	0003      	movs	r3, r0
 800107a:	1882      	adds	r2, r0, r2
 800107c:	4293      	cmp	r3, r2
 800107e:	d100      	bne.n	8001082 <memset+0xa>
 8001080:	4770      	bx	lr
 8001082:	7019      	strb	r1, [r3, #0]
 8001084:	3301      	adds	r3, #1
 8001086:	e7f9      	b.n	800107c <memset+0x4>

08001088 <_init>:
 8001088:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800108a:	46c0      	nop			@ (mov r8, r8)
 800108c:	bcf8      	pop	{r3, r4, r5, r6, r7}
 800108e:	bc08      	pop	{r3}
 8001090:	469e      	mov	lr, r3
 8001092:	4770      	bx	lr

08001094 <_fini>:
 8001094:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8001096:	46c0      	nop			@ (mov r8, r8)
 8001098:	bcf8      	pop	{r3, r4, r5, r6, r7}
 800109a:	bc08      	pop	{r3}
 800109c:	469e      	mov	lr, r3
 800109e:	4770      	bx	lr
