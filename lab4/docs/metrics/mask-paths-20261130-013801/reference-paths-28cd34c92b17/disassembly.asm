
/workspace/scratch/b468c4ec11a2/lr4_project/LR4_STM32_FreeRTOS/diagnostics/mask-paths/firmware.elf:     file format elf32-littlearm


Disassembly of section .text:

080000c0 <__gnu_thumb1_case_uqi>:
 80000c0:	b402      	push	{r1}
 80000c2:	4671      	mov	r1, lr
 80000c4:	0849      	lsrs	r1, r1, #1
 80000c6:	0049      	lsls	r1, r1, #1
 80000c8:	5c09      	ldrb	r1, [r1, r0]
 80000ca:	0049      	lsls	r1, r1, #1
 80000cc:	448e      	add	lr, r1
 80000ce:	bc02      	pop	{r1}
 80000d0:	4770      	bx	lr
 80000d2:	46c0      	nop			@ (mov r8, r8)

080000d4 <__udivsi3>:
 80000d4:	2200      	movs	r2, #0
 80000d6:	0843      	lsrs	r3, r0, #1
 80000d8:	428b      	cmp	r3, r1
 80000da:	d374      	bcc.n	80001c6 <__udivsi3+0xf2>
 80000dc:	0903      	lsrs	r3, r0, #4
 80000de:	428b      	cmp	r3, r1
 80000e0:	d35f      	bcc.n	80001a2 <__udivsi3+0xce>
 80000e2:	0a03      	lsrs	r3, r0, #8
 80000e4:	428b      	cmp	r3, r1
 80000e6:	d344      	bcc.n	8000172 <__udivsi3+0x9e>
 80000e8:	0b03      	lsrs	r3, r0, #12
 80000ea:	428b      	cmp	r3, r1
 80000ec:	d328      	bcc.n	8000140 <__udivsi3+0x6c>
 80000ee:	0c03      	lsrs	r3, r0, #16
 80000f0:	428b      	cmp	r3, r1
 80000f2:	d30d      	bcc.n	8000110 <__udivsi3+0x3c>
 80000f4:	22ff      	movs	r2, #255	@ 0xff
 80000f6:	0209      	lsls	r1, r1, #8
 80000f8:	ba12      	rev	r2, r2
 80000fa:	0c03      	lsrs	r3, r0, #16
 80000fc:	428b      	cmp	r3, r1
 80000fe:	d302      	bcc.n	8000106 <__udivsi3+0x32>
 8000100:	1212      	asrs	r2, r2, #8
 8000102:	0209      	lsls	r1, r1, #8
 8000104:	d065      	beq.n	80001d2 <__udivsi3+0xfe>
 8000106:	0b03      	lsrs	r3, r0, #12
 8000108:	428b      	cmp	r3, r1
 800010a:	d319      	bcc.n	8000140 <__udivsi3+0x6c>
 800010c:	e000      	b.n	8000110 <__udivsi3+0x3c>
 800010e:	0a09      	lsrs	r1, r1, #8
 8000110:	0bc3      	lsrs	r3, r0, #15
 8000112:	428b      	cmp	r3, r1
 8000114:	d301      	bcc.n	800011a <__udivsi3+0x46>
 8000116:	03cb      	lsls	r3, r1, #15
 8000118:	1ac0      	subs	r0, r0, r3
 800011a:	4152      	adcs	r2, r2
 800011c:	0b83      	lsrs	r3, r0, #14
 800011e:	428b      	cmp	r3, r1
 8000120:	d301      	bcc.n	8000126 <__udivsi3+0x52>
 8000122:	038b      	lsls	r3, r1, #14
 8000124:	1ac0      	subs	r0, r0, r3
 8000126:	4152      	adcs	r2, r2
 8000128:	0b43      	lsrs	r3, r0, #13
 800012a:	428b      	cmp	r3, r1
 800012c:	d301      	bcc.n	8000132 <__udivsi3+0x5e>
 800012e:	034b      	lsls	r3, r1, #13
 8000130:	1ac0      	subs	r0, r0, r3
 8000132:	4152      	adcs	r2, r2
 8000134:	0b03      	lsrs	r3, r0, #12
 8000136:	428b      	cmp	r3, r1
 8000138:	d301      	bcc.n	800013e <__udivsi3+0x6a>
 800013a:	030b      	lsls	r3, r1, #12
 800013c:	1ac0      	subs	r0, r0, r3
 800013e:	4152      	adcs	r2, r2
 8000140:	0ac3      	lsrs	r3, r0, #11
 8000142:	428b      	cmp	r3, r1
 8000144:	d301      	bcc.n	800014a <__udivsi3+0x76>
 8000146:	02cb      	lsls	r3, r1, #11
 8000148:	1ac0      	subs	r0, r0, r3
 800014a:	4152      	adcs	r2, r2
 800014c:	0a83      	lsrs	r3, r0, #10
 800014e:	428b      	cmp	r3, r1
 8000150:	d301      	bcc.n	8000156 <__udivsi3+0x82>
 8000152:	028b      	lsls	r3, r1, #10
 8000154:	1ac0      	subs	r0, r0, r3
 8000156:	4152      	adcs	r2, r2
 8000158:	0a43      	lsrs	r3, r0, #9
 800015a:	428b      	cmp	r3, r1
 800015c:	d301      	bcc.n	8000162 <__udivsi3+0x8e>
 800015e:	024b      	lsls	r3, r1, #9
 8000160:	1ac0      	subs	r0, r0, r3
 8000162:	4152      	adcs	r2, r2
 8000164:	0a03      	lsrs	r3, r0, #8
 8000166:	428b      	cmp	r3, r1
 8000168:	d301      	bcc.n	800016e <__udivsi3+0x9a>
 800016a:	020b      	lsls	r3, r1, #8
 800016c:	1ac0      	subs	r0, r0, r3
 800016e:	4152      	adcs	r2, r2
 8000170:	d2cd      	bcs.n	800010e <__udivsi3+0x3a>
 8000172:	09c3      	lsrs	r3, r0, #7
 8000174:	428b      	cmp	r3, r1
 8000176:	d301      	bcc.n	800017c <__udivsi3+0xa8>
 8000178:	01cb      	lsls	r3, r1, #7
 800017a:	1ac0      	subs	r0, r0, r3
 800017c:	4152      	adcs	r2, r2
 800017e:	0983      	lsrs	r3, r0, #6
 8000180:	428b      	cmp	r3, r1
 8000182:	d301      	bcc.n	8000188 <__udivsi3+0xb4>
 8000184:	018b      	lsls	r3, r1, #6
 8000186:	1ac0      	subs	r0, r0, r3
 8000188:	4152      	adcs	r2, r2
 800018a:	0943      	lsrs	r3, r0, #5
 800018c:	428b      	cmp	r3, r1
 800018e:	d301      	bcc.n	8000194 <__udivsi3+0xc0>
 8000190:	014b      	lsls	r3, r1, #5
 8000192:	1ac0      	subs	r0, r0, r3
 8000194:	4152      	adcs	r2, r2
 8000196:	0903      	lsrs	r3, r0, #4
 8000198:	428b      	cmp	r3, r1
 800019a:	d301      	bcc.n	80001a0 <__udivsi3+0xcc>
 800019c:	010b      	lsls	r3, r1, #4
 800019e:	1ac0      	subs	r0, r0, r3
 80001a0:	4152      	adcs	r2, r2
 80001a2:	08c3      	lsrs	r3, r0, #3
 80001a4:	428b      	cmp	r3, r1
 80001a6:	d301      	bcc.n	80001ac <__udivsi3+0xd8>
 80001a8:	00cb      	lsls	r3, r1, #3
 80001aa:	1ac0      	subs	r0, r0, r3
 80001ac:	4152      	adcs	r2, r2
 80001ae:	0883      	lsrs	r3, r0, #2
 80001b0:	428b      	cmp	r3, r1
 80001b2:	d301      	bcc.n	80001b8 <__udivsi3+0xe4>
 80001b4:	008b      	lsls	r3, r1, #2
 80001b6:	1ac0      	subs	r0, r0, r3
 80001b8:	4152      	adcs	r2, r2
 80001ba:	0843      	lsrs	r3, r0, #1
 80001bc:	428b      	cmp	r3, r1
 80001be:	d301      	bcc.n	80001c4 <__udivsi3+0xf0>
 80001c0:	004b      	lsls	r3, r1, #1
 80001c2:	1ac0      	subs	r0, r0, r3
 80001c4:	4152      	adcs	r2, r2
 80001c6:	1a41      	subs	r1, r0, r1
 80001c8:	d200      	bcs.n	80001cc <__udivsi3+0xf8>
 80001ca:	4601      	mov	r1, r0
 80001cc:	4152      	adcs	r2, r2
 80001ce:	4610      	mov	r0, r2
 80001d0:	4770      	bx	lr
 80001d2:	e7ff      	b.n	80001d4 <__udivsi3+0x100>
 80001d4:	b501      	push	{r0, lr}
 80001d6:	2000      	movs	r0, #0
 80001d8:	f000 f806 	bl	80001e8 <__aeabi_idiv0>
 80001dc:	bd02      	pop	{r1, pc}
 80001de:	46c0      	nop			@ (mov r8, r8)

080001e0 <__aeabi_uidivmod>:
 80001e0:	2900      	cmp	r1, #0
 80001e2:	d0f7      	beq.n	80001d4 <__udivsi3+0x100>
 80001e4:	e776      	b.n	80000d4 <__udivsi3>
 80001e6:	4770      	bx	lr

080001e8 <__aeabi_idiv0>:
 80001e8:	4770      	bx	lr
 80001ea:	46c0      	nop			@ (mov r8, r8)

080001ec <deregister_tm_clones>:
 80001ec:	4804      	ldr	r0, [pc, #16]	@ (8000200 <deregister_tm_clones+0x14>)
 80001ee:	4b05      	ldr	r3, [pc, #20]	@ (8000204 <deregister_tm_clones+0x18>)
 80001f0:	b510      	push	{r4, lr}
 80001f2:	4283      	cmp	r3, r0
 80001f4:	d003      	beq.n	80001fe <deregister_tm_clones+0x12>
 80001f6:	4b04      	ldr	r3, [pc, #16]	@ (8000208 <deregister_tm_clones+0x1c>)
 80001f8:	2b00      	cmp	r3, #0
 80001fa:	d000      	beq.n	80001fe <deregister_tm_clones+0x12>
 80001fc:	4798      	blx	r3
 80001fe:	bd10      	pop	{r4, pc}
 8000200:	2000000c 	.word	0x2000000c
 8000204:	2000000c 	.word	0x2000000c
 8000208:	00000000 	.word	0x00000000

0800020c <register_tm_clones>:
 800020c:	4806      	ldr	r0, [pc, #24]	@ (8000228 <register_tm_clones+0x1c>)
 800020e:	4907      	ldr	r1, [pc, #28]	@ (800022c <register_tm_clones+0x20>)
 8000210:	1a09      	subs	r1, r1, r0
 8000212:	108b      	asrs	r3, r1, #2
 8000214:	0fc9      	lsrs	r1, r1, #31
 8000216:	18c9      	adds	r1, r1, r3
 8000218:	b510      	push	{r4, lr}
 800021a:	1049      	asrs	r1, r1, #1
 800021c:	d003      	beq.n	8000226 <register_tm_clones+0x1a>
 800021e:	4b04      	ldr	r3, [pc, #16]	@ (8000230 <register_tm_clones+0x24>)
 8000220:	2b00      	cmp	r3, #0
 8000222:	d000      	beq.n	8000226 <register_tm_clones+0x1a>
 8000224:	4798      	blx	r3
 8000226:	bd10      	pop	{r4, pc}
 8000228:	2000000c 	.word	0x2000000c
 800022c:	2000000c 	.word	0x2000000c
 8000230:	00000000 	.word	0x00000000

08000234 <__do_global_dtors_aux>:
 8000234:	b510      	push	{r4, lr}
 8000236:	4c07      	ldr	r4, [pc, #28]	@ (8000254 <__do_global_dtors_aux+0x20>)
 8000238:	7823      	ldrb	r3, [r4, #0]
 800023a:	2b00      	cmp	r3, #0
 800023c:	d109      	bne.n	8000252 <__do_global_dtors_aux+0x1e>
 800023e:	f7ff ffd5 	bl	80001ec <deregister_tm_clones>
 8000242:	4b05      	ldr	r3, [pc, #20]	@ (8000258 <__do_global_dtors_aux+0x24>)
 8000244:	2b00      	cmp	r3, #0
 8000246:	d002      	beq.n	800024e <__do_global_dtors_aux+0x1a>
 8000248:	4804      	ldr	r0, [pc, #16]	@ (800025c <__do_global_dtors_aux+0x28>)
 800024a:	e000      	b.n	800024e <__do_global_dtors_aux+0x1a>
 800024c:	bf00      	nop
 800024e:	2301      	movs	r3, #1
 8000250:	7023      	strb	r3, [r4, #0]
 8000252:	bd10      	pop	{r4, pc}
 8000254:	20000010 	.word	0x20000010
 8000258:	00000000 	.word	0x00000000
 800025c:	08001238 	.word	0x08001238

08000260 <frame_dummy>:
 8000260:	4b05      	ldr	r3, [pc, #20]	@ (8000278 <frame_dummy+0x18>)
 8000262:	b510      	push	{r4, lr}
 8000264:	2b00      	cmp	r3, #0
 8000266:	d003      	beq.n	8000270 <frame_dummy+0x10>
 8000268:	4904      	ldr	r1, [pc, #16]	@ (800027c <frame_dummy+0x1c>)
 800026a:	4805      	ldr	r0, [pc, #20]	@ (8000280 <frame_dummy+0x20>)
 800026c:	e000      	b.n	8000270 <frame_dummy+0x10>
 800026e:	bf00      	nop
 8000270:	f7ff ffcc 	bl	800020c <register_tm_clones>
 8000274:	bd10      	pop	{r4, pc}
 8000276:	46c0      	nop			@ (mov r8, r8)
 8000278:	00000000 	.word	0x00000000
 800027c:	20000014 	.word	0x20000014
 8000280:	08001238 	.word	0x08001238

08000284 <entered>:
 8000284:	f3ef 8210 	mrs	r2, PRIMASK
 8000288:	4b05      	ldr	r3, [pc, #20]	@ (80002a0 <entered+0x1c>)
 800028a:	601a      	str	r2, [r3, #0]
 800028c:	f3ef 8205 	mrs	r2, IPSR
 8000290:	4b04      	ldr	r3, [pc, #16]	@ (80002a4 <entered+0x20>)
 8000292:	601a      	str	r2, [r3, #0]
 8000294:	4a04      	ldr	r2, [pc, #16]	@ (80002a8 <entered+0x24>)
 8000296:	6813      	ldr	r3, [r2, #0]
 8000298:	3301      	adds	r3, #1
 800029a:	6013      	str	r3, [r2, #0]
 800029c:	4770      	bx	lr
 800029e:	46c0      	nop			@ (mov r8, r8)
 80002a0:	20000350 	.word	0x20000350
 80002a4:	2000034c 	.word	0x2000034c
 80002a8:	20000354 	.word	0x20000354

080002ac <put>:
 80002ac:	2180      	movs	r1, #128	@ 0x80
 80002ae:	b510      	push	{r4, lr}
 80002b0:	4a05      	ldr	r2, [pc, #20]	@ (80002c8 <put+0x1c>)
 80002b2:	7803      	ldrb	r3, [r0, #0]
 80002b4:	2b00      	cmp	r3, #0
 80002b6:	d100      	bne.n	80002ba <put+0xe>
 80002b8:	bd10      	pop	{r4, pc}
 80002ba:	69d4      	ldr	r4, [r2, #28]
 80002bc:	420c      	tst	r4, r1
 80002be:	d0fc      	beq.n	80002ba <put+0xe>
 80002c0:	3001      	adds	r0, #1
 80002c2:	6293      	str	r3, [r2, #40]	@ 0x28
 80002c4:	e7f5      	b.n	80002b2 <put+0x6>
 80002c6:	46c0      	nop			@ (mov r8, r8)
 80002c8:	40004400 	.word	0x40004400

080002cc <field>:
 80002cc:	b5f0      	push	{r4, r5, r6, r7, lr}
 80002ce:	b085      	sub	sp, #20
 80002d0:	000d      	movs	r5, r1
 80002d2:	2400      	movs	r4, #0
 80002d4:	f7ff ffea 	bl	80002ac <put>
 80002d8:	260a      	movs	r6, #10
 80002da:	466b      	mov	r3, sp
 80002dc:	0028      	movs	r0, r5
 80002de:	3303      	adds	r3, #3
 80002e0:	0031      	movs	r1, r6
 80002e2:	3401      	adds	r4, #1
 80002e4:	18e7      	adds	r7, r4, r3
 80002e6:	f7ff ff7b 	bl	80001e0 <__aeabi_uidivmod>
 80002ea:	3130      	adds	r1, #48	@ 0x30
 80002ec:	7039      	strb	r1, [r7, #0]
 80002ee:	0028      	movs	r0, r5
 80002f0:	0031      	movs	r1, r6
 80002f2:	f7ff feef 	bl	80000d4 <__udivsi3>
 80002f6:	002f      	movs	r7, r5
 80002f8:	0005      	movs	r5, r0
 80002fa:	2f09      	cmp	r7, #9
 80002fc:	d8ed      	bhi.n	80002da <field+0xe>
 80002fe:	466a      	mov	r2, sp
 8000300:	3c01      	subs	r4, #1
 8000302:	ab01      	add	r3, sp, #4
 8000304:	5ce3      	ldrb	r3, [r4, r3]
 8000306:	4668      	mov	r0, sp
 8000308:	7013      	strb	r3, [r2, #0]
 800030a:	2300      	movs	r3, #0
 800030c:	7053      	strb	r3, [r2, #1]
 800030e:	f7ff ffcd 	bl	80002ac <put>
 8000312:	2c00      	cmp	r4, #0
 8000314:	d1f3      	bne.n	80002fe <field+0x32>
 8000316:	b005      	add	sp, #20
 8000318:	bdf0      	pop	{r4, r5, r6, r7, pc}

0800031a <pause_short>:
 800031a:	2300      	movs	r3, #0
 800031c:	b082      	sub	sp, #8
 800031e:	9301      	str	r3, [sp, #4]
 8000320:	9b01      	ldr	r3, [sp, #4]
 8000322:	2b7f      	cmp	r3, #127	@ 0x7f
 8000324:	d901      	bls.n	800032a <pause_short+0x10>
 8000326:	b002      	add	sp, #8
 8000328:	4770      	bx	lr
 800032a:	46c0      	nop			@ (mov r8, r8)
 800032c:	9b01      	ldr	r3, [sp, #4]
 800032e:	3301      	adds	r3, #1
 8000330:	e7f5      	b.n	800031e <pause_short+0x4>
	...

08000334 <await_arrival>:
 8000334:	2300      	movs	r3, #0
 8000336:	b082      	sub	sp, #8
 8000338:	4907      	ldr	r1, [pc, #28]	@ (8000358 <await_arrival+0x24>)
 800033a:	4a08      	ldr	r2, [pc, #32]	@ (800035c <await_arrival+0x28>)
 800033c:	9301      	str	r3, [sp, #4]
 800033e:	9b01      	ldr	r3, [sp, #4]
 8000340:	428b      	cmp	r3, r1
 8000342:	d802      	bhi.n	800034a <await_arrival+0x16>
 8000344:	6813      	ldr	r3, [r2, #0]
 8000346:	2b00      	cmp	r3, #0
 8000348:	d001      	beq.n	800034e <await_arrival+0x1a>
 800034a:	b002      	add	sp, #8
 800034c:	4770      	bx	lr
 800034e:	46c0      	nop			@ (mov r8, r8)
 8000350:	9b01      	ldr	r3, [sp, #4]
 8000352:	3301      	adds	r3, #1
 8000354:	9301      	str	r3, [sp, #4]
 8000356:	e7f2      	b.n	800033e <await_arrival+0xa>
 8000358:	0001869f 	.word	0x0001869f
 800035c:	20000354 	.word	0x20000354

08000360 <observe_source>:
 8000360:	b513      	push	{r0, r1, r4, lr}
 8000362:	2803      	cmp	r0, #3
 8000364:	d003      	beq.n	800036e <observe_source+0xe>
 8000366:	f7ff ffd8 	bl	800031a <pause_short>
 800036a:	2001      	movs	r0, #1
 800036c:	bd16      	pop	{r1, r2, r4, pc}
 800036e:	2300      	movs	r3, #0
 8000370:	2480      	movs	r4, #128	@ 0x80
 8000372:	4a0a      	ldr	r2, [pc, #40]	@ (800039c <observe_source+0x3c>)
 8000374:	490a      	ldr	r1, [pc, #40]	@ (80003a0 <observe_source+0x40>)
 8000376:	480b      	ldr	r0, [pc, #44]	@ (80003a4 <observe_source+0x44>)
 8000378:	9301      	str	r3, [sp, #4]
 800037a:	0264      	lsls	r4, r4, #9
 800037c:	9b01      	ldr	r3, [sp, #4]
 800037e:	4293      	cmp	r3, r2
 8000380:	d901      	bls.n	8000386 <observe_source+0x26>
 8000382:	2000      	movs	r0, #0
 8000384:	e7f2      	b.n	800036c <observe_source+0xc>
 8000386:	680b      	ldr	r3, [r1, #0]
 8000388:	2b00      	cmp	r3, #0
 800038a:	d1ee      	bne.n	800036a <observe_source+0xa>
 800038c:	6803      	ldr	r3, [r0, #0]
 800038e:	4223      	tst	r3, r4
 8000390:	d1eb      	bne.n	800036a <observe_source+0xa>
 8000392:	9b01      	ldr	r3, [sp, #4]
 8000394:	3301      	adds	r3, #1
 8000396:	9301      	str	r3, [sp, #4]
 8000398:	e7f0      	b.n	800037c <observe_source+0x1c>
 800039a:	46c0      	nop			@ (mov r8, r8)
 800039c:	0001869f 	.word	0x0001869f
 80003a0:	20000354 	.word	0x20000354
 80003a4:	e000e010 	.word	0xe000e010

080003a8 <set_mask>:
 80003a8:	2801      	cmp	r0, #1
 80003aa:	d106      	bne.n	80003ba <set_mask+0x12>
 80003ac:	f380 8810 	msr	PRIMASK, r0
 80003b0:	f3bf 8f4f 	dsb	sy
 80003b4:	f3bf 8f6f 	isb	sy
 80003b8:	4770      	bx	lr
 80003ba:	b672      	cpsid	i
 80003bc:	2802      	cmp	r0, #2
 80003be:	d1f7      	bne.n	80003b0 <set_mask+0x8>
 80003c0:	f3ef 8310 	mrs	r3, PRIMASK
 80003c4:	f383 8810 	msr	PRIMASK, r3
 80003c8:	e7f2      	b.n	80003b0 <set_mask+0x8>

080003ca <release_mask>:
 80003ca:	2800      	cmp	r0, #0
 80003cc:	d007      	beq.n	80003de <release_mask+0x14>
 80003ce:	2300      	movs	r3, #0
 80003d0:	f383 8810 	msr	PRIMASK, r3
 80003d4:	f3bf 8f4f 	dsb	sy
 80003d8:	f3bf 8f6f 	isb	sy
 80003dc:	4770      	bx	lr
 80003de:	b662      	cpsie	i
 80003e0:	e7f8      	b.n	80003d4 <release_mask+0xa>
	...

080003e4 <matrix_on_psp>:
 80003e4:	b510      	push	{r4, lr}
 80003e6:	f3ef 8408 	mrs	r4, MSP
 80003ea:	480a      	ldr	r0, [pc, #40]	@ (8000414 <matrix_on_psp+0x30>)
 80003ec:	21c0      	movs	r1, #192	@ 0xc0
 80003ee:	0089      	lsls	r1, r1, #2
 80003f0:	1840      	adds	r0, r0, r1
 80003f2:	f380 8809 	msr	PSP, r0
 80003f6:	2002      	movs	r0, #2
 80003f8:	f380 8814 	msr	CONTROL, r0
 80003fc:	f3bf 8f6f 	isb	sy
 8000400:	f000 f9cc 	bl	800079c <paths_matrix>
 8000404:	2000      	movs	r0, #0
 8000406:	f380 8814 	msr	CONTROL, r0
 800040a:	f3bf 8f6f 	isb	sy
 800040e:	f384 8808 	msr	MSP, r4
 8000412:	bd10      	pop	{r4, pc}
 8000414:	20000030 	.word	0x20000030

08000418 <trigger>:
 8000418:	b500      	push	{lr}
 800041a:	2804      	cmp	r0, #4
 800041c:	d819      	bhi.n	8000452 <trigger+0x3a>
 800041e:	f7ff fe4f 	bl	80000c0 <__gnu_thumb1_case_uqi>
 8000422:	0803      	.short	0x0803
 8000424:	1812      	.short	0x1812
 8000426:	14          	.byte	0x14
 8000427:	00          	.byte	0x00
 8000428:	4b0c      	ldr	r3, [pc, #48]	@ (800045c <trigger+0x44>)
 800042a:	2280      	movs	r2, #128	@ 0x80
 800042c:	0552      	lsls	r2, r2, #21
 800042e:	605a      	str	r2, [r3, #4]
 8000430:	e004      	b.n	800043c <trigger+0x24>
 8000432:	2380      	movs	r3, #128	@ 0x80
 8000434:	4a0a      	ldr	r2, [pc, #40]	@ (8000460 <trigger+0x48>)
 8000436:	6811      	ldr	r1, [r2, #0]
 8000438:	430b      	orrs	r3, r1
 800043a:	6013      	str	r3, [r2, #0]
 800043c:	f3bf 8f4f 	dsb	sy
 8000440:	f3bf 8f6f 	isb	sy
 8000444:	bd00      	pop	{pc}
 8000446:	4b07      	ldr	r3, [pc, #28]	@ (8000464 <trigger+0x4c>)
 8000448:	e7ef      	b.n	800042a <trigger+0x12>
 800044a:	2280      	movs	r2, #128	@ 0x80
 800044c:	4b03      	ldr	r3, [pc, #12]	@ (800045c <trigger+0x44>)
 800044e:	03d2      	lsls	r2, r2, #15
 8000450:	e7ed      	b.n	800042e <trigger+0x16>
 8000452:	2207      	movs	r2, #7
 8000454:	4b04      	ldr	r3, [pc, #16]	@ (8000468 <trigger+0x50>)
 8000456:	601a      	str	r2, [r3, #0]
 8000458:	e7f0      	b.n	800043c <trigger+0x24>
 800045a:	46c0      	nop			@ (mov r8, r8)
 800045c:	e000e1fc 	.word	0xe000e1fc
 8000460:	40004400 	.word	0x40004400
 8000464:	e000ed00 	.word	0xe000ed00
 8000468:	e000e010 	.word	0xe000e010

0800046c <reset_source>:
 800046c:	2300      	movs	r3, #0
 800046e:	20c0      	movs	r0, #192	@ 0xc0
 8000470:	b510      	push	{r4, lr}
 8000472:	2480      	movs	r4, #128	@ 0x80
 8000474:	4a16      	ldr	r2, [pc, #88]	@ (80004d0 <reset_source+0x64>)
 8000476:	4917      	ldr	r1, [pc, #92]	@ (80004d4 <reset_source+0x68>)
 8000478:	6013      	str	r3, [r2, #0]
 800047a:	680a      	ldr	r2, [r1, #0]
 800047c:	0564      	lsls	r4, r4, #21
 800047e:	4382      	bics	r2, r0
 8000480:	600a      	str	r2, [r1, #0]
 8000482:	4a15      	ldr	r2, [pc, #84]	@ (80004d8 <reset_source+0x6c>)
 8000484:	1d11      	adds	r1, r2, #4
 8000486:	67cc      	str	r4, [r1, #124]	@ 0x7c
 8000488:	f3bf 8f4f 	dsb	sy
 800048c:	f3bf 8f6f 	isb	sy
 8000490:	2080      	movs	r0, #128	@ 0x80
 8000492:	03c0      	lsls	r0, r0, #15
 8000494:	67c8      	str	r0, [r1, #124]	@ 0x7c
 8000496:	f3bf 8f4f 	dsb	sy
 800049a:	f3bf 8f6f 	isb	sy
 800049e:	21c0      	movs	r1, #192	@ 0xc0
 80004a0:	0049      	lsls	r1, r1, #1
 80004a2:	5054      	str	r4, [r2, r1]
 80004a4:	5050      	str	r0, [r2, r1]
 80004a6:	21a0      	movs	r1, #160	@ 0xa0
 80004a8:	4a0c      	ldr	r2, [pc, #48]	@ (80004dc <reset_source+0x70>)
 80004aa:	0509      	lsls	r1, r1, #20
 80004ac:	6051      	str	r1, [r2, #4]
 80004ae:	b662      	cpsie	i
 80004b0:	f3bf 8f4f 	dsb	sy
 80004b4:	f3bf 8f6f 	isb	sy
 80004b8:	2163      	movs	r1, #99	@ 0x63
 80004ba:	4a09      	ldr	r2, [pc, #36]	@ (80004e0 <reset_source+0x74>)
 80004bc:	6013      	str	r3, [r2, #0]
 80004be:	4a09      	ldr	r2, [pc, #36]	@ (80004e4 <reset_source+0x78>)
 80004c0:	6011      	str	r1, [r2, #0]
 80004c2:	4a09      	ldr	r2, [pc, #36]	@ (80004e8 <reset_source+0x7c>)
 80004c4:	6011      	str	r1, [r2, #0]
 80004c6:	4a09      	ldr	r2, [pc, #36]	@ (80004ec <reset_source+0x80>)
 80004c8:	6013      	str	r3, [r2, #0]
 80004ca:	4a09      	ldr	r2, [pc, #36]	@ (80004f0 <reset_source+0x84>)
 80004cc:	7013      	strb	r3, [r2, #0]
 80004ce:	bd10      	pop	{r4, pc}
 80004d0:	e000e010 	.word	0xe000e010
 80004d4:	40004400 	.word	0x40004400
 80004d8:	e000e100 	.word	0xe000e100
 80004dc:	e000ed00 	.word	0xe000ed00
 80004e0:	20000354 	.word	0x20000354
 80004e4:	20000350 	.word	0x20000350
 80004e8:	2000034c 	.word	0x2000034c
 80004ec:	20000348 	.word	0x20000348
 80004f0:	20000358 	.word	0x20000358

080004f4 <configure>:
 80004f4:	b570      	push	{r4, r5, r6, lr}
 80004f6:	0004      	movs	r4, r0
 80004f8:	f7ff ffb8 	bl	800046c <reset_source>
 80004fc:	2c04      	cmp	r4, #4
 80004fe:	d02d      	beq.n	800055c <configure+0x68>
 8000500:	4b22      	ldr	r3, [pc, #136]	@ (800058c <configure+0x98>)
 8000502:	2103      	movs	r1, #3
 8000504:	571b      	ldrsb	r3, [r3, r4]
 8000506:	2c01      	cmp	r4, #1
 8000508:	d800      	bhi.n	800050c <configure+0x18>
 800050a:	3902      	subs	r1, #2
 800050c:	2003      	movs	r0, #3
 800050e:	22ff      	movs	r2, #255	@ 0xff
 8000510:	4018      	ands	r0, r3
 8000512:	00c0      	lsls	r0, r0, #3
 8000514:	4082      	lsls	r2, r0
 8000516:	018d      	lsls	r5, r1, #6
 8000518:	43d2      	mvns	r2, r2
 800051a:	4085      	lsls	r5, r0
 800051c:	2b00      	cmp	r3, #0
 800051e:	db20      	blt.n	8000562 <configure+0x6e>
 8000520:	4a1b      	ldr	r2, [pc, #108]	@ (8000590 <configure+0x9c>)
 8000522:	0898      	lsrs	r0, r3, #2
 8000524:	0080      	lsls	r0, r0, #2
 8000526:	1880      	adds	r0, r0, r2
 8000528:	2203      	movs	r2, #3
 800052a:	4013      	ands	r3, r2
 800052c:	4093      	lsls	r3, r2
 800052e:	0189      	lsls	r1, r1, #6
 8000530:	4099      	lsls	r1, r3
 8000532:	25c0      	movs	r5, #192	@ 0xc0
 8000534:	32fc      	adds	r2, #252	@ 0xfc
 8000536:	409a      	lsls	r2, r3
 8000538:	000b      	movs	r3, r1
 800053a:	00ad      	lsls	r5, r5, #2
 800053c:	5946      	ldr	r6, [r0, r5]
 800053e:	4396      	bics	r6, r2
 8000540:	4333      	orrs	r3, r6
 8000542:	5143      	str	r3, [r0, r5]
 8000544:	2c01      	cmp	r4, #1
 8000546:	d81b      	bhi.n	8000580 <configure+0x8c>
 8000548:	2340      	movs	r3, #64	@ 0x40
 800054a:	4912      	ldr	r1, [pc, #72]	@ (8000594 <configure+0xa0>)
 800054c:	69ca      	ldr	r2, [r1, #28]
 800054e:	421a      	tst	r2, r3
 8000550:	d0fc      	beq.n	800054c <configure+0x58>
 8000552:	2280      	movs	r2, #128	@ 0x80
 8000554:	4b0e      	ldr	r3, [pc, #56]	@ (8000590 <configure+0x9c>)
 8000556:	0552      	lsls	r2, r2, #21
 8000558:	601a      	str	r2, [r3, #0]
 800055a:	bd70      	pop	{r4, r5, r6, pc}
 800055c:	2316      	movs	r3, #22
 800055e:	2103      	movs	r1, #3
 8000560:	e7de      	b.n	8000520 <configure+0x2c>
 8000562:	490d      	ldr	r1, [pc, #52]	@ (8000598 <configure+0xa4>)
 8000564:	6a0b      	ldr	r3, [r1, #32]
 8000566:	4013      	ands	r3, r2
 8000568:	432b      	orrs	r3, r5
 800056a:	620b      	str	r3, [r1, #32]
 800056c:	2c01      	cmp	r4, #1
 800056e:	d9eb      	bls.n	8000548 <configure+0x54>
 8000570:	2c03      	cmp	r4, #3
 8000572:	d1f2      	bne.n	800055a <configure+0x66>
 8000574:	4b09      	ldr	r3, [pc, #36]	@ (800059c <configure+0xa8>)
 8000576:	4a0a      	ldr	r2, [pc, #40]	@ (80005a0 <configure+0xac>)
 8000578:	605a      	str	r2, [r3, #4]
 800057a:	2200      	movs	r2, #0
 800057c:	609a      	str	r2, [r3, #8]
 800057e:	e7ec      	b.n	800055a <configure+0x66>
 8000580:	2c04      	cmp	r4, #4
 8000582:	d1f5      	bne.n	8000570 <configure+0x7c>
 8000584:	2280      	movs	r2, #128	@ 0x80
 8000586:	4b02      	ldr	r3, [pc, #8]	@ (8000590 <configure+0x9c>)
 8000588:	03d2      	lsls	r2, r2, #15
 800058a:	e7e5      	b.n	8000558 <configure+0x64>
 800058c:	08001484 	.word	0x08001484
 8000590:	e000e100 	.word	0xe000e100
 8000594:	40004400 	.word	0x40004400
 8000598:	e000ed00 	.word	0xe000ed00
 800059c:	e000e010 	.word	0xe000e010
 80005a0:	0000bb7f 	.word	0x0000bb7f

080005a4 <gate_one>:
 80005a4:	b5f0      	push	{r4, r5, r6, r7, lr}
 80005a6:	b087      	sub	sp, #28
 80005a8:	0004      	movs	r4, r0
 80005aa:	f7ff ffa3 	bl	80004f4 <configure>
 80005ae:	2c03      	cmp	r4, #3
 80005b0:	d000      	beq.n	80005b4 <gate_one+0x10>
 80005b2:	e071      	b.n	8000698 <gate_one+0xf4>
 80005b4:	2205      	movs	r2, #5
 80005b6:	4b49      	ldr	r3, [pc, #292]	@ (80006dc <gate_one+0x138>)
 80005b8:	601a      	str	r2, [r3, #0]
 80005ba:	0020      	movs	r0, r4
 80005bc:	f7ff fed0 	bl	8000360 <observe_source>
 80005c0:	4d47      	ldr	r5, [pc, #284]	@ (80006e0 <gate_one+0x13c>)
 80005c2:	9005      	str	r0, [sp, #20]
 80005c4:	682b      	ldr	r3, [r5, #0]
 80005c6:	9301      	str	r3, [sp, #4]
 80005c8:	f3ef 8710 	mrs	r7, PRIMASK
 80005cc:	2c03      	cmp	r4, #3
 80005ce:	d000      	beq.n	80005d2 <gate_one+0x2e>
 80005d0:	e076      	b.n	80006c0 <gate_one+0x11c>
 80005d2:	2207      	movs	r2, #7
 80005d4:	4b41      	ldr	r3, [pc, #260]	@ (80006dc <gate_one+0x138>)
 80005d6:	601a      	str	r2, [r3, #0]
 80005d8:	f3bf 8f4f 	dsb	sy
 80005dc:	f3bf 8f6f 	isb	sy
 80005e0:	f7ff fea8 	bl	8000334 <await_arrival>
 80005e4:	682b      	ldr	r3, [r5, #0]
 80005e6:	9302      	str	r3, [sp, #8]
 80005e8:	4b3e      	ldr	r3, [pc, #248]	@ (80006e4 <gate_one+0x140>)
 80005ea:	681b      	ldr	r3, [r3, #0]
 80005ec:	9303      	str	r3, [sp, #12]
 80005ee:	4b3e      	ldr	r3, [pc, #248]	@ (80006e8 <gate_one+0x144>)
 80005f0:	681b      	ldr	r3, [r3, #0]
 80005f2:	9304      	str	r3, [sp, #16]
 80005f4:	f3ef 8614 	mrs	r6, CONTROL
 80005f8:	2500      	movs	r5, #0
 80005fa:	f7ff ff37 	bl	800046c <reset_source>
 80005fe:	9b05      	ldr	r3, [sp, #20]
 8000600:	42ab      	cmp	r3, r5
 8000602:	d012      	beq.n	800062a <gate_one+0x86>
 8000604:	9b01      	ldr	r3, [sp, #4]
 8000606:	9a03      	ldr	r2, [sp, #12]
 8000608:	4313      	orrs	r3, r2
 800060a:	433b      	orrs	r3, r7
 800060c:	42ab      	cmp	r3, r5
 800060e:	d10c      	bne.n	800062a <gate_one+0x86>
 8000610:	9b02      	ldr	r3, [sp, #8]
 8000612:	2b01      	cmp	r3, #1
 8000614:	d109      	bne.n	800062a <gate_one+0x86>
 8000616:	3516      	adds	r5, #22
 8000618:	2c04      	cmp	r4, #4
 800061a:	d001      	beq.n	8000620 <gate_one+0x7c>
 800061c:	4b33      	ldr	r3, [pc, #204]	@ (80006ec <gate_one+0x148>)
 800061e:	571d      	ldrsb	r5, [r3, r4]
 8000620:	9b04      	ldr	r3, [sp, #16]
 8000622:	3510      	adds	r5, #16
 8000624:	1aed      	subs	r5, r5, r3
 8000626:	426b      	negs	r3, r5
 8000628:	415d      	adcs	r5, r3
 800062a:	4a31      	ldr	r2, [pc, #196]	@ (80006f0 <gate_one+0x14c>)
 800062c:	6813      	ldr	r3, [r2, #0]
 800062e:	3301      	adds	r3, #1
 8000630:	6013      	str	r3, [r2, #0]
 8000632:	2d00      	cmp	r5, #0
 8000634:	d103      	bne.n	800063e <gate_one+0x9a>
 8000636:	4a2f      	ldr	r2, [pc, #188]	@ (80006f4 <gate_one+0x150>)
 8000638:	6813      	ldr	r3, [r2, #0]
 800063a:	3301      	adds	r3, #1
 800063c:	6013      	str	r3, [r2, #0]
 800063e:	482e      	ldr	r0, [pc, #184]	@ (80006f8 <gate_one+0x154>)
 8000640:	f7ff fe34 	bl	80002ac <put>
 8000644:	4b2d      	ldr	r3, [pc, #180]	@ (80006fc <gate_one+0x158>)
 8000646:	00a4      	lsls	r4, r4, #2
 8000648:	58e0      	ldr	r0, [r4, r3]
 800064a:	f7ff fe2f 	bl	80002ac <put>
 800064e:	07b1      	lsls	r1, r6, #30
 8000650:	482b      	ldr	r0, [pc, #172]	@ (8000700 <gate_one+0x15c>)
 8000652:	0fc9      	lsrs	r1, r1, #31
 8000654:	f7ff fe3a 	bl	80002cc <field>
 8000658:	0039      	movs	r1, r7
 800065a:	482a      	ldr	r0, [pc, #168]	@ (8000704 <gate_one+0x160>)
 800065c:	f7ff fe36 	bl	80002cc <field>
 8000660:	4829      	ldr	r0, [pc, #164]	@ (8000708 <gate_one+0x164>)
 8000662:	9905      	ldr	r1, [sp, #20]
 8000664:	f7ff fe32 	bl	80002cc <field>
 8000668:	4828      	ldr	r0, [pc, #160]	@ (800070c <gate_one+0x168>)
 800066a:	9901      	ldr	r1, [sp, #4]
 800066c:	f7ff fe2e 	bl	80002cc <field>
 8000670:	4827      	ldr	r0, [pc, #156]	@ (8000710 <gate_one+0x16c>)
 8000672:	9902      	ldr	r1, [sp, #8]
 8000674:	f7ff fe2a 	bl	80002cc <field>
 8000678:	4826      	ldr	r0, [pc, #152]	@ (8000714 <gate_one+0x170>)
 800067a:	9903      	ldr	r1, [sp, #12]
 800067c:	f7ff fe26 	bl	80002cc <field>
 8000680:	4825      	ldr	r0, [pc, #148]	@ (8000718 <gate_one+0x174>)
 8000682:	9904      	ldr	r1, [sp, #16]
 8000684:	f7ff fe22 	bl	80002cc <field>
 8000688:	4824      	ldr	r0, [pc, #144]	@ (800071c <gate_one+0x178>)
 800068a:	2d00      	cmp	r5, #0
 800068c:	d000      	beq.n	8000690 <gate_one+0xec>
 800068e:	4824      	ldr	r0, [pc, #144]	@ (8000720 <gate_one+0x17c>)
 8000690:	f7ff fe0c 	bl	80002ac <put>
 8000694:	b007      	add	sp, #28
 8000696:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000698:	2c04      	cmp	r4, #4
 800069a:	d00f      	beq.n	80006bc <gate_one+0x118>
 800069c:	4b13      	ldr	r3, [pc, #76]	@ (80006ec <gate_one+0x148>)
 800069e:	571a      	ldrsb	r2, [r3, r4]
 80006a0:	2a00      	cmp	r2, #0
 80006a2:	db07      	blt.n	80006b4 <gate_one+0x110>
 80006a4:	2301      	movs	r3, #1
 80006a6:	4093      	lsls	r3, r2
 80006a8:	4a1e      	ldr	r2, [pc, #120]	@ (8000724 <gate_one+0x180>)
 80006aa:	67d3      	str	r3, [r2, #124]	@ 0x7c
 80006ac:	f3bf 8f4f 	dsb	sy
 80006b0:	f3bf 8f6f 	isb	sy
 80006b4:	0020      	movs	r0, r4
 80006b6:	f7ff feaf 	bl	8000418 <trigger>
 80006ba:	e77e      	b.n	80005ba <gate_one+0x16>
 80006bc:	2216      	movs	r2, #22
 80006be:	e7f1      	b.n	80006a4 <gate_one+0x100>
 80006c0:	2c04      	cmp	r4, #4
 80006c2:	d009      	beq.n	80006d8 <gate_one+0x134>
 80006c4:	4b09      	ldr	r3, [pc, #36]	@ (80006ec <gate_one+0x148>)
 80006c6:	571a      	ldrsb	r2, [r3, r4]
 80006c8:	2a00      	cmp	r2, #0
 80006ca:	da00      	bge.n	80006ce <gate_one+0x12a>
 80006cc:	e784      	b.n	80005d8 <gate_one+0x34>
 80006ce:	2301      	movs	r3, #1
 80006d0:	4093      	lsls	r3, r2
 80006d2:	4a15      	ldr	r2, [pc, #84]	@ (8000728 <gate_one+0x184>)
 80006d4:	6013      	str	r3, [r2, #0]
 80006d6:	e77f      	b.n	80005d8 <gate_one+0x34>
 80006d8:	2216      	movs	r2, #22
 80006da:	e7f8      	b.n	80006ce <gate_one+0x12a>
 80006dc:	e000e010 	.word	0xe000e010
 80006e0:	20000354 	.word	0x20000354
 80006e4:	20000350 	.word	0x20000350
 80006e8:	2000034c 	.word	0x2000034c
 80006ec:	08001484 	.word	0x08001484
 80006f0:	2000033c 	.word	0x2000033c
 80006f4:	20000338 	.word	0x20000338
 80006f8:	0800126e 	.word	0x0800126e
 80006fc:	08001494 	.word	0x08001494
 8000700:	0800127e 	.word	0x0800127e
 8000704:	0800128b 	.word	0x0800128b
 8000708:	08001295 	.word	0x08001295
 800070c:	080012a3 	.word	0x080012a3
 8000710:	080012b1 	.word	0x080012b1
 8000714:	080012c1 	.word	0x080012c1
 8000718:	080012d3 	.word	0x080012d3
 800071c:	0800125f 	.word	0x0800125f
 8000720:	08001250 	.word	0x08001250
 8000724:	e000e104 	.word	0xe000e104
 8000728:	e000e100 	.word	0xe000e100

0800072c <PendSV_Handler>:
 800072c:	4b08      	ldr	r3, [pc, #32]	@ (8000750 <PendSV_Handler+0x24>)
 800072e:	b510      	push	{r4, lr}
 8000730:	781b      	ldrb	r3, [r3, #0]
 8000732:	2b00      	cmp	r3, #0
 8000734:	d008      	beq.n	8000748 <PendSV_Handler+0x1c>
 8000736:	f3ef 8310 	mrs	r3, PRIMASK
 800073a:	2b00      	cmp	r3, #0
 800073c:	d004      	beq.n	8000748 <PendSV_Handler+0x1c>
 800073e:	4a05      	ldr	r2, [pc, #20]	@ (8000754 <PendSV_Handler+0x28>)
 8000740:	6813      	ldr	r3, [r2, #0]
 8000742:	3301      	adds	r3, #1
 8000744:	6013      	str	r3, [r2, #0]
 8000746:	bd10      	pop	{r4, pc}
 8000748:	f7ff fd9c 	bl	8000284 <entered>
 800074c:	e7fb      	b.n	8000746 <PendSV_Handler+0x1a>
 800074e:	46c0      	nop			@ (mov r8, r8)
 8000750:	20000358 	.word	0x20000358
 8000754:	20000348 	.word	0x20000348

08000758 <USART2_IRQHandler>:
 8000758:	21c0      	movs	r1, #192	@ 0xc0
 800075a:	4a04      	ldr	r2, [pc, #16]	@ (800076c <USART2_IRQHandler+0x14>)
 800075c:	b510      	push	{r4, lr}
 800075e:	6813      	ldr	r3, [r2, #0]
 8000760:	438b      	bics	r3, r1
 8000762:	6013      	str	r3, [r2, #0]
 8000764:	f7ff fd8e 	bl	8000284 <entered>
 8000768:	bd10      	pop	{r4, pc}
 800076a:	46c0      	nop			@ (mov r8, r8)
 800076c:	40004400 	.word	0x40004400

08000770 <TIM17_IRQHandler>:
 8000770:	b510      	push	{r4, lr}
 8000772:	f7ff fd87 	bl	8000284 <entered>
 8000776:	bd10      	pop	{r4, pc}

08000778 <SysTick_Handler>:
 8000778:	4b06      	ldr	r3, [pc, #24]	@ (8000794 <SysTick_Handler+0x1c>)
 800077a:	b510      	push	{r4, lr}
 800077c:	781b      	ldrb	r3, [r3, #0]
 800077e:	2b00      	cmp	r3, #0
 8000780:	d005      	beq.n	800078e <SysTick_Handler+0x16>
 8000782:	2200      	movs	r2, #0
 8000784:	4b04      	ldr	r3, [pc, #16]	@ (8000798 <SysTick_Handler+0x20>)
 8000786:	601a      	str	r2, [r3, #0]
 8000788:	f7ff fd7c 	bl	8000284 <entered>
 800078c:	bd10      	pop	{r4, pc}
 800078e:	f000 fac9 	bl	8000d24 <HAL_IncTick>
 8000792:	e7fb      	b.n	800078c <SysTick_Handler+0x14>
 8000794:	20000359 	.word	0x20000359
 8000798:	e000e010 	.word	0xe000e010

0800079c <paths_matrix>:
 800079c:	b5f0      	push	{r4, r5, r6, r7, lr}
 800079e:	2400      	movs	r4, #0
 80007a0:	2501      	movs	r5, #1
 80007a2:	b08f      	sub	sp, #60	@ 0x3c
 80007a4:	00a3      	lsls	r3, r4, #2
 80007a6:	2600      	movs	r6, #0
 80007a8:	930d      	str	r3, [sp, #52]	@ 0x34
 80007aa:	e0b2      	b.n	8000912 <paths_matrix+0x176>
 80007ac:	9502      	str	r5, [sp, #8]
 80007ae:	9b02      	ldr	r3, [sp, #8]
 80007b0:	0020      	movs	r0, r4
 80007b2:	425b      	negs	r3, r3
 80007b4:	402b      	ands	r3, r5
 80007b6:	930a      	str	r3, [sp, #40]	@ 0x28
 80007b8:	f7ff fe9c 	bl	80004f4 <configure>
 80007bc:	0030      	movs	r0, r6
 80007be:	f7ff fdf3 	bl	80003a8 <set_mask>
 80007c2:	f3ef 8310 	mrs	r3, PRIMASK
 80007c6:	9303      	str	r3, [sp, #12]
 80007c8:	f3ef 8314 	mrs	r3, CONTROL
 80007cc:	9300      	str	r3, [sp, #0]
 80007ce:	f3ef 8305 	mrs	r3, IPSR
 80007d2:	0020      	movs	r0, r4
 80007d4:	9304      	str	r3, [sp, #16]
 80007d6:	f7ff fe1f 	bl	8000418 <trigger>
 80007da:	0020      	movs	r0, r4
 80007dc:	f7ff fdc0 	bl	8000360 <observe_source>
 80007e0:	4f8d      	ldr	r7, [pc, #564]	@ (8000a18 <paths_matrix+0x27c>)
 80007e2:	900b      	str	r0, [sp, #44]	@ 0x2c
 80007e4:	683b      	ldr	r3, [r7, #0]
 80007e6:	9305      	str	r3, [sp, #20]
 80007e8:	f3ef 8310 	mrs	r3, PRIMASK
 80007ec:	980a      	ldr	r0, [sp, #40]	@ 0x28
 80007ee:	9301      	str	r3, [sp, #4]
 80007f0:	f7ff fdeb 	bl	80003ca <release_mask>
 80007f4:	f7ff fd9e 	bl	8000334 <await_arrival>
 80007f8:	683b      	ldr	r3, [r7, #0]
 80007fa:	9306      	str	r3, [sp, #24]
 80007fc:	4b87      	ldr	r3, [pc, #540]	@ (8000a1c <paths_matrix+0x280>)
 80007fe:	681b      	ldr	r3, [r3, #0]
 8000800:	9307      	str	r3, [sp, #28]
 8000802:	4b87      	ldr	r3, [pc, #540]	@ (8000a20 <paths_matrix+0x284>)
 8000804:	681b      	ldr	r3, [r3, #0]
 8000806:	9308      	str	r3, [sp, #32]
 8000808:	f3ef 8310 	mrs	r3, PRIMASK
 800080c:	2700      	movs	r7, #0
 800080e:	9309      	str	r3, [sp, #36]	@ 0x24
 8000810:	f7ff fe2c 	bl	800046c <reset_source>
 8000814:	9b0b      	ldr	r3, [sp, #44]	@ 0x2c
 8000816:	42bb      	cmp	r3, r7
 8000818:	d01c      	beq.n	8000854 <paths_matrix+0xb8>
 800081a:	9b03      	ldr	r3, [sp, #12]
 800081c:	2b01      	cmp	r3, #1
 800081e:	d119      	bne.n	8000854 <paths_matrix+0xb8>
 8000820:	9b01      	ldr	r3, [sp, #4]
 8000822:	2b01      	cmp	r3, #1
 8000824:	d116      	bne.n	8000854 <paths_matrix+0xb8>
 8000826:	9a07      	ldr	r2, [sp, #28]
 8000828:	9b05      	ldr	r3, [sp, #20]
 800082a:	9901      	ldr	r1, [sp, #4]
 800082c:	4313      	orrs	r3, r2
 800082e:	9a04      	ldr	r2, [sp, #16]
 8000830:	4313      	orrs	r3, r2
 8000832:	9a09      	ldr	r2, [sp, #36]	@ 0x24
 8000834:	4313      	orrs	r3, r2
 8000836:	9a00      	ldr	r2, [sp, #0]
 8000838:	400a      	ands	r2, r1
 800083a:	4313      	orrs	r3, r2
 800083c:	42bb      	cmp	r3, r7
 800083e:	d109      	bne.n	8000854 <paths_matrix+0xb8>
 8000840:	9b06      	ldr	r3, [sp, #24]
 8000842:	2b01      	cmp	r3, #1
 8000844:	d106      	bne.n	8000854 <paths_matrix+0xb8>
 8000846:	4b77      	ldr	r3, [pc, #476]	@ (8000a24 <paths_matrix+0x288>)
 8000848:	9a08      	ldr	r2, [sp, #32]
 800084a:	571b      	ldrsb	r3, [r3, r4]
 800084c:	3310      	adds	r3, #16
 800084e:	1a9f      	subs	r7, r3, r2
 8000850:	427b      	negs	r3, r7
 8000852:	415f      	adcs	r7, r3
 8000854:	4a74      	ldr	r2, [pc, #464]	@ (8000a28 <paths_matrix+0x28c>)
 8000856:	6813      	ldr	r3, [r2, #0]
 8000858:	3301      	adds	r3, #1
 800085a:	6013      	str	r3, [r2, #0]
 800085c:	2f00      	cmp	r7, #0
 800085e:	d103      	bne.n	8000868 <paths_matrix+0xcc>
 8000860:	4a72      	ldr	r2, [pc, #456]	@ (8000a2c <paths_matrix+0x290>)
 8000862:	6813      	ldr	r3, [r2, #0]
 8000864:	3301      	adds	r3, #1
 8000866:	6013      	str	r3, [r2, #0]
 8000868:	4871      	ldr	r0, [pc, #452]	@ (8000a30 <paths_matrix+0x294>)
 800086a:	f7ff fd1f 	bl	80002ac <put>
 800086e:	4b71      	ldr	r3, [pc, #452]	@ (8000a34 <paths_matrix+0x298>)
 8000870:	9a0d      	ldr	r2, [sp, #52]	@ 0x34
 8000872:	5898      	ldr	r0, [r3, r2]
 8000874:	f7ff fd1a 	bl	80002ac <put>
 8000878:	486f      	ldr	r0, [pc, #444]	@ (8000a38 <paths_matrix+0x29c>)
 800087a:	f7ff fd17 	bl	80002ac <put>
 800087e:	4b6f      	ldr	r3, [pc, #444]	@ (8000a3c <paths_matrix+0x2a0>)
 8000880:	9a0c      	ldr	r2, [sp, #48]	@ 0x30
 8000882:	5898      	ldr	r0, [r3, r2]
 8000884:	f7ff fd12 	bl	80002ac <put>
 8000888:	486d      	ldr	r0, [pc, #436]	@ (8000a40 <paths_matrix+0x2a4>)
 800088a:	f7ff fd0f 	bl	80002ac <put>
 800088e:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
 8000890:	486c      	ldr	r0, [pc, #432]	@ (8000a44 <paths_matrix+0x2a8>)
 8000892:	2b00      	cmp	r3, #0
 8000894:	d000      	beq.n	8000898 <paths_matrix+0xfc>
 8000896:	486c      	ldr	r0, [pc, #432]	@ (8000a48 <paths_matrix+0x2ac>)
 8000898:	f7ff fd08 	bl	80002ac <put>
 800089c:	9b00      	ldr	r3, [sp, #0]
 800089e:	486b      	ldr	r0, [pc, #428]	@ (8000a4c <paths_matrix+0x2b0>)
 80008a0:	0859      	lsrs	r1, r3, #1
 80008a2:	4029      	ands	r1, r5
 80008a4:	f7ff fd12 	bl	80002cc <field>
 80008a8:	4869      	ldr	r0, [pc, #420]	@ (8000a50 <paths_matrix+0x2b4>)
 80008aa:	9900      	ldr	r1, [sp, #0]
 80008ac:	f7ff fd0e 	bl	80002cc <field>
 80008b0:	4868      	ldr	r0, [pc, #416]	@ (8000a54 <paths_matrix+0x2b8>)
 80008b2:	9904      	ldr	r1, [sp, #16]
 80008b4:	f7ff fd0a 	bl	80002cc <field>
 80008b8:	4867      	ldr	r0, [pc, #412]	@ (8000a58 <paths_matrix+0x2bc>)
 80008ba:	9903      	ldr	r1, [sp, #12]
 80008bc:	f7ff fd06 	bl	80002cc <field>
 80008c0:	4866      	ldr	r0, [pc, #408]	@ (8000a5c <paths_matrix+0x2c0>)
 80008c2:	9901      	ldr	r1, [sp, #4]
 80008c4:	f7ff fd02 	bl	80002cc <field>
 80008c8:	4865      	ldr	r0, [pc, #404]	@ (8000a60 <paths_matrix+0x2c4>)
 80008ca:	9909      	ldr	r1, [sp, #36]	@ 0x24
 80008cc:	f7ff fcfe 	bl	80002cc <field>
 80008d0:	4864      	ldr	r0, [pc, #400]	@ (8000a64 <paths_matrix+0x2c8>)
 80008d2:	990b      	ldr	r1, [sp, #44]	@ 0x2c
 80008d4:	f7ff fcfa 	bl	80002cc <field>
 80008d8:	4863      	ldr	r0, [pc, #396]	@ (8000a68 <paths_matrix+0x2cc>)
 80008da:	9905      	ldr	r1, [sp, #20]
 80008dc:	f7ff fcf6 	bl	80002cc <field>
 80008e0:	4862      	ldr	r0, [pc, #392]	@ (8000a6c <paths_matrix+0x2d0>)
 80008e2:	9906      	ldr	r1, [sp, #24]
 80008e4:	f7ff fcf2 	bl	80002cc <field>
 80008e8:	4861      	ldr	r0, [pc, #388]	@ (8000a70 <paths_matrix+0x2d4>)
 80008ea:	9907      	ldr	r1, [sp, #28]
 80008ec:	f7ff fcee 	bl	80002cc <field>
 80008f0:	4860      	ldr	r0, [pc, #384]	@ (8000a74 <paths_matrix+0x2d8>)
 80008f2:	9908      	ldr	r1, [sp, #32]
 80008f4:	f7ff fcea 	bl	80002cc <field>
 80008f8:	485f      	ldr	r0, [pc, #380]	@ (8000a78 <paths_matrix+0x2dc>)
 80008fa:	2f00      	cmp	r7, #0
 80008fc:	d000      	beq.n	8000900 <paths_matrix+0x164>
 80008fe:	485f      	ldr	r0, [pc, #380]	@ (8000a7c <paths_matrix+0x2e0>)
 8000900:	f7ff fcd4 	bl	80002ac <put>
 8000904:	9b02      	ldr	r3, [sp, #8]
 8000906:	2b00      	cmp	r3, #0
 8000908:	d100      	bne.n	800090c <paths_matrix+0x170>
 800090a:	e74f      	b.n	80007ac <paths_matrix+0x10>
 800090c:	3601      	adds	r6, #1
 800090e:	2e03      	cmp	r6, #3
 8000910:	d004      	beq.n	800091c <paths_matrix+0x180>
 8000912:	00b3      	lsls	r3, r6, #2
 8000914:	930c      	str	r3, [sp, #48]	@ 0x30
 8000916:	2300      	movs	r3, #0
 8000918:	9302      	str	r3, [sp, #8]
 800091a:	e748      	b.n	80007ae <paths_matrix+0x12>
 800091c:	3401      	adds	r4, #1
 800091e:	2c04      	cmp	r4, #4
 8000920:	d000      	beq.n	8000924 <paths_matrix+0x188>
 8000922:	e73f      	b.n	80007a4 <paths_matrix+0x8>
 8000924:	2000      	movs	r0, #0
 8000926:	f7ff fe3d 	bl	80005a4 <gate_one>
 800092a:	2001      	movs	r0, #1
 800092c:	f7ff fe3a 	bl	80005a4 <gate_one>
 8000930:	0030      	movs	r0, r6
 8000932:	f7ff fe37 	bl	80005a4 <gate_one>
 8000936:	0020      	movs	r0, r4
 8000938:	f7ff fe34 	bl	80005a4 <gate_one>
 800093c:	2002      	movs	r0, #2
 800093e:	f7ff fdd9 	bl	80004f4 <configure>
 8000942:	4b4f      	ldr	r3, [pc, #316]	@ (8000a80 <paths_matrix+0x2e4>)
 8000944:	701d      	strb	r5, [r3, #0]
 8000946:	b672      	cpsid	i
 8000948:	2002      	movs	r0, #2
 800094a:	f7ff fd65 	bl	8000418 <trigger>
 800094e:	f7ff fce4 	bl	800031a <pause_short>
 8000952:	4c31      	ldr	r4, [pc, #196]	@ (8000a18 <paths_matrix+0x27c>)
 8000954:	4b4b      	ldr	r3, [pc, #300]	@ (8000a84 <paths_matrix+0x2e8>)
 8000956:	6826      	ldr	r6, [r4, #0]
 8000958:	681a      	ldr	r2, [r3, #0]
 800095a:	9203      	str	r2, [sp, #12]
 800095c:	f3ef 8710 	mrs	r7, PRIMASK
 8000960:	b662      	cpsie	i
 8000962:	f3bf 8f6f 	isb	sy
 8000966:	681b      	ldr	r3, [r3, #0]
 8000968:	2b00      	cmp	r3, #0
 800096a:	d003      	beq.n	8000974 <paths_matrix+0x1d8>
 800096c:	2280      	movs	r2, #128	@ 0x80
 800096e:	4b46      	ldr	r3, [pc, #280]	@ (8000a88 <paths_matrix+0x2ec>)
 8000970:	0552      	lsls	r2, r2, #21
 8000972:	605a      	str	r2, [r3, #4]
 8000974:	f3bf 8f4f 	dsb	sy
 8000978:	f3bf 8f6f 	isb	sy
 800097c:	f7ff fcda 	bl	8000334 <await_arrival>
 8000980:	6823      	ldr	r3, [r4, #0]
 8000982:	9300      	str	r3, [sp, #0]
 8000984:	4b25      	ldr	r3, [pc, #148]	@ (8000a1c <paths_matrix+0x280>)
 8000986:	681b      	ldr	r3, [r3, #0]
 8000988:	9301      	str	r3, [sp, #4]
 800098a:	4b25      	ldr	r3, [pc, #148]	@ (8000a20 <paths_matrix+0x284>)
 800098c:	681b      	ldr	r3, [r3, #0]
 800098e:	9302      	str	r3, [sp, #8]
 8000990:	f3ef 8514 	mrs	r5, CONTROL
 8000994:	f7ff fd6a 	bl	800046c <reset_source>
 8000998:	2400      	movs	r4, #0
 800099a:	2f01      	cmp	r7, #1
 800099c:	d10a      	bne.n	80009b4 <paths_matrix+0x218>
 800099e:	9b00      	ldr	r3, [sp, #0]
 80009a0:	2b01      	cmp	r3, #1
 80009a2:	d107      	bne.n	80009b4 <paths_matrix+0x218>
 80009a4:	9b01      	ldr	r3, [sp, #4]
 80009a6:	4333      	orrs	r3, r6
 80009a8:	42a3      	cmp	r3, r4
 80009aa:	d103      	bne.n	80009b4 <paths_matrix+0x218>
 80009ac:	9c02      	ldr	r4, [sp, #8]
 80009ae:	3c0e      	subs	r4, #14
 80009b0:	4263      	negs	r3, r4
 80009b2:	415c      	adcs	r4, r3
 80009b4:	4a35      	ldr	r2, [pc, #212]	@ (8000a8c <paths_matrix+0x2f0>)
 80009b6:	6813      	ldr	r3, [r2, #0]
 80009b8:	3301      	adds	r3, #1
 80009ba:	6013      	str	r3, [r2, #0]
 80009bc:	2c00      	cmp	r4, #0
 80009be:	d103      	bne.n	80009c8 <paths_matrix+0x22c>
 80009c0:	4a33      	ldr	r2, [pc, #204]	@ (8000a90 <paths_matrix+0x2f4>)
 80009c2:	6813      	ldr	r3, [r2, #0]
 80009c4:	3301      	adds	r3, #1
 80009c6:	6013      	str	r3, [r2, #0]
 80009c8:	4832      	ldr	r0, [pc, #200]	@ (8000a94 <paths_matrix+0x2f8>)
 80009ca:	f7ff fc6f 	bl	80002ac <put>
 80009ce:	07a9      	lsls	r1, r5, #30
 80009d0:	481e      	ldr	r0, [pc, #120]	@ (8000a4c <paths_matrix+0x2b0>)
 80009d2:	0fc9      	lsrs	r1, r1, #31
 80009d4:	f7ff fc7a 	bl	80002cc <field>
 80009d8:	0039      	movs	r1, r7
 80009da:	482f      	ldr	r0, [pc, #188]	@ (8000a98 <paths_matrix+0x2fc>)
 80009dc:	f7ff fc76 	bl	80002cc <field>
 80009e0:	0031      	movs	r1, r6
 80009e2:	482e      	ldr	r0, [pc, #184]	@ (8000a9c <paths_matrix+0x300>)
 80009e4:	f7ff fc72 	bl	80002cc <field>
 80009e8:	482d      	ldr	r0, [pc, #180]	@ (8000aa0 <paths_matrix+0x304>)
 80009ea:	9903      	ldr	r1, [sp, #12]
 80009ec:	f7ff fc6e 	bl	80002cc <field>
 80009f0:	481e      	ldr	r0, [pc, #120]	@ (8000a6c <paths_matrix+0x2d0>)
 80009f2:	9900      	ldr	r1, [sp, #0]
 80009f4:	f7ff fc6a 	bl	80002cc <field>
 80009f8:	481d      	ldr	r0, [pc, #116]	@ (8000a70 <paths_matrix+0x2d4>)
 80009fa:	9901      	ldr	r1, [sp, #4]
 80009fc:	f7ff fc66 	bl	80002cc <field>
 8000a00:	481c      	ldr	r0, [pc, #112]	@ (8000a74 <paths_matrix+0x2d8>)
 8000a02:	9902      	ldr	r1, [sp, #8]
 8000a04:	f7ff fc62 	bl	80002cc <field>
 8000a08:	481b      	ldr	r0, [pc, #108]	@ (8000a78 <paths_matrix+0x2dc>)
 8000a0a:	2c00      	cmp	r4, #0
 8000a0c:	d000      	beq.n	8000a10 <paths_matrix+0x274>
 8000a0e:	481b      	ldr	r0, [pc, #108]	@ (8000a7c <paths_matrix+0x2e0>)
 8000a10:	f7ff fc4c 	bl	80002ac <put>
 8000a14:	b00f      	add	sp, #60	@ 0x3c
 8000a16:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000a18:	20000354 	.word	0x20000354
 8000a1c:	20000350 	.word	0x20000350
 8000a20:	2000034c 	.word	0x2000034c
 8000a24:	08001484 	.word	0x08001484
 8000a28:	20000344 	.word	0x20000344
 8000a2c:	20000340 	.word	0x20000340
 8000a30:	080012ea 	.word	0x080012ea
 8000a34:	08001494 	.word	0x08001494
 8000a38:	080012fa 	.word	0x080012fa
 8000a3c:	08001488 	.word	0x08001488
 8000a40:	08001300 	.word	0x08001300
 8000a44:	080012e6 	.word	0x080012e6
 8000a48:	080012e2 	.word	0x080012e2
 8000a4c:	0800127e 	.word	0x0800127e
 8000a50:	0800130a 	.word	0x0800130a
 8000a54:	08001314 	.word	0x08001314
 8000a58:	08001322 	.word	0x08001322
 8000a5c:	08001330 	.word	0x08001330
 8000a60:	0800133c 	.word	0x0800133c
 8000a64:	08001295 	.word	0x08001295
 8000a68:	08001349 	.word	0x08001349
 8000a6c:	080012b1 	.word	0x080012b1
 8000a70:	080012c1 	.word	0x080012c1
 8000a74:	080012d3 	.word	0x080012d3
 8000a78:	0800125f 	.word	0x0800125f
 8000a7c:	08001250 	.word	0x08001250
 8000a80:	20000358 	.word	0x20000358
 8000a84:	20000348 	.word	0x20000348
 8000a88:	e000ed00 	.word	0xe000ed00
 8000a8c:	20000334 	.word	0x20000334
 8000a90:	20000330 	.word	0x20000330
 8000a94:	08001358 	.word	0x08001358
 8000a98:	0800128b 	.word	0x0800128b
 8000a9c:	0800136f 	.word	0x0800136f
 8000aa0:	08001383 	.word	0x08001383

08000aa4 <main>:
 8000aa4:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000aa6:	b091      	sub	sp, #68	@ 0x44
 8000aa8:	f000 f928 	bl	8000cfc <HAL_Init>
 8000aac:	2218      	movs	r2, #24
 8000aae:	2100      	movs	r1, #0
 8000ab0:	a80a      	add	r0, sp, #40	@ 0x28
 8000ab2:	f000 fbb9 	bl	8001228 <memset>
 8000ab6:	2302      	movs	r3, #2
 8000ab8:	2400      	movs	r4, #0
 8000aba:	9309      	str	r3, [sp, #36]	@ 0x24
 8000abc:	33fe      	adds	r3, #254	@ 0xfe
 8000abe:	930c      	str	r3, [sp, #48]	@ 0x30
 8000ac0:	3bc0      	subs	r3, #192	@ 0xc0
 8000ac2:	930e      	str	r3, [sp, #56]	@ 0x38
 8000ac4:	a809      	add	r0, sp, #36	@ 0x24
 8000ac6:	3b39      	subs	r3, #57	@ 0x39
 8000ac8:	9304      	str	r3, [sp, #16]
 8000aca:	9405      	str	r4, [sp, #20]
 8000acc:	9406      	str	r4, [sp, #24]
 8000ace:	9407      	str	r4, [sp, #28]
 8000ad0:	9408      	str	r4, [sp, #32]
 8000ad2:	f000 f97d 	bl	8000dd0 <HAL_RCC_OscConfig>
 8000ad6:	9401      	str	r4, [sp, #4]
 8000ad8:	42a0      	cmp	r0, r4
 8000ada:	d106      	bne.n	8000aea <main+0x46>
 8000adc:	2101      	movs	r1, #1
 8000ade:	a804      	add	r0, sp, #16
 8000ae0:	f000 fad2 	bl	8001088 <HAL_RCC_ClockConfig>
 8000ae4:	4242      	negs	r2, r0
 8000ae6:	4142      	adcs	r2, r0
 8000ae8:	9201      	str	r2, [sp, #4]
 8000aea:	2701      	movs	r7, #1
 8000aec:	2180      	movs	r1, #128	@ 0x80
 8000aee:	4b40      	ldr	r3, [pc, #256]	@ (8000bf0 <main+0x14c>)
 8000af0:	0289      	lsls	r1, r1, #10
 8000af2:	6b5a      	ldr	r2, [r3, #52]	@ 0x34
 8000af4:	2500      	movs	r5, #0
 8000af6:	433a      	orrs	r2, r7
 8000af8:	635a      	str	r2, [r3, #52]	@ 0x34
 8000afa:	6b5a      	ldr	r2, [r3, #52]	@ 0x34
 8000afc:	4c3d      	ldr	r4, [pc, #244]	@ (8000bf4 <main+0x150>)
 8000afe:	403a      	ands	r2, r7
 8000b00:	9202      	str	r2, [sp, #8]
 8000b02:	9a02      	ldr	r2, [sp, #8]
 8000b04:	6bda      	ldr	r2, [r3, #60]	@ 0x3c
 8000b06:	4e3c      	ldr	r6, [pc, #240]	@ (8000bf8 <main+0x154>)
 8000b08:	430a      	orrs	r2, r1
 8000b0a:	63da      	str	r2, [r3, #60]	@ 0x3c
 8000b0c:	6bdb      	ldr	r3, [r3, #60]	@ 0x3c
 8000b0e:	2230      	movs	r2, #48	@ 0x30
 8000b10:	400b      	ands	r3, r1
 8000b12:	9303      	str	r3, [sp, #12]
 8000b14:	9b03      	ldr	r3, [sp, #12]
 8000b16:	23a0      	movs	r3, #160	@ 0xa0
 8000b18:	05db      	lsls	r3, r3, #23
 8000b1a:	6819      	ldr	r1, [r3, #0]
 8000b1c:	4391      	bics	r1, r2
 8000b1e:	3a10      	subs	r2, #16
 8000b20:	430a      	orrs	r2, r1
 8000b22:	601a      	str	r2, [r3, #0]
 8000b24:	6a19      	ldr	r1, [r3, #32]
 8000b26:	4a35      	ldr	r2, [pc, #212]	@ (8000bfc <main+0x158>)
 8000b28:	4011      	ands	r1, r2
 8000b2a:	2280      	movs	r2, #128	@ 0x80
 8000b2c:	0052      	lsls	r2, r2, #1
 8000b2e:	430a      	orrs	r2, r1
 8000b30:	621a      	str	r2, [r3, #32]
 8000b32:	23e1      	movs	r3, #225	@ 0xe1
 8000b34:	21e1      	movs	r1, #225	@ 0xe1
 8000b36:	6025      	str	r5, [r4, #0]
 8000b38:	6065      	str	r5, [r4, #4]
 8000b3a:	60a5      	str	r5, [r4, #8]
 8000b3c:	6830      	ldr	r0, [r6, #0]
 8000b3e:	021b      	lsls	r3, r3, #8
 8000b40:	0249      	lsls	r1, r1, #9
 8000b42:	18c0      	adds	r0, r0, r3
 8000b44:	f7ff fac6 	bl	80000d4 <__udivsi3>
 8000b48:	2309      	movs	r3, #9
 8000b4a:	60e0      	str	r0, [r4, #12]
 8000b4c:	6023      	str	r3, [r4, #0]
 8000b4e:	4b2c      	ldr	r3, [pc, #176]	@ (8000c00 <main+0x15c>)
 8000b50:	601d      	str	r5, [r3, #0]
 8000b52:	4b2c      	ldr	r3, [pc, #176]	@ (8000c04 <main+0x160>)
 8000b54:	701f      	strb	r7, [r3, #0]
 8000b56:	f7ff fc89 	bl	800046c <reset_source>
 8000b5a:	482b      	ldr	r0, [pc, #172]	@ (8000c08 <main+0x164>)
 8000b5c:	f7ff fba6 	bl	80002ac <put>
 8000b60:	482a      	ldr	r0, [pc, #168]	@ (8000c0c <main+0x168>)
 8000b62:	6831      	ldr	r1, [r6, #0]
 8000b64:	f7ff fbb2 	bl	80002cc <field>
 8000b68:	4829      	ldr	r0, [pc, #164]	@ (8000c10 <main+0x16c>)
 8000b6a:	9901      	ldr	r1, [sp, #4]
 8000b6c:	f7ff fbae 	bl	80002cc <field>
 8000b70:	4d28      	ldr	r5, [pc, #160]	@ (8000c14 <main+0x170>)
 8000b72:	0028      	movs	r0, r5
 8000b74:	f7ff fb9a 	bl	80002ac <put>
 8000b78:	9b01      	ldr	r3, [sp, #4]
 8000b7a:	2b00      	cmp	r3, #0
 8000b7c:	d007      	beq.n	8000b8e <main+0xea>
 8000b7e:	4b26      	ldr	r3, [pc, #152]	@ (8000c18 <main+0x174>)
 8000b80:	6832      	ldr	r2, [r6, #0]
 8000b82:	429a      	cmp	r2, r3
 8000b84:	d103      	bne.n	8000b8e <main+0xea>
 8000b86:	f7ff fe09 	bl	800079c <paths_matrix>
 8000b8a:	f7ff fc2b 	bl	80003e4 <matrix_on_psp>
 8000b8e:	4b23      	ldr	r3, [pc, #140]	@ (8000c1c <main+0x178>)
 8000b90:	4823      	ldr	r0, [pc, #140]	@ (8000c20 <main+0x17c>)
 8000b92:	6819      	ldr	r1, [r3, #0]
 8000b94:	f7ff fb9a 	bl	80002cc <field>
 8000b98:	4b22      	ldr	r3, [pc, #136]	@ (8000c24 <main+0x180>)
 8000b9a:	4e23      	ldr	r6, [pc, #140]	@ (8000c28 <main+0x184>)
 8000b9c:	6819      	ldr	r1, [r3, #0]
 8000b9e:	0030      	movs	r0, r6
 8000ba0:	f7ff fb94 	bl	80002cc <field>
 8000ba4:	0028      	movs	r0, r5
 8000ba6:	f7ff fb81 	bl	80002ac <put>
 8000baa:	4b20      	ldr	r3, [pc, #128]	@ (8000c2c <main+0x188>)
 8000bac:	4820      	ldr	r0, [pc, #128]	@ (8000c30 <main+0x18c>)
 8000bae:	6819      	ldr	r1, [r3, #0]
 8000bb0:	f7ff fb8c 	bl	80002cc <field>
 8000bb4:	4b1f      	ldr	r3, [pc, #124]	@ (8000c34 <main+0x190>)
 8000bb6:	0030      	movs	r0, r6
 8000bb8:	6819      	ldr	r1, [r3, #0]
 8000bba:	f7ff fb87 	bl	80002cc <field>
 8000bbe:	0028      	movs	r0, r5
 8000bc0:	f7ff fb74 	bl	80002ac <put>
 8000bc4:	4b1c      	ldr	r3, [pc, #112]	@ (8000c38 <main+0x194>)
 8000bc6:	481d      	ldr	r0, [pc, #116]	@ (8000c3c <main+0x198>)
 8000bc8:	6819      	ldr	r1, [r3, #0]
 8000bca:	f7ff fb7f 	bl	80002cc <field>
 8000bce:	4b1c      	ldr	r3, [pc, #112]	@ (8000c40 <main+0x19c>)
 8000bd0:	0030      	movs	r0, r6
 8000bd2:	6819      	ldr	r1, [r3, #0]
 8000bd4:	f7ff fb7a 	bl	80002cc <field>
 8000bd8:	481a      	ldr	r0, [pc, #104]	@ (8000c44 <main+0x1a0>)
 8000bda:	f7ff fb67 	bl	80002ac <put>
 8000bde:	2340      	movs	r3, #64	@ 0x40
 8000be0:	69e2      	ldr	r2, [r4, #28]
 8000be2:	421a      	tst	r2, r3
 8000be4:	d0fc      	beq.n	8000be0 <main+0x13c>
 8000be6:	f7ff fc41 	bl	800046c <reset_source>
 8000bea:	b672      	cpsid	i
 8000bec:	46c0      	nop			@ (mov r8, r8)
 8000bee:	e7fd      	b.n	8000bec <main+0x148>
 8000bf0:	40021000 	.word	0x40021000
 8000bf4:	40004400 	.word	0x40004400
 8000bf8:	20000000 	.word	0x20000000
 8000bfc:	fffff0ff 	.word	0xfffff0ff
 8000c00:	e000e010 	.word	0xe000e010
 8000c04:	20000359 	.word	0x20000359
 8000c08:	0800138e 	.word	0x0800138e
 8000c0c:	080013df 	.word	0x080013df
 8000c10:	080013f2 	.word	0x080013f2
 8000c14:	0800126b 	.word	0x0800126b
 8000c18:	02dc6c00 	.word	0x02dc6c00
 8000c1c:	20000344 	.word	0x20000344
 8000c20:	080013fd 	.word	0x080013fd
 8000c24:	20000340 	.word	0x20000340
 8000c28:	08001411 	.word	0x08001411
 8000c2c:	2000033c 	.word	0x2000033c
 8000c30:	0800141a 	.word	0x0800141a
 8000c34:	20000338 	.word	0x20000338
 8000c38:	20000334 	.word	0x20000334
 8000c3c:	0800142e 	.word	0x0800142e
 8000c40:	20000330 	.word	0x20000330
 8000c44:	08001443 	.word	0x08001443

08000c48 <SystemInit>:
 8000c48:	2280      	movs	r2, #128	@ 0x80
 8000c4a:	4b02      	ldr	r3, [pc, #8]	@ (8000c54 <SystemInit+0xc>)
 8000c4c:	0512      	lsls	r2, r2, #20
 8000c4e:	609a      	str	r2, [r3, #8]
 8000c50:	4770      	bx	lr
 8000c52:	46c0      	nop			@ (mov r8, r8)
 8000c54:	e000ed00 	.word	0xe000ed00

08000c58 <Reset_Handler>:
 8000c58:	480d      	ldr	r0, [pc, #52]	@ (8000c90 <LoopForever+0x2>)
 8000c5a:	4685      	mov	sp, r0
 8000c5c:	f7ff fff4 	bl	8000c48 <SystemInit>
 8000c60:	2100      	movs	r1, #0
 8000c62:	e003      	b.n	8000c6c <LoopCopyDataInit>

08000c64 <CopyDataInit>:
 8000c64:	4b0b      	ldr	r3, [pc, #44]	@ (8000c94 <LoopForever+0x6>)
 8000c66:	585b      	ldr	r3, [r3, r1]
 8000c68:	5043      	str	r3, [r0, r1]
 8000c6a:	3104      	adds	r1, #4

08000c6c <LoopCopyDataInit>:
 8000c6c:	480a      	ldr	r0, [pc, #40]	@ (8000c98 <LoopForever+0xa>)
 8000c6e:	4b0b      	ldr	r3, [pc, #44]	@ (8000c9c <LoopForever+0xe>)
 8000c70:	1842      	adds	r2, r0, r1
 8000c72:	429a      	cmp	r2, r3
 8000c74:	d3f6      	bcc.n	8000c64 <CopyDataInit>
 8000c76:	4a0a      	ldr	r2, [pc, #40]	@ (8000ca0 <LoopForever+0x12>)
 8000c78:	e002      	b.n	8000c80 <LoopFillZerobss>

08000c7a <FillZerobss>:
 8000c7a:	2300      	movs	r3, #0
 8000c7c:	6013      	str	r3, [r2, #0]
 8000c7e:	3204      	adds	r2, #4

08000c80 <LoopFillZerobss>:
 8000c80:	4b08      	ldr	r3, [pc, #32]	@ (8000ca4 <LoopForever+0x16>)
 8000c82:	429a      	cmp	r2, r3
 8000c84:	d3f9      	bcc.n	8000c7a <FillZerobss>
 8000c86:	f000 faab 	bl	80011e0 <__libc_init_array>
 8000c8a:	f7ff ff0b 	bl	8000aa4 <main>

08000c8e <LoopForever>:
 8000c8e:	e7fe      	b.n	8000c8e <LoopForever>
 8000c90:	20003000 	.word	0x20003000
 8000c94:	080014f0 	.word	0x080014f0
 8000c98:	20000000 	.word	0x20000000
 8000c9c:	2000000c 	.word	0x2000000c
 8000ca0:	20000010 	.word	0x20000010
 8000ca4:	20000360 	.word	0x20000360

08000ca8 <ADC1_IRQHandler>:
 8000ca8:	e7fe      	b.n	8000ca8 <ADC1_IRQHandler>

08000caa <HAL_MspInit>:
 8000caa:	4770      	bx	lr

08000cac <HAL_InitTick>:
 8000cac:	b570      	push	{r4, r5, r6, lr}
 8000cae:	4b10      	ldr	r3, [pc, #64]	@ (8000cf0 <HAL_InitTick+0x44>)
 8000cb0:	0005      	movs	r5, r0
 8000cb2:	7819      	ldrb	r1, [r3, #0]
 8000cb4:	2900      	cmp	r1, #0
 8000cb6:	d101      	bne.n	8000cbc <HAL_InitTick+0x10>
 8000cb8:	2001      	movs	r0, #1
 8000cba:	bd70      	pop	{r4, r5, r6, pc}
 8000cbc:	20fa      	movs	r0, #250	@ 0xfa
 8000cbe:	0080      	lsls	r0, r0, #2
 8000cc0:	f7ff fa08 	bl	80000d4 <__udivsi3>
 8000cc4:	4c0b      	ldr	r4, [pc, #44]	@ (8000cf4 <HAL_InitTick+0x48>)
 8000cc6:	0001      	movs	r1, r0
 8000cc8:	6820      	ldr	r0, [r4, #0]
 8000cca:	f7ff fa03 	bl	80000d4 <__udivsi3>
 8000cce:	f000 f865 	bl	8000d9c <HAL_SYSTICK_Config>
 8000cd2:	1e04      	subs	r4, r0, #0
 8000cd4:	d1f0      	bne.n	8000cb8 <HAL_InitTick+0xc>
 8000cd6:	2d03      	cmp	r5, #3
 8000cd8:	d8ee      	bhi.n	8000cb8 <HAL_InitTick+0xc>
 8000cda:	0002      	movs	r2, r0
 8000cdc:	2001      	movs	r0, #1
 8000cde:	0029      	movs	r1, r5
 8000ce0:	4240      	negs	r0, r0
 8000ce2:	f000 f831 	bl	8000d48 <HAL_NVIC_SetPriority>
 8000ce6:	4b04      	ldr	r3, [pc, #16]	@ (8000cf8 <HAL_InitTick+0x4c>)
 8000ce8:	0020      	movs	r0, r4
 8000cea:	601d      	str	r5, [r3, #0]
 8000cec:	e7e5      	b.n	8000cba <HAL_InitTick+0xe>
 8000cee:	46c0      	nop			@ (mov r8, r8)
 8000cf0:	20000004 	.word	0x20000004
 8000cf4:	20000000 	.word	0x20000000
 8000cf8:	20000008 	.word	0x20000008

08000cfc <HAL_Init>:
 8000cfc:	2380      	movs	r3, #128	@ 0x80
 8000cfe:	4a08      	ldr	r2, [pc, #32]	@ (8000d20 <HAL_Init+0x24>)
 8000d00:	005b      	lsls	r3, r3, #1
 8000d02:	6811      	ldr	r1, [r2, #0]
 8000d04:	b510      	push	{r4, lr}
 8000d06:	430b      	orrs	r3, r1
 8000d08:	2003      	movs	r0, #3
 8000d0a:	6013      	str	r3, [r2, #0]
 8000d0c:	f7ff ffce 	bl	8000cac <HAL_InitTick>
 8000d10:	1e04      	subs	r4, r0, #0
 8000d12:	d103      	bne.n	8000d1c <HAL_Init+0x20>
 8000d14:	f7ff ffc9 	bl	8000caa <HAL_MspInit>
 8000d18:	0020      	movs	r0, r4
 8000d1a:	bd10      	pop	{r4, pc}
 8000d1c:	2401      	movs	r4, #1
 8000d1e:	e7fb      	b.n	8000d18 <HAL_Init+0x1c>
 8000d20:	40022000 	.word	0x40022000

08000d24 <HAL_IncTick>:
 8000d24:	4a03      	ldr	r2, [pc, #12]	@ (8000d34 <HAL_IncTick+0x10>)
 8000d26:	4b04      	ldr	r3, [pc, #16]	@ (8000d38 <HAL_IncTick+0x14>)
 8000d28:	6811      	ldr	r1, [r2, #0]
 8000d2a:	781b      	ldrb	r3, [r3, #0]
 8000d2c:	185b      	adds	r3, r3, r1
 8000d2e:	6013      	str	r3, [r2, #0]
 8000d30:	4770      	bx	lr
 8000d32:	46c0      	nop			@ (mov r8, r8)
 8000d34:	2000035c 	.word	0x2000035c
 8000d38:	20000004 	.word	0x20000004

08000d3c <HAL_GetTick>:
 8000d3c:	4b01      	ldr	r3, [pc, #4]	@ (8000d44 <HAL_GetTick+0x8>)
 8000d3e:	6818      	ldr	r0, [r3, #0]
 8000d40:	4770      	bx	lr
 8000d42:	46c0      	nop			@ (mov r8, r8)
 8000d44:	2000035c 	.word	0x2000035c

08000d48 <HAL_NVIC_SetPriority>:
 8000d48:	b510      	push	{r4, lr}
 8000d4a:	24ff      	movs	r4, #255	@ 0xff
 8000d4c:	2203      	movs	r2, #3
 8000d4e:	000b      	movs	r3, r1
 8000d50:	0021      	movs	r1, r4
 8000d52:	4002      	ands	r2, r0
 8000d54:	00d2      	lsls	r2, r2, #3
 8000d56:	4091      	lsls	r1, r2
 8000d58:	019b      	lsls	r3, r3, #6
 8000d5a:	4023      	ands	r3, r4
 8000d5c:	43c9      	mvns	r1, r1
 8000d5e:	4093      	lsls	r3, r2
 8000d60:	2800      	cmp	r0, #0
 8000d62:	db0a      	blt.n	8000d7a <HAL_NVIC_SetPriority+0x32>
 8000d64:	24c0      	movs	r4, #192	@ 0xc0
 8000d66:	4a0b      	ldr	r2, [pc, #44]	@ (8000d94 <HAL_NVIC_SetPriority+0x4c>)
 8000d68:	0880      	lsrs	r0, r0, #2
 8000d6a:	0080      	lsls	r0, r0, #2
 8000d6c:	1880      	adds	r0, r0, r2
 8000d6e:	00a4      	lsls	r4, r4, #2
 8000d70:	5902      	ldr	r2, [r0, r4]
 8000d72:	400a      	ands	r2, r1
 8000d74:	4313      	orrs	r3, r2
 8000d76:	5103      	str	r3, [r0, r4]
 8000d78:	bd10      	pop	{r4, pc}
 8000d7a:	220f      	movs	r2, #15
 8000d7c:	4010      	ands	r0, r2
 8000d7e:	3808      	subs	r0, #8
 8000d80:	4a05      	ldr	r2, [pc, #20]	@ (8000d98 <HAL_NVIC_SetPriority+0x50>)
 8000d82:	0880      	lsrs	r0, r0, #2
 8000d84:	0080      	lsls	r0, r0, #2
 8000d86:	1880      	adds	r0, r0, r2
 8000d88:	69c2      	ldr	r2, [r0, #28]
 8000d8a:	4011      	ands	r1, r2
 8000d8c:	4319      	orrs	r1, r3
 8000d8e:	61c1      	str	r1, [r0, #28]
 8000d90:	e7f2      	b.n	8000d78 <HAL_NVIC_SetPriority+0x30>
 8000d92:	46c0      	nop			@ (mov r8, r8)
 8000d94:	e000e100 	.word	0xe000e100
 8000d98:	e000ed00 	.word	0xe000ed00

08000d9c <HAL_SYSTICK_Config>:
 8000d9c:	2280      	movs	r2, #128	@ 0x80
 8000d9e:	1e43      	subs	r3, r0, #1
 8000da0:	0452      	lsls	r2, r2, #17
 8000da2:	2001      	movs	r0, #1
 8000da4:	4293      	cmp	r3, r2
 8000da6:	d20d      	bcs.n	8000dc4 <HAL_SYSTICK_Config+0x28>
 8000da8:	21c0      	movs	r1, #192	@ 0xc0
 8000daa:	4a07      	ldr	r2, [pc, #28]	@ (8000dc8 <HAL_SYSTICK_Config+0x2c>)
 8000dac:	4807      	ldr	r0, [pc, #28]	@ (8000dcc <HAL_SYSTICK_Config+0x30>)
 8000dae:	6053      	str	r3, [r2, #4]
 8000db0:	6a03      	ldr	r3, [r0, #32]
 8000db2:	0609      	lsls	r1, r1, #24
 8000db4:	021b      	lsls	r3, r3, #8
 8000db6:	0a1b      	lsrs	r3, r3, #8
 8000db8:	430b      	orrs	r3, r1
 8000dba:	6203      	str	r3, [r0, #32]
 8000dbc:	2000      	movs	r0, #0
 8000dbe:	2307      	movs	r3, #7
 8000dc0:	6090      	str	r0, [r2, #8]
 8000dc2:	6013      	str	r3, [r2, #0]
 8000dc4:	4770      	bx	lr
 8000dc6:	46c0      	nop			@ (mov r8, r8)
 8000dc8:	e000e010 	.word	0xe000e010
 8000dcc:	e000ed00 	.word	0xe000ed00

08000dd0 <HAL_RCC_OscConfig>:
 8000dd0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8000dd2:	1e05      	subs	r5, r0, #0
 8000dd4:	d101      	bne.n	8000dda <HAL_RCC_OscConfig+0xa>
 8000dd6:	2001      	movs	r0, #1
 8000dd8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8000dda:	6803      	ldr	r3, [r0, #0]
 8000ddc:	07db      	lsls	r3, r3, #31
 8000dde:	d40d      	bmi.n	8000dfc <HAL_RCC_OscConfig+0x2c>
 8000de0:	682b      	ldr	r3, [r5, #0]
 8000de2:	079b      	lsls	r3, r3, #30
 8000de4:	d44f      	bmi.n	8000e86 <HAL_RCC_OscConfig+0xb6>
 8000de6:	682b      	ldr	r3, [r5, #0]
 8000de8:	071b      	lsls	r3, r3, #28
 8000dea:	d500      	bpl.n	8000dee <HAL_RCC_OscConfig+0x1e>
 8000dec:	e0a4      	b.n	8000f38 <HAL_RCC_OscConfig+0x168>
 8000dee:	2204      	movs	r2, #4
 8000df0:	682b      	ldr	r3, [r5, #0]
 8000df2:	4213      	tst	r3, r2
 8000df4:	d000      	beq.n	8000df8 <HAL_RCC_OscConfig+0x28>
 8000df6:	e0cf      	b.n	8000f98 <HAL_RCC_OscConfig+0x1c8>
 8000df8:	2000      	movs	r0, #0
 8000dfa:	e7ed      	b.n	8000dd8 <HAL_RCC_OscConfig+0x8>
 8000dfc:	2138      	movs	r1, #56	@ 0x38
 8000dfe:	4c85      	ldr	r4, [pc, #532]	@ (8001014 <HAL_RCC_OscConfig+0x244>)
 8000e00:	6843      	ldr	r3, [r0, #4]
 8000e02:	68a2      	ldr	r2, [r4, #8]
 8000e04:	400a      	ands	r2, r1
 8000e06:	2a08      	cmp	r2, #8
 8000e08:	d102      	bne.n	8000e10 <HAL_RCC_OscConfig+0x40>
 8000e0a:	2b00      	cmp	r3, #0
 8000e0c:	d1e8      	bne.n	8000de0 <HAL_RCC_OscConfig+0x10>
 8000e0e:	e7e2      	b.n	8000dd6 <HAL_RCC_OscConfig+0x6>
 8000e10:	2280      	movs	r2, #128	@ 0x80
 8000e12:	0252      	lsls	r2, r2, #9
 8000e14:	4293      	cmp	r3, r2
 8000e16:	d111      	bne.n	8000e3c <HAL_RCC_OscConfig+0x6c>
 8000e18:	6822      	ldr	r2, [r4, #0]
 8000e1a:	4313      	orrs	r3, r2
 8000e1c:	6023      	str	r3, [r4, #0]
 8000e1e:	f7ff ff8d 	bl	8000d3c <HAL_GetTick>
 8000e22:	2780      	movs	r7, #128	@ 0x80
 8000e24:	0006      	movs	r6, r0
 8000e26:	02bf      	lsls	r7, r7, #10
 8000e28:	6823      	ldr	r3, [r4, #0]
 8000e2a:	423b      	tst	r3, r7
 8000e2c:	d1d8      	bne.n	8000de0 <HAL_RCC_OscConfig+0x10>
 8000e2e:	f7ff ff85 	bl	8000d3c <HAL_GetTick>
 8000e32:	1b80      	subs	r0, r0, r6
 8000e34:	2864      	cmp	r0, #100	@ 0x64
 8000e36:	d9f7      	bls.n	8000e28 <HAL_RCC_OscConfig+0x58>
 8000e38:	2003      	movs	r0, #3
 8000e3a:	e7cd      	b.n	8000dd8 <HAL_RCC_OscConfig+0x8>
 8000e3c:	21a0      	movs	r1, #160	@ 0xa0
 8000e3e:	02c9      	lsls	r1, r1, #11
 8000e40:	428b      	cmp	r3, r1
 8000e42:	d108      	bne.n	8000e56 <HAL_RCC_OscConfig+0x86>
 8000e44:	2380      	movs	r3, #128	@ 0x80
 8000e46:	6821      	ldr	r1, [r4, #0]
 8000e48:	02db      	lsls	r3, r3, #11
 8000e4a:	430b      	orrs	r3, r1
 8000e4c:	6023      	str	r3, [r4, #0]
 8000e4e:	6823      	ldr	r3, [r4, #0]
 8000e50:	431a      	orrs	r2, r3
 8000e52:	6022      	str	r2, [r4, #0]
 8000e54:	e7e3      	b.n	8000e1e <HAL_RCC_OscConfig+0x4e>
 8000e56:	6822      	ldr	r2, [r4, #0]
 8000e58:	496f      	ldr	r1, [pc, #444]	@ (8001018 <HAL_RCC_OscConfig+0x248>)
 8000e5a:	400a      	ands	r2, r1
 8000e5c:	6022      	str	r2, [r4, #0]
 8000e5e:	6822      	ldr	r2, [r4, #0]
 8000e60:	496e      	ldr	r1, [pc, #440]	@ (800101c <HAL_RCC_OscConfig+0x24c>)
 8000e62:	400a      	ands	r2, r1
 8000e64:	6022      	str	r2, [r4, #0]
 8000e66:	2b00      	cmp	r3, #0
 8000e68:	d1d9      	bne.n	8000e1e <HAL_RCC_OscConfig+0x4e>
 8000e6a:	f7ff ff67 	bl	8000d3c <HAL_GetTick>
 8000e6e:	2780      	movs	r7, #128	@ 0x80
 8000e70:	0006      	movs	r6, r0
 8000e72:	02bf      	lsls	r7, r7, #10
 8000e74:	6823      	ldr	r3, [r4, #0]
 8000e76:	423b      	tst	r3, r7
 8000e78:	d0b2      	beq.n	8000de0 <HAL_RCC_OscConfig+0x10>
 8000e7a:	f7ff ff5f 	bl	8000d3c <HAL_GetTick>
 8000e7e:	1b80      	subs	r0, r0, r6
 8000e80:	2864      	cmp	r0, #100	@ 0x64
 8000e82:	d9f7      	bls.n	8000e74 <HAL_RCC_OscConfig+0xa4>
 8000e84:	e7d8      	b.n	8000e38 <HAL_RCC_OscConfig+0x68>
 8000e86:	2238      	movs	r2, #56	@ 0x38
 8000e88:	4c62      	ldr	r4, [pc, #392]	@ (8001014 <HAL_RCC_OscConfig+0x244>)
 8000e8a:	68eb      	ldr	r3, [r5, #12]
 8000e8c:	68a1      	ldr	r1, [r4, #8]
 8000e8e:	4211      	tst	r1, r2
 8000e90:	d11c      	bne.n	8000ecc <HAL_RCC_OscConfig+0xfc>
 8000e92:	2b00      	cmp	r3, #0
 8000e94:	d09f      	beq.n	8000dd6 <HAL_RCC_OscConfig+0x6>
 8000e96:	6862      	ldr	r2, [r4, #4]
 8000e98:	696b      	ldr	r3, [r5, #20]
 8000e9a:	4961      	ldr	r1, [pc, #388]	@ (8001020 <HAL_RCC_OscConfig+0x250>)
 8000e9c:	021b      	lsls	r3, r3, #8
 8000e9e:	400a      	ands	r2, r1
 8000ea0:	4313      	orrs	r3, r2
 8000ea2:	6063      	str	r3, [r4, #4]
 8000ea4:	6823      	ldr	r3, [r4, #0]
 8000ea6:	4a5f      	ldr	r2, [pc, #380]	@ (8001024 <HAL_RCC_OscConfig+0x254>)
 8000ea8:	495f      	ldr	r1, [pc, #380]	@ (8001028 <HAL_RCC_OscConfig+0x258>)
 8000eaa:	4013      	ands	r3, r2
 8000eac:	692a      	ldr	r2, [r5, #16]
 8000eae:	4313      	orrs	r3, r2
 8000eb0:	6023      	str	r3, [r4, #0]
 8000eb2:	6823      	ldr	r3, [r4, #0]
 8000eb4:	4a5d      	ldr	r2, [pc, #372]	@ (800102c <HAL_RCC_OscConfig+0x25c>)
 8000eb6:	049b      	lsls	r3, r3, #18
 8000eb8:	0f5b      	lsrs	r3, r3, #29
 8000eba:	40da      	lsrs	r2, r3
 8000ebc:	4b5c      	ldr	r3, [pc, #368]	@ (8001030 <HAL_RCC_OscConfig+0x260>)
 8000ebe:	600a      	str	r2, [r1, #0]
 8000ec0:	6818      	ldr	r0, [r3, #0]
 8000ec2:	f7ff fef3 	bl	8000cac <HAL_InitTick>
 8000ec6:	2800      	cmp	r0, #0
 8000ec8:	d08d      	beq.n	8000de6 <HAL_RCC_OscConfig+0x16>
 8000eca:	e784      	b.n	8000dd6 <HAL_RCC_OscConfig+0x6>
 8000ecc:	2b00      	cmp	r3, #0
 8000ece:	d020      	beq.n	8000f12 <HAL_RCC_OscConfig+0x142>
 8000ed0:	6823      	ldr	r3, [r4, #0]
 8000ed2:	4a54      	ldr	r2, [pc, #336]	@ (8001024 <HAL_RCC_OscConfig+0x254>)
 8000ed4:	2780      	movs	r7, #128	@ 0x80
 8000ed6:	4013      	ands	r3, r2
 8000ed8:	692a      	ldr	r2, [r5, #16]
 8000eda:	00ff      	lsls	r7, r7, #3
 8000edc:	4313      	orrs	r3, r2
 8000ede:	6023      	str	r3, [r4, #0]
 8000ee0:	2380      	movs	r3, #128	@ 0x80
 8000ee2:	6822      	ldr	r2, [r4, #0]
 8000ee4:	005b      	lsls	r3, r3, #1
 8000ee6:	4313      	orrs	r3, r2
 8000ee8:	6023      	str	r3, [r4, #0]
 8000eea:	f7ff ff27 	bl	8000d3c <HAL_GetTick>
 8000eee:	0006      	movs	r6, r0
 8000ef0:	6823      	ldr	r3, [r4, #0]
 8000ef2:	423b      	tst	r3, r7
 8000ef4:	d007      	beq.n	8000f06 <HAL_RCC_OscConfig+0x136>
 8000ef6:	6862      	ldr	r2, [r4, #4]
 8000ef8:	696b      	ldr	r3, [r5, #20]
 8000efa:	4949      	ldr	r1, [pc, #292]	@ (8001020 <HAL_RCC_OscConfig+0x250>)
 8000efc:	021b      	lsls	r3, r3, #8
 8000efe:	400a      	ands	r2, r1
 8000f00:	4313      	orrs	r3, r2
 8000f02:	6063      	str	r3, [r4, #4]
 8000f04:	e76f      	b.n	8000de6 <HAL_RCC_OscConfig+0x16>
 8000f06:	f7ff ff19 	bl	8000d3c <HAL_GetTick>
 8000f0a:	1b80      	subs	r0, r0, r6
 8000f0c:	2802      	cmp	r0, #2
 8000f0e:	d9ef      	bls.n	8000ef0 <HAL_RCC_OscConfig+0x120>
 8000f10:	e792      	b.n	8000e38 <HAL_RCC_OscConfig+0x68>
 8000f12:	6823      	ldr	r3, [r4, #0]
 8000f14:	4a47      	ldr	r2, [pc, #284]	@ (8001034 <HAL_RCC_OscConfig+0x264>)
 8000f16:	2780      	movs	r7, #128	@ 0x80
 8000f18:	4013      	ands	r3, r2
 8000f1a:	6023      	str	r3, [r4, #0]
 8000f1c:	f7ff ff0e 	bl	8000d3c <HAL_GetTick>
 8000f20:	0006      	movs	r6, r0
 8000f22:	00ff      	lsls	r7, r7, #3
 8000f24:	6823      	ldr	r3, [r4, #0]
 8000f26:	423b      	tst	r3, r7
 8000f28:	d100      	bne.n	8000f2c <HAL_RCC_OscConfig+0x15c>
 8000f2a:	e75c      	b.n	8000de6 <HAL_RCC_OscConfig+0x16>
 8000f2c:	f7ff ff06 	bl	8000d3c <HAL_GetTick>
 8000f30:	1b80      	subs	r0, r0, r6
 8000f32:	2802      	cmp	r0, #2
 8000f34:	d9f6      	bls.n	8000f24 <HAL_RCC_OscConfig+0x154>
 8000f36:	e77f      	b.n	8000e38 <HAL_RCC_OscConfig+0x68>
 8000f38:	2138      	movs	r1, #56	@ 0x38
 8000f3a:	4c36      	ldr	r4, [pc, #216]	@ (8001014 <HAL_RCC_OscConfig+0x244>)
 8000f3c:	69aa      	ldr	r2, [r5, #24]
 8000f3e:	68a3      	ldr	r3, [r4, #8]
 8000f40:	400b      	ands	r3, r1
 8000f42:	2b18      	cmp	r3, #24
 8000f44:	d103      	bne.n	8000f4e <HAL_RCC_OscConfig+0x17e>
 8000f46:	2a00      	cmp	r2, #0
 8000f48:	d000      	beq.n	8000f4c <HAL_RCC_OscConfig+0x17c>
 8000f4a:	e750      	b.n	8000dee <HAL_RCC_OscConfig+0x1e>
 8000f4c:	e743      	b.n	8000dd6 <HAL_RCC_OscConfig+0x6>
 8000f4e:	2301      	movs	r3, #1
 8000f50:	2a00      	cmp	r2, #0
 8000f52:	d010      	beq.n	8000f76 <HAL_RCC_OscConfig+0x1a6>
 8000f54:	6e22      	ldr	r2, [r4, #96]	@ 0x60
 8000f56:	2702      	movs	r7, #2
 8000f58:	4313      	orrs	r3, r2
 8000f5a:	6623      	str	r3, [r4, #96]	@ 0x60
 8000f5c:	f7ff feee 	bl	8000d3c <HAL_GetTick>
 8000f60:	0006      	movs	r6, r0
 8000f62:	6e23      	ldr	r3, [r4, #96]	@ 0x60
 8000f64:	423b      	tst	r3, r7
 8000f66:	d000      	beq.n	8000f6a <HAL_RCC_OscConfig+0x19a>
 8000f68:	e741      	b.n	8000dee <HAL_RCC_OscConfig+0x1e>
 8000f6a:	f7ff fee7 	bl	8000d3c <HAL_GetTick>
 8000f6e:	1b80      	subs	r0, r0, r6
 8000f70:	2802      	cmp	r0, #2
 8000f72:	d9f6      	bls.n	8000f62 <HAL_RCC_OscConfig+0x192>
 8000f74:	e760      	b.n	8000e38 <HAL_RCC_OscConfig+0x68>
 8000f76:	6e22      	ldr	r2, [r4, #96]	@ 0x60
 8000f78:	2702      	movs	r7, #2
 8000f7a:	439a      	bics	r2, r3
 8000f7c:	6622      	str	r2, [r4, #96]	@ 0x60
 8000f7e:	f7ff fedd 	bl	8000d3c <HAL_GetTick>
 8000f82:	0006      	movs	r6, r0
 8000f84:	6e23      	ldr	r3, [r4, #96]	@ 0x60
 8000f86:	423b      	tst	r3, r7
 8000f88:	d100      	bne.n	8000f8c <HAL_RCC_OscConfig+0x1bc>
 8000f8a:	e730      	b.n	8000dee <HAL_RCC_OscConfig+0x1e>
 8000f8c:	f7ff fed6 	bl	8000d3c <HAL_GetTick>
 8000f90:	1b80      	subs	r0, r0, r6
 8000f92:	2802      	cmp	r0, #2
 8000f94:	d9f6      	bls.n	8000f84 <HAL_RCC_OscConfig+0x1b4>
 8000f96:	e74f      	b.n	8000e38 <HAL_RCC_OscConfig+0x68>
 8000f98:	2138      	movs	r1, #56	@ 0x38
 8000f9a:	4c1e      	ldr	r4, [pc, #120]	@ (8001014 <HAL_RCC_OscConfig+0x244>)
 8000f9c:	68a8      	ldr	r0, [r5, #8]
 8000f9e:	68a3      	ldr	r3, [r4, #8]
 8000fa0:	400b      	ands	r3, r1
 8000fa2:	2b20      	cmp	r3, #32
 8000fa4:	d103      	bne.n	8000fae <HAL_RCC_OscConfig+0x1de>
 8000fa6:	4243      	negs	r3, r0
 8000fa8:	4158      	adcs	r0, r3
 8000faa:	b2c0      	uxtb	r0, r0
 8000fac:	e714      	b.n	8000dd8 <HAL_RCC_OscConfig+0x8>
 8000fae:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8000fb0:	2801      	cmp	r0, #1
 8000fb2:	d110      	bne.n	8000fd6 <HAL_RCC_OscConfig+0x206>
 8000fb4:	4303      	orrs	r3, r0
 8000fb6:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000fb8:	f7ff fec0 	bl	8000d3c <HAL_GetTick>
 8000fbc:	2602      	movs	r6, #2
 8000fbe:	0005      	movs	r5, r0
 8000fc0:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8000fc2:	4233      	tst	r3, r6
 8000fc4:	d000      	beq.n	8000fc8 <HAL_RCC_OscConfig+0x1f8>
 8000fc6:	e717      	b.n	8000df8 <HAL_RCC_OscConfig+0x28>
 8000fc8:	f7ff feb8 	bl	8000d3c <HAL_GetTick>
 8000fcc:	4b1a      	ldr	r3, [pc, #104]	@ (8001038 <HAL_RCC_OscConfig+0x268>)
 8000fce:	1b40      	subs	r0, r0, r5
 8000fd0:	4298      	cmp	r0, r3
 8000fd2:	d9f5      	bls.n	8000fc0 <HAL_RCC_OscConfig+0x1f0>
 8000fd4:	e730      	b.n	8000e38 <HAL_RCC_OscConfig+0x68>
 8000fd6:	2805      	cmp	r0, #5
 8000fd8:	d105      	bne.n	8000fe6 <HAL_RCC_OscConfig+0x216>
 8000fda:	4313      	orrs	r3, r2
 8000fdc:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000fde:	2301      	movs	r3, #1
 8000fe0:	6de2      	ldr	r2, [r4, #92]	@ 0x5c
 8000fe2:	4313      	orrs	r3, r2
 8000fe4:	e7e7      	b.n	8000fb6 <HAL_RCC_OscConfig+0x1e6>
 8000fe6:	2101      	movs	r1, #1
 8000fe8:	438b      	bics	r3, r1
 8000fea:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000fec:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8000fee:	4393      	bics	r3, r2
 8000ff0:	65e3      	str	r3, [r4, #92]	@ 0x5c
 8000ff2:	2800      	cmp	r0, #0
 8000ff4:	d1e0      	bne.n	8000fb8 <HAL_RCC_OscConfig+0x1e8>
 8000ff6:	f7ff fea1 	bl	8000d3c <HAL_GetTick>
 8000ffa:	2602      	movs	r6, #2
 8000ffc:	0005      	movs	r5, r0
 8000ffe:	6de3      	ldr	r3, [r4, #92]	@ 0x5c
 8001000:	4233      	tst	r3, r6
 8001002:	d100      	bne.n	8001006 <HAL_RCC_OscConfig+0x236>
 8001004:	e6f8      	b.n	8000df8 <HAL_RCC_OscConfig+0x28>
 8001006:	f7ff fe99 	bl	8000d3c <HAL_GetTick>
 800100a:	4b0b      	ldr	r3, [pc, #44]	@ (8001038 <HAL_RCC_OscConfig+0x268>)
 800100c:	1b40      	subs	r0, r0, r5
 800100e:	4298      	cmp	r0, r3
 8001010:	d9f5      	bls.n	8000ffe <HAL_RCC_OscConfig+0x22e>
 8001012:	e711      	b.n	8000e38 <HAL_RCC_OscConfig+0x68>
 8001014:	40021000 	.word	0x40021000
 8001018:	fffeffff 	.word	0xfffeffff
 800101c:	fffbffff 	.word	0xfffbffff
 8001020:	ffff80ff 	.word	0xffff80ff
 8001024:	ffffc7ff 	.word	0xffffc7ff
 8001028:	20000000 	.word	0x20000000
 800102c:	02dc6c00 	.word	0x02dc6c00
 8001030:	20000008 	.word	0x20000008
 8001034:	fffffeff 	.word	0xfffffeff
 8001038:	00001388 	.word	0x00001388

0800103c <HAL_RCC_GetSysClockFreq>:
 800103c:	2238      	movs	r2, #56	@ 0x38
 800103e:	4b0f      	ldr	r3, [pc, #60]	@ (800107c <HAL_RCC_GetSysClockFreq+0x40>)
 8001040:	6899      	ldr	r1, [r3, #8]
 8001042:	4211      	tst	r1, r2
 8001044:	d105      	bne.n	8001052 <HAL_RCC_GetSysClockFreq+0x16>
 8001046:	681b      	ldr	r3, [r3, #0]
 8001048:	480d      	ldr	r0, [pc, #52]	@ (8001080 <HAL_RCC_GetSysClockFreq+0x44>)
 800104a:	049b      	lsls	r3, r3, #18
 800104c:	0f5b      	lsrs	r3, r3, #29
 800104e:	40d8      	lsrs	r0, r3
 8001050:	4770      	bx	lr
 8001052:	6899      	ldr	r1, [r3, #8]
 8001054:	4011      	ands	r1, r2
 8001056:	2908      	cmp	r1, #8
 8001058:	d00b      	beq.n	8001072 <HAL_RCC_GetSysClockFreq+0x36>
 800105a:	6899      	ldr	r1, [r3, #8]
 800105c:	4011      	ands	r1, r2
 800105e:	2920      	cmp	r1, #32
 8001060:	d009      	beq.n	8001076 <HAL_RCC_GetSysClockFreq+0x3a>
 8001062:	689b      	ldr	r3, [r3, #8]
 8001064:	2000      	movs	r0, #0
 8001066:	4013      	ands	r3, r2
 8001068:	2b18      	cmp	r3, #24
 800106a:	d1f1      	bne.n	8001050 <HAL_RCC_GetSysClockFreq+0x14>
 800106c:	20fa      	movs	r0, #250	@ 0xfa
 800106e:	01c0      	lsls	r0, r0, #7
 8001070:	e7ee      	b.n	8001050 <HAL_RCC_GetSysClockFreq+0x14>
 8001072:	4804      	ldr	r0, [pc, #16]	@ (8001084 <HAL_RCC_GetSysClockFreq+0x48>)
 8001074:	e7ec      	b.n	8001050 <HAL_RCC_GetSysClockFreq+0x14>
 8001076:	2080      	movs	r0, #128	@ 0x80
 8001078:	0200      	lsls	r0, r0, #8
 800107a:	e7e9      	b.n	8001050 <HAL_RCC_GetSysClockFreq+0x14>
 800107c:	40021000 	.word	0x40021000
 8001080:	02dc6c00 	.word	0x02dc6c00
 8001084:	016e3600 	.word	0x016e3600

08001088 <HAL_RCC_ClockConfig>:
 8001088:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 800108a:	0004      	movs	r4, r0
 800108c:	000d      	movs	r5, r1
 800108e:	2800      	cmp	r0, #0
 8001090:	d101      	bne.n	8001096 <HAL_RCC_ClockConfig+0xe>
 8001092:	2001      	movs	r0, #1
 8001094:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8001096:	2707      	movs	r7, #7
 8001098:	4e48      	ldr	r6, [pc, #288]	@ (80011bc <HAL_RCC_ClockConfig+0x134>)
 800109a:	6833      	ldr	r3, [r6, #0]
 800109c:	403b      	ands	r3, r7
 800109e:	428b      	cmp	r3, r1
 80010a0:	d32a      	bcc.n	80010f8 <HAL_RCC_ClockConfig+0x70>
 80010a2:	6822      	ldr	r2, [r4, #0]
 80010a4:	0793      	lsls	r3, r2, #30
 80010a6:	d43b      	bmi.n	8001120 <HAL_RCC_ClockConfig+0x98>
 80010a8:	07d2      	lsls	r2, r2, #31
 80010aa:	d44a      	bmi.n	8001142 <HAL_RCC_ClockConfig+0xba>
 80010ac:	2707      	movs	r7, #7
 80010ae:	6833      	ldr	r3, [r6, #0]
 80010b0:	403b      	ands	r3, r7
 80010b2:	42ab      	cmp	r3, r5
 80010b4:	d90a      	bls.n	80010cc <HAL_RCC_ClockConfig+0x44>
 80010b6:	6833      	ldr	r3, [r6, #0]
 80010b8:	43bb      	bics	r3, r7
 80010ba:	432b      	orrs	r3, r5
 80010bc:	6033      	str	r3, [r6, #0]
 80010be:	f7ff fe3d 	bl	8000d3c <HAL_GetTick>
 80010c2:	9001      	str	r0, [sp, #4]
 80010c4:	6833      	ldr	r3, [r6, #0]
 80010c6:	403b      	ands	r3, r7
 80010c8:	42ab      	cmp	r3, r5
 80010ca:	d167      	bne.n	800119c <HAL_RCC_ClockConfig+0x114>
 80010cc:	6823      	ldr	r3, [r4, #0]
 80010ce:	4d3c      	ldr	r5, [pc, #240]	@ (80011c0 <HAL_RCC_ClockConfig+0x138>)
 80010d0:	075b      	lsls	r3, r3, #29
 80010d2:	d46b      	bmi.n	80011ac <HAL_RCC_ClockConfig+0x124>
 80010d4:	f7ff ffb2 	bl	800103c <HAL_RCC_GetSysClockFreq>
 80010d8:	68ab      	ldr	r3, [r5, #8]
 80010da:	493a      	ldr	r1, [pc, #232]	@ (80011c4 <HAL_RCC_ClockConfig+0x13c>)
 80010dc:	051b      	lsls	r3, r3, #20
 80010de:	0f1b      	lsrs	r3, r3, #28
 80010e0:	009b      	lsls	r3, r3, #2
 80010e2:	585b      	ldr	r3, [r3, r1]
 80010e4:	211f      	movs	r1, #31
 80010e6:	400b      	ands	r3, r1
 80010e8:	40d8      	lsrs	r0, r3
 80010ea:	4a37      	ldr	r2, [pc, #220]	@ (80011c8 <HAL_RCC_ClockConfig+0x140>)
 80010ec:	4b37      	ldr	r3, [pc, #220]	@ (80011cc <HAL_RCC_ClockConfig+0x144>)
 80010ee:	6010      	str	r0, [r2, #0]
 80010f0:	6818      	ldr	r0, [r3, #0]
 80010f2:	f7ff fddb 	bl	8000cac <HAL_InitTick>
 80010f6:	e7cd      	b.n	8001094 <HAL_RCC_ClockConfig+0xc>
 80010f8:	6833      	ldr	r3, [r6, #0]
 80010fa:	43bb      	bics	r3, r7
 80010fc:	430b      	orrs	r3, r1
 80010fe:	6033      	str	r3, [r6, #0]
 8001100:	f7ff fe1c 	bl	8000d3c <HAL_GetTick>
 8001104:	9001      	str	r0, [sp, #4]
 8001106:	6833      	ldr	r3, [r6, #0]
 8001108:	403b      	ands	r3, r7
 800110a:	42ab      	cmp	r3, r5
 800110c:	d0c9      	beq.n	80010a2 <HAL_RCC_ClockConfig+0x1a>
 800110e:	f7ff fe15 	bl	8000d3c <HAL_GetTick>
 8001112:	9b01      	ldr	r3, [sp, #4]
 8001114:	1ac0      	subs	r0, r0, r3
 8001116:	4b2e      	ldr	r3, [pc, #184]	@ (80011d0 <HAL_RCC_ClockConfig+0x148>)
 8001118:	4298      	cmp	r0, r3
 800111a:	d9f4      	bls.n	8001106 <HAL_RCC_ClockConfig+0x7e>
 800111c:	2003      	movs	r0, #3
 800111e:	e7b9      	b.n	8001094 <HAL_RCC_ClockConfig+0xc>
 8001120:	4927      	ldr	r1, [pc, #156]	@ (80011c0 <HAL_RCC_ClockConfig+0x138>)
 8001122:	0753      	lsls	r3, r2, #29
 8001124:	d506      	bpl.n	8001134 <HAL_RCC_ClockConfig+0xac>
 8001126:	6888      	ldr	r0, [r1, #8]
 8001128:	4b2a      	ldr	r3, [pc, #168]	@ (80011d4 <HAL_RCC_ClockConfig+0x14c>)
 800112a:	4018      	ands	r0, r3
 800112c:	23b0      	movs	r3, #176	@ 0xb0
 800112e:	011b      	lsls	r3, r3, #4
 8001130:	4303      	orrs	r3, r0
 8001132:	608b      	str	r3, [r1, #8]
 8001134:	688b      	ldr	r3, [r1, #8]
 8001136:	4828      	ldr	r0, [pc, #160]	@ (80011d8 <HAL_RCC_ClockConfig+0x150>)
 8001138:	4003      	ands	r3, r0
 800113a:	68e0      	ldr	r0, [r4, #12]
 800113c:	4303      	orrs	r3, r0
 800113e:	608b      	str	r3, [r1, #8]
 8001140:	e7b2      	b.n	80010a8 <HAL_RCC_ClockConfig+0x20>
 8001142:	6862      	ldr	r2, [r4, #4]
 8001144:	4f1e      	ldr	r7, [pc, #120]	@ (80011c0 <HAL_RCC_ClockConfig+0x138>)
 8001146:	2a01      	cmp	r2, #1
 8001148:	d119      	bne.n	800117e <HAL_RCC_ClockConfig+0xf6>
 800114a:	683b      	ldr	r3, [r7, #0]
 800114c:	039b      	lsls	r3, r3, #14
 800114e:	d5a0      	bpl.n	8001092 <HAL_RCC_ClockConfig+0xa>
 8001150:	2107      	movs	r1, #7
 8001152:	68bb      	ldr	r3, [r7, #8]
 8001154:	438b      	bics	r3, r1
 8001156:	4313      	orrs	r3, r2
 8001158:	60bb      	str	r3, [r7, #8]
 800115a:	f7ff fdef 	bl	8000d3c <HAL_GetTick>
 800115e:	9001      	str	r0, [sp, #4]
 8001160:	2338      	movs	r3, #56	@ 0x38
 8001162:	68ba      	ldr	r2, [r7, #8]
 8001164:	401a      	ands	r2, r3
 8001166:	6863      	ldr	r3, [r4, #4]
 8001168:	00db      	lsls	r3, r3, #3
 800116a:	429a      	cmp	r2, r3
 800116c:	d09e      	beq.n	80010ac <HAL_RCC_ClockConfig+0x24>
 800116e:	f7ff fde5 	bl	8000d3c <HAL_GetTick>
 8001172:	9b01      	ldr	r3, [sp, #4]
 8001174:	1ac0      	subs	r0, r0, r3
 8001176:	4b16      	ldr	r3, [pc, #88]	@ (80011d0 <HAL_RCC_ClockConfig+0x148>)
 8001178:	4298      	cmp	r0, r3
 800117a:	d9f1      	bls.n	8001160 <HAL_RCC_ClockConfig+0xd8>
 800117c:	e7ce      	b.n	800111c <HAL_RCC_ClockConfig+0x94>
 800117e:	2a00      	cmp	r2, #0
 8001180:	d103      	bne.n	800118a <HAL_RCC_ClockConfig+0x102>
 8001182:	683b      	ldr	r3, [r7, #0]
 8001184:	055b      	lsls	r3, r3, #21
 8001186:	d4e3      	bmi.n	8001150 <HAL_RCC_ClockConfig+0xc8>
 8001188:	e783      	b.n	8001092 <HAL_RCC_ClockConfig+0xa>
 800118a:	2302      	movs	r3, #2
 800118c:	2a03      	cmp	r2, #3
 800118e:	d103      	bne.n	8001198 <HAL_RCC_ClockConfig+0x110>
 8001190:	6e39      	ldr	r1, [r7, #96]	@ 0x60
 8001192:	4219      	tst	r1, r3
 8001194:	d1dc      	bne.n	8001150 <HAL_RCC_ClockConfig+0xc8>
 8001196:	e77c      	b.n	8001092 <HAL_RCC_ClockConfig+0xa>
 8001198:	6df9      	ldr	r1, [r7, #92]	@ 0x5c
 800119a:	e7fa      	b.n	8001192 <HAL_RCC_ClockConfig+0x10a>
 800119c:	f7ff fdce 	bl	8000d3c <HAL_GetTick>
 80011a0:	9b01      	ldr	r3, [sp, #4]
 80011a2:	1ac0      	subs	r0, r0, r3
 80011a4:	4b0a      	ldr	r3, [pc, #40]	@ (80011d0 <HAL_RCC_ClockConfig+0x148>)
 80011a6:	4298      	cmp	r0, r3
 80011a8:	d98c      	bls.n	80010c4 <HAL_RCC_ClockConfig+0x3c>
 80011aa:	e7b7      	b.n	800111c <HAL_RCC_ClockConfig+0x94>
 80011ac:	68ab      	ldr	r3, [r5, #8]
 80011ae:	4a0b      	ldr	r2, [pc, #44]	@ (80011dc <HAL_RCC_ClockConfig+0x154>)
 80011b0:	4013      	ands	r3, r2
 80011b2:	6922      	ldr	r2, [r4, #16]
 80011b4:	4313      	orrs	r3, r2
 80011b6:	60ab      	str	r3, [r5, #8]
 80011b8:	e78c      	b.n	80010d4 <HAL_RCC_ClockConfig+0x4c>
 80011ba:	46c0      	nop			@ (mov r8, r8)
 80011bc:	40022000 	.word	0x40022000
 80011c0:	40021000 	.word	0x40021000
 80011c4:	080014a8 	.word	0x080014a8
 80011c8:	20000000 	.word	0x20000000
 80011cc:	20000008 	.word	0x20000008
 80011d0:	00001388 	.word	0x00001388
 80011d4:	ffff84ff 	.word	0xffff84ff
 80011d8:	fffff0ff 	.word	0xfffff0ff
 80011dc:	ffff8fff 	.word	0xffff8fff

080011e0 <__libc_init_array>:
 80011e0:	b570      	push	{r4, r5, r6, lr}
 80011e2:	2600      	movs	r6, #0
 80011e4:	4c0c      	ldr	r4, [pc, #48]	@ (8001218 <__libc_init_array+0x38>)
 80011e6:	4d0d      	ldr	r5, [pc, #52]	@ (800121c <__libc_init_array+0x3c>)
 80011e8:	1b64      	subs	r4, r4, r5
 80011ea:	10a4      	asrs	r4, r4, #2
 80011ec:	42a6      	cmp	r6, r4
 80011ee:	d109      	bne.n	8001204 <__libc_init_array+0x24>
 80011f0:	2600      	movs	r6, #0
 80011f2:	f000 f821 	bl	8001238 <_init>
 80011f6:	4c0a      	ldr	r4, [pc, #40]	@ (8001220 <__libc_init_array+0x40>)
 80011f8:	4d0a      	ldr	r5, [pc, #40]	@ (8001224 <__libc_init_array+0x44>)
 80011fa:	1b64      	subs	r4, r4, r5
 80011fc:	10a4      	asrs	r4, r4, #2
 80011fe:	42a6      	cmp	r6, r4
 8001200:	d105      	bne.n	800120e <__libc_init_array+0x2e>
 8001202:	bd70      	pop	{r4, r5, r6, pc}
 8001204:	00b3      	lsls	r3, r6, #2
 8001206:	58eb      	ldr	r3, [r5, r3]
 8001208:	4798      	blx	r3
 800120a:	3601      	adds	r6, #1
 800120c:	e7ee      	b.n	80011ec <__libc_init_array+0xc>
 800120e:	00b3      	lsls	r3, r6, #2
 8001210:	58eb      	ldr	r3, [r5, r3]
 8001212:	4798      	blx	r3
 8001214:	3601      	adds	r6, #1
 8001216:	e7f2      	b.n	80011fe <__libc_init_array+0x1e>
 8001218:	080014e8 	.word	0x080014e8
 800121c:	080014e8 	.word	0x080014e8
 8001220:	080014ec 	.word	0x080014ec
 8001224:	080014e8 	.word	0x080014e8

08001228 <memset>:
 8001228:	0003      	movs	r3, r0
 800122a:	1882      	adds	r2, r0, r2
 800122c:	4293      	cmp	r3, r2
 800122e:	d100      	bne.n	8001232 <memset+0xa>
 8001230:	4770      	bx	lr
 8001232:	7019      	strb	r1, [r3, #0]
 8001234:	3301      	adds	r3, #1
 8001236:	e7f9      	b.n	800122c <memset+0x4>

08001238 <_init>:
 8001238:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800123a:	46c0      	nop			@ (mov r8, r8)
 800123c:	bcf8      	pop	{r3, r4, r5, r6, r7}
 800123e:	bc08      	pop	{r3}
 8001240:	469e      	mov	lr, r3
 8001242:	4770      	bx	lr

08001244 <_fini>:
 8001244:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8001246:	46c0      	nop			@ (mov r8, r8)
 8001248:	bcf8      	pop	{r3, r4, r5, r6, r7}
 800124a:	bc08      	pop	{r3}
 800124c:	469e      	mov	lr, r3
 800124e:	4770      	bx	lr
