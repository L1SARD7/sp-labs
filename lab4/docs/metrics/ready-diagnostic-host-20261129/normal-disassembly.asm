
/workspace/scratch/b468c4ec11a2/lr4_project/LR4_STM32_FreeRTOS/build/firmware.elf:     file format elf32-littlearm


Disassembly of section .text:

080000c0 <metrics_now_us>:
 80000c0:	b5f0      	push	{r4, r5, r6, r7, lr}
 80000c2:	f3ef 8610 	mrs	r6, PRIMASK
 80000c6:	b672      	cpsid	i
 80000c8:	4a0f      	ldr	r2, [pc, #60]	@ (8000108 <metrics_now_us+0x48>)
 80000ca:	4f10      	ldr	r7, [pc, #64]	@ (800010c <metrics_now_us+0x4c>)
 80000cc:	6893      	ldr	r3, [r2, #8]
 80000ce:	6811      	ldr	r1, [r2, #0]
 80000d0:	03c9      	lsls	r1, r1, #15
 80000d2:	d509      	bpl.n	80000e8 <metrics_now_us+0x28>
 80000d4:	6838      	ldr	r0, [r7, #0]
 80000d6:	6879      	ldr	r1, [r7, #4]
 80000d8:	24fa      	movs	r4, #250	@ 0xfa
 80000da:	2500      	movs	r5, #0
 80000dc:	00a4      	lsls	r4, r4, #2
 80000de:	1900      	adds	r0, r0, r4
 80000e0:	4169      	adcs	r1, r5
 80000e2:	6038      	str	r0, [r7, #0]
 80000e4:	6079      	str	r1, [r7, #4]
 80000e6:	6893      	ldr	r3, [r2, #8]
 80000e8:	683c      	ldr	r4, [r7, #0]
 80000ea:	687d      	ldr	r5, [r7, #4]
 80000ec:	2b00      	cmp	r3, #0
 80000ee:	d001      	beq.n	80000f4 <metrics_now_us+0x34>
 80000f0:	6852      	ldr	r2, [r2, #4]
 80000f2:	1ad3      	subs	r3, r2, r3
 80000f4:	f386 8810 	msr	PRIMASK, r6
 80000f8:	2100      	movs	r1, #0
 80000fa:	4a05      	ldr	r2, [pc, #20]	@ (8000110 <metrics_now_us+0x50>)
 80000fc:	4353      	muls	r3, r2
 80000fe:	0d58      	lsrs	r0, r3, #21
 8000100:	1900      	adds	r0, r0, r4
 8000102:	4169      	adcs	r1, r5
 8000104:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000106:	46c0      	nop			@ (mov r8, r8)
 8000108:	e000e010 	.word	0xe000e010
 800010c:	20000060 	.word	0x20000060
 8000110:	0000aaab 	.word	0x0000aaab

08000114 <take_rx>:
 8000114:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000116:	f3ef 8410 	mrs	r4, PRIMASK
 800011a:	b672      	cpsid	i
 800011c:	4a0b      	ldr	r2, [pc, #44]	@ (800014c <take_rx+0x38>)
 800011e:	8915      	ldrh	r5, [r2, #8]
 8000120:	8953      	ldrh	r3, [r2, #10]
 8000122:	1ae8      	subs	r0, r5, r3
 8000124:	1e46      	subs	r6, r0, #1
 8000126:	41b0      	sbcs	r0, r6
 8000128:	b2c0      	uxtb	r0, r0
 800012a:	429d      	cmp	r5, r3
 800012c:	d00a      	beq.n	8000144 <take_rx+0x30>
 800012e:	8915      	ldrh	r5, [r2, #8]
 8000130:	4b07      	ldr	r3, [pc, #28]	@ (8000150 <take_rx+0x3c>)
 8000132:	00ed      	lsls	r5, r5, #3
 8000134:	195b      	adds	r3, r3, r5
 8000136:	cbc0      	ldmia	r3!, {r6, r7}
 8000138:	c1c0      	stmia	r1!, {r6, r7}
 800013a:	217f      	movs	r1, #127	@ 0x7f
 800013c:	8913      	ldrh	r3, [r2, #8]
 800013e:	3301      	adds	r3, #1
 8000140:	400b      	ands	r3, r1
 8000142:	8113      	strh	r3, [r2, #8]
 8000144:	f384 8810 	msr	PRIMASK, r4
 8000148:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800014a:	46c0      	nop			@ (mov r8, r8)
 800014c:	20000060 	.word	0x20000060
 8000150:	20000440 	.word	0x20000440

08000154 <take_event>:
 8000154:	b570      	push	{r4, r5, r6, lr}
 8000156:	f3ef 8610 	mrs	r6, PRIMASK
 800015a:	b672      	cpsid	i
 800015c:	4b06      	ldr	r3, [pc, #24]	@ (8000178 <take_event+0x24>)
 800015e:	7b1a      	ldrb	r2, [r3, #12]
 8000160:	b2d0      	uxtb	r0, r2
 8000162:	2a00      	cmp	r2, #0
 8000164:	d005      	beq.n	8000172 <take_event+0x1e>
 8000166:	691c      	ldr	r4, [r3, #16]
 8000168:	695d      	ldr	r5, [r3, #20]
 800016a:	2200      	movs	r2, #0
 800016c:	600c      	str	r4, [r1, #0]
 800016e:	604d      	str	r5, [r1, #4]
 8000170:	731a      	strb	r2, [r3, #12]
 8000172:	f386 8810 	msr	PRIMASK, r6
 8000176:	bd70      	pop	{r4, r5, r6, pc}
 8000178:	20000060 	.word	0x20000060

0800017c <set_probe>:
 800017c:	4b05      	ldr	r3, [pc, #20]	@ (8000194 <set_probe+0x18>)
 800017e:	0048      	lsls	r0, r1, #1
 8000180:	5ac0      	ldrh	r0, [r0, r3]
 8000182:	2a00      	cmp	r2, #0
 8000184:	d100      	bne.n	8000188 <set_probe+0xc>
 8000186:	0400      	lsls	r0, r0, #16
 8000188:	0089      	lsls	r1, r1, #2
 800018a:	185b      	adds	r3, r3, r1
 800018c:	68db      	ldr	r3, [r3, #12]
 800018e:	6198      	str	r0, [r3, #24]
 8000190:	4770      	bx	lr
 8000192:	46c0      	nop			@ (mov r8, r8)
 8000194:	080074d0 	.word	0x080074d0

08000198 <drops>:
 8000198:	4b01      	ldr	r3, [pc, #4]	@ (80001a0 <drops+0x8>)
 800019a:	6998      	ldr	r0, [r3, #24]
 800019c:	4770      	bx	lr
 800019e:	46c0      	nop			@ (mov r8, r8)
 80001a0:	20000060 	.word	0x20000060

080001a4 <ores>:
 80001a4:	4b01      	ldr	r3, [pc, #4]	@ (80001ac <ores+0x8>)
 80001a6:	69d8      	ldr	r0, [r3, #28]
 80001a8:	4770      	bx	lr
 80001aa:	46c0      	nop			@ (mov r8, r8)
 80001ac:	20000060 	.word	0x20000060

080001b0 <event_drops>:
 80001b0:	4b01      	ldr	r3, [pc, #4]	@ (80001b8 <event_drops+0x8>)
 80001b2:	6a18      	ldr	r0, [r3, #32]
 80001b4:	4770      	bx	lr
 80001b6:	46c0      	nop			@ (mov r8, r8)
 80001b8:	20000060 	.word	0x20000060

080001bc <stack_used>:
 80001bc:	4b05      	ldr	r3, [pc, #20]	@ (80001d4 <stack_used+0x18>)
 80001be:	4806      	ldr	r0, [pc, #24]	@ (80001d8 <stack_used+0x1c>)
 80001c0:	4a06      	ldr	r2, [pc, #24]	@ (80001dc <stack_used+0x20>)
 80001c2:	4283      	cmp	r3, r0
 80001c4:	d202      	bcs.n	80001cc <stack_used+0x10>
 80001c6:	6819      	ldr	r1, [r3, #0]
 80001c8:	4291      	cmp	r1, r2
 80001ca:	d001      	beq.n	80001d0 <stack_used+0x14>
 80001cc:	1ac0      	subs	r0, r0, r3
 80001ce:	4770      	bx	lr
 80001d0:	3304      	adds	r3, #4
 80001d2:	e7f6      	b.n	80001c2 <stack_used+0x6>
 80001d4:	20002d00 	.word	0x20002d00
 80001d8:	20003000 	.word	0x20003000
 80001dc:	a5a5a5a5 	.word	0xa5a5a5a5

080001e0 <heap_calls>:
 80001e0:	4b01      	ldr	r3, [pc, #4]	@ (80001e8 <heap_calls+0x8>)
 80001e2:	6a58      	ldr	r0, [r3, #36]	@ 0x24
 80001e4:	4770      	bx	lr
 80001e6:	46c0      	nop			@ (mov r8, r8)
 80001e8:	20000060 	.word	0x20000060

080001ec <put_u32>:
 80001ec:	0a0b      	lsrs	r3, r1, #8
 80001ee:	7001      	strb	r1, [r0, #0]
 80001f0:	7043      	strb	r3, [r0, #1]
 80001f2:	0c0b      	lsrs	r3, r1, #16
 80001f4:	0e09      	lsrs	r1, r1, #24
 80001f6:	7083      	strb	r3, [r0, #2]
 80001f8:	70c1      	strb	r1, [r0, #3]
 80001fa:	4770      	bx	lr

080001fc <get_u32>:
 80001fc:	2300      	movs	r3, #0
 80001fe:	0001      	movs	r1, r0
 8000200:	0018      	movs	r0, r3
 8000202:	b510      	push	{r4, lr}
 8000204:	5cca      	ldrb	r2, [r1, r3]
 8000206:	00dc      	lsls	r4, r3, #3
 8000208:	40a2      	lsls	r2, r4
 800020a:	3301      	adds	r3, #1
 800020c:	4310      	orrs	r0, r2
 800020e:	2b04      	cmp	r3, #4
 8000210:	d1f8      	bne.n	8000204 <get_u32+0x8>
 8000212:	bd10      	pop	{r4, pc}

08000214 <crc32_bytes>:
 8000214:	2301      	movs	r3, #1
 8000216:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000218:	0002      	movs	r2, r0
 800021a:	2501      	movs	r5, #1
 800021c:	4e09      	ldr	r6, [pc, #36]	@ (8000244 <crc32_bytes+0x30>)
 800021e:	1841      	adds	r1, r0, r1
 8000220:	425b      	negs	r3, r3
 8000222:	2408      	movs	r4, #8
 8000224:	7810      	ldrb	r0, [r2, #0]
 8000226:	4043      	eors	r3, r0
 8000228:	085f      	lsrs	r7, r3, #1
 800022a:	402b      	ands	r3, r5
 800022c:	425b      	negs	r3, r3
 800022e:	4033      	ands	r3, r6
 8000230:	3c01      	subs	r4, #1
 8000232:	407b      	eors	r3, r7
 8000234:	2c00      	cmp	r4, #0
 8000236:	d1f7      	bne.n	8000228 <crc32_bytes+0x14>
 8000238:	3201      	adds	r2, #1
 800023a:	4291      	cmp	r1, r2
 800023c:	d1f1      	bne.n	8000222 <crc32_bytes+0xe>
 800023e:	43d8      	mvns	r0, r3
 8000240:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000242:	46c0      	nop			@ (mov r8, r8)
 8000244:	edb88320 	.word	0xedb88320

08000248 <record_decode>:
 8000248:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 800024a:	0004      	movs	r4, r0
 800024c:	3014      	adds	r0, #20
 800024e:	000d      	movs	r5, r1
 8000250:	f7ff ffd4 	bl	80001fc <get_u32>
 8000254:	2114      	movs	r1, #20
 8000256:	0006      	movs	r6, r0
 8000258:	0020      	movs	r0, r4
 800025a:	f7ff ffdb 	bl	8000214 <crc32_bytes>
 800025e:	2700      	movs	r7, #0
 8000260:	4286      	cmp	r6, r0
 8000262:	d120      	bne.n	80002a6 <record_decode+0x5e>
 8000264:	1d20      	adds	r0, r4, #4
 8000266:	f7ff ffc9 	bl	80001fc <get_u32>
 800026a:	1e43      	subs	r3, r0, #1
 800026c:	0006      	movs	r6, r0
 800026e:	2b04      	cmp	r3, #4
 8000270:	d819      	bhi.n	80002a6 <record_decode+0x5e>
 8000272:	0020      	movs	r0, r4
 8000274:	f7ff ffc2 	bl	80001fc <get_u32>
 8000278:	0007      	movs	r7, r0
 800027a:	0020      	movs	r0, r4
 800027c:	300c      	adds	r0, #12
 800027e:	f7ff ffbd 	bl	80001fc <get_u32>
 8000282:	9000      	str	r0, [sp, #0]
 8000284:	0020      	movs	r0, r4
 8000286:	3008      	adds	r0, #8
 8000288:	f7ff ffb8 	bl	80001fc <get_u32>
 800028c:	9001      	str	r0, [sp, #4]
 800028e:	0020      	movs	r0, r4
 8000290:	3010      	adds	r0, #16
 8000292:	f7ff ffb3 	bl	80001fc <get_u32>
 8000296:	602f      	str	r7, [r5, #0]
 8000298:	2701      	movs	r7, #1
 800029a:	9b01      	ldr	r3, [sp, #4]
 800029c:	742e      	strb	r6, [r5, #16]
 800029e:	60ab      	str	r3, [r5, #8]
 80002a0:	9b00      	ldr	r3, [sp, #0]
 80002a2:	6168      	str	r0, [r5, #20]
 80002a4:	60eb      	str	r3, [r5, #12]
 80002a6:	0038      	movs	r0, r7
 80002a8:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}

080002aa <perf_add>:
 80002aa:	b5f0      	push	{r4, r5, r6, r7, lr}
 80002ac:	f3ef 8710 	mrs	r7, PRIMASK
 80002b0:	b672      	cpsid	i
 80002b2:	6886      	ldr	r6, [r0, #8]
 80002b4:	2e00      	cmp	r6, #0
 80002b6:	d002      	beq.n	80002be <perf_add+0x14>
 80002b8:	68c3      	ldr	r3, [r0, #12]
 80002ba:	428b      	cmp	r3, r1
 80002bc:	d900      	bls.n	80002c0 <perf_add+0x16>
 80002be:	60c1      	str	r1, [r0, #12]
 80002c0:	6903      	ldr	r3, [r0, #16]
 80002c2:	428b      	cmp	r3, r1
 80002c4:	d200      	bcs.n	80002c8 <perf_add+0x1e>
 80002c6:	6101      	str	r1, [r0, #16]
 80002c8:	000a      	movs	r2, r1
 80002ca:	6804      	ldr	r4, [r0, #0]
 80002cc:	6845      	ldr	r5, [r0, #4]
 80002ce:	2300      	movs	r3, #0
 80002d0:	18a4      	adds	r4, r4, r2
 80002d2:	415d      	adcs	r5, r3
 80002d4:	3601      	adds	r6, #1
 80002d6:	6004      	str	r4, [r0, #0]
 80002d8:	6045      	str	r5, [r0, #4]
 80002da:	6086      	str	r6, [r0, #8]
 80002dc:	f387 8810 	msr	PRIMASK, r7
 80002e0:	bdf0      	pop	{r4, r5, r6, r7, pc}

080002e2 <jitter_add>:
 80002e2:	b5f0      	push	{r4, r5, r6, r7, lr}
 80002e4:	469c      	mov	ip, r3
 80002e6:	0017      	movs	r7, r2
 80002e8:	f3ef 8610 	mrs	r6, PRIMASK
 80002ec:	b672      	cpsid	i
 80002ee:	69c3      	ldr	r3, [r0, #28]
 80002f0:	9a06      	ldr	r2, [sp, #24]
 80002f2:	189b      	adds	r3, r3, r2
 80002f4:	61c3      	str	r3, [r0, #28]
 80002f6:	0003      	movs	r3, r0
 80002f8:	3338      	adds	r3, #56	@ 0x38
 80002fa:	781b      	ldrb	r3, [r3, #0]
 80002fc:	2b00      	cmp	r3, #0
 80002fe:	d034      	beq.n	800036a <jitter_add+0x88>
 8000300:	6803      	ldr	r3, [r0, #0]
 8000302:	9a05      	ldr	r2, [sp, #20]
 8000304:	6981      	ldr	r1, [r0, #24]
 8000306:	1afb      	subs	r3, r7, r3
 8000308:	1a9b      	subs	r3, r3, r2
 800030a:	2900      	cmp	r1, #0
 800030c:	d036      	beq.n	800037c <jitter_add+0x9a>
 800030e:	6902      	ldr	r2, [r0, #16]
 8000310:	429a      	cmp	r2, r3
 8000312:	dd00      	ble.n	8000316 <jitter_add+0x34>
 8000314:	6103      	str	r3, [r0, #16]
 8000316:	6942      	ldr	r2, [r0, #20]
 8000318:	429a      	cmp	r2, r3
 800031a:	db30      	blt.n	800037e <jitter_add+0x9c>
 800031c:	17da      	asrs	r2, r3, #31
 800031e:	189b      	adds	r3, r3, r2
 8000320:	4053      	eors	r3, r2
 8000322:	2200      	movs	r2, #0
 8000324:	2b63      	cmp	r3, #99	@ 0x63
 8000326:	d911      	bls.n	800034c <jitter_add+0x6a>
 8000328:	24fa      	movs	r4, #250	@ 0xfa
 800032a:	3201      	adds	r2, #1
 800032c:	00a4      	lsls	r4, r4, #2
 800032e:	42a3      	cmp	r3, r4
 8000330:	d30c      	bcc.n	800034c <jitter_add+0x6a>
 8000332:	4c14      	ldr	r4, [pc, #80]	@ (8000384 <jitter_add+0xa2>)
 8000334:	3201      	adds	r2, #1
 8000336:	42a3      	cmp	r3, r4
 8000338:	d908      	bls.n	800034c <jitter_add+0x6a>
 800033a:	4c13      	ldr	r4, [pc, #76]	@ (8000388 <jitter_add+0xa6>)
 800033c:	3201      	adds	r2, #1
 800033e:	42a3      	cmp	r3, r4
 8000340:	d904      	bls.n	800034c <jitter_add+0x6a>
 8000342:	4a12      	ldr	r2, [pc, #72]	@ (800038c <jitter_add+0xaa>)
 8000344:	429a      	cmp	r2, r3
 8000346:	4192      	sbcs	r2, r2
 8000348:	4252      	negs	r2, r2
 800034a:	3204      	adds	r2, #4
 800034c:	0092      	lsls	r2, r2, #2
 800034e:	1882      	adds	r2, r0, r2
 8000350:	6a14      	ldr	r4, [r2, #32]
 8000352:	2500      	movs	r5, #0
 8000354:	3401      	adds	r4, #1
 8000356:	6214      	str	r4, [r2, #32]
 8000358:	001c      	movs	r4, r3
 800035a:	6882      	ldr	r2, [r0, #8]
 800035c:	68c3      	ldr	r3, [r0, #12]
 800035e:	1912      	adds	r2, r2, r4
 8000360:	416b      	adcs	r3, r5
 8000362:	6082      	str	r2, [r0, #8]
 8000364:	60c3      	str	r3, [r0, #12]
 8000366:	3101      	adds	r1, #1
 8000368:	6181      	str	r1, [r0, #24]
 800036a:	4663      	mov	r3, ip
 800036c:	6043      	str	r3, [r0, #4]
 800036e:	2301      	movs	r3, #1
 8000370:	6007      	str	r7, [r0, #0]
 8000372:	3038      	adds	r0, #56	@ 0x38
 8000374:	7003      	strb	r3, [r0, #0]
 8000376:	f386 8810 	msr	PRIMASK, r6
 800037a:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800037c:	6103      	str	r3, [r0, #16]
 800037e:	6143      	str	r3, [r0, #20]
 8000380:	e7cc      	b.n	800031c <jitter_add+0x3a>
 8000382:	46c0      	nop			@ (mov r8, r8)
 8000384:	00001387 	.word	0x00001387
 8000388:	00004e1f 	.word	0x00004e1f
 800038c:	0001869f 	.word	0x0001869f

08000390 <valid>:
 8000390:	b570      	push	{r4, r5, r6, lr}
 8000392:	b086      	sub	sp, #24
 8000394:	0004      	movs	r4, r0
 8000396:	f7ff ff31 	bl	80001fc <get_u32>
 800039a:	4b1a      	ldr	r3, [pc, #104]	@ (8000404 <valid+0x74>)
 800039c:	4298      	cmp	r0, r3
 800039e:	d002      	beq.n	80003a6 <valid+0x16>
 80003a0:	2000      	movs	r0, #0
 80003a2:	b006      	add	sp, #24
 80003a4:	bd70      	pop	{r4, r5, r6, pc}
 80003a6:	0026      	movs	r6, r4
 80003a8:	3608      	adds	r6, #8
 80003aa:	0030      	movs	r0, r6
 80003ac:	f7ff ff26 	bl	80001fc <get_u32>
 80003b0:	2820      	cmp	r0, #32
 80003b2:	d8f5      	bhi.n	80003a0 <valid+0x10>
 80003b4:	23c5      	movs	r3, #197	@ 0xc5
 80003b6:	009b      	lsls	r3, r3, #2
 80003b8:	18e0      	adds	r0, r4, r3
 80003ba:	f7ff ff1f 	bl	80001fc <get_u32>
 80003be:	4b12      	ldr	r3, [pc, #72]	@ (8000408 <valid+0x78>)
 80003c0:	4298      	cmp	r0, r3
 80003c2:	d1ed      	bne.n	80003a0 <valid+0x10>
 80003c4:	23c4      	movs	r3, #196	@ 0xc4
 80003c6:	009b      	lsls	r3, r3, #2
 80003c8:	18e0      	adds	r0, r4, r3
 80003ca:	f7ff ff17 	bl	80001fc <get_u32>
 80003ce:	21c4      	movs	r1, #196	@ 0xc4
 80003d0:	0005      	movs	r5, r0
 80003d2:	0089      	lsls	r1, r1, #2
 80003d4:	0020      	movs	r0, r4
 80003d6:	f7ff ff1d 	bl	8000214 <crc32_bytes>
 80003da:	4285      	cmp	r5, r0
 80003dc:	d1e0      	bne.n	80003a0 <valid+0x10>
 80003de:	2500      	movs	r5, #0
 80003e0:	3410      	adds	r4, #16
 80003e2:	0030      	movs	r0, r6
 80003e4:	f7ff ff0a 	bl	80001fc <get_u32>
 80003e8:	42a8      	cmp	r0, r5
 80003ea:	d801      	bhi.n	80003f0 <valid+0x60>
 80003ec:	2001      	movs	r0, #1
 80003ee:	e7d8      	b.n	80003a2 <valid+0x12>
 80003f0:	0020      	movs	r0, r4
 80003f2:	4669      	mov	r1, sp
 80003f4:	f7ff ff28 	bl	8000248 <record_decode>
 80003f8:	3418      	adds	r4, #24
 80003fa:	2800      	cmp	r0, #0
 80003fc:	d0d0      	beq.n	80003a0 <valid+0x10>
 80003fe:	3501      	adds	r5, #1
 8000400:	e7ef      	b.n	80003e2 <valid+0x52>
 8000402:	46c0      	nop			@ (mov r8, r8)
 8000404:	33474f4c 	.word	0x33474f4c
 8000408:	a53cc35a 	.word	0xa53cc35a

0800040c <text_append>:
 800040c:	b510      	push	{r4, lr}
 800040e:	0004      	movs	r4, r0
 8000410:	34c0      	adds	r4, #192	@ 0xc0
 8000412:	780a      	ldrb	r2, [r1, #0]
 8000414:	6823      	ldr	r3, [r4, #0]
 8000416:	2a00      	cmp	r2, #0
 8000418:	d002      	beq.n	8000420 <text_append+0x14>
 800041a:	1c5a      	adds	r2, r3, #1
 800041c:	2abf      	cmp	r2, #191	@ 0xbf
 800041e:	d902      	bls.n	8000426 <text_append+0x1a>
 8000420:	2200      	movs	r2, #0
 8000422:	54c2      	strb	r2, [r0, r3]
 8000424:	bd10      	pop	{r4, pc}
 8000426:	6022      	str	r2, [r4, #0]
 8000428:	780a      	ldrb	r2, [r1, #0]
 800042a:	3101      	adds	r1, #1
 800042c:	54c2      	strb	r2, [r0, r3]
 800042e:	e7f0      	b.n	8000412 <text_append+0x6>

08000430 <text_start>:
 8000430:	0003      	movs	r3, r0
 8000432:	2200      	movs	r2, #0
 8000434:	b510      	push	{r4, lr}
 8000436:	33c0      	adds	r3, #192	@ 0xc0
 8000438:	601a      	str	r2, [r3, #0]
 800043a:	f7ff ffe7 	bl	800040c <text_append>
 800043e:	bd10      	pop	{r4, pc}

08000440 <text_u64>:
 8000440:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000442:	0005      	movs	r5, r0
 8000444:	0016      	movs	r6, r2
 8000446:	001f      	movs	r7, r3
 8000448:	2400      	movs	r4, #0
 800044a:	b087      	sub	sp, #28
 800044c:	0030      	movs	r0, r6
 800044e:	0039      	movs	r1, r7
 8000450:	220a      	movs	r2, #10
 8000452:	2300      	movs	r3, #0
 8000454:	f004 fd3c 	bl	8004ed0 <__aeabi_uldivmod>
 8000458:	466b      	mov	r3, sp
 800045a:	3230      	adds	r2, #48	@ 0x30
 800045c:	3b01      	subs	r3, #1
 800045e:	3401      	adds	r4, #1
 8000460:	551a      	strb	r2, [r3, r4]
 8000462:	0033      	movs	r3, r6
 8000464:	003a      	movs	r2, r7
 8000466:	0006      	movs	r6, r0
 8000468:	000f      	movs	r7, r1
 800046a:	2a00      	cmp	r2, #0
 800046c:	d1ee      	bne.n	800044c <text_u64+0xc>
 800046e:	2b09      	cmp	r3, #9
 8000470:	d8ec      	bhi.n	800044c <text_u64+0xc>
 8000472:	002b      	movs	r3, r5
 8000474:	33c0      	adds	r3, #192	@ 0xc0
 8000476:	6819      	ldr	r1, [r3, #0]
 8000478:	1c4a      	adds	r2, r1, #1
 800047a:	2abf      	cmp	r2, #191	@ 0xbf
 800047c:	d806      	bhi.n	800048c <text_u64+0x4c>
 800047e:	601a      	str	r2, [r3, #0]
 8000480:	466a      	mov	r2, sp
 8000482:	3c01      	subs	r4, #1
 8000484:	5ca2      	ldrb	r2, [r4, r2]
 8000486:	546a      	strb	r2, [r5, r1]
 8000488:	2c00      	cmp	r4, #0
 800048a:	d1f4      	bne.n	8000476 <text_u64+0x36>
 800048c:	2200      	movs	r2, #0
 800048e:	681b      	ldr	r3, [r3, #0]
 8000490:	54ea      	strb	r2, [r5, r3]
 8000492:	b007      	add	sp, #28
 8000494:	bdf0      	pop	{r4, r5, r6, r7, pc}

08000496 <text_i32>:
 8000496:	b570      	push	{r4, r5, r6, lr}
 8000498:	0005      	movs	r5, r0
 800049a:	1e0c      	subs	r4, r1, #0
 800049c:	da03      	bge.n	80004a6 <text_i32+0x10>
 800049e:	4905      	ldr	r1, [pc, #20]	@ (80004b4 <text_i32+0x1e>)
 80004a0:	f7ff ffb4 	bl	800040c <text_append>
 80004a4:	4264      	negs	r4, r4
 80004a6:	0028      	movs	r0, r5
 80004a8:	0022      	movs	r2, r4
 80004aa:	2300      	movs	r3, #0
 80004ac:	f7ff ffc8 	bl	8000440 <text_u64>
 80004b0:	bd70      	pop	{r4, r5, r6, pc}
 80004b2:	46c0      	nop			@ (mov r8, r8)
 80004b4:	08007738 	.word	0x08007738

080004b8 <text_key>:
 80004b8:	b570      	push	{r4, r5, r6, lr}
 80004ba:	0016      	movs	r6, r2
 80004bc:	001d      	movs	r5, r3
 80004be:	0004      	movs	r4, r0
 80004c0:	f7ff ffa4 	bl	800040c <text_append>
 80004c4:	0032      	movs	r2, r6
 80004c6:	002b      	movs	r3, r5
 80004c8:	0020      	movs	r0, r4
 80004ca:	f7ff ffb9 	bl	8000440 <text_u64>
 80004ce:	bd70      	pop	{r4, r5, r6, pc}

080004d0 <wait_ready>:
 80004d0:	b5f0      	push	{r4, r5, r6, r7, lr}
 80004d2:	6883      	ldr	r3, [r0, #8]
 80004d4:	b085      	sub	sp, #20
 80004d6:	0004      	movs	r4, r0
 80004d8:	6800      	ldr	r0, [r0, #0]
 80004da:	4798      	blx	r3
 80004dc:	2605      	movs	r6, #5
 80004de:	2501      	movs	r5, #1
 80004e0:	9001      	str	r0, [sp, #4]
 80004e2:	a903      	add	r1, sp, #12
 80004e4:	2302      	movs	r3, #2
 80004e6:	6867      	ldr	r7, [r4, #4]
 80004e8:	6820      	ldr	r0, [r4, #0]
 80004ea:	800e      	strh	r6, [r1, #0]
 80004ec:	aa02      	add	r2, sp, #8
 80004ee:	47b8      	blx	r7
 80004f0:	2800      	cmp	r0, #0
 80004f2:	d113      	bne.n	800051c <wait_ready+0x4c>
 80004f4:	ab02      	add	r3, sp, #8
 80004f6:	785b      	ldrb	r3, [r3, #1]
 80004f8:	0018      	movs	r0, r3
 80004fa:	4028      	ands	r0, r5
 80004fc:	422b      	tst	r3, r5
 80004fe:	d00d      	beq.n	800051c <wait_ready+0x4c>
 8000500:	0029      	movs	r1, r5
 8000502:	68e3      	ldr	r3, [r4, #12]
 8000504:	6820      	ldr	r0, [r4, #0]
 8000506:	4798      	blx	r3
 8000508:	68a3      	ldr	r3, [r4, #8]
 800050a:	6820      	ldr	r0, [r4, #0]
 800050c:	4798      	blx	r3
 800050e:	9b01      	ldr	r3, [sp, #4]
 8000510:	1ac0      	subs	r0, r0, r3
 8000512:	2396      	movs	r3, #150	@ 0x96
 8000514:	009b      	lsls	r3, r3, #2
 8000516:	4298      	cmp	r0, r3
 8000518:	d3e3      	bcc.n	80004e2 <wait_ready+0x12>
 800051a:	2002      	movs	r0, #2
 800051c:	b005      	add	sp, #20
 800051e:	bdf0      	pop	{r4, r5, r6, r7, pc}

08000520 <read_status>:
 8000520:	2305      	movs	r3, #5
 8000522:	b537      	push	{r0, r1, r2, r4, r5, lr}
 8000524:	000c      	movs	r4, r1
 8000526:	a901      	add	r1, sp, #4
 8000528:	6845      	ldr	r5, [r0, #4]
 800052a:	800b      	strh	r3, [r1, #0]
 800052c:	466a      	mov	r2, sp
 800052e:	6800      	ldr	r0, [r0, #0]
 8000530:	3b03      	subs	r3, #3
 8000532:	47a8      	blx	r5
 8000534:	2800      	cmp	r0, #0
 8000536:	d102      	bne.n	800053e <read_status+0x1e>
 8000538:	466b      	mov	r3, sp
 800053a:	785b      	ldrb	r3, [r3, #1]
 800053c:	7023      	strb	r3, [r4, #0]
 800053e:	bd3e      	pop	{r1, r2, r3, r4, r5, pc}

08000540 <io_status_name>:
 8000540:	0003      	movs	r3, r0
 8000542:	4804      	ldr	r0, [pc, #16]	@ (8000554 <io_status_name+0x14>)
 8000544:	2b06      	cmp	r3, #6
 8000546:	d803      	bhi.n	8000550 <io_status_name+0x10>
 8000548:	4a03      	ldr	r2, [pc, #12]	@ (8000558 <io_status_name+0x18>)
 800054a:	009b      	lsls	r3, r3, #2
 800054c:	18d2      	adds	r2, r2, r3
 800054e:	6a10      	ldr	r0, [r2, #32]
 8000550:	4770      	bx	lr
 8000552:	46c0      	nop			@ (mov r8, r8)
 8000554:	0800773a 	.word	0x0800773a
 8000558:	080074d0 	.word	0x080074d0

0800055c <read_adc>:
 800055c:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 800055e:	7883      	ldrb	r3, [r0, #2]
 8000560:	000e      	movs	r6, r1
 8000562:	2b00      	cmp	r3, #0
 8000564:	d072      	beq.n	800064c <read_adc+0xf0>
 8000566:	4d9e      	ldr	r5, [pc, #632]	@ (80007e0 <read_adc+0x284>)
 8000568:	2304      	movs	r3, #4
 800056a:	6aac      	ldr	r4, [r5, #40]	@ 0x28
 800056c:	68a2      	ldr	r2, [r4, #8]
 800056e:	0010      	movs	r0, r2
 8000570:	4018      	ands	r0, r3
 8000572:	421a      	tst	r2, r3
 8000574:	d16a      	bne.n	800064c <read_adc+0xf0>
 8000576:	002a      	movs	r2, r5
 8000578:	0029      	movs	r1, r5
 800057a:	327c      	adds	r2, #124	@ 0x7c
 800057c:	7813      	ldrb	r3, [r2, #0]
 800057e:	3108      	adds	r1, #8
 8000580:	2b01      	cmp	r3, #1
 8000582:	d063      	beq.n	800064c <read_adc+0xf0>
 8000584:	2301      	movs	r3, #1
 8000586:	9001      	str	r0, [sp, #4]
 8000588:	7013      	strb	r3, [r2, #0]
 800058a:	68a2      	ldr	r2, [r4, #8]
 800058c:	421a      	tst	r2, r3
 800058e:	d04e      	beq.n	800062e <read_adc+0xd2>
 8000590:	1d2a      	adds	r2, r5, #4
 8000592:	6fd1      	ldr	r1, [r2, #124]	@ 0x7c
 8000594:	4b93      	ldr	r3, [pc, #588]	@ (80007e4 <read_adc+0x288>)
 8000596:	2704      	movs	r7, #4
 8000598:	4019      	ands	r1, r3
 800059a:	2380      	movs	r3, #128	@ 0x80
 800059c:	005b      	lsls	r3, r3, #1
 800059e:	430b      	orrs	r3, r1
 80005a0:	0029      	movs	r1, r5
 80005a2:	67d3      	str	r3, [r2, #124]	@ 0x7c
 80005a4:	2300      	movs	r3, #0
 80005a6:	3108      	adds	r1, #8
 80005a8:	67cb      	str	r3, [r1, #124]	@ 0x7c
 80005aa:	211c      	movs	r1, #28
 80005ac:	6021      	str	r1, [r4, #0]
 80005ae:	0029      	movs	r1, r5
 80005b0:	317c      	adds	r1, #124	@ 0x7c
 80005b2:	700b      	strb	r3, [r1, #0]
 80005b4:	68a3      	ldr	r3, [r4, #8]
 80005b6:	498c      	ldr	r1, [pc, #560]	@ (80007e8 <read_adc+0x28c>)
 80005b8:	6be8      	ldr	r0, [r5, #60]	@ 0x3c
 80005ba:	400b      	ands	r3, r1
 80005bc:	433b      	orrs	r3, r7
 80005be:	60a3      	str	r3, [r4, #8]
 80005c0:	2808      	cmp	r0, #8
 80005c2:	d17e      	bne.n	80006c2 <read_adc+0x166>
 80005c4:	4a89      	ldr	r2, [pc, #548]	@ (80007ec <read_adc+0x290>)
 80005c6:	68d7      	ldr	r7, [r2, #12]
 80005c8:	6823      	ldr	r3, [r4, #0]
 80005ca:	4218      	tst	r0, r3
 80005cc:	d100      	bne.n	80005d0 <read_adc+0x74>
 80005ce:	e0a1      	b.n	8000714 <read_adc+0x1b8>
 80005d0:	2280      	movs	r2, #128	@ 0x80
 80005d2:	1d2b      	adds	r3, r5, #4
 80005d4:	6fd8      	ldr	r0, [r3, #124]	@ 0x7c
 80005d6:	0092      	lsls	r2, r2, #2
 80005d8:	4302      	orrs	r2, r0
 80005da:	67da      	str	r2, [r3, #124]	@ 0x7c
 80005dc:	22c0      	movs	r2, #192	@ 0xc0
 80005de:	68e0      	ldr	r0, [r4, #12]
 80005e0:	0112      	lsls	r2, r2, #4
 80005e2:	4210      	tst	r0, r2
 80005e4:	d118      	bne.n	8000618 <read_adc+0xbc>
 80005e6:	002a      	movs	r2, r5
 80005e8:	0028      	movs	r0, r5
 80005ea:	3228      	adds	r2, #40	@ 0x28
 80005ec:	7e92      	ldrb	r2, [r2, #26]
 80005ee:	3008      	adds	r0, #8
 80005f0:	2a00      	cmp	r2, #0
 80005f2:	d111      	bne.n	8000618 <read_adc+0xbc>
 80005f4:	6822      	ldr	r2, [r4, #0]
 80005f6:	0712      	lsls	r2, r2, #28
 80005f8:	d50e      	bpl.n	8000618 <read_adc+0xbc>
 80005fa:	68a2      	ldr	r2, [r4, #8]
 80005fc:	0752      	lsls	r2, r2, #29
 80005fe:	d500      	bpl.n	8000602 <read_adc+0xa6>
 8000600:	e094      	b.n	800072c <read_adc+0x1d0>
 8000602:	200c      	movs	r0, #12
 8000604:	6862      	ldr	r2, [r4, #4]
 8000606:	4382      	bics	r2, r0
 8000608:	6062      	str	r2, [r4, #4]
 800060a:	6fd8      	ldr	r0, [r3, #124]	@ 0x7c
 800060c:	4a78      	ldr	r2, [pc, #480]	@ (80007f0 <read_adc+0x294>)
 800060e:	4010      	ands	r0, r2
 8000610:	3204      	adds	r2, #4
 8000612:	32ff      	adds	r2, #255	@ 0xff
 8000614:	4302      	orrs	r2, r0
 8000616:	67da      	str	r2, [r3, #124]	@ 0x7c
 8000618:	002b      	movs	r3, r5
 800061a:	3328      	adds	r3, #40	@ 0x28
 800061c:	7e1b      	ldrb	r3, [r3, #24]
 800061e:	2b00      	cmp	r3, #0
 8000620:	d101      	bne.n	8000626 <read_adc+0xca>
 8000622:	330c      	adds	r3, #12
 8000624:	6023      	str	r3, [r4, #0]
 8000626:	6c23      	ldr	r3, [r4, #64]	@ 0x40
 8000628:	8033      	strh	r3, [r6, #0]
 800062a:	2300      	movs	r3, #0
 800062c:	e055      	b.n	80006da <read_adc+0x17e>
 800062e:	68a0      	ldr	r0, [r4, #8]
 8000630:	4a70      	ldr	r2, [pc, #448]	@ (80007f4 <read_adc+0x298>)
 8000632:	4210      	tst	r0, r2
 8000634:	d00c      	beq.n	8000650 <read_adc+0xf4>
 8000636:	2210      	movs	r2, #16
 8000638:	1d28      	adds	r0, r5, #4
 800063a:	6fc4      	ldr	r4, [r0, #124]	@ 0x7c
 800063c:	4322      	orrs	r2, r4
 800063e:	67c2      	str	r2, [r0, #124]	@ 0x7c
 8000640:	6fca      	ldr	r2, [r1, #124]	@ 0x7c
 8000642:	4313      	orrs	r3, r2
 8000644:	67cb      	str	r3, [r1, #124]	@ 0x7c
 8000646:	2300      	movs	r3, #0
 8000648:	357c      	adds	r5, #124	@ 0x7c
 800064a:	702b      	strb	r3, [r5, #0]
 800064c:	2003      	movs	r0, #3
 800064e:	e060      	b.n	8000712 <read_adc+0x1b6>
 8000650:	68a2      	ldr	r2, [r4, #8]
 8000652:	4f65      	ldr	r7, [pc, #404]	@ (80007e8 <read_adc+0x28c>)
 8000654:	403a      	ands	r2, r7
 8000656:	4313      	orrs	r3, r2
 8000658:	60a3      	str	r3, [r4, #8]
 800065a:	4b67      	ldr	r3, [pc, #412]	@ (80007f8 <read_adc+0x29c>)
 800065c:	681b      	ldr	r3, [r3, #0]
 800065e:	021b      	lsls	r3, r3, #8
 8000660:	d421      	bmi.n	80006a6 <read_adc+0x14a>
 8000662:	002b      	movs	r3, r5
 8000664:	3328      	adds	r3, #40	@ 0x28
 8000666:	7e5b      	ldrb	r3, [r3, #25]
 8000668:	2b01      	cmp	r3, #1
 800066a:	d091      	beq.n	8000590 <read_adc+0x34>
 800066c:	2201      	movs	r2, #1
 800066e:	495f      	ldr	r1, [pc, #380]	@ (80007ec <read_adc+0x290>)
 8000670:	68c8      	ldr	r0, [r1, #12]
 8000672:	6823      	ldr	r3, [r4, #0]
 8000674:	4213      	tst	r3, r2
 8000676:	d18b      	bne.n	8000590 <read_adc+0x34>
 8000678:	68a3      	ldr	r3, [r4, #8]
 800067a:	4213      	tst	r3, r2
 800067c:	d103      	bne.n	8000686 <read_adc+0x12a>
 800067e:	68a3      	ldr	r3, [r4, #8]
 8000680:	403b      	ands	r3, r7
 8000682:	4313      	orrs	r3, r2
 8000684:	60a3      	str	r3, [r4, #8]
 8000686:	68cb      	ldr	r3, [r1, #12]
 8000688:	1a1b      	subs	r3, r3, r0
 800068a:	2b02      	cmp	r3, #2
 800068c:	d9f1      	bls.n	8000672 <read_adc+0x116>
 800068e:	2310      	movs	r3, #16
 8000690:	1d2a      	adds	r2, r5, #4
 8000692:	6fd1      	ldr	r1, [r2, #124]	@ 0x7c
 8000694:	430b      	orrs	r3, r1
 8000696:	67d3      	str	r3, [r2, #124]	@ 0x7c
 8000698:	002a      	movs	r2, r5
 800069a:	2301      	movs	r3, #1
 800069c:	3208      	adds	r2, #8
 800069e:	6fd1      	ldr	r1, [r2, #124]	@ 0x7c
 80006a0:	430b      	orrs	r3, r1
 80006a2:	67d3      	str	r3, [r2, #124]	@ 0x7c
 80006a4:	e7cf      	b.n	8000646 <read_adc+0xea>
 80006a6:	4b55      	ldr	r3, [pc, #340]	@ (80007fc <read_adc+0x2a0>)
 80006a8:	4955      	ldr	r1, [pc, #340]	@ (8000800 <read_adc+0x2a4>)
 80006aa:	6818      	ldr	r0, [r3, #0]
 80006ac:	f004 fb86 	bl	8004dbc <__udivsi3>
 80006b0:	3001      	adds	r0, #1
 80006b2:	9001      	str	r0, [sp, #4]
 80006b4:	9b01      	ldr	r3, [sp, #4]
 80006b6:	2b00      	cmp	r3, #0
 80006b8:	d0d3      	beq.n	8000662 <read_adc+0x106>
 80006ba:	9b01      	ldr	r3, [sp, #4]
 80006bc:	3b01      	subs	r3, #1
 80006be:	9301      	str	r3, [sp, #4]
 80006c0:	e7f8      	b.n	80006b4 <read_adc+0x158>
 80006c2:	68e3      	ldr	r3, [r4, #12]
 80006c4:	0038      	movs	r0, r7
 80006c6:	469c      	mov	ip, r3
 80006c8:	2301      	movs	r3, #1
 80006ca:	4667      	mov	r7, ip
 80006cc:	421f      	tst	r7, r3
 80006ce:	d100      	bne.n	80006d2 <read_adc+0x176>
 80006d0:	e778      	b.n	80005c4 <read_adc+0x68>
 80006d2:	2020      	movs	r0, #32
 80006d4:	6fd6      	ldr	r6, [r2, #124]	@ 0x7c
 80006d6:	4330      	orrs	r0, r6
 80006d8:	67d0      	str	r0, [r2, #124]	@ 0x7c
 80006da:	002a      	movs	r2, r5
 80006dc:	2001      	movs	r0, #1
 80006de:	327c      	adds	r2, #124	@ 0x7c
 80006e0:	7010      	strb	r0, [r2, #0]
 80006e2:	68a2      	ldr	r2, [r4, #8]
 80006e4:	0752      	lsls	r2, r2, #29
 80006e6:	d42a      	bmi.n	800073e <read_adc+0x1e2>
 80006e8:	2001      	movs	r0, #1
 80006ea:	68a2      	ldr	r2, [r4, #8]
 80006ec:	68a6      	ldr	r6, [r4, #8]
 80006ee:	4206      	tst	r6, r0
 80006f0:	d144      	bne.n	800077c <read_adc+0x220>
 80006f2:	1d28      	adds	r0, r5, #4
 80006f4:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
 80006f6:	4a3e      	ldr	r2, [pc, #248]	@ (80007f0 <read_adc+0x294>)
 80006f8:	4011      	ands	r1, r2
 80006fa:	3204      	adds	r2, #4
 80006fc:	32ff      	adds	r2, #255	@ 0xff
 80006fe:	430a      	orrs	r2, r1
 8000700:	67c2      	str	r2, [r0, #124]	@ 0x7c
 8000702:	2000      	movs	r0, #0
 8000704:	2200      	movs	r2, #0
 8000706:	357c      	adds	r5, #124	@ 0x7c
 8000708:	702a      	strb	r2, [r5, #0]
 800070a:	4293      	cmp	r3, r2
 800070c:	d163      	bne.n	80007d6 <read_adc+0x27a>
 800070e:	4290      	cmp	r0, r2
 8000710:	d19c      	bne.n	800064c <read_adc+0xf0>
 8000712:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8000714:	68d3      	ldr	r3, [r2, #12]
 8000716:	1bdb      	subs	r3, r3, r7
 8000718:	2b0f      	cmp	r3, #15
 800071a:	d800      	bhi.n	800071e <read_adc+0x1c2>
 800071c:	e754      	b.n	80005c8 <read_adc+0x6c>
 800071e:	2304      	movs	r3, #4
 8000720:	1d2a      	adds	r2, r5, #4
 8000722:	6fd0      	ldr	r0, [r2, #124]	@ 0x7c
 8000724:	4303      	orrs	r3, r0
 8000726:	67d3      	str	r3, [r2, #124]	@ 0x7c
 8000728:	2303      	movs	r3, #3
 800072a:	e7d6      	b.n	80006da <read_adc+0x17e>
 800072c:	2220      	movs	r2, #32
 800072e:	6fdf      	ldr	r7, [r3, #124]	@ 0x7c
 8000730:	433a      	orrs	r2, r7
 8000732:	67da      	str	r2, [r3, #124]	@ 0x7c
 8000734:	2301      	movs	r3, #1
 8000736:	6fc2      	ldr	r2, [r0, #124]	@ 0x7c
 8000738:	4313      	orrs	r3, r2
 800073a:	67c3      	str	r3, [r0, #124]	@ 0x7c
 800073c:	e76c      	b.n	8000618 <read_adc+0xbc>
 800073e:	68a2      	ldr	r2, [r4, #8]
 8000740:	0792      	lsls	r2, r2, #30
 8000742:	d404      	bmi.n	800074e <read_adc+0x1f2>
 8000744:	2210      	movs	r2, #16
 8000746:	68a0      	ldr	r0, [r4, #8]
 8000748:	4008      	ands	r0, r1
 800074a:	4302      	orrs	r2, r0
 800074c:	60a2      	str	r2, [r4, #8]
 800074e:	2604      	movs	r6, #4
 8000750:	4826      	ldr	r0, [pc, #152]	@ (80007ec <read_adc+0x290>)
 8000752:	68c7      	ldr	r7, [r0, #12]
 8000754:	68a2      	ldr	r2, [r4, #8]
 8000756:	4232      	tst	r2, r6
 8000758:	d0c6      	beq.n	80006e8 <read_adc+0x18c>
 800075a:	68c2      	ldr	r2, [r0, #12]
 800075c:	1bd2      	subs	r2, r2, r7
 800075e:	2a02      	cmp	r2, #2
 8000760:	d9f8      	bls.n	8000754 <read_adc+0x1f8>
 8000762:	2210      	movs	r2, #16
 8000764:	1d29      	adds	r1, r5, #4
 8000766:	6fc8      	ldr	r0, [r1, #124]	@ 0x7c
 8000768:	4302      	orrs	r2, r0
 800076a:	67ca      	str	r2, [r1, #124]	@ 0x7c
 800076c:	0029      	movs	r1, r5
 800076e:	2201      	movs	r2, #1
 8000770:	3108      	adds	r1, #8
 8000772:	6fc8      	ldr	r0, [r1, #124]	@ 0x7c
 8000774:	4302      	orrs	r2, r0
 8000776:	67ca      	str	r2, [r1, #124]	@ 0x7c
 8000778:	2001      	movs	r0, #1
 800077a:	e7c3      	b.n	8000704 <read_adc+0x1a8>
 800077c:	2602      	movs	r6, #2
 800077e:	4232      	tst	r2, r6
 8000780:	d1b7      	bne.n	80006f2 <read_adc+0x196>
 8000782:	2705      	movs	r7, #5
 8000784:	68a2      	ldr	r2, [r4, #8]
 8000786:	403a      	ands	r2, r7
 8000788:	2a01      	cmp	r2, #1
 800078a:	d119      	bne.n	80007c0 <read_adc+0x264>
 800078c:	68a0      	ldr	r0, [r4, #8]
 800078e:	4001      	ands	r1, r0
 8000790:	430e      	orrs	r6, r1
 8000792:	2103      	movs	r1, #3
 8000794:	4815      	ldr	r0, [pc, #84]	@ (80007ec <read_adc+0x290>)
 8000796:	60a6      	str	r6, [r4, #8]
 8000798:	6021      	str	r1, [r4, #0]
 800079a:	68c6      	ldr	r6, [r0, #12]
 800079c:	68a1      	ldr	r1, [r4, #8]
 800079e:	4211      	tst	r1, r2
 80007a0:	d0a7      	beq.n	80006f2 <read_adc+0x196>
 80007a2:	68c1      	ldr	r1, [r0, #12]
 80007a4:	1b89      	subs	r1, r1, r6
 80007a6:	2902      	cmp	r1, #2
 80007a8:	d9f8      	bls.n	800079c <read_adc+0x240>
 80007aa:	2110      	movs	r1, #16
 80007ac:	1d28      	adds	r0, r5, #4
 80007ae:	6fc4      	ldr	r4, [r0, #124]	@ 0x7c
 80007b0:	4321      	orrs	r1, r4
 80007b2:	67c1      	str	r1, [r0, #124]	@ 0x7c
 80007b4:	0028      	movs	r0, r5
 80007b6:	3008      	adds	r0, #8
 80007b8:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
 80007ba:	430a      	orrs	r2, r1
 80007bc:	67c2      	str	r2, [r0, #124]	@ 0x7c
 80007be:	e7db      	b.n	8000778 <read_adc+0x21c>
 80007c0:	2210      	movs	r2, #16
 80007c2:	1d29      	adds	r1, r5, #4
 80007c4:	6fcc      	ldr	r4, [r1, #124]	@ 0x7c
 80007c6:	4322      	orrs	r2, r4
 80007c8:	67ca      	str	r2, [r1, #124]	@ 0x7c
 80007ca:	002a      	movs	r2, r5
 80007cc:	3208      	adds	r2, #8
 80007ce:	6fd1      	ldr	r1, [r2, #124]	@ 0x7c
 80007d0:	4308      	orrs	r0, r1
 80007d2:	67d0      	str	r0, [r2, #124]	@ 0x7c
 80007d4:	e7d0      	b.n	8000778 <read_adc+0x21c>
 80007d6:	2002      	movs	r0, #2
 80007d8:	2b03      	cmp	r3, #3
 80007da:	d09a      	beq.n	8000712 <read_adc+0x1b6>
 80007dc:	e736      	b.n	800064c <read_adc+0xf0>
 80007de:	46c0      	nop			@ (mov r8, r8)
 80007e0:	20000060 	.word	0x20000060
 80007e4:	fffff0fe 	.word	0xfffff0fe
 80007e8:	7fffffe8 	.word	0x7fffffe8
 80007ec:	200000e0 	.word	0x200000e0
 80007f0:	fffffefe 	.word	0xfffffefe
 80007f4:	80000017 	.word	0x80000017
 80007f8:	40012708 	.word	0x40012708
 80007fc:	20000000 	.word	0x20000000
 8000800:	00030d40 	.word	0x00030d40

08000804 <lid_is_open>:
 8000804:	23a0      	movs	r3, #160	@ 0xa0
 8000806:	05db      	lsls	r3, r3, #23
 8000808:	6918      	ldr	r0, [r3, #16]
 800080a:	0780      	lsls	r0, r0, #30
 800080c:	0fc0      	lsrs	r0, r0, #31
 800080e:	4770      	bx	lr

08000810 <set_lid_led>:
 8000810:	23a0      	movs	r3, #160	@ 0xa0
 8000812:	2220      	movs	r2, #32
 8000814:	05db      	lsls	r3, r3, #23
 8000816:	2900      	cmp	r1, #0
 8000818:	d001      	beq.n	800081e <set_lid_led+0xe>
 800081a:	619a      	str	r2, [r3, #24]
 800081c:	4770      	bx	lr
 800081e:	629a      	str	r2, [r3, #40]	@ 0x28
 8000820:	e7fc      	b.n	800081c <set_lid_led+0xc>

08000822 <millis>:
 8000822:	4b01      	ldr	r3, [pc, #4]	@ (8000828 <millis+0x6>)
 8000824:	68d8      	ldr	r0, [r3, #12]
 8000826:	4770      	bx	lr
 8000828:	200000e0 	.word	0x200000e0

0800082c <delay_half_period>:
 800082c:	4b0a      	ldr	r3, [pc, #40]	@ (8000858 <delay_half_period+0x2c>)
 800082e:	b570      	push	{r4, r5, r6, lr}
 8000830:	6818      	ldr	r0, [r3, #0]
 8000832:	490a      	ldr	r1, [pc, #40]	@ (800085c <delay_half_period+0x30>)
 8000834:	f004 fac2 	bl	8004dbc <__udivsi3>
 8000838:	2306      	movs	r3, #6
 800083a:	4d09      	ldr	r5, [pc, #36]	@ (8000860 <delay_half_period+0x34>)
 800083c:	4358      	muls	r0, r3
 800083e:	686c      	ldr	r4, [r5, #4]
 8000840:	68aa      	ldr	r2, [r5, #8]
 8000842:	3401      	adds	r4, #1
 8000844:	68ab      	ldr	r3, [r5, #8]
 8000846:	429a      	cmp	r2, r3
 8000848:	d303      	bcc.n	8000852 <delay_half_period+0x26>
 800084a:	1ad3      	subs	r3, r2, r3
 800084c:	4283      	cmp	r3, r0
 800084e:	d3f9      	bcc.n	8000844 <delay_half_period+0x18>
 8000850:	bd70      	pop	{r4, r5, r6, pc}
 8000852:	1ae3      	subs	r3, r4, r3
 8000854:	189b      	adds	r3, r3, r2
 8000856:	e7f9      	b.n	800084c <delay_half_period+0x20>
 8000858:	20000000 	.word	0x20000000
 800085c:	000f4240 	.word	0x000f4240
 8000860:	e000e010 	.word	0xe000e010

08000864 <input>:
 8000864:	4b03      	ldr	r3, [pc, #12]	@ (8000874 <input+0x10>)
 8000866:	691b      	ldr	r3, [r3, #16]
 8000868:	4003      	ands	r3, r0
 800086a:	1e5a      	subs	r2, r3, #1
 800086c:	4193      	sbcs	r3, r2
 800086e:	b2d8      	uxtb	r0, r3
 8000870:	4770      	bx	lr
 8000872:	46c0      	nop			@ (mov r8, r8)
 8000874:	50000400 	.word	0x50000400

08000878 <clock_high>:
 8000878:	b570      	push	{r4, r5, r6, lr}
 800087a:	2580      	movs	r5, #128	@ 0x80
 800087c:	4a0a      	ldr	r2, [pc, #40]	@ (80008a8 <clock_high+0x30>)
 800087e:	4c0b      	ldr	r4, [pc, #44]	@ (80008ac <clock_high+0x34>)
 8000880:	490b      	ldr	r1, [pc, #44]	@ (80008b0 <clock_high+0x38>)
 8000882:	68e6      	ldr	r6, [r4, #12]
 8000884:	6813      	ldr	r3, [r2, #0]
 8000886:	006d      	lsls	r5, r5, #1
 8000888:	400b      	ands	r3, r1
 800088a:	6013      	str	r3, [r2, #0]
 800088c:	0028      	movs	r0, r5
 800088e:	f7ff ffe9 	bl	8000864 <input>
 8000892:	2800      	cmp	r0, #0
 8000894:	d001      	beq.n	800089a <clock_high+0x22>
 8000896:	2000      	movs	r0, #0
 8000898:	bd70      	pop	{r4, r5, r6, pc}
 800089a:	68e3      	ldr	r3, [r4, #12]
 800089c:	1b9b      	subs	r3, r3, r6
 800089e:	2b01      	cmp	r3, #1
 80008a0:	d9f4      	bls.n	800088c <clock_high+0x14>
 80008a2:	2002      	movs	r0, #2
 80008a4:	e7f8      	b.n	8000898 <clock_high+0x20>
 80008a6:	46c0      	nop			@ (mov r8, r8)
 80008a8:	50000400 	.word	0x50000400
 80008ac:	200000e0 	.word	0x200000e0
 80008b0:	fffcffff 	.word	0xfffcffff

080008b4 <start_condition>:
 80008b4:	b570      	push	{r4, r5, r6, lr}
 80008b6:	4c13      	ldr	r4, [pc, #76]	@ (8000904 <start_condition+0x50>)
 80008b8:	4e13      	ldr	r6, [pc, #76]	@ (8000908 <start_condition+0x54>)
 80008ba:	6823      	ldr	r3, [r4, #0]
 80008bc:	4033      	ands	r3, r6
 80008be:	6023      	str	r3, [r4, #0]
 80008c0:	f7ff ffb4 	bl	800082c <delay_half_period>
 80008c4:	f7ff ffd8 	bl	8000878 <clock_high>
 80008c8:	1e05      	subs	r5, r0, #0
 80008ca:	d116      	bne.n	80008fa <start_condition+0x46>
 80008cc:	f7ff ffae 	bl	800082c <delay_half_period>
 80008d0:	2080      	movs	r0, #128	@ 0x80
 80008d2:	0080      	lsls	r0, r0, #2
 80008d4:	f7ff ffc6 	bl	8000864 <input>
 80008d8:	2800      	cmp	r0, #0
 80008da:	d010      	beq.n	80008fe <start_condition+0x4a>
 80008dc:	2380      	movs	r3, #128	@ 0x80
 80008de:	6822      	ldr	r2, [r4, #0]
 80008e0:	02db      	lsls	r3, r3, #11
 80008e2:	4032      	ands	r2, r6
 80008e4:	4313      	orrs	r3, r2
 80008e6:	6023      	str	r3, [r4, #0]
 80008e8:	f7ff ffa0 	bl	800082c <delay_half_period>
 80008ec:	6822      	ldr	r2, [r4, #0]
 80008ee:	4b07      	ldr	r3, [pc, #28]	@ (800090c <start_condition+0x58>)
 80008f0:	401a      	ands	r2, r3
 80008f2:	2380      	movs	r3, #128	@ 0x80
 80008f4:	025b      	lsls	r3, r3, #9
 80008f6:	4313      	orrs	r3, r2
 80008f8:	6023      	str	r3, [r4, #0]
 80008fa:	0028      	movs	r0, r5
 80008fc:	bd70      	pop	{r4, r5, r6, pc}
 80008fe:	2503      	movs	r5, #3
 8000900:	e7fb      	b.n	80008fa <start_condition+0x46>
 8000902:	46c0      	nop			@ (mov r8, r8)
 8000904:	50000400 	.word	0x50000400
 8000908:	fff3ffff 	.word	0xfff3ffff
 800090c:	fffcffff 	.word	0xfffcffff

08000910 <stop_condition>:
 8000910:	b570      	push	{r4, r5, r6, lr}
 8000912:	4c0e      	ldr	r4, [pc, #56]	@ (800094c <stop_condition+0x3c>)
 8000914:	4b0e      	ldr	r3, [pc, #56]	@ (8000950 <stop_condition+0x40>)
 8000916:	6822      	ldr	r2, [r4, #0]
 8000918:	4e0e      	ldr	r6, [pc, #56]	@ (8000954 <stop_condition+0x44>)
 800091a:	401a      	ands	r2, r3
 800091c:	2380      	movs	r3, #128	@ 0x80
 800091e:	025b      	lsls	r3, r3, #9
 8000920:	4313      	orrs	r3, r2
 8000922:	6023      	str	r3, [r4, #0]
 8000924:	2380      	movs	r3, #128	@ 0x80
 8000926:	6822      	ldr	r2, [r4, #0]
 8000928:	02db      	lsls	r3, r3, #11
 800092a:	4032      	ands	r2, r6
 800092c:	4313      	orrs	r3, r2
 800092e:	6023      	str	r3, [r4, #0]
 8000930:	f7ff ff7c 	bl	800082c <delay_half_period>
 8000934:	f7ff ffa0 	bl	8000878 <clock_high>
 8000938:	0005      	movs	r5, r0
 800093a:	f7ff ff77 	bl	800082c <delay_half_period>
 800093e:	6823      	ldr	r3, [r4, #0]
 8000940:	4033      	ands	r3, r6
 8000942:	6023      	str	r3, [r4, #0]
 8000944:	f7ff ff72 	bl	800082c <delay_half_period>
 8000948:	0028      	movs	r0, r5
 800094a:	bd70      	pop	{r4, r5, r6, pc}
 800094c:	50000400 	.word	0x50000400
 8000950:	fffcffff 	.word	0xfffcffff
 8000954:	fff3ffff 	.word	0xfff3ffff

08000958 <clock_bit>:
 8000958:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800095a:	2301      	movs	r3, #1
 800095c:	4c0f      	ldr	r4, [pc, #60]	@ (800099c <clock_bit+0x44>)
 800095e:	000d      	movs	r5, r1
 8000960:	6822      	ldr	r2, [r4, #0]
 8000962:	490f      	ldr	r1, [pc, #60]	@ (80009a0 <clock_bit+0x48>)
 8000964:	4043      	eors	r3, r0
 8000966:	400a      	ands	r2, r1
 8000968:	049b      	lsls	r3, r3, #18
 800096a:	4313      	orrs	r3, r2
 800096c:	6023      	str	r3, [r4, #0]
 800096e:	f7ff ff5d 	bl	800082c <delay_half_period>
 8000972:	f7ff ff81 	bl	8000878 <clock_high>
 8000976:	4f0b      	ldr	r7, [pc, #44]	@ (80009a4 <clock_bit+0x4c>)
 8000978:	1e06      	subs	r6, r0, #0
 800097a:	d007      	beq.n	800098c <clock_bit+0x34>
 800097c:	2380      	movs	r3, #128	@ 0x80
 800097e:	6822      	ldr	r2, [r4, #0]
 8000980:	025b      	lsls	r3, r3, #9
 8000982:	403a      	ands	r2, r7
 8000984:	4313      	orrs	r3, r2
 8000986:	0030      	movs	r0, r6
 8000988:	6023      	str	r3, [r4, #0]
 800098a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 800098c:	f7ff ff4e 	bl	800082c <delay_half_period>
 8000990:	2080      	movs	r0, #128	@ 0x80
 8000992:	0080      	lsls	r0, r0, #2
 8000994:	f7ff ff66 	bl	8000864 <input>
 8000998:	7028      	strb	r0, [r5, #0]
 800099a:	e7ef      	b.n	800097c <clock_bit+0x24>
 800099c:	50000400 	.word	0x50000400
 80009a0:	fff3ffff 	.word	0xfff3ffff
 80009a4:	fffcffff 	.word	0xfffcffff

080009a8 <write_byte>:
 80009a8:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 80009aa:	0007      	movs	r7, r0
 80009ac:	2508      	movs	r5, #8
 80009ae:	2680      	movs	r6, #128	@ 0x80
 80009b0:	0030      	movs	r0, r6
 80009b2:	466b      	mov	r3, sp
 80009b4:	4038      	ands	r0, r7
 80009b6:	1ddc      	adds	r4, r3, #7
 80009b8:	1e43      	subs	r3, r0, #1
 80009ba:	4198      	sbcs	r0, r3
 80009bc:	0021      	movs	r1, r4
 80009be:	b2c0      	uxtb	r0, r0
 80009c0:	f7ff ffca 	bl	8000958 <clock_bit>
 80009c4:	2800      	cmp	r0, #0
 80009c6:	d10a      	bne.n	80009de <write_byte+0x36>
 80009c8:	3d01      	subs	r5, #1
 80009ca:	0876      	lsrs	r6, r6, #1
 80009cc:	2d00      	cmp	r5, #0
 80009ce:	d1ef      	bne.n	80009b0 <write_byte+0x8>
 80009d0:	0021      	movs	r1, r4
 80009d2:	3001      	adds	r0, #1
 80009d4:	f7ff ffc0 	bl	8000958 <clock_bit>
 80009d8:	2800      	cmp	r0, #0
 80009da:	d100      	bne.n	80009de <write_byte+0x36>
 80009dc:	7820      	ldrb	r0, [r4, #0]
 80009de:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}

080009e0 <set_pointer>:
 80009e0:	b570      	push	{r4, r5, r6, lr}
 80009e2:	0005      	movs	r5, r0
 80009e4:	000c      	movs	r4, r1
 80009e6:	f7ff ff65 	bl	80008b4 <start_condition>
 80009ea:	2800      	cmp	r0, #0
 80009ec:	d108      	bne.n	8000a00 <set_pointer+0x20>
 80009ee:	0068      	lsls	r0, r5, #1
 80009f0:	b2c0      	uxtb	r0, r0
 80009f2:	f7ff ffd9 	bl	80009a8 <write_byte>
 80009f6:	2800      	cmp	r0, #0
 80009f8:	d102      	bne.n	8000a00 <set_pointer+0x20>
 80009fa:	0020      	movs	r0, r4
 80009fc:	f7ff ffd4 	bl	80009a8 <write_byte>
 8000a00:	bd70      	pop	{r4, r5, r6, pc}

08000a02 <read_registers>:
 8000a02:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000a04:	000d      	movs	r5, r1
 8000a06:	b085      	sub	sp, #20
 8000a08:	0011      	movs	r1, r2
 8000a0a:	0028      	movs	r0, r5
 8000a0c:	9301      	str	r3, [sp, #4]
 8000a0e:	f7ff ffe7 	bl	80009e0 <set_pointer>
 8000a12:	1e04      	subs	r4, r0, #0
 8000a14:	d10a      	bne.n	8000a2c <read_registers+0x2a>
 8000a16:	f7ff ff4d 	bl	80008b4 <start_condition>
 8000a1a:	1e04      	subs	r4, r0, #0
 8000a1c:	d106      	bne.n	8000a2c <read_registers+0x2a>
 8000a1e:	2001      	movs	r0, #1
 8000a20:	006d      	lsls	r5, r5, #1
 8000a22:	4328      	orrs	r0, r5
 8000a24:	b2c0      	uxtb	r0, r0
 8000a26:	f7ff ffbf 	bl	80009a8 <write_byte>
 8000a2a:	0004      	movs	r4, r0
 8000a2c:	2500      	movs	r5, #0
 8000a2e:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
 8000a30:	42ab      	cmp	r3, r5
 8000a32:	d106      	bne.n	8000a42 <read_registers+0x40>
 8000a34:	f7ff ff6c 	bl	8000910 <stop_condition>
 8000a38:	2c00      	cmp	r4, #0
 8000a3a:	d024      	beq.n	8000a86 <read_registers+0x84>
 8000a3c:	0020      	movs	r0, r4
 8000a3e:	b005      	add	sp, #20
 8000a40:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000a42:	2c00      	cmp	r4, #0
 8000a44:	d1f6      	bne.n	8000a34 <read_registers+0x32>
 8000a46:	2608      	movs	r6, #8
 8000a48:	3501      	adds	r5, #1
 8000a4a:	ab02      	add	r3, sp, #8
 8000a4c:	1ddf      	adds	r7, r3, #7
 8000a4e:	0039      	movs	r1, r7
 8000a50:	2001      	movs	r0, #1
 8000a52:	f7ff ff81 	bl	8000958 <clock_bit>
 8000a56:	2800      	cmp	r0, #0
 8000a58:	d113      	bne.n	8000a82 <read_registers+0x80>
 8000a5a:	783b      	ldrb	r3, [r7, #0]
 8000a5c:	0064      	lsls	r4, r4, #1
 8000a5e:	431c      	orrs	r4, r3
 8000a60:	3e01      	subs	r6, #1
 8000a62:	b2e4      	uxtb	r4, r4
 8000a64:	2e00      	cmp	r6, #0
 8000a66:	d1f0      	bne.n	8000a4a <read_registers+0x48>
 8000a68:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
 8000a6a:	0039      	movs	r1, r7
 8000a6c:	1b58      	subs	r0, r3, r5
 8000a6e:	4243      	negs	r3, r0
 8000a70:	4158      	adcs	r0, r3
 8000a72:	b2c0      	uxtb	r0, r0
 8000a74:	f7ff ff70 	bl	8000958 <clock_bit>
 8000a78:	2800      	cmp	r0, #0
 8000a7a:	d102      	bne.n	8000a82 <read_registers+0x80>
 8000a7c:	9b01      	ldr	r3, [sp, #4]
 8000a7e:	3b01      	subs	r3, #1
 8000a80:	555c      	strb	r4, [r3, r5]
 8000a82:	0004      	movs	r4, r0
 8000a84:	e7d3      	b.n	8000a2e <read_registers+0x2c>
 8000a86:	0004      	movs	r4, r0
 8000a88:	e7d8      	b.n	8000a3c <read_registers+0x3a>

08000a8a <write_register>:
 8000a8a:	b570      	push	{r4, r5, r6, lr}
 8000a8c:	0008      	movs	r0, r1
 8000a8e:	0011      	movs	r1, r2
 8000a90:	001d      	movs	r5, r3
 8000a92:	f7ff ffa5 	bl	80009e0 <set_pointer>
 8000a96:	1e04      	subs	r4, r0, #0
 8000a98:	d103      	bne.n	8000aa2 <write_register+0x18>
 8000a9a:	0028      	movs	r0, r5
 8000a9c:	f7ff ff84 	bl	80009a8 <write_byte>
 8000aa0:	0004      	movs	r4, r0
 8000aa2:	f7ff ff35 	bl	8000910 <stop_condition>
 8000aa6:	2c00      	cmp	r4, #0
 8000aa8:	d100      	bne.n	8000aac <write_register+0x22>
 8000aaa:	0004      	movs	r4, r0
 8000aac:	0020      	movs	r0, r4
 8000aae:	bd70      	pop	{r4, r5, r6, pc}

08000ab0 <now>:
 8000ab0:	b510      	push	{r4, lr}
 8000ab2:	2000      	movs	r0, #0
 8000ab4:	f7ff fb04 	bl	80000c0 <metrics_now_us>
 8000ab8:	bd10      	pop	{r4, pc}

08000aba <rtos_text>:
 8000aba:	4b04      	ldr	r3, [pc, #16]	@ (8000acc <rtos_text+0x12>)
 8000abc:	4804      	ldr	r0, [pc, #16]	@ (8000ad0 <rtos_text+0x16>)
 8000abe:	7c1a      	ldrb	r2, [r3, #16]
 8000ac0:	2a00      	cmp	r2, #0
 8000ac2:	d001      	beq.n	8000ac8 <rtos_text+0xe>
 8000ac4:	695b      	ldr	r3, [r3, #20]
 8000ac6:	6c98      	ldr	r0, [r3, #72]	@ 0x48
 8000ac8:	4770      	bx	lr
 8000aca:	46c0      	nop			@ (mov r8, r8)
 8000acc:	200000e0 	.word	0x200000e0
 8000ad0:	20000840 	.word	0x20000840

08000ad4 <line_send>:
 8000ad4:	b510      	push	{r4, lr}
 8000ad6:	0004      	movs	r4, r0
 8000ad8:	4905      	ldr	r1, [pc, #20]	@ (8000af0 <line_send+0x1c>)
 8000ada:	f7ff fc97 	bl	800040c <text_append>
 8000ade:	4b05      	ldr	r3, [pc, #20]	@ (8000af4 <line_send+0x20>)
 8000ae0:	0021      	movs	r1, r4
 8000ae2:	699b      	ldr	r3, [r3, #24]
 8000ae4:	681b      	ldr	r3, [r3, #0]
 8000ae6:	681b      	ldr	r3, [r3, #0]
 8000ae8:	6b9a      	ldr	r2, [r3, #56]	@ 0x38
 8000aea:	6818      	ldr	r0, [r3, #0]
 8000aec:	4790      	blx	r2
 8000aee:	bd10      	pop	{r4, pc}
 8000af0:	08007cd5 	.word	0x08007cd5
 8000af4:	200000e0 	.word	0x200000e0

08000af8 <runtime>:
 8000af8:	b570      	push	{r4, r5, r6, lr}
 8000afa:	4e0b      	ldr	r6, [pc, #44]	@ (8000b28 <runtime+0x30>)
 8000afc:	00c3      	lsls	r3, r0, #3
 8000afe:	18f3      	adds	r3, r6, r3
 8000b00:	6a1c      	ldr	r4, [r3, #32]
 8000b02:	6a5d      	ldr	r5, [r3, #36]	@ 0x24
 8000b04:	4b09      	ldr	r3, [pc, #36]	@ (8000b2c <runtime+0x34>)
 8000b06:	685b      	ldr	r3, [r3, #4]
 8000b08:	4283      	cmp	r3, r0
 8000b0a:	d10a      	bne.n	8000b22 <runtime+0x2a>
 8000b0c:	6d33      	ldr	r3, [r6, #80]	@ 0x50
 8000b0e:	2b00      	cmp	r3, #0
 8000b10:	d107      	bne.n	8000b22 <runtime+0x2a>
 8000b12:	f7ff ffcd 	bl	8000ab0 <now>
 8000b16:	6db2      	ldr	r2, [r6, #88]	@ 0x58
 8000b18:	6df3      	ldr	r3, [r6, #92]	@ 0x5c
 8000b1a:	1aa4      	subs	r4, r4, r2
 8000b1c:	419d      	sbcs	r5, r3
 8000b1e:	1824      	adds	r4, r4, r0
 8000b20:	414d      	adcs	r5, r1
 8000b22:	0029      	movs	r1, r5
 8000b24:	0020      	movs	r0, r4
 8000b26:	bd70      	pop	{r4, r5, r6, pc}
 8000b28:	200000e0 	.word	0x200000e0
 8000b2c:	20000000 	.word	0x20000000

08000b30 <rtos_irq_enter>:
 8000b30:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8000b32:	4c13      	ldr	r4, [pc, #76]	@ (8000b80 <rtos_irq_enter+0x50>)
 8000b34:	7c23      	ldrb	r3, [r4, #16]
 8000b36:	2b00      	cmp	r3, #0
 8000b38:	d021      	beq.n	8000b7e <rtos_irq_enter+0x4e>
 8000b3a:	f3ef 8510 	mrs	r5, PRIMASK
 8000b3e:	b672      	cpsid	i
 8000b40:	f7ff ffb6 	bl	8000ab0 <now>
 8000b44:	6d23      	ldr	r3, [r4, #80]	@ 0x50
 8000b46:	0006      	movs	r6, r0
 8000b48:	1c5a      	adds	r2, r3, #1
 8000b4a:	000f      	movs	r7, r1
 8000b4c:	6522      	str	r2, [r4, #80]	@ 0x50
 8000b4e:	2b00      	cmp	r3, #0
 8000b50:	d113      	bne.n	8000b7a <rtos_irq_enter+0x4a>
 8000b52:	4b0c      	ldr	r3, [pc, #48]	@ (8000b84 <rtos_irq_enter+0x54>)
 8000b54:	685b      	ldr	r3, [r3, #4]
 8000b56:	2b00      	cmp	r3, #0
 8000b58:	db0d      	blt.n	8000b76 <rtos_irq_enter+0x46>
 8000b5a:	6da0      	ldr	r0, [r4, #88]	@ 0x58
 8000b5c:	6de1      	ldr	r1, [r4, #92]	@ 0x5c
 8000b5e:	00db      	lsls	r3, r3, #3
 8000b60:	18e3      	adds	r3, r4, r3
 8000b62:	469c      	mov	ip, r3
 8000b64:	6a1a      	ldr	r2, [r3, #32]
 8000b66:	6a5b      	ldr	r3, [r3, #36]	@ 0x24
 8000b68:	1a12      	subs	r2, r2, r0
 8000b6a:	418b      	sbcs	r3, r1
 8000b6c:	4661      	mov	r1, ip
 8000b6e:	1992      	adds	r2, r2, r6
 8000b70:	417b      	adcs	r3, r7
 8000b72:	620a      	str	r2, [r1, #32]
 8000b74:	624b      	str	r3, [r1, #36]	@ 0x24
 8000b76:	6626      	str	r6, [r4, #96]	@ 0x60
 8000b78:	6667      	str	r7, [r4, #100]	@ 0x64
 8000b7a:	f385 8810 	msr	PRIMASK, r5
 8000b7e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8000b80:	200000e0 	.word	0x200000e0
 8000b84:	20000000 	.word	0x20000000

08000b88 <receive_irq>:
 8000b88:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8000b8a:	69c6      	ldr	r6, [r0, #28]
 8000b8c:	2320      	movs	r3, #32
 8000b8e:	0037      	movs	r7, r6
 8000b90:	0005      	movs	r5, r0
 8000b92:	2400      	movs	r4, #0
 8000b94:	9101      	str	r1, [sp, #4]
 8000b96:	401f      	ands	r7, r3
 8000b98:	421e      	tst	r6, r3
 8000b9a:	d001      	beq.n	8000ba0 <receive_irq+0x18>
 8000b9c:	6a44      	ldr	r4, [r0, #36]	@ 0x24
 8000b9e:	b2e4      	uxtb	r4, r4
 8000ba0:	f7ff ffc6 	bl	8000b30 <rtos_irq_enter>
 8000ba4:	2208      	movs	r2, #8
 8000ba6:	4216      	tst	r6, r2
 8000ba8:	d004      	beq.n	8000bb4 <receive_irq+0x2c>
 8000baa:	4919      	ldr	r1, [pc, #100]	@ (8000c10 <receive_irq+0x88>)
 8000bac:	69cb      	ldr	r3, [r1, #28]
 8000bae:	3301      	adds	r3, #1
 8000bb0:	61cb      	str	r3, [r1, #28]
 8000bb2:	622a      	str	r2, [r5, #32]
 8000bb4:	2307      	movs	r3, #7
 8000bb6:	421e      	tst	r6, r3
 8000bb8:	d000      	beq.n	8000bbc <receive_irq+0x34>
 8000bba:	622b      	str	r3, [r5, #32]
 8000bbc:	2000      	movs	r0, #0
 8000bbe:	4287      	cmp	r7, r0
 8000bc0:	d016      	beq.n	8000bf0 <receive_irq+0x68>
 8000bc2:	4a14      	ldr	r2, [pc, #80]	@ (8000c14 <receive_irq+0x8c>)
 8000bc4:	4d12      	ldr	r5, [pc, #72]	@ (8000c10 <receive_irq+0x88>)
 8000bc6:	6e93      	ldr	r3, [r2, #104]	@ 0x68
 8000bc8:	3301      	adds	r3, #1
 8000bca:	6693      	str	r3, [r2, #104]	@ 0x68
 8000bcc:	237f      	movs	r3, #127	@ 0x7f
 8000bce:	896e      	ldrh	r6, [r5, #10]
 8000bd0:	3601      	adds	r6, #1
 8000bd2:	401e      	ands	r6, r3
 8000bd4:	892b      	ldrh	r3, [r5, #8]
 8000bd6:	42b3      	cmp	r3, r6
 8000bd8:	d10b      	bne.n	8000bf2 <receive_irq+0x6a>
 8000bda:	69ab      	ldr	r3, [r5, #24]
 8000bdc:	3301      	adds	r3, #1
 8000bde:	61ab      	str	r3, [r5, #24]
 8000be0:	2301      	movs	r3, #1
 8000be2:	0018      	movs	r0, r3
 8000be4:	2c0d      	cmp	r4, #13
 8000be6:	d002      	beq.n	8000bee <receive_irq+0x66>
 8000be8:	3c0a      	subs	r4, #10
 8000bea:	4260      	negs	r0, r4
 8000bec:	4160      	adcs	r0, r4
 8000bee:	4018      	ands	r0, r3
 8000bf0:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8000bf2:	896f      	ldrh	r7, [r5, #10]
 8000bf4:	f7ff fa64 	bl	80000c0 <metrics_now_us>
 8000bf8:	b2bf      	uxth	r7, r7
 8000bfa:	4b07      	ldr	r3, [pc, #28]	@ (8000c18 <receive_irq+0x90>)
 8000bfc:	00ff      	lsls	r7, r7, #3
 8000bfe:	9a01      	ldr	r2, [sp, #4]
 8000c00:	51d8      	str	r0, [r3, r7]
 8000c02:	19db      	adds	r3, r3, r7
 8000c04:	711c      	strb	r4, [r3, #4]
 8000c06:	715a      	strb	r2, [r3, #5]
 8000c08:	f3bf 8f5f 	dmb	sy
 8000c0c:	816e      	strh	r6, [r5, #10]
 8000c0e:	e7e7      	b.n	8000be0 <receive_irq+0x58>
 8000c10:	20000060 	.word	0x20000060
 8000c14:	200000e0 	.word	0x200000e0
 8000c18:	20000440 	.word	0x20000440

08000c1c <rtos_irq_exit>:
 8000c1c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8000c1e:	4c0f      	ldr	r4, [pc, #60]	@ (8000c5c <rtos_irq_exit+0x40>)
 8000c20:	7c23      	ldrb	r3, [r4, #16]
 8000c22:	2b00      	cmp	r3, #0
 8000c24:	d019      	beq.n	8000c5a <rtos_irq_exit+0x3e>
 8000c26:	f3ef 8510 	mrs	r5, PRIMASK
 8000c2a:	b672      	cpsid	i
 8000c2c:	6d23      	ldr	r3, [r4, #80]	@ 0x50
 8000c2e:	3b01      	subs	r3, #1
 8000c30:	6523      	str	r3, [r4, #80]	@ 0x50
 8000c32:	2b00      	cmp	r3, #0
 8000c34:	d10f      	bne.n	8000c56 <rtos_irq_exit+0x3a>
 8000c36:	f7ff ff3b 	bl	8000ab0 <now>
 8000c3a:	6f22      	ldr	r2, [r4, #112]	@ 0x70
 8000c3c:	6f63      	ldr	r3, [r4, #116]	@ 0x74
 8000c3e:	0006      	movs	r6, r0
 8000c40:	000f      	movs	r7, r1
 8000c42:	6e20      	ldr	r0, [r4, #96]	@ 0x60
 8000c44:	6e61      	ldr	r1, [r4, #100]	@ 0x64
 8000c46:	1a12      	subs	r2, r2, r0
 8000c48:	418b      	sbcs	r3, r1
 8000c4a:	1992      	adds	r2, r2, r6
 8000c4c:	417b      	adcs	r3, r7
 8000c4e:	65a6      	str	r6, [r4, #88]	@ 0x58
 8000c50:	65e7      	str	r7, [r4, #92]	@ 0x5c
 8000c52:	6722      	str	r2, [r4, #112]	@ 0x70
 8000c54:	6763      	str	r3, [r4, #116]	@ 0x74
 8000c56:	f385 8810 	msr	PRIMASK, r5
 8000c5a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8000c5c:	200000e0 	.word	0x200000e0

08000c60 <os_stat>:
 8000c60:	b570      	push	{r4, r5, r6, lr}
 8000c62:	0006      	movs	r6, r0
 8000c64:	000d      	movs	r5, r1
 8000c66:	f7ff ff28 	bl	8000aba <rtos_text>
 8000c6a:	0004      	movs	r4, r0
 8000c6c:	4917      	ldr	r1, [pc, #92]	@ (8000ccc <os_stat+0x6c>)
 8000c6e:	f7ff fbdf 	bl	8000430 <text_start>
 8000c72:	0031      	movs	r1, r6
 8000c74:	0020      	movs	r0, r4
 8000c76:	f7ff fbc9 	bl	800040c <text_append>
 8000c7a:	68ae      	ldr	r6, [r5, #8]
 8000c7c:	2300      	movs	r3, #0
 8000c7e:	0032      	movs	r2, r6
 8000c80:	0020      	movs	r0, r4
 8000c82:	4913      	ldr	r1, [pc, #76]	@ (8000cd0 <os_stat+0x70>)
 8000c84:	f7ff fc18 	bl	80004b8 <text_key>
 8000c88:	1e32      	subs	r2, r6, #0
 8000c8a:	d000      	beq.n	8000c8e <os_stat+0x2e>
 8000c8c:	68ea      	ldr	r2, [r5, #12]
 8000c8e:	2300      	movs	r3, #0
 8000c90:	0020      	movs	r0, r4
 8000c92:	4910      	ldr	r1, [pc, #64]	@ (8000cd4 <os_stat+0x74>)
 8000c94:	f7ff fc10 	bl	80004b8 <text_key>
 8000c98:	2200      	movs	r2, #0
 8000c9a:	0013      	movs	r3, r2
 8000c9c:	4296      	cmp	r6, r2
 8000c9e:	d006      	beq.n	8000cae <os_stat+0x4e>
 8000ca0:	6828      	ldr	r0, [r5, #0]
 8000ca2:	6869      	ldr	r1, [r5, #4]
 8000ca4:	0032      	movs	r2, r6
 8000ca6:	f004 f913 	bl	8004ed0 <__aeabi_uldivmod>
 8000caa:	0002      	movs	r2, r0
 8000cac:	000b      	movs	r3, r1
 8000cae:	0020      	movs	r0, r4
 8000cb0:	4909      	ldr	r1, [pc, #36]	@ (8000cd8 <os_stat+0x78>)
 8000cb2:	f7ff fc01 	bl	80004b8 <text_key>
 8000cb6:	692a      	ldr	r2, [r5, #16]
 8000cb8:	2300      	movs	r3, #0
 8000cba:	0020      	movs	r0, r4
 8000cbc:	4907      	ldr	r1, [pc, #28]	@ (8000cdc <os_stat+0x7c>)
 8000cbe:	f7ff fbfb 	bl	80004b8 <text_key>
 8000cc2:	0020      	movs	r0, r4
 8000cc4:	f7ff ff06 	bl	8000ad4 <line_send>
 8000cc8:	bd70      	pop	{r4, r5, r6, pc}
 8000cca:	46c0      	nop			@ (mov r8, r8)
 8000ccc:	08007742 	.word	0x08007742
 8000cd0:	08007750 	.word	0x08007750
 8000cd4:	08007754 	.word	0x08007754
 8000cd8:	0800775d 	.word	0x0800775d
 8000cdc:	08007766 	.word	0x08007766

08000ce0 <HAL_InitTick>:
 8000ce0:	21fa      	movs	r1, #250	@ 0xfa
 8000ce2:	b570      	push	{r4, r5, r6, lr}
 8000ce4:	4d12      	ldr	r5, [pc, #72]	@ (8000d30 <HAL_InitTick+0x50>)
 8000ce6:	0004      	movs	r4, r0
 8000ce8:	0089      	lsls	r1, r1, #2
 8000cea:	6828      	ldr	r0, [r5, #0]
 8000cec:	f004 f866 	bl	8004dbc <__udivsi3>
 8000cf0:	2380      	movs	r3, #128	@ 0x80
 8000cf2:	3801      	subs	r0, #1
 8000cf4:	045b      	lsls	r3, r3, #17
 8000cf6:	4298      	cmp	r0, r3
 8000cf8:	d301      	bcc.n	8000cfe <HAL_InitTick+0x1e>
 8000cfa:	2001      	movs	r0, #1
 8000cfc:	bd70      	pop	{r4, r5, r6, pc}
 8000cfe:	490d      	ldr	r1, [pc, #52]	@ (8000d34 <HAL_InitTick+0x54>)
 8000d00:	4a0d      	ldr	r2, [pc, #52]	@ (8000d38 <HAL_InitTick+0x58>)
 8000d02:	6048      	str	r0, [r1, #4]
 8000d04:	20c0      	movs	r0, #192	@ 0xc0
 8000d06:	6a13      	ldr	r3, [r2, #32]
 8000d08:	0600      	lsls	r0, r0, #24
 8000d0a:	021b      	lsls	r3, r3, #8
 8000d0c:	0a1b      	lsrs	r3, r3, #8
 8000d0e:	4303      	orrs	r3, r0
 8000d10:	6213      	str	r3, [r2, #32]
 8000d12:	2000      	movs	r0, #0
 8000d14:	2307      	movs	r3, #7
 8000d16:	6088      	str	r0, [r1, #8]
 8000d18:	600b      	str	r3, [r1, #0]
 8000d1a:	2c03      	cmp	r4, #3
 8000d1c:	d8ed      	bhi.n	8000cfa <HAL_InitTick+0x1a>
 8000d1e:	6a13      	ldr	r3, [r2, #32]
 8000d20:	07a1      	lsls	r1, r4, #30
 8000d22:	021b      	lsls	r3, r3, #8
 8000d24:	0a1b      	lsrs	r3, r3, #8
 8000d26:	430b      	orrs	r3, r1
 8000d28:	6213      	str	r3, [r2, #32]
 8000d2a:	60ac      	str	r4, [r5, #8]
 8000d2c:	e7e6      	b.n	8000cfc <HAL_InitTick+0x1c>
 8000d2e:	46c0      	nop			@ (mov r8, r8)
 8000d30:	20000000 	.word	0x20000000
 8000d34:	e000e010 	.word	0xe000e010
 8000d38:	e000ed00 	.word	0xe000ed00

08000d3c <HAL_GPIO_Init>:
 8000d3c:	2300      	movs	r3, #0
 8000d3e:	469c      	mov	ip, r3
 8000d40:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000d42:	b085      	sub	sp, #20
 8000d44:	680b      	ldr	r3, [r1, #0]
 8000d46:	4664      	mov	r4, ip
 8000d48:	001a      	movs	r2, r3
 8000d4a:	40e2      	lsrs	r2, r4
 8000d4c:	d101      	bne.n	8000d52 <HAL_GPIO_Init+0x16>
 8000d4e:	b005      	add	sp, #20
 8000d50:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000d52:	4662      	mov	r2, ip
 8000d54:	2601      	movs	r6, #1
 8000d56:	4096      	lsls	r6, r2
 8000d58:	001a      	movs	r2, r3
 8000d5a:	4032      	ands	r2, r6
 8000d5c:	9201      	str	r2, [sp, #4]
 8000d5e:	4233      	tst	r3, r6
 8000d60:	d100      	bne.n	8000d64 <HAL_GPIO_Init+0x28>
 8000d62:	e084      	b.n	8000e6e <HAL_GPIO_Init+0x132>
 8000d64:	684f      	ldr	r7, [r1, #4]
 8000d66:	2310      	movs	r3, #16
 8000d68:	003d      	movs	r5, r7
 8000d6a:	439d      	bics	r5, r3
 8000d6c:	9503      	str	r5, [sp, #12]
 8000d6e:	2d02      	cmp	r5, #2
 8000d70:	d114      	bne.n	8000d9c <HAL_GPIO_Init+0x60>
 8000d72:	4663      	mov	r3, ip
 8000d74:	08da      	lsrs	r2, r3, #3
 8000d76:	0092      	lsls	r2, r2, #2
 8000d78:	1882      	adds	r2, r0, r2
 8000d7a:	6a13      	ldr	r3, [r2, #32]
 8000d7c:	2407      	movs	r4, #7
 8000d7e:	001d      	movs	r5, r3
 8000d80:	4663      	mov	r3, ip
 8000d82:	401c      	ands	r4, r3
 8000d84:	230f      	movs	r3, #15
 8000d86:	00a4      	lsls	r4, r4, #2
 8000d88:	40a3      	lsls	r3, r4
 8000d8a:	439d      	bics	r5, r3
 8000d8c:	9502      	str	r5, [sp, #8]
 8000d8e:	250f      	movs	r5, #15
 8000d90:	690b      	ldr	r3, [r1, #16]
 8000d92:	402b      	ands	r3, r5
 8000d94:	40a3      	lsls	r3, r4
 8000d96:	9c02      	ldr	r4, [sp, #8]
 8000d98:	4323      	orrs	r3, r4
 8000d9a:	6213      	str	r3, [r2, #32]
 8000d9c:	4663      	mov	r3, ip
 8000d9e:	005a      	lsls	r2, r3, #1
 8000da0:	2303      	movs	r3, #3
 8000da2:	4093      	lsls	r3, r2
 8000da4:	6804      	ldr	r4, [r0, #0]
 8000da6:	43dd      	mvns	r5, r3
 8000da8:	439c      	bics	r4, r3
 8000daa:	2303      	movs	r3, #3
 8000dac:	403b      	ands	r3, r7
 8000dae:	4093      	lsls	r3, r2
 8000db0:	9502      	str	r5, [sp, #8]
 8000db2:	9d03      	ldr	r5, [sp, #12]
 8000db4:	4323      	orrs	r3, r4
 8000db6:	3d01      	subs	r5, #1
 8000db8:	6003      	str	r3, [r0, #0]
 8000dba:	2d01      	cmp	r5, #1
 8000dbc:	d95a      	bls.n	8000e74 <HAL_GPIO_Init+0x138>
 8000dbe:	2f03      	cmp	r7, #3
 8000dc0:	d055      	beq.n	8000e6e <HAL_GPIO_Init+0x132>
 8000dc2:	68c4      	ldr	r4, [r0, #12]
 8000dc4:	9b02      	ldr	r3, [sp, #8]
 8000dc6:	401c      	ands	r4, r3
 8000dc8:	688b      	ldr	r3, [r1, #8]
 8000dca:	4093      	lsls	r3, r2
 8000dcc:	4323      	orrs	r3, r4
 8000dce:	60c3      	str	r3, [r0, #12]
 8000dd0:	2380      	movs	r3, #128	@ 0x80
 8000dd2:	055b      	lsls	r3, r3, #21
 8000dd4:	421f      	tst	r7, r3
 8000dd6:	d04a      	beq.n	8000e6e <HAL_GPIO_Init+0x132>
 8000dd8:	4663      	mov	r3, ip
 8000dda:	089a      	lsrs	r2, r3, #2
 8000ddc:	4b2d      	ldr	r3, [pc, #180]	@ (8000e94 <HAL_GPIO_Init+0x158>)
 8000dde:	0092      	lsls	r2, r2, #2
 8000de0:	18d2      	adds	r2, r2, r3
 8000de2:	2403      	movs	r4, #3
 8000de4:	4663      	mov	r3, ip
 8000de6:	401c      	ands	r4, r3
 8000de8:	230f      	movs	r3, #15
 8000dea:	00e4      	lsls	r4, r4, #3
 8000dec:	40a3      	lsls	r3, r4
 8000dee:	26a0      	movs	r6, #160	@ 0xa0
 8000df0:	6e15      	ldr	r5, [r2, #96]	@ 0x60
 8000df2:	05f6      	lsls	r6, r6, #23
 8000df4:	439d      	bics	r5, r3
 8000df6:	2300      	movs	r3, #0
 8000df8:	42b0      	cmp	r0, r6
 8000dfa:	d010      	beq.n	8000e1e <HAL_GPIO_Init+0xe2>
 8000dfc:	4e26      	ldr	r6, [pc, #152]	@ (8000e98 <HAL_GPIO_Init+0x15c>)
 8000dfe:	3301      	adds	r3, #1
 8000e00:	42b0      	cmp	r0, r6
 8000e02:	d00c      	beq.n	8000e1e <HAL_GPIO_Init+0xe2>
 8000e04:	4e25      	ldr	r6, [pc, #148]	@ (8000e9c <HAL_GPIO_Init+0x160>)
 8000e06:	3301      	adds	r3, #1
 8000e08:	42b0      	cmp	r0, r6
 8000e0a:	d008      	beq.n	8000e1e <HAL_GPIO_Init+0xe2>
 8000e0c:	4e24      	ldr	r6, [pc, #144]	@ (8000ea0 <HAL_GPIO_Init+0x164>)
 8000e0e:	3301      	adds	r3, #1
 8000e10:	42b0      	cmp	r0, r6
 8000e12:	d004      	beq.n	8000e1e <HAL_GPIO_Init+0xe2>
 8000e14:	4b23      	ldr	r3, [pc, #140]	@ (8000ea4 <HAL_GPIO_Init+0x168>)
 8000e16:	18c3      	adds	r3, r0, r3
 8000e18:	1e5e      	subs	r6, r3, #1
 8000e1a:	41b3      	sbcs	r3, r6
 8000e1c:	3305      	adds	r3, #5
 8000e1e:	40a3      	lsls	r3, r4
 8000e20:	432b      	orrs	r3, r5
 8000e22:	6613      	str	r3, [r2, #96]	@ 0x60
 8000e24:	4b20      	ldr	r3, [pc, #128]	@ (8000ea8 <HAL_GPIO_Init+0x16c>)
 8000e26:	9a01      	ldr	r2, [sp, #4]
 8000e28:	6fdd      	ldr	r5, [r3, #124]	@ 0x7c
 8000e2a:	9c01      	ldr	r4, [sp, #4]
 8000e2c:	43d2      	mvns	r2, r2
 8000e2e:	432c      	orrs	r4, r5
 8000e30:	03fe      	lsls	r6, r7, #15
 8000e32:	d401      	bmi.n	8000e38 <HAL_GPIO_Init+0xfc>
 8000e34:	002c      	movs	r4, r5
 8000e36:	4014      	ands	r4, r2
 8000e38:	67dc      	str	r4, [r3, #124]	@ 0x7c
 8000e3a:	4c1c      	ldr	r4, [pc, #112]	@ (8000eac <HAL_GPIO_Init+0x170>)
 8000e3c:	9d01      	ldr	r5, [sp, #4]
 8000e3e:	6fe3      	ldr	r3, [r4, #124]	@ 0x7c
 8000e40:	431d      	orrs	r5, r3
 8000e42:	03be      	lsls	r6, r7, #14
 8000e44:	d401      	bmi.n	8000e4a <HAL_GPIO_Init+0x10e>
 8000e46:	4013      	ands	r3, r2
 8000e48:	001d      	movs	r5, r3
 8000e4a:	4b12      	ldr	r3, [pc, #72]	@ (8000e94 <HAL_GPIO_Init+0x158>)
 8000e4c:	67e5      	str	r5, [r4, #124]	@ 0x7c
 8000e4e:	681d      	ldr	r5, [r3, #0]
 8000e50:	9c01      	ldr	r4, [sp, #4]
 8000e52:	432c      	orrs	r4, r5
 8000e54:	02fe      	lsls	r6, r7, #11
 8000e56:	d401      	bmi.n	8000e5c <HAL_GPIO_Init+0x120>
 8000e58:	002c      	movs	r4, r5
 8000e5a:	4014      	ands	r4, r2
 8000e5c:	601c      	str	r4, [r3, #0]
 8000e5e:	685c      	ldr	r4, [r3, #4]
 8000e60:	9d01      	ldr	r5, [sp, #4]
 8000e62:	4325      	orrs	r5, r4
 8000e64:	02bf      	lsls	r7, r7, #10
 8000e66:	d401      	bmi.n	8000e6c <HAL_GPIO_Init+0x130>
 8000e68:	4014      	ands	r4, r2
 8000e6a:	0025      	movs	r5, r4
 8000e6c:	605d      	str	r5, [r3, #4]
 8000e6e:	2301      	movs	r3, #1
 8000e70:	449c      	add	ip, r3
 8000e72:	e767      	b.n	8000d44 <HAL_GPIO_Init+0x8>
 8000e74:	6884      	ldr	r4, [r0, #8]
 8000e76:	9b02      	ldr	r3, [sp, #8]
 8000e78:	4665      	mov	r5, ip
 8000e7a:	401c      	ands	r4, r3
 8000e7c:	68cb      	ldr	r3, [r1, #12]
 8000e7e:	4093      	lsls	r3, r2
 8000e80:	4323      	orrs	r3, r4
 8000e82:	6083      	str	r3, [r0, #8]
 8000e84:	093b      	lsrs	r3, r7, #4
 8000e86:	40ab      	lsls	r3, r5
 8000e88:	6844      	ldr	r4, [r0, #4]
 8000e8a:	43b4      	bics	r4, r6
 8000e8c:	4323      	orrs	r3, r4
 8000e8e:	6043      	str	r3, [r0, #4]
 8000e90:	e797      	b.n	8000dc2 <HAL_GPIO_Init+0x86>
 8000e92:	46c0      	nop			@ (mov r8, r8)
 8000e94:	40021800 	.word	0x40021800
 8000e98:	50000400 	.word	0x50000400
 8000e9c:	50000800 	.word	0x50000800
 8000ea0:	50000c00 	.word	0x50000c00
 8000ea4:	afffec00 	.word	0xafffec00
 8000ea8:	40021804 	.word	0x40021804
 8000eac:	40021808 	.word	0x40021808

08000eb0 <start_gpio_i2c>:
 8000eb0:	2102      	movs	r1, #2
 8000eb2:	b5f0      	push	{r4, r5, r6, r7, lr}
 8000eb4:	4b28      	ldr	r3, [pc, #160]	@ (8000f58 <start_gpio_i2c+0xa8>)
 8000eb6:	b087      	sub	sp, #28
 8000eb8:	6b5a      	ldr	r2, [r3, #52]	@ 0x34
 8000eba:	24c0      	movs	r4, #192	@ 0xc0
 8000ebc:	430a      	orrs	r2, r1
 8000ebe:	635a      	str	r2, [r3, #52]	@ 0x34
 8000ec0:	6b5b      	ldr	r3, [r3, #52]	@ 0x34
 8000ec2:	2210      	movs	r2, #16
 8000ec4:	400b      	ands	r3, r1
 8000ec6:	9300      	str	r3, [sp, #0]
 8000ec8:	2100      	movs	r1, #0
 8000eca:	a802      	add	r0, sp, #8
 8000ecc:	9b00      	ldr	r3, [sp, #0]
 8000ece:	f006 fac3 	bl	8007458 <memset>
 8000ed2:	2301      	movs	r3, #1
 8000ed4:	4d21      	ldr	r5, [pc, #132]	@ (8000f5c <start_gpio_i2c+0xac>)
 8000ed6:	00a4      	lsls	r4, r4, #2
 8000ed8:	0028      	movs	r0, r5
 8000eda:	a901      	add	r1, sp, #4
 8000edc:	9401      	str	r4, [sp, #4]
 8000ede:	9303      	str	r3, [sp, #12]
 8000ee0:	f7ff ff2c 	bl	8000d3c <HAL_GPIO_Init>
 8000ee4:	62ac      	str	r4, [r5, #40]	@ 0x28
 8000ee6:	686b      	ldr	r3, [r5, #4]
 8000ee8:	4a1d      	ldr	r2, [pc, #116]	@ (8000f60 <start_gpio_i2c+0xb0>)
 8000eea:	4013      	ands	r3, r2
 8000eec:	606b      	str	r3, [r5, #4]
 8000eee:	f7ff fcc3 	bl	8000878 <clock_high>
 8000ef2:	1e04      	subs	r4, r0, #0
 8000ef4:	d12b      	bne.n	8000f4e <start_gpio_i2c+0x9e>
 8000ef6:	f7ff fc99 	bl	800082c <delay_half_period>
 8000efa:	2080      	movs	r0, #128	@ 0x80
 8000efc:	0080      	lsls	r0, r0, #2
 8000efe:	f7ff fcb1 	bl	8000864 <input>
 8000f02:	2609      	movs	r6, #9
 8000f04:	2800      	cmp	r0, #0
 8000f06:	d122      	bne.n	8000f4e <start_gpio_i2c+0x9e>
 8000f08:	2780      	movs	r7, #128	@ 0x80
 8000f0a:	027f      	lsls	r7, r7, #9
 8000f0c:	2080      	movs	r0, #128	@ 0x80
 8000f0e:	0080      	lsls	r0, r0, #2
 8000f10:	f7ff fca8 	bl	8000864 <input>
 8000f14:	2800      	cmp	r0, #0
 8000f16:	d10f      	bne.n	8000f38 <start_gpio_i2c+0x88>
 8000f18:	682b      	ldr	r3, [r5, #0]
 8000f1a:	4a12      	ldr	r2, [pc, #72]	@ (8000f64 <start_gpio_i2c+0xb4>)
 8000f1c:	4013      	ands	r3, r2
 8000f1e:	433b      	orrs	r3, r7
 8000f20:	602b      	str	r3, [r5, #0]
 8000f22:	f7ff fc83 	bl	800082c <delay_half_period>
 8000f26:	f7ff fca7 	bl	8000878 <clock_high>
 8000f2a:	2800      	cmp	r0, #0
 8000f2c:	d112      	bne.n	8000f54 <start_gpio_i2c+0xa4>
 8000f2e:	3e01      	subs	r6, #1
 8000f30:	f7ff fc7c 	bl	800082c <delay_half_period>
 8000f34:	2e00      	cmp	r6, #0
 8000f36:	d1e9      	bne.n	8000f0c <start_gpio_i2c+0x5c>
 8000f38:	f7ff fcea 	bl	8000910 <stop_condition>
 8000f3c:	2800      	cmp	r0, #0
 8000f3e:	d109      	bne.n	8000f54 <start_gpio_i2c+0xa4>
 8000f40:	2080      	movs	r0, #128	@ 0x80
 8000f42:	0080      	lsls	r0, r0, #2
 8000f44:	f7ff fc8e 	bl	8000864 <input>
 8000f48:	2800      	cmp	r0, #0
 8000f4a:	d100      	bne.n	8000f4e <start_gpio_i2c+0x9e>
 8000f4c:	2403      	movs	r4, #3
 8000f4e:	0020      	movs	r0, r4
 8000f50:	b007      	add	sp, #28
 8000f52:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8000f54:	0004      	movs	r4, r0
 8000f56:	e7fa      	b.n	8000f4e <start_gpio_i2c+0x9e>
 8000f58:	40021000 	.word	0x40021000
 8000f5c:	50000400 	.word	0x50000400
 8000f60:	fffffcff 	.word	0xfffffcff
 8000f64:	fffcffff 	.word	0xfffcffff

08000f68 <HAL_RCC_GetSysClockFreq>:
 8000f68:	2238      	movs	r2, #56	@ 0x38
 8000f6a:	4b0f      	ldr	r3, [pc, #60]	@ (8000fa8 <HAL_RCC_GetSysClockFreq+0x40>)
 8000f6c:	6899      	ldr	r1, [r3, #8]
 8000f6e:	4211      	tst	r1, r2
 8000f70:	d105      	bne.n	8000f7e <HAL_RCC_GetSysClockFreq+0x16>
 8000f72:	681b      	ldr	r3, [r3, #0]
 8000f74:	480d      	ldr	r0, [pc, #52]	@ (8000fac <HAL_RCC_GetSysClockFreq+0x44>)
 8000f76:	049b      	lsls	r3, r3, #18
 8000f78:	0f5b      	lsrs	r3, r3, #29
 8000f7a:	40d8      	lsrs	r0, r3
 8000f7c:	4770      	bx	lr
 8000f7e:	6899      	ldr	r1, [r3, #8]
 8000f80:	4011      	ands	r1, r2
 8000f82:	2908      	cmp	r1, #8
 8000f84:	d00b      	beq.n	8000f9e <HAL_RCC_GetSysClockFreq+0x36>
 8000f86:	6899      	ldr	r1, [r3, #8]
 8000f88:	4011      	ands	r1, r2
 8000f8a:	2920      	cmp	r1, #32
 8000f8c:	d009      	beq.n	8000fa2 <HAL_RCC_GetSysClockFreq+0x3a>
 8000f8e:	689b      	ldr	r3, [r3, #8]
 8000f90:	2000      	movs	r0, #0
 8000f92:	4013      	ands	r3, r2
 8000f94:	2b18      	cmp	r3, #24
 8000f96:	d1f1      	bne.n	8000f7c <HAL_RCC_GetSysClockFreq+0x14>
 8000f98:	20fa      	movs	r0, #250	@ 0xfa
 8000f9a:	01c0      	lsls	r0, r0, #7
 8000f9c:	e7ee      	b.n	8000f7c <HAL_RCC_GetSysClockFreq+0x14>
 8000f9e:	4804      	ldr	r0, [pc, #16]	@ (8000fb0 <HAL_RCC_GetSysClockFreq+0x48>)
 8000fa0:	e7ec      	b.n	8000f7c <HAL_RCC_GetSysClockFreq+0x14>
 8000fa2:	2080      	movs	r0, #128	@ 0x80
 8000fa4:	0200      	lsls	r0, r0, #8
 8000fa6:	e7e9      	b.n	8000f7c <HAL_RCC_GetSysClockFreq+0x14>
 8000fa8:	40021000 	.word	0x40021000
 8000fac:	02dc6c00 	.word	0x02dc6c00
 8000fb0:	016e3600 	.word	0x016e3600

08000fb4 <HAL_RCC_GetPCLK1Freq>:
 8000fb4:	b510      	push	{r4, lr}
 8000fb6:	f7ff ffd7 	bl	8000f68 <HAL_RCC_GetSysClockFreq>
 8000fba:	211f      	movs	r1, #31
 8000fbc:	4c0a      	ldr	r4, [pc, #40]	@ (8000fe8 <HAL_RCC_GetPCLK1Freq+0x34>)
 8000fbe:	4a0b      	ldr	r2, [pc, #44]	@ (8000fec <HAL_RCC_GetPCLK1Freq+0x38>)
 8000fc0:	68a3      	ldr	r3, [r4, #8]
 8000fc2:	051b      	lsls	r3, r3, #20
 8000fc4:	0f1b      	lsrs	r3, r3, #28
 8000fc6:	009b      	lsls	r3, r3, #2
 8000fc8:	18d3      	adds	r3, r2, r3
 8000fca:	6bdb      	ldr	r3, [r3, #60]	@ 0x3c
 8000fcc:	400b      	ands	r3, r1
 8000fce:	40d8      	lsrs	r0, r3
 8000fd0:	4b07      	ldr	r3, [pc, #28]	@ (8000ff0 <HAL_RCC_GetPCLK1Freq+0x3c>)
 8000fd2:	6018      	str	r0, [r3, #0]
 8000fd4:	68a3      	ldr	r3, [r4, #8]
 8000fd6:	045b      	lsls	r3, r3, #17
 8000fd8:	0f5b      	lsrs	r3, r3, #29
 8000fda:	009b      	lsls	r3, r3, #2
 8000fdc:	18d2      	adds	r2, r2, r3
 8000fde:	6fd3      	ldr	r3, [r2, #124]	@ 0x7c
 8000fe0:	400b      	ands	r3, r1
 8000fe2:	40d8      	lsrs	r0, r3
 8000fe4:	bd10      	pop	{r4, pc}
 8000fe6:	46c0      	nop			@ (mov r8, r8)
 8000fe8:	40021000 	.word	0x40021000
 8000fec:	080074d0 	.word	0x080074d0
 8000ff0:	20000000 	.word	0x20000000

08000ff4 <vTaskSuspendAll>:
 8000ff4:	4a02      	ldr	r2, [pc, #8]	@ (8001000 <vTaskSuspendAll+0xc>)
 8000ff6:	6f93      	ldr	r3, [r2, #120]	@ 0x78
 8000ff8:	3301      	adds	r3, #1
 8000ffa:	6793      	str	r3, [r2, #120]	@ 0x78
 8000ffc:	4770      	bx	lr
 8000ffe:	46c0      	nop			@ (mov r8, r8)
 8001000:	200000e0 	.word	0x200000e0

08001004 <prvResetNextTaskUnblockTime>:
 8001004:	4a06      	ldr	r2, [pc, #24]	@ (8001020 <prvResetNextTaskUnblockTime+0x1c>)
 8001006:	6fd3      	ldr	r3, [r2, #124]	@ 0x7c
 8001008:	6819      	ldr	r1, [r3, #0]
 800100a:	4b06      	ldr	r3, [pc, #24]	@ (8001024 <prvResetNextTaskUnblockTime+0x20>)
 800100c:	2900      	cmp	r1, #0
 800100e:	d103      	bne.n	8001018 <prvResetNextTaskUnblockTime+0x14>
 8001010:	2201      	movs	r2, #1
 8001012:	4252      	negs	r2, r2
 8001014:	601a      	str	r2, [r3, #0]
 8001016:	4770      	bx	lr
 8001018:	6fd2      	ldr	r2, [r2, #124]	@ 0x7c
 800101a:	68d2      	ldr	r2, [r2, #12]
 800101c:	6812      	ldr	r2, [r2, #0]
 800101e:	e7f9      	b.n	8001014 <prvResetNextTaskUnblockTime+0x10>
 8001020:	200000e0 	.word	0x200000e0
 8001024:	20000160 	.word	0x20000160

08001028 <vListInsert>:
 8001028:	0002      	movs	r2, r0
 800102a:	b530      	push	{r4, r5, lr}
 800102c:	680c      	ldr	r4, [r1, #0]
 800102e:	3208      	adds	r2, #8
 8001030:	1c63      	adds	r3, r4, #1
 8001032:	d10a      	bne.n	800104a <vListInsert+0x22>
 8001034:	6903      	ldr	r3, [r0, #16]
 8001036:	685a      	ldr	r2, [r3, #4]
 8001038:	604a      	str	r2, [r1, #4]
 800103a:	6091      	str	r1, [r2, #8]
 800103c:	608b      	str	r3, [r1, #8]
 800103e:	6059      	str	r1, [r3, #4]
 8001040:	6803      	ldr	r3, [r0, #0]
 8001042:	6108      	str	r0, [r1, #16]
 8001044:	3301      	adds	r3, #1
 8001046:	6003      	str	r3, [r0, #0]
 8001048:	bd30      	pop	{r4, r5, pc}
 800104a:	0013      	movs	r3, r2
 800104c:	6852      	ldr	r2, [r2, #4]
 800104e:	6815      	ldr	r5, [r2, #0]
 8001050:	42a5      	cmp	r5, r4
 8001052:	d9fa      	bls.n	800104a <vListInsert+0x22>
 8001054:	e7ef      	b.n	8001036 <vListInsert+0xe>

08001056 <prvAddCurrentTaskToDelayedList>:
 8001056:	b5f0      	push	{r4, r5, r6, r7, lr}
 8001058:	4b29      	ldr	r3, [pc, #164]	@ (8001100 <prvAddCurrentTaskToDelayedList+0xaa>)
 800105a:	4a2a      	ldr	r2, [pc, #168]	@ (8001104 <prvAddCurrentTaskToDelayedList+0xae>)
 800105c:	b085      	sub	sp, #20
 800105e:	685e      	ldr	r6, [r3, #4]
 8001060:	9103      	str	r1, [sp, #12]
 8001062:	6fd1      	ldr	r1, [r2, #124]	@ 0x7c
 8001064:	9101      	str	r1, [sp, #4]
 8001066:	6899      	ldr	r1, [r3, #8]
 8001068:	9102      	str	r1, [sp, #8]
 800106a:	6951      	ldr	r1, [r2, #20]
 800106c:	694c      	ldr	r4, [r1, #20]
 800106e:	688f      	ldr	r7, [r1, #8]
 8001070:	68cd      	ldr	r5, [r1, #12]
 8001072:	60bd      	str	r5, [r7, #8]
 8001074:	606f      	str	r7, [r5, #4]
 8001076:	6867      	ldr	r7, [r4, #4]
 8001078:	46bc      	mov	ip, r7
 800107a:	1d0f      	adds	r7, r1, #4
 800107c:	45bc      	cmp	ip, r7
 800107e:	d100      	bne.n	8001082 <prvAddCurrentTaskToDelayedList+0x2c>
 8001080:	6065      	str	r5, [r4, #4]
 8001082:	2500      	movs	r5, #0
 8001084:	614d      	str	r5, [r1, #20]
 8001086:	6821      	ldr	r1, [r4, #0]
 8001088:	3901      	subs	r1, #1
 800108a:	6021      	str	r1, [r4, #0]
 800108c:	42a9      	cmp	r1, r5
 800108e:	d107      	bne.n	80010a0 <prvAddCurrentTaskToDelayedList+0x4a>
 8001090:	491c      	ldr	r1, [pc, #112]	@ (8001104 <prvAddCurrentTaskToDelayedList+0xae>)
 8001092:	694c      	ldr	r4, [r1, #20]
 8001094:	68d9      	ldr	r1, [r3, #12]
 8001096:	6ae5      	ldr	r5, [r4, #44]	@ 0x2c
 8001098:	2401      	movs	r4, #1
 800109a:	40ac      	lsls	r4, r5
 800109c:	43a1      	bics	r1, r4
 800109e:	60d9      	str	r1, [r3, #12]
 80010a0:	1c41      	adds	r1, r0, #1
 80010a2:	d117      	bne.n	80010d4 <prvAddCurrentTaskToDelayedList+0x7e>
 80010a4:	9903      	ldr	r1, [sp, #12]
 80010a6:	2900      	cmp	r1, #0
 80010a8:	d014      	beq.n	80010d4 <prvAddCurrentTaskToDelayedList+0x7e>
 80010aa:	6950      	ldr	r0, [r2, #20]
 80010ac:	6959      	ldr	r1, [r3, #20]
 80010ae:	688c      	ldr	r4, [r1, #8]
 80010b0:	6081      	str	r1, [r0, #8]
 80010b2:	6950      	ldr	r0, [r2, #20]
 80010b4:	60c4      	str	r4, [r0, #12]
 80010b6:	6950      	ldr	r0, [r2, #20]
 80010b8:	3004      	adds	r0, #4
 80010ba:	6060      	str	r0, [r4, #4]
 80010bc:	6950      	ldr	r0, [r2, #20]
 80010be:	6952      	ldr	r2, [r2, #20]
 80010c0:	3004      	adds	r0, #4
 80010c2:	6088      	str	r0, [r1, #8]
 80010c4:	0019      	movs	r1, r3
 80010c6:	3110      	adds	r1, #16
 80010c8:	6151      	str	r1, [r2, #20]
 80010ca:	691a      	ldr	r2, [r3, #16]
 80010cc:	3201      	adds	r2, #1
 80010ce:	611a      	str	r2, [r3, #16]
 80010d0:	b005      	add	sp, #20
 80010d2:	bdf0      	pop	{r4, r5, r6, r7, pc}
 80010d4:	4b0b      	ldr	r3, [pc, #44]	@ (8001104 <prvAddCurrentTaskToDelayedList+0xae>)
 80010d6:	1834      	adds	r4, r6, r0
 80010d8:	695a      	ldr	r2, [r3, #20]
 80010da:	6959      	ldr	r1, [r3, #20]
 80010dc:	6054      	str	r4, [r2, #4]
 80010de:	3104      	adds	r1, #4
 80010e0:	42a6      	cmp	r6, r4
 80010e2:	d903      	bls.n	80010ec <prvAddCurrentTaskToDelayedList+0x96>
 80010e4:	9802      	ldr	r0, [sp, #8]
 80010e6:	f7ff ff9f 	bl	8001028 <vListInsert>
 80010ea:	e7f1      	b.n	80010d0 <prvAddCurrentTaskToDelayedList+0x7a>
 80010ec:	9801      	ldr	r0, [sp, #4]
 80010ee:	f7ff ff9b 	bl	8001028 <vListInsert>
 80010f2:	4b03      	ldr	r3, [pc, #12]	@ (8001100 <prvAddCurrentTaskToDelayedList+0xaa>)
 80010f4:	681a      	ldr	r2, [r3, #0]
 80010f6:	42a2      	cmp	r2, r4
 80010f8:	d9ea      	bls.n	80010d0 <prvAddCurrentTaskToDelayedList+0x7a>
 80010fa:	601c      	str	r4, [r3, #0]
 80010fc:	e7e8      	b.n	80010d0 <prvAddCurrentTaskToDelayedList+0x7a>
 80010fe:	46c0      	nop			@ (mov r8, r8)
 8001100:	20000160 	.word	0x20000160
 8001104:	200000e0 	.word	0x200000e0

08001108 <SPI_WaitFifoStateUntilTimeout.constprop.0>:
 8001108:	b5f0      	push	{r4, r5, r6, r7, lr}
 800110a:	b085      	sub	sp, #20
 800110c:	ab02      	add	r3, sp, #8
 800110e:	1cdd      	adds	r5, r3, #3
 8001110:	2723      	movs	r7, #35	@ 0x23
 8001112:	2300      	movs	r3, #0
 8001114:	0004      	movs	r4, r0
 8001116:	482b      	ldr	r0, [pc, #172]	@ (80011c4 <SPI_WaitFifoStateUntilTimeout.constprop.0+0xbc>)
 8001118:	4e2b      	ldr	r6, [pc, #172]	@ (80011c8 <SPI_WaitFifoStateUntilTimeout.constprop.0+0xc0>)
 800111a:	6800      	ldr	r0, [r0, #0]
 800111c:	702b      	strb	r3, [r5, #0]
 800111e:	4378      	muls	r0, r7
 8001120:	68f3      	ldr	r3, [r6, #12]
 8001122:	0d00      	lsrs	r0, r0, #20
 8001124:	1ac9      	subs	r1, r1, r3
 8001126:	310f      	adds	r1, #15
 8001128:	4348      	muls	r0, r1
 800112a:	68f3      	ldr	r3, [r6, #12]
 800112c:	9003      	str	r0, [sp, #12]
 800112e:	20c0      	movs	r0, #192	@ 0xc0
 8001130:	00c0      	lsls	r0, r0, #3
 8001132:	4684      	mov	ip, r0
 8001134:	4a25      	ldr	r2, [pc, #148]	@ (80011cc <SPI_WaitFifoStateUntilTimeout.constprop.0+0xc4>)
 8001136:	9301      	str	r3, [sp, #4]
 8001138:	6a53      	ldr	r3, [r2, #36]	@ 0x24
 800113a:	689f      	ldr	r7, [r3, #8]
 800113c:	0038      	movs	r0, r7
 800113e:	4020      	ands	r0, r4
 8001140:	4227      	tst	r7, r4
 8001142:	d034      	beq.n	80011ae <SPI_WaitFifoStateUntilTimeout.constprop.0+0xa6>
 8001144:	4564      	cmp	r4, ip
 8001146:	d103      	bne.n	8001150 <SPI_WaitFifoStateUntilTimeout.constprop.0+0x48>
 8001148:	7b18      	ldrb	r0, [r3, #12]
 800114a:	b2c0      	uxtb	r0, r0
 800114c:	7028      	strb	r0, [r5, #0]
 800114e:	7828      	ldrb	r0, [r5, #0]
 8001150:	68f0      	ldr	r0, [r6, #12]
 8001152:	9f01      	ldr	r7, [sp, #4]
 8001154:	1bc0      	subs	r0, r0, r7
 8001156:	4288      	cmp	r0, r1
 8001158:	d32b      	bcc.n	80011b2 <SPI_WaitFifoStateUntilTimeout.constprop.0+0xaa>
 800115a:	20e0      	movs	r0, #224	@ 0xe0
 800115c:	6859      	ldr	r1, [r3, #4]
 800115e:	4381      	bics	r1, r0
 8001160:	6059      	str	r1, [r3, #4]
 8001162:	2182      	movs	r1, #130	@ 0x82
 8001164:	6a90      	ldr	r0, [r2, #40]	@ 0x28
 8001166:	0049      	lsls	r1, r1, #1
 8001168:	4288      	cmp	r0, r1
 800116a:	d10c      	bne.n	8001186 <SPI_WaitFifoStateUntilTimeout.constprop.0+0x7e>
 800116c:	2080      	movs	r0, #128	@ 0x80
 800116e:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 8001170:	0200      	lsls	r0, r0, #8
 8001172:	4281      	cmp	r1, r0
 8001174:	d003      	beq.n	800117e <SPI_WaitFifoStateUntilTimeout.constprop.0+0x76>
 8001176:	2080      	movs	r0, #128	@ 0x80
 8001178:	00c0      	lsls	r0, r0, #3
 800117a:	4281      	cmp	r1, r0
 800117c:	d103      	bne.n	8001186 <SPI_WaitFifoStateUntilTimeout.constprop.0+0x7e>
 800117e:	2040      	movs	r0, #64	@ 0x40
 8001180:	6819      	ldr	r1, [r3, #0]
 8001182:	4381      	bics	r1, r0
 8001184:	6019      	str	r1, [r3, #0]
 8001186:	2080      	movs	r0, #128	@ 0x80
 8001188:	6cd1      	ldr	r1, [r2, #76]	@ 0x4c
 800118a:	0180      	lsls	r0, r0, #6
 800118c:	4281      	cmp	r1, r0
 800118e:	d106      	bne.n	800119e <SPI_WaitFifoStateUntilTimeout.constprop.0+0x96>
 8001190:	6818      	ldr	r0, [r3, #0]
 8001192:	4c0f      	ldr	r4, [pc, #60]	@ (80011d0 <SPI_WaitFifoStateUntilTimeout.constprop.0+0xc8>)
 8001194:	4020      	ands	r0, r4
 8001196:	6018      	str	r0, [r3, #0]
 8001198:	6818      	ldr	r0, [r3, #0]
 800119a:	4301      	orrs	r1, r0
 800119c:	6019      	str	r1, [r3, #0]
 800119e:	0013      	movs	r3, r2
 80011a0:	2101      	movs	r1, #1
 80011a2:	3381      	adds	r3, #129	@ 0x81
 80011a4:	7019      	strb	r1, [r3, #0]
 80011a6:	2300      	movs	r3, #0
 80011a8:	2003      	movs	r0, #3
 80011aa:	3280      	adds	r2, #128	@ 0x80
 80011ac:	7013      	strb	r3, [r2, #0]
 80011ae:	b005      	add	sp, #20
 80011b0:	bdf0      	pop	{r4, r5, r6, r7, pc}
 80011b2:	9803      	ldr	r0, [sp, #12]
 80011b4:	2800      	cmp	r0, #0
 80011b6:	d000      	beq.n	80011ba <SPI_WaitFifoStateUntilTimeout.constprop.0+0xb2>
 80011b8:	0008      	movs	r0, r1
 80011ba:	9903      	ldr	r1, [sp, #12]
 80011bc:	3901      	subs	r1, #1
 80011be:	9103      	str	r1, [sp, #12]
 80011c0:	0001      	movs	r1, r0
 80011c2:	e7ba      	b.n	800113a <SPI_WaitFifoStateUntilTimeout.constprop.0+0x32>
 80011c4:	20000000 	.word	0x20000000
 80011c8:	200000e0 	.word	0x200000e0
 80011cc:	20000160 	.word	0x20000160
 80011d0:	ffffdfff 	.word	0xffffdfff

080011d4 <spi_exchange>:
 80011d4:	b5f0      	push	{r4, r5, r6, r7, lr}
 80011d6:	78c0      	ldrb	r0, [r0, #3]
 80011d8:	b089      	sub	sp, #36	@ 0x24
 80011da:	2800      	cmp	r0, #0
 80011dc:	d102      	bne.n	80011e4 <spi_exchange+0x10>
 80011de:	2003      	movs	r0, #3
 80011e0:	b009      	add	sp, #36	@ 0x24
 80011e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
 80011e4:	2401      	movs	r4, #1
 80011e6:	48bf      	ldr	r0, [pc, #764]	@ (80014e4 <spi_exchange+0x310>)
 80011e8:	18cb      	adds	r3, r1, r3
 80011ea:	6284      	str	r4, [r0, #40]	@ 0x28
 80011ec:	2000      	movs	r0, #0
 80011ee:	9101      	str	r1, [sp, #4]
 80011f0:	9203      	str	r2, [sp, #12]
 80011f2:	9305      	str	r3, [sp, #20]
 80011f4:	9b05      	ldr	r3, [sp, #20]
 80011f6:	9a01      	ldr	r2, [sp, #4]
 80011f8:	429a      	cmp	r2, r3
 80011fa:	d100      	bne.n	80011fe <spi_exchange+0x2a>
 80011fc:	e1b9      	b.n	8001572 <spi_exchange+0x39e>
 80011fe:	2800      	cmp	r0, #0
 8001200:	d006      	beq.n	8001210 <spi_exchange+0x3c>
 8001202:	2301      	movs	r3, #1
 8001204:	4ab7      	ldr	r2, [pc, #732]	@ (80014e4 <spi_exchange+0x310>)
 8001206:	6193      	str	r3, [r2, #24]
 8001208:	2803      	cmp	r0, #3
 800120a:	d1e8      	bne.n	80011de <spi_exchange+0xa>
 800120c:	3801      	subs	r0, #1
 800120e:	e7e7      	b.n	80011e0 <spi_exchange+0xc>
 8001210:	4bb5      	ldr	r3, [pc, #724]	@ (80014e8 <spi_exchange+0x314>)
 8001212:	4ab6      	ldr	r2, [pc, #728]	@ (80014ec <spi_exchange+0x318>)
 8001214:	68db      	ldr	r3, [r3, #12]
 8001216:	9302      	str	r3, [sp, #8]
 8001218:	7812      	ldrb	r2, [r2, #0]
 800121a:	4bb5      	ldr	r3, [pc, #724]	@ (80014f0 <spi_exchange+0x31c>)
 800121c:	b2d1      	uxtb	r1, r2
 800121e:	6a9d      	ldr	r5, [r3, #40]	@ 0x28
 8001220:	2a01      	cmp	r2, #1
 8001222:	d00c      	beq.n	800123e <spi_exchange+0x6a>
 8001224:	2282      	movs	r2, #130	@ 0x82
 8001226:	2002      	movs	r0, #2
 8001228:	0052      	lsls	r2, r2, #1
 800122a:	4295      	cmp	r5, r2
 800122c:	d000      	beq.n	8001230 <spi_exchange+0x5c>
 800122e:	e0b0      	b.n	8001392 <spi_exchange+0x1be>
 8001230:	6ada      	ldr	r2, [r3, #44]	@ 0x2c
 8001232:	2a00      	cmp	r2, #0
 8001234:	d000      	beq.n	8001238 <spi_exchange+0x64>
 8001236:	e0ac      	b.n	8001392 <spi_exchange+0x1be>
 8001238:	2904      	cmp	r1, #4
 800123a:	d000      	beq.n	800123e <spi_exchange+0x6a>
 800123c:	e0a9      	b.n	8001392 <spi_exchange+0x1be>
 800123e:	9a01      	ldr	r2, [sp, #4]
 8001240:	2a00      	cmp	r2, #0
 8001242:	d067      	beq.n	8001314 <spi_exchange+0x140>
 8001244:	9a03      	ldr	r2, [sp, #12]
 8001246:	2a00      	cmp	r2, #0
 8001248:	d064      	beq.n	8001314 <spi_exchange+0x140>
 800124a:	001a      	movs	r2, r3
 800124c:	3280      	adds	r2, #128	@ 0x80
 800124e:	7811      	ldrb	r1, [r2, #0]
 8001250:	2002      	movs	r0, #2
 8001252:	2901      	cmp	r1, #1
 8001254:	d100      	bne.n	8001258 <spi_exchange+0x84>
 8001256:	e09c      	b.n	8001392 <spi_exchange+0x1be>
 8001258:	7014      	strb	r4, [r2, #0]
 800125a:	001a      	movs	r2, r3
 800125c:	3281      	adds	r2, #129	@ 0x81
 800125e:	7811      	ldrb	r1, [r2, #0]
 8001260:	2904      	cmp	r1, #4
 8001262:	d001      	beq.n	8001268 <spi_exchange+0x94>
 8001264:	2105      	movs	r1, #5
 8001266:	7011      	strb	r1, [r2, #0]
 8001268:	0019      	movs	r1, r3
 800126a:	2200      	movs	r2, #0
 800126c:	3108      	adds	r1, #8
 800126e:	67ca      	str	r2, [r1, #124]	@ 0x7c
 8001270:	9903      	ldr	r1, [sp, #12]
 8001272:	6b18      	ldr	r0, [r3, #48]	@ 0x30
 8001274:	6659      	str	r1, [r3, #100]	@ 0x64
 8001276:	0019      	movs	r1, r3
 8001278:	316a      	adds	r1, #106	@ 0x6a
 800127a:	800c      	strh	r4, [r1, #0]
 800127c:	0019      	movs	r1, r3
 800127e:	3168      	adds	r1, #104	@ 0x68
 8001280:	800c      	strh	r4, [r1, #0]
 8001282:	9901      	ldr	r1, [sp, #4]
 8001284:	671a      	str	r2, [r3, #112]	@ 0x70
 8001286:	65d9      	str	r1, [r3, #92]	@ 0x5c
 8001288:	0019      	movs	r1, r3
 800128a:	3162      	adds	r1, #98	@ 0x62
 800128c:	800c      	strh	r4, [r1, #0]
 800128e:	0019      	movs	r1, r3
 8001290:	3160      	adds	r1, #96	@ 0x60
 8001292:	800c      	strh	r4, [r1, #0]
 8001294:	21e0      	movs	r1, #224	@ 0xe0
 8001296:	675a      	str	r2, [r3, #116]	@ 0x74
 8001298:	00c9      	lsls	r1, r1, #3
 800129a:	6a5a      	ldr	r2, [r3, #36]	@ 0x24
 800129c:	4288      	cmp	r0, r1
 800129e:	d93b      	bls.n	8001318 <spi_exchange+0x144>
 80012a0:	6851      	ldr	r1, [r2, #4]
 80012a2:	4d94      	ldr	r5, [pc, #592]	@ (80014f4 <spi_exchange+0x320>)
 80012a4:	4029      	ands	r1, r5
 80012a6:	6051      	str	r1, [r2, #4]
 80012a8:	2140      	movs	r1, #64	@ 0x40
 80012aa:	6815      	ldr	r5, [r2, #0]
 80012ac:	420d      	tst	r5, r1
 80012ae:	d102      	bne.n	80012b6 <spi_exchange+0xe2>
 80012b0:	6815      	ldr	r5, [r2, #0]
 80012b2:	4329      	orrs	r1, r5
 80012b4:	6011      	str	r1, [r2, #0]
 80012b6:	21e0      	movs	r1, #224	@ 0xe0
 80012b8:	00c9      	lsls	r1, r1, #3
 80012ba:	4288      	cmp	r0, r1
 80012bc:	d970      	bls.n	80013a0 <spi_exchange+0x1cc>
 80012be:	0020      	movs	r0, r4
 80012c0:	9901      	ldr	r1, [sp, #4]
 80012c2:	8809      	ldrh	r1, [r1, #0]
 80012c4:	60d1      	str	r1, [r2, #12]
 80012c6:	9901      	ldr	r1, [sp, #4]
 80012c8:	3102      	adds	r1, #2
 80012ca:	65d9      	str	r1, [r3, #92]	@ 0x5c
 80012cc:	3362      	adds	r3, #98	@ 0x62
 80012ce:	8819      	ldrh	r1, [r3, #0]
 80012d0:	3901      	subs	r1, #1
 80012d2:	b289      	uxth	r1, r1
 80012d4:	8019      	strh	r1, [r3, #0]
 80012d6:	4986      	ldr	r1, [pc, #536]	@ (80014f0 <spi_exchange+0x31c>)
 80012d8:	881d      	ldrh	r5, [r3, #0]
 80012da:	2d00      	cmp	r5, #0
 80012dc:	d121      	bne.n	8001322 <spi_exchange+0x14e>
 80012de:	000d      	movs	r5, r1
 80012e0:	356a      	adds	r5, #106	@ 0x6a
 80012e2:	882d      	ldrh	r5, [r5, #0]
 80012e4:	2d00      	cmp	r5, #0
 80012e6:	d11c      	bne.n	8001322 <spi_exchange+0x14e>
 80012e8:	20c0      	movs	r0, #192	@ 0xc0
 80012ea:	9902      	ldr	r1, [sp, #8]
 80012ec:	0140      	lsls	r0, r0, #5
 80012ee:	f7ff ff0b 	bl	8001108 <SPI_WaitFifoStateUntilTimeout.constprop.0>
 80012f2:	4d7f      	ldr	r5, [pc, #508]	@ (80014f0 <spi_exchange+0x31c>)
 80012f4:	2800      	cmp	r0, #0
 80012f6:	d100      	bne.n	80012fa <spi_exchange+0x126>
 80012f8:	e0cc      	b.n	8001494 <spi_exchange+0x2c0>
 80012fa:	002a      	movs	r2, r5
 80012fc:	2320      	movs	r3, #32
 80012fe:	3208      	adds	r2, #8
 8001300:	6fd1      	ldr	r1, [r2, #124]	@ 0x7c
 8001302:	430b      	orrs	r3, r1
 8001304:	67d3      	str	r3, [r2, #124]	@ 0x7c
 8001306:	002b      	movs	r3, r5
 8001308:	2220      	movs	r2, #32
 800130a:	3308      	adds	r3, #8
 800130c:	67da      	str	r2, [r3, #124]	@ 0x7c
 800130e:	2300      	movs	r3, #0
 8001310:	3580      	adds	r5, #128	@ 0x80
 8001312:	702b      	strb	r3, [r5, #0]
 8001314:	2001      	movs	r0, #1
 8001316:	e03c      	b.n	8001392 <spi_exchange+0x1be>
 8001318:	2180      	movs	r1, #128	@ 0x80
 800131a:	6855      	ldr	r5, [r2, #4]
 800131c:	0149      	lsls	r1, r1, #5
 800131e:	4329      	orrs	r1, r5
 8001320:	e7c1      	b.n	80012a6 <spi_exchange+0xd2>
 8001322:	2602      	movs	r6, #2
 8001324:	6895      	ldr	r5, [r2, #8]
 8001326:	4235      	tst	r5, r6
 8001328:	d010      	beq.n	800134c <spi_exchange+0x178>
 800132a:	000d      	movs	r5, r1
 800132c:	3562      	adds	r5, #98	@ 0x62
 800132e:	882e      	ldrh	r6, [r5, #0]
 8001330:	2e00      	cmp	r6, #0
 8001332:	d00b      	beq.n	800134c <spi_exchange+0x178>
 8001334:	2801      	cmp	r0, #1
 8001336:	d108      	bne.n	800134a <spi_exchange+0x176>
 8001338:	6dc8      	ldr	r0, [r1, #92]	@ 0x5c
 800133a:	8806      	ldrh	r6, [r0, #0]
 800133c:	3002      	adds	r0, #2
 800133e:	60d6      	str	r6, [r2, #12]
 8001340:	65c8      	str	r0, [r1, #92]	@ 0x5c
 8001342:	8828      	ldrh	r0, [r5, #0]
 8001344:	3801      	subs	r0, #1
 8001346:	b280      	uxth	r0, r0
 8001348:	8028      	strh	r0, [r5, #0]
 800134a:	2000      	movs	r0, #0
 800134c:	6895      	ldr	r5, [r2, #8]
 800134e:	002e      	movs	r6, r5
 8001350:	4026      	ands	r6, r4
 8001352:	9604      	str	r6, [sp, #16]
 8001354:	4225      	tst	r5, r4
 8001356:	d010      	beq.n	800137a <spi_exchange+0x1a6>
 8001358:	4d67      	ldr	r5, [pc, #412]	@ (80014f8 <spi_exchange+0x324>)
 800135a:	4e65      	ldr	r6, [pc, #404]	@ (80014f0 <spi_exchange+0x31c>)
 800135c:	882f      	ldrh	r7, [r5, #0]
 800135e:	2f00      	cmp	r7, #0
 8001360:	d00b      	beq.n	800137a <spi_exchange+0x1a6>
 8001362:	68d0      	ldr	r0, [r2, #12]
 8001364:	4684      	mov	ip, r0
 8001366:	4667      	mov	r7, ip
 8001368:	6e70      	ldr	r0, [r6, #100]	@ 0x64
 800136a:	8007      	strh	r7, [r0, #0]
 800136c:	3002      	adds	r0, #2
 800136e:	6670      	str	r0, [r6, #100]	@ 0x64
 8001370:	8828      	ldrh	r0, [r5, #0]
 8001372:	3801      	subs	r0, #1
 8001374:	b280      	uxth	r0, r0
 8001376:	8028      	strh	r0, [r5, #0]
 8001378:	9804      	ldr	r0, [sp, #16]
 800137a:	4d5b      	ldr	r5, [pc, #364]	@ (80014e8 <spi_exchange+0x314>)
 800137c:	9e02      	ldr	r6, [sp, #8]
 800137e:	68ed      	ldr	r5, [r5, #12]
 8001380:	1bad      	subs	r5, r5, r6
 8001382:	2d0e      	cmp	r5, #14
 8001384:	d9a8      	bls.n	80012d8 <spi_exchange+0x104>
 8001386:	2200      	movs	r2, #0
 8001388:	2003      	movs	r0, #3
 800138a:	4b58      	ldr	r3, [pc, #352]	@ (80014ec <spi_exchange+0x318>)
 800138c:	701c      	strb	r4, [r3, #0]
 800138e:	4b5b      	ldr	r3, [pc, #364]	@ (80014fc <spi_exchange+0x328>)
 8001390:	701a      	strb	r2, [r3, #0]
 8001392:	9b01      	ldr	r3, [sp, #4]
 8001394:	3301      	adds	r3, #1
 8001396:	9301      	str	r3, [sp, #4]
 8001398:	9b03      	ldr	r3, [sp, #12]
 800139a:	3301      	adds	r3, #1
 800139c:	9303      	str	r3, [sp, #12]
 800139e:	e729      	b.n	80011f4 <spi_exchange+0x20>
 80013a0:	0019      	movs	r1, r3
 80013a2:	3162      	adds	r1, #98	@ 0x62
 80013a4:	8808      	ldrh	r0, [r1, #0]
 80013a6:	2801      	cmp	r0, #1
 80013a8:	d959      	bls.n	800145e <spi_exchange+0x28a>
 80013aa:	9801      	ldr	r0, [sp, #4]
 80013ac:	8800      	ldrh	r0, [r0, #0]
 80013ae:	60d0      	str	r0, [r2, #12]
 80013b0:	9a01      	ldr	r2, [sp, #4]
 80013b2:	3202      	adds	r2, #2
 80013b4:	65da      	str	r2, [r3, #92]	@ 0x5c
 80013b6:	880b      	ldrh	r3, [r1, #0]
 80013b8:	3b02      	subs	r3, #2
 80013ba:	b29b      	uxth	r3, r3
 80013bc:	800b      	strh	r3, [r1, #0]
 80013be:	4b50      	ldr	r3, [pc, #320]	@ (8001500 <spi_exchange+0x32c>)
 80013c0:	0020      	movs	r0, r4
 80013c2:	9304      	str	r3, [sp, #16]
 80013c4:	2302      	movs	r3, #2
 80013c6:	469c      	mov	ip, r3
 80013c8:	4a49      	ldr	r2, [pc, #292]	@ (80014f0 <spi_exchange+0x31c>)
 80013ca:	9b04      	ldr	r3, [sp, #16]
 80013cc:	881b      	ldrh	r3, [r3, #0]
 80013ce:	2b00      	cmp	r3, #0
 80013d0:	d105      	bne.n	80013de <spi_exchange+0x20a>
 80013d2:	0013      	movs	r3, r2
 80013d4:	336a      	adds	r3, #106	@ 0x6a
 80013d6:	881b      	ldrh	r3, [r3, #0]
 80013d8:	2b00      	cmp	r3, #0
 80013da:	d100      	bne.n	80013de <spi_exchange+0x20a>
 80013dc:	e784      	b.n	80012e8 <spi_exchange+0x114>
 80013de:	4665      	mov	r5, ip
 80013e0:	6a53      	ldr	r3, [r2, #36]	@ 0x24
 80013e2:	6899      	ldr	r1, [r3, #8]
 80013e4:	4229      	tst	r1, r5
 80013e6:	d013      	beq.n	8001410 <spi_exchange+0x23c>
 80013e8:	0011      	movs	r1, r2
 80013ea:	3162      	adds	r1, #98	@ 0x62
 80013ec:	880d      	ldrh	r5, [r1, #0]
 80013ee:	2d00      	cmp	r5, #0
 80013f0:	d00e      	beq.n	8001410 <spi_exchange+0x23c>
 80013f2:	2801      	cmp	r0, #1
 80013f4:	d10b      	bne.n	800140e <spi_exchange+0x23a>
 80013f6:	880d      	ldrh	r5, [r1, #0]
 80013f8:	6dd0      	ldr	r0, [r2, #92]	@ 0x5c
 80013fa:	2d01      	cmp	r5, #1
 80013fc:	d938      	bls.n	8001470 <spi_exchange+0x29c>
 80013fe:	8805      	ldrh	r5, [r0, #0]
 8001400:	3002      	adds	r0, #2
 8001402:	60dd      	str	r5, [r3, #12]
 8001404:	65d0      	str	r0, [r2, #92]	@ 0x5c
 8001406:	8808      	ldrh	r0, [r1, #0]
 8001408:	3802      	subs	r0, #2
 800140a:	b280      	uxth	r0, r0
 800140c:	8008      	strh	r0, [r1, #0]
 800140e:	2000      	movs	r0, #0
 8001410:	6899      	ldr	r1, [r3, #8]
 8001412:	000e      	movs	r6, r1
 8001414:	4026      	ands	r6, r4
 8001416:	4221      	tst	r1, r4
 8001418:	d01a      	beq.n	8001450 <spi_exchange+0x27c>
 800141a:	4937      	ldr	r1, [pc, #220]	@ (80014f8 <spi_exchange+0x324>)
 800141c:	4d34      	ldr	r5, [pc, #208]	@ (80014f0 <spi_exchange+0x31c>)
 800141e:	880f      	ldrh	r7, [r1, #0]
 8001420:	2f00      	cmp	r7, #0
 8001422:	d015      	beq.n	8001450 <spi_exchange+0x27c>
 8001424:	8808      	ldrh	r0, [r1, #0]
 8001426:	0007      	movs	r7, r0
 8001428:	6e68      	ldr	r0, [r5, #100]	@ 0x64
 800142a:	2f01      	cmp	r7, #1
 800142c:	d928      	bls.n	8001480 <spi_exchange+0x2ac>
 800142e:	68df      	ldr	r7, [r3, #12]
 8001430:	8007      	strh	r7, [r0, #0]
 8001432:	3002      	adds	r0, #2
 8001434:	6668      	str	r0, [r5, #100]	@ 0x64
 8001436:	8808      	ldrh	r0, [r1, #0]
 8001438:	3802      	subs	r0, #2
 800143a:	b280      	uxth	r0, r0
 800143c:	8008      	strh	r0, [r1, #0]
 800143e:	8809      	ldrh	r1, [r1, #0]
 8001440:	2901      	cmp	r1, #1
 8001442:	d804      	bhi.n	800144e <spi_exchange+0x27a>
 8001444:	2180      	movs	r1, #128	@ 0x80
 8001446:	6858      	ldr	r0, [r3, #4]
 8001448:	0149      	lsls	r1, r1, #5
 800144a:	4301      	orrs	r1, r0
 800144c:	6059      	str	r1, [r3, #4]
 800144e:	0030      	movs	r0, r6
 8001450:	4b25      	ldr	r3, [pc, #148]	@ (80014e8 <spi_exchange+0x314>)
 8001452:	9902      	ldr	r1, [sp, #8]
 8001454:	68db      	ldr	r3, [r3, #12]
 8001456:	1a5b      	subs	r3, r3, r1
 8001458:	2b0e      	cmp	r3, #14
 800145a:	d9b6      	bls.n	80013ca <spi_exchange+0x1f6>
 800145c:	e793      	b.n	8001386 <spi_exchange+0x1b2>
 800145e:	9801      	ldr	r0, [sp, #4]
 8001460:	7800      	ldrb	r0, [r0, #0]
 8001462:	7310      	strb	r0, [r2, #12]
 8001464:	6dda      	ldr	r2, [r3, #92]	@ 0x5c
 8001466:	3201      	adds	r2, #1
 8001468:	65da      	str	r2, [r3, #92]	@ 0x5c
 800146a:	880b      	ldrh	r3, [r1, #0]
 800146c:	3b01      	subs	r3, #1
 800146e:	e7a4      	b.n	80013ba <spi_exchange+0x1e6>
 8001470:	7800      	ldrb	r0, [r0, #0]
 8001472:	7318      	strb	r0, [r3, #12]
 8001474:	6dd0      	ldr	r0, [r2, #92]	@ 0x5c
 8001476:	3001      	adds	r0, #1
 8001478:	65d0      	str	r0, [r2, #92]	@ 0x5c
 800147a:	8808      	ldrh	r0, [r1, #0]
 800147c:	3801      	subs	r0, #1
 800147e:	e7c4      	b.n	800140a <spi_exchange+0x236>
 8001480:	7b1b      	ldrb	r3, [r3, #12]
 8001482:	7003      	strb	r3, [r0, #0]
 8001484:	6e6b      	ldr	r3, [r5, #100]	@ 0x64
 8001486:	3301      	adds	r3, #1
 8001488:	666b      	str	r3, [r5, #100]	@ 0x64
 800148a:	880b      	ldrh	r3, [r1, #0]
 800148c:	3b01      	subs	r3, #1
 800148e:	b29b      	uxth	r3, r3
 8001490:	800b      	strh	r3, [r1, #0]
 8001492:	e7dc      	b.n	800144e <spi_exchange+0x27a>
 8001494:	2680      	movs	r6, #128	@ 0x80
 8001496:	4914      	ldr	r1, [pc, #80]	@ (80014e8 <spi_exchange+0x314>)
 8001498:	9a02      	ldr	r2, [sp, #8]
 800149a:	68cb      	ldr	r3, [r1, #12]
 800149c:	320f      	adds	r2, #15
 800149e:	1ad2      	subs	r2, r2, r3
 80014a0:	68cb      	ldr	r3, [r1, #12]
 80014a2:	469c      	mov	ip, r3
 80014a4:	4b17      	ldr	r3, [pc, #92]	@ (8001504 <spi_exchange+0x330>)
 80014a6:	681b      	ldr	r3, [r3, #0]
 80014a8:	015b      	lsls	r3, r3, #5
 80014aa:	0d1b      	lsrs	r3, r3, #20
 80014ac:	4353      	muls	r3, r2
 80014ae:	9307      	str	r3, [sp, #28]
 80014b0:	6a6b      	ldr	r3, [r5, #36]	@ 0x24
 80014b2:	6898      	ldr	r0, [r3, #8]
 80014b4:	4230      	tst	r0, r6
 80014b6:	d127      	bne.n	8001508 <spi_exchange+0x334>
 80014b8:	20c0      	movs	r0, #192	@ 0xc0
 80014ba:	9902      	ldr	r1, [sp, #8]
 80014bc:	00c0      	lsls	r0, r0, #3
 80014be:	f7ff fe23 	bl	8001108 <SPI_WaitFifoStateUntilTimeout.constprop.0>
 80014c2:	2800      	cmp	r0, #0
 80014c4:	d000      	beq.n	80014c8 <spi_exchange+0x2f4>
 80014c6:	e718      	b.n	80012fa <spi_exchange+0x126>
 80014c8:	002b      	movs	r3, r5
 80014ca:	2201      	movs	r2, #1
 80014cc:	3381      	adds	r3, #129	@ 0x81
 80014ce:	701a      	strb	r2, [r3, #0]
 80014d0:	002b      	movs	r3, r5
 80014d2:	3508      	adds	r5, #8
 80014d4:	3380      	adds	r3, #128	@ 0x80
 80014d6:	7018      	strb	r0, [r3, #0]
 80014d8:	6fe8      	ldr	r0, [r5, #124]	@ 0x7c
 80014da:	1e43      	subs	r3, r0, #1
 80014dc:	4198      	sbcs	r0, r3
 80014de:	b2c0      	uxtb	r0, r0
 80014e0:	e757      	b.n	8001392 <spi_exchange+0x1be>
 80014e2:	46c0      	nop			@ (mov r8, r8)
 80014e4:	50000400 	.word	0x50000400
 80014e8:	200000e0 	.word	0x200000e0
 80014ec:	200001e1 	.word	0x200001e1
 80014f0:	20000160 	.word	0x20000160
 80014f4:	ffffefff 	.word	0xffffefff
 80014f8:	200001ca 	.word	0x200001ca
 80014fc:	200001e0 	.word	0x200001e0
 8001500:	200001c2 	.word	0x200001c2
 8001504:	20000000 	.word	0x20000000
 8001508:	4667      	mov	r7, ip
 800150a:	68c8      	ldr	r0, [r1, #12]
 800150c:	1bc0      	subs	r0, r0, r7
 800150e:	4290      	cmp	r0, r2
 8001510:	d326      	bcc.n	8001560 <spi_exchange+0x38c>
 8001512:	21e0      	movs	r1, #224	@ 0xe0
 8001514:	685a      	ldr	r2, [r3, #4]
 8001516:	438a      	bics	r2, r1
 8001518:	605a      	str	r2, [r3, #4]
 800151a:	2282      	movs	r2, #130	@ 0x82
 800151c:	6aa9      	ldr	r1, [r5, #40]	@ 0x28
 800151e:	0052      	lsls	r2, r2, #1
 8001520:	4291      	cmp	r1, r2
 8001522:	d10c      	bne.n	800153e <spi_exchange+0x36a>
 8001524:	2180      	movs	r1, #128	@ 0x80
 8001526:	6aea      	ldr	r2, [r5, #44]	@ 0x2c
 8001528:	0209      	lsls	r1, r1, #8
 800152a:	428a      	cmp	r2, r1
 800152c:	d003      	beq.n	8001536 <spi_exchange+0x362>
 800152e:	2180      	movs	r1, #128	@ 0x80
 8001530:	00c9      	lsls	r1, r1, #3
 8001532:	428a      	cmp	r2, r1
 8001534:	d103      	bne.n	800153e <spi_exchange+0x36a>
 8001536:	2140      	movs	r1, #64	@ 0x40
 8001538:	681a      	ldr	r2, [r3, #0]
 800153a:	438a      	bics	r2, r1
 800153c:	601a      	str	r2, [r3, #0]
 800153e:	2180      	movs	r1, #128	@ 0x80
 8001540:	6cea      	ldr	r2, [r5, #76]	@ 0x4c
 8001542:	0189      	lsls	r1, r1, #6
 8001544:	428a      	cmp	r2, r1
 8001546:	d106      	bne.n	8001556 <spi_exchange+0x382>
 8001548:	6819      	ldr	r1, [r3, #0]
 800154a:	480d      	ldr	r0, [pc, #52]	@ (8001580 <spi_exchange+0x3ac>)
 800154c:	4001      	ands	r1, r0
 800154e:	6019      	str	r1, [r3, #0]
 8001550:	6819      	ldr	r1, [r3, #0]
 8001552:	430a      	orrs	r2, r1
 8001554:	601a      	str	r2, [r3, #0]
 8001556:	002b      	movs	r3, r5
 8001558:	2201      	movs	r2, #1
 800155a:	3381      	adds	r3, #129	@ 0x81
 800155c:	701a      	strb	r2, [r3, #0]
 800155e:	e6cc      	b.n	80012fa <spi_exchange+0x126>
 8001560:	9807      	ldr	r0, [sp, #28]
 8001562:	2800      	cmp	r0, #0
 8001564:	d000      	beq.n	8001568 <spi_exchange+0x394>
 8001566:	0010      	movs	r0, r2
 8001568:	9a07      	ldr	r2, [sp, #28]
 800156a:	3a01      	subs	r2, #1
 800156c:	9207      	str	r2, [sp, #28]
 800156e:	0002      	movs	r2, r0
 8001570:	e79f      	b.n	80014b2 <spi_exchange+0x2de>
 8001572:	2301      	movs	r3, #1
 8001574:	4a03      	ldr	r2, [pc, #12]	@ (8001584 <spi_exchange+0x3b0>)
 8001576:	6193      	str	r3, [r2, #24]
 8001578:	2800      	cmp	r0, #0
 800157a:	d100      	bne.n	800157e <spi_exchange+0x3aa>
 800157c:	e630      	b.n	80011e0 <spi_exchange+0xc>
 800157e:	e643      	b.n	8001208 <spi_exchange+0x34>
 8001580:	ffffdfff 	.word	0xffffdfff
 8001584:	50000400 	.word	0x50000400

08001588 <axis_mg.constprop.0>:
 8001588:	7843      	ldrb	r3, [r0, #1]
 800158a:	7802      	ldrb	r2, [r0, #0]
 800158c:	021b      	lsls	r3, r3, #8
 800158e:	4313      	orrs	r3, r2
 8001590:	ba5b      	rev16	r3, r3
 8001592:	4a0b      	ldr	r2, [pc, #44]	@ (80015c0 <axis_mg.constprop.0+0x38>)
 8001594:	b299      	uxth	r1, r3
 8001596:	188a      	adds	r2, r1, r2
 8001598:	041b      	lsls	r3, r3, #16
 800159a:	d400      	bmi.n	800159e <axis_mg.constprop.0+0x16>
 800159c:	000a      	movs	r2, r1
 800159e:	23fa      	movs	r3, #250	@ 0xfa
 80015a0:	009b      	lsls	r3, r3, #2
 80015a2:	4353      	muls	r3, r2
 80015a4:	2180      	movs	r1, #128	@ 0x80
 80015a6:	43da      	mvns	r2, r3
 80015a8:	0189      	lsls	r1, r1, #6
 80015aa:	17d2      	asrs	r2, r2, #31
 80015ac:	400a      	ands	r2, r1
 80015ae:	4905      	ldr	r1, [pc, #20]	@ (80015c4 <axis_mg.constprop.0+0x3c>)
 80015b0:	1852      	adds	r2, r2, r1
 80015b2:	189b      	adds	r3, r3, r2
 80015b4:	17d8      	asrs	r0, r3, #31
 80015b6:	04c0      	lsls	r0, r0, #19
 80015b8:	0cc0      	lsrs	r0, r0, #19
 80015ba:	18c0      	adds	r0, r0, r3
 80015bc:	1340      	asrs	r0, r0, #13
 80015be:	4770      	bx	lr
 80015c0:	ffff0000 	.word	0xffff0000
 80015c4:	fffff000 	.word	0xfffff000

080015c8 <UART_EndRxTransfer.constprop.0>:
 80015c8:	b530      	push	{r4, r5, lr}
 80015ca:	f3ef 8410 	mrs	r4, PRIMASK
 80015ce:	2101      	movs	r1, #1
 80015d0:	f381 8810 	msr	PRIMASK, r1
 80015d4:	4b14      	ldr	r3, [pc, #80]	@ (8001628 <UART_EndRxTransfer.constprop.0+0x60>)
 80015d6:	4d15      	ldr	r5, [pc, #84]	@ (800162c <UART_EndRxTransfer.constprop.0+0x64>)
 80015d8:	6818      	ldr	r0, [r3, #0]
 80015da:	6802      	ldr	r2, [r0, #0]
 80015dc:	402a      	ands	r2, r5
 80015de:	6002      	str	r2, [r0, #0]
 80015e0:	f384 8810 	msr	PRIMASK, r4
 80015e4:	f3ef 8010 	mrs	r0, PRIMASK
 80015e8:	f381 8810 	msr	PRIMASK, r1
 80015ec:	6819      	ldr	r1, [r3, #0]
 80015ee:	4c10      	ldr	r4, [pc, #64]	@ (8001630 <UART_EndRxTransfer.constprop.0+0x68>)
 80015f0:	688a      	ldr	r2, [r1, #8]
 80015f2:	4022      	ands	r2, r4
 80015f4:	608a      	str	r2, [r1, #8]
 80015f6:	f380 8810 	msr	PRIMASK, r0
 80015fa:	6eda      	ldr	r2, [r3, #108]	@ 0x6c
 80015fc:	2a01      	cmp	r2, #1
 80015fe:	d10a      	bne.n	8001616 <UART_EndRxTransfer.constprop.0+0x4e>
 8001600:	f3ef 8010 	mrs	r0, PRIMASK
 8001604:	f382 8810 	msr	PRIMASK, r2
 8001608:	2410      	movs	r4, #16
 800160a:	6819      	ldr	r1, [r3, #0]
 800160c:	680a      	ldr	r2, [r1, #0]
 800160e:	43a2      	bics	r2, r4
 8001610:	600a      	str	r2, [r1, #0]
 8001612:	f380 8810 	msr	PRIMASK, r0
 8001616:	001a      	movs	r2, r3
 8001618:	2120      	movs	r1, #32
 800161a:	328c      	adds	r2, #140	@ 0x8c
 800161c:	6011      	str	r1, [r2, #0]
 800161e:	2200      	movs	r2, #0
 8001620:	66da      	str	r2, [r3, #108]	@ 0x6c
 8001622:	675a      	str	r2, [r3, #116]	@ 0x74
 8001624:	bd30      	pop	{r4, r5, pc}
 8001626:	46c0      	nop			@ (mov r8, r8)
 8001628:	20000b48 	.word	0x20000b48
 800162c:	fffffedf 	.word	0xfffffedf
 8001630:	effffffe 	.word	0xeffffffe

08001634 <UART_WaitOnFlagUntilTimeout.constprop.0>:
 8001634:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8001636:	0007      	movs	r7, r0
 8001638:	2540      	movs	r5, #64	@ 0x40
 800163a:	4c1d      	ldr	r4, [pc, #116]	@ (80016b0 <UART_WaitOnFlagUntilTimeout.constprop.0+0x7c>)
 800163c:	3f40      	subs	r7, #64	@ 0x40
 800163e:	6823      	ldr	r3, [r4, #0]
 8001640:	9201      	str	r2, [sp, #4]
 8001642:	43af      	bics	r7, r5
 8001644:	2204      	movs	r2, #4
 8001646:	4694      	mov	ip, r2
 8001648:	4e1a      	ldr	r6, [pc, #104]	@ (80016b4 <UART_WaitOnFlagUntilTimeout.constprop.0+0x80>)
 800164a:	69dd      	ldr	r5, [r3, #28]
 800164c:	4005      	ands	r5, r0
 800164e:	42a8      	cmp	r0, r5
 8001650:	d101      	bne.n	8001656 <UART_WaitOnFlagUntilTimeout.constprop.0+0x22>
 8001652:	2000      	movs	r0, #0
 8001654:	e01a      	b.n	800168c <UART_WaitOnFlagUntilTimeout.constprop.0+0x58>
 8001656:	68f5      	ldr	r5, [r6, #12]
 8001658:	9a01      	ldr	r2, [sp, #4]
 800165a:	1a6d      	subs	r5, r5, r1
 800165c:	42aa      	cmp	r2, r5
 800165e:	d324      	bcc.n	80016aa <UART_WaitOnFlagUntilTimeout.constprop.0+0x76>
 8001660:	4662      	mov	r2, ip
 8001662:	681d      	ldr	r5, [r3, #0]
 8001664:	4215      	tst	r5, r2
 8001666:	d0f0      	beq.n	800164a <UART_WaitOnFlagUntilTimeout.constprop.0+0x16>
 8001668:	2f00      	cmp	r7, #0
 800166a:	d0ed      	beq.n	8001648 <UART_WaitOnFlagUntilTimeout.constprop.0+0x14>
 800166c:	69da      	ldr	r2, [r3, #28]
 800166e:	2508      	movs	r5, #8
 8001670:	0016      	movs	r6, r2
 8001672:	402e      	ands	r6, r5
 8001674:	422a      	tst	r2, r5
 8001676:	d00a      	beq.n	800168e <UART_WaitOnFlagUntilTimeout.constprop.0+0x5a>
 8001678:	621d      	str	r5, [r3, #32]
 800167a:	f7ff ffa5 	bl	80015c8 <UART_EndRxTransfer.constprop.0>
 800167e:	0023      	movs	r3, r4
 8001680:	3390      	adds	r3, #144	@ 0x90
 8001682:	601d      	str	r5, [r3, #0]
 8001684:	2300      	movs	r3, #0
 8001686:	2001      	movs	r0, #1
 8001688:	3484      	adds	r4, #132	@ 0x84
 800168a:	7023      	strb	r3, [r4, #0]
 800168c:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 800168e:	2580      	movs	r5, #128	@ 0x80
 8001690:	69da      	ldr	r2, [r3, #28]
 8001692:	012d      	lsls	r5, r5, #4
 8001694:	422a      	tst	r2, r5
 8001696:	d0d5      	beq.n	8001644 <UART_WaitOnFlagUntilTimeout.constprop.0+0x10>
 8001698:	621d      	str	r5, [r3, #32]
 800169a:	f7ff ff95 	bl	80015c8 <UART_EndRxTransfer.constprop.0>
 800169e:	0023      	movs	r3, r4
 80016a0:	2220      	movs	r2, #32
 80016a2:	3390      	adds	r3, #144	@ 0x90
 80016a4:	3484      	adds	r4, #132	@ 0x84
 80016a6:	601a      	str	r2, [r3, #0]
 80016a8:	7026      	strb	r6, [r4, #0]
 80016aa:	2003      	movs	r0, #3
 80016ac:	e7ee      	b.n	800168c <UART_WaitOnFlagUntilTimeout.constprop.0+0x58>
 80016ae:	46c0      	nop			@ (mov r8, r8)
 80016b0:	20000b48 	.word	0x20000b48
 80016b4:	200000e0 	.word	0x200000e0

080016b8 <initialize_mpu.isra.0>:
 80016b8:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
 80016ba:	6804      	ldr	r4, [r0, #0]
 80016bc:	6be3      	ldr	r3, [r4, #60]	@ 0x3c
 80016be:	6820      	ldr	r0, [r4, #0]
 80016c0:	4798      	blx	r3
 80016c2:	2800      	cmp	r0, #0
 80016c4:	d126      	bne.n	8001714 <initialize_mpu.isra.0+0x5c>
 80016c6:	466b      	mov	r3, sp
 80016c8:	73d8      	strb	r0, [r3, #15]
 80016ca:	2301      	movs	r3, #1
 80016cc:	9300      	str	r3, [sp, #0]
 80016ce:	330e      	adds	r3, #14
 80016d0:	2275      	movs	r2, #117	@ 0x75
 80016d2:	2168      	movs	r1, #104	@ 0x68
 80016d4:	68a5      	ldr	r5, [r4, #8]
 80016d6:	6860      	ldr	r0, [r4, #4]
 80016d8:	446b      	add	r3, sp
 80016da:	47a8      	blx	r5
 80016dc:	2800      	cmp	r0, #0
 80016de:	d119      	bne.n	8001714 <initialize_mpu.isra.0+0x5c>
 80016e0:	466b      	mov	r3, sp
 80016e2:	7bdd      	ldrb	r5, [r3, #15]
 80016e4:	2d68      	cmp	r5, #104	@ 0x68
 80016e6:	d117      	bne.n	8001718 <initialize_mpu.isra.0+0x60>
 80016e8:	0003      	movs	r3, r0
 80016ea:	226b      	movs	r2, #107	@ 0x6b
 80016ec:	0029      	movs	r1, r5
 80016ee:	68e6      	ldr	r6, [r4, #12]
 80016f0:	6860      	ldr	r0, [r4, #4]
 80016f2:	47b0      	blx	r6
 80016f4:	2800      	cmp	r0, #0
 80016f6:	d10d      	bne.n	8001714 <initialize_mpu.isra.0+0x5c>
 80016f8:	0003      	movs	r3, r0
 80016fa:	221c      	movs	r2, #28
 80016fc:	0029      	movs	r1, r5
 80016fe:	68e6      	ldr	r6, [r4, #12]
 8001700:	6860      	ldr	r0, [r4, #4]
 8001702:	47b0      	blx	r6
 8001704:	2800      	cmp	r0, #0
 8001706:	d105      	bne.n	8001714 <initialize_mpu.isra.0+0x5c>
 8001708:	2308      	movs	r3, #8
 800170a:	221c      	movs	r2, #28
 800170c:	0029      	movs	r1, r5
 800170e:	68e6      	ldr	r6, [r4, #12]
 8001710:	6860      	ldr	r0, [r4, #4]
 8001712:	47b0      	blx	r6
 8001714:	b004      	add	sp, #16
 8001716:	bd70      	pop	{r4, r5, r6, pc}
 8001718:	2004      	movs	r0, #4
 800171a:	e7fb      	b.n	8001714 <initialize_mpu.isra.0+0x5c>

0800171c <console_echo.isra.0>:
 800171c:	b510      	push	{r4, lr}
 800171e:	6803      	ldr	r3, [r0, #0]
 8001720:	6b9a      	ldr	r2, [r3, #56]	@ 0x38
 8001722:	6818      	ldr	r0, [r3, #0]
 8001724:	4790      	blx	r2
 8001726:	bd10      	pop	{r4, pc}

08001728 <clock_us.isra.0>:
 8001728:	b510      	push	{r4, lr}
 800172a:	c80c      	ldmia	r0!, {r2, r3}
 800172c:	6810      	ldr	r0, [r2, #0]
 800172e:	4798      	blx	r3
 8001730:	bd10      	pop	{r4, pc}

08001732 <send>:
 8001732:	b570      	push	{r4, r5, r6, lr}
 8001734:	0004      	movs	r4, r0
 8001736:	f7ff f9c0 	bl	8000aba <rtos_text>
 800173a:	4908      	ldr	r1, [pc, #32]	@ (800175c <send+0x2a>)
 800173c:	f7fe fe66 	bl	800040c <text_append>
 8001740:	6820      	ldr	r0, [r4, #0]
 8001742:	f7ff fff1 	bl	8001728 <clock_us.isra.0>
 8001746:	6823      	ldr	r3, [r4, #0]
 8001748:	681b      	ldr	r3, [r3, #0]
 800174a:	681d      	ldr	r5, [r3, #0]
 800174c:	6b9c      	ldr	r4, [r3, #56]	@ 0x38
 800174e:	f7ff f9b4 	bl	8000aba <rtos_text>
 8001752:	0001      	movs	r1, r0
 8001754:	0028      	movs	r0, r5
 8001756:	47a0      	blx	r4
 8001758:	bd70      	pop	{r4, r5, r6, pc}
 800175a:	46c0      	nop			@ (mov r8, r8)
 800175c:	08007cd5 	.word	0x08007cd5

08001760 <event_line>:
 8001760:	b570      	push	{r4, r5, r6, lr}
 8001762:	0016      	movs	r6, r2
 8001764:	000c      	movs	r4, r1
 8001766:	0005      	movs	r5, r0
 8001768:	f7ff f9a7 	bl	8000aba <rtos_text>
 800176c:	0031      	movs	r1, r6
 800176e:	f7fe fe5f 	bl	8000430 <text_start>
 8001772:	f7ff f9a2 	bl	8000aba <rtos_text>
 8001776:	2300      	movs	r3, #0
 8001778:	6822      	ldr	r2, [r4, #0]
 800177a:	4917      	ldr	r1, [pc, #92]	@ (80017d8 <event_line+0x78>)
 800177c:	f7fe fe9c 	bl	80004b8 <text_key>
 8001780:	f7ff f99b 	bl	8000aba <rtos_text>
 8001784:	68a2      	ldr	r2, [r4, #8]
 8001786:	68e3      	ldr	r3, [r4, #12]
 8001788:	4914      	ldr	r1, [pc, #80]	@ (80017dc <event_line+0x7c>)
 800178a:	f7fe fe95 	bl	80004b8 <text_key>
 800178e:	f7ff f994 	bl	8000aba <rtos_text>
 8001792:	4913      	ldr	r1, [pc, #76]	@ (80017e0 <event_line+0x80>)
 8001794:	f7fe fe3a 	bl	800040c <text_append>
 8001798:	f7ff f98f 	bl	8000aba <rtos_text>
 800179c:	7c22      	ldrb	r2, [r4, #16]
 800179e:	4911      	ldr	r1, [pc, #68]	@ (80017e4 <event_line+0x84>)
 80017a0:	1e53      	subs	r3, r2, #1
 80017a2:	2b04      	cmp	r3, #4
 80017a4:	d803      	bhi.n	80017ae <event_line+0x4e>
 80017a6:	4b10      	ldr	r3, [pc, #64]	@ (80017e8 <event_line+0x88>)
 80017a8:	0092      	lsls	r2, r2, #2
 80017aa:	189b      	adds	r3, r3, r2
 80017ac:	69d9      	ldr	r1, [r3, #28]
 80017ae:	f7fe fe2d 	bl	800040c <text_append>
 80017b2:	f7ff f982 	bl	8000aba <rtos_text>
 80017b6:	490d      	ldr	r1, [pc, #52]	@ (80017ec <event_line+0x8c>)
 80017b8:	f7fe fe28 	bl	800040c <text_append>
 80017bc:	f7ff f97d 	bl	8000aba <rtos_text>
 80017c0:	6961      	ldr	r1, [r4, #20]
 80017c2:	f7fe fe68 	bl	8000496 <text_i32>
 80017c6:	f7ff f978 	bl	8000aba <rtos_text>
 80017ca:	4909      	ldr	r1, [pc, #36]	@ (80017f0 <event_line+0x90>)
 80017cc:	f7fe fe1e 	bl	800040c <text_append>
 80017d0:	0028      	movs	r0, r5
 80017d2:	f7ff ffae 	bl	8001732 <send>
 80017d6:	bd70      	pop	{r4, r5, r6, pc}
 80017d8:	08007777 	.word	0x08007777
 80017dc:	0800777d 	.word	0x0800777d
 80017e0:	08007784 	.word	0x08007784
 80017e4:	0800776f 	.word	0x0800776f
 80017e8:	08007550 	.word	0x08007550
 80017ec:	0800778b 	.word	0x0800778b
 80017f0:	08007793 	.word	0x08007793

080017f4 <stat_line>:
 80017f4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 80017f6:	000d      	movs	r5, r1
 80017f8:	0014      	movs	r4, r2
 80017fa:	0006      	movs	r6, r0
 80017fc:	f7ff f95d 	bl	8000aba <rtos_text>
 8001800:	491a      	ldr	r1, [pc, #104]	@ (800186c <stat_line+0x78>)
 8001802:	f7fe fe15 	bl	8000430 <text_start>
 8001806:	f7ff f958 	bl	8000aba <rtos_text>
 800180a:	0029      	movs	r1, r5
 800180c:	f7fe fdfe 	bl	800040c <text_append>
 8001810:	f7ff f953 	bl	8000aba <rtos_text>
 8001814:	68a5      	ldr	r5, [r4, #8]
 8001816:	2300      	movs	r3, #0
 8001818:	002a      	movs	r2, r5
 800181a:	4915      	ldr	r1, [pc, #84]	@ (8001870 <stat_line+0x7c>)
 800181c:	f7fe fe4c 	bl	80004b8 <text_key>
 8001820:	f7ff f94b 	bl	8000aba <rtos_text>
 8001824:	1e2a      	subs	r2, r5, #0
 8001826:	d000      	beq.n	800182a <stat_line+0x36>
 8001828:	68e2      	ldr	r2, [r4, #12]
 800182a:	2300      	movs	r3, #0
 800182c:	4911      	ldr	r1, [pc, #68]	@ (8001874 <stat_line+0x80>)
 800182e:	f7fe fe43 	bl	80004b8 <text_key>
 8001832:	f7ff f942 	bl	8000aba <rtos_text>
 8001836:	2200      	movs	r2, #0
 8001838:	0007      	movs	r7, r0
 800183a:	0013      	movs	r3, r2
 800183c:	4295      	cmp	r5, r2
 800183e:	d006      	beq.n	800184e <stat_line+0x5a>
 8001840:	6820      	ldr	r0, [r4, #0]
 8001842:	6861      	ldr	r1, [r4, #4]
 8001844:	002a      	movs	r2, r5
 8001846:	f003 fb43 	bl	8004ed0 <__aeabi_uldivmod>
 800184a:	0002      	movs	r2, r0
 800184c:	000b      	movs	r3, r1
 800184e:	0038      	movs	r0, r7
 8001850:	4909      	ldr	r1, [pc, #36]	@ (8001878 <stat_line+0x84>)
 8001852:	f7fe fe31 	bl	80004b8 <text_key>
 8001856:	f7ff f930 	bl	8000aba <rtos_text>
 800185a:	2300      	movs	r3, #0
 800185c:	6922      	ldr	r2, [r4, #16]
 800185e:	4907      	ldr	r1, [pc, #28]	@ (800187c <stat_line+0x88>)
 8001860:	f7fe fe2a 	bl	80004b8 <text_key>
 8001864:	0030      	movs	r0, r6
 8001866:	f7ff ff64 	bl	8001732 <send>
 800186a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 800186c:	08007745 	.word	0x08007745
 8001870:	08007750 	.word	0x08007750
 8001874:	08007754 	.word	0x08007754
 8001878:	0800775d 	.word	0x0800775d
 800187c:	08007766 	.word	0x08007766

08001880 <jitter_line>:
 8001880:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8001882:	000e      	movs	r6, r1
 8001884:	0014      	movs	r4, r2
 8001886:	0005      	movs	r5, r0
 8001888:	f7ff f917 	bl	8000aba <rtos_text>
 800188c:	492c      	ldr	r1, [pc, #176]	@ (8001940 <jitter_line+0xc0>)
 800188e:	f7fe fdcf 	bl	8000430 <text_start>
 8001892:	f7ff f912 	bl	8000aba <rtos_text>
 8001896:	0031      	movs	r1, r6
 8001898:	f7fe fdb8 	bl	800040c <text_append>
 800189c:	f7ff f90d 	bl	8000aba <rtos_text>
 80018a0:	69a7      	ldr	r7, [r4, #24]
 80018a2:	2300      	movs	r3, #0
 80018a4:	003a      	movs	r2, r7
 80018a6:	4927      	ldr	r1, [pc, #156]	@ (8001944 <jitter_line+0xc4>)
 80018a8:	f7fe fe06 	bl	80004b8 <text_key>
 80018ac:	f7ff f905 	bl	8000aba <rtos_text>
 80018b0:	4925      	ldr	r1, [pc, #148]	@ (8001948 <jitter_line+0xc8>)
 80018b2:	f7fe fdab 	bl	800040c <text_append>
 80018b6:	f7ff f900 	bl	8000aba <rtos_text>
 80018ba:	6921      	ldr	r1, [r4, #16]
 80018bc:	f7fe fdeb 	bl	8000496 <text_i32>
 80018c0:	f7ff f8fb 	bl	8000aba <rtos_text>
 80018c4:	4921      	ldr	r1, [pc, #132]	@ (800194c <jitter_line+0xcc>)
 80018c6:	f7fe fda1 	bl	800040c <text_append>
 80018ca:	f7ff f8f6 	bl	8000aba <rtos_text>
 80018ce:	6961      	ldr	r1, [r4, #20]
 80018d0:	f7fe fde1 	bl	8000496 <text_i32>
 80018d4:	f7ff f8f1 	bl	8000aba <rtos_text>
 80018d8:	2200      	movs	r2, #0
 80018da:	9001      	str	r0, [sp, #4]
 80018dc:	0013      	movs	r3, r2
 80018de:	4297      	cmp	r7, r2
 80018e0:	d006      	beq.n	80018f0 <jitter_line+0x70>
 80018e2:	68a0      	ldr	r0, [r4, #8]
 80018e4:	68e1      	ldr	r1, [r4, #12]
 80018e6:	003a      	movs	r2, r7
 80018e8:	f003 faf2 	bl	8004ed0 <__aeabi_uldivmod>
 80018ec:	0002      	movs	r2, r0
 80018ee:	000b      	movs	r3, r1
 80018f0:	4917      	ldr	r1, [pc, #92]	@ (8001950 <jitter_line+0xd0>)
 80018f2:	9801      	ldr	r0, [sp, #4]
 80018f4:	f7fe fde0 	bl	80004b8 <text_key>
 80018f8:	f7ff f8df 	bl	8000aba <rtos_text>
 80018fc:	69e2      	ldr	r2, [r4, #28]
 80018fe:	2300      	movs	r3, #0
 8001900:	4914      	ldr	r1, [pc, #80]	@ (8001954 <jitter_line+0xd4>)
 8001902:	f7fe fdd9 	bl	80004b8 <text_key>
 8001906:	0028      	movs	r0, r5
 8001908:	f7ff ff13 	bl	8001732 <send>
 800190c:	f7ff f8d5 	bl	8000aba <rtos_text>
 8001910:	4911      	ldr	r1, [pc, #68]	@ (8001958 <jitter_line+0xd8>)
 8001912:	f7fe fd8d 	bl	8000430 <text_start>
 8001916:	f7ff f8d0 	bl	8000aba <rtos_text>
 800191a:	0031      	movs	r1, r6
 800191c:	0026      	movs	r6, r4
 800191e:	f7fe fd75 	bl	800040c <text_append>
 8001922:	3620      	adds	r6, #32
 8001924:	3438      	adds	r4, #56	@ 0x38
 8001926:	f7ff f8c8 	bl	8000aba <rtos_text>
 800192a:	ce04      	ldmia	r6!, {r2}
 800192c:	2300      	movs	r3, #0
 800192e:	490b      	ldr	r1, [pc, #44]	@ (800195c <jitter_line+0xdc>)
 8001930:	f7fe fdc2 	bl	80004b8 <text_key>
 8001934:	42a6      	cmp	r6, r4
 8001936:	d1f6      	bne.n	8001926 <jitter_line+0xa6>
 8001938:	0028      	movs	r0, r5
 800193a:	f7ff fefa 	bl	8001732 <send>
 800193e:	bdf7      	pop	{r0, r1, r2, r4, r5, r6, r7, pc}
 8001940:	0800779b 	.word	0x0800779b
 8001944:	08007750 	.word	0x08007750
 8001948:	08007754 	.word	0x08007754
 800194c:	08007766 	.word	0x08007766
 8001950:	080077a8 	.word	0x080077a8
 8001954:	080077b5 	.word	0x080077b5
 8001958:	080077be 	.word	0x080077be
 800195c:	08007a9b 	.word	0x08007a9b

08001960 <add_event>:
 8001960:	b5f0      	push	{r4, r5, r6, r7, lr}
 8001962:	b08d      	sub	sp, #52	@ 0x34
 8001964:	0004      	movs	r4, r0
 8001966:	9102      	str	r1, [sp, #8]
 8001968:	9203      	str	r2, [sp, #12]
 800196a:	f3ef 8510 	mrs	r5, PRIMASK
 800196e:	b672      	cpsid	i
 8001970:	6800      	ldr	r0, [r0, #0]
 8001972:	f7ff fed9 	bl	8001728 <clock_us.isra.0>
 8001976:	23fa      	movs	r3, #250	@ 0xfa
 8001978:	00db      	lsls	r3, r3, #3
 800197a:	18e3      	adds	r3, r4, r3
 800197c:	681a      	ldr	r2, [r3, #0]
 800197e:	685b      	ldr	r3, [r3, #4]
 8001980:	1a80      	subs	r0, r0, r2
 8001982:	4199      	sbcs	r1, r3
 8001984:	22fa      	movs	r2, #250	@ 0xfa
 8001986:	2300      	movs	r3, #0
 8001988:	0092      	lsls	r2, r2, #2
 800198a:	f003 faa1 	bl	8004ed0 <__aeabi_uldivmod>
 800198e:	27c2      	movs	r7, #194	@ 0xc2
 8001990:	2618      	movs	r6, #24
 8001992:	9004      	str	r0, [sp, #16]
 8001994:	9105      	str	r1, [sp, #20]
 8001996:	00bf      	lsls	r7, r7, #2
 8001998:	5de3      	ldrb	r3, [r4, r7]
 800199a:	435e      	muls	r6, r3
 800199c:	23c1      	movs	r3, #193	@ 0xc1
 800199e:	009b      	lsls	r3, r3, #2
 80019a0:	58e2      	ldr	r2, [r4, r3]
 80019a2:	3604      	adds	r6, #4
 80019a4:	3201      	adds	r2, #1
 80019a6:	19a6      	adds	r6, r4, r6
 80019a8:	0011      	movs	r1, r2
 80019aa:	50e2      	str	r2, [r4, r3]
 80019ac:	0030      	movs	r0, r6
 80019ae:	9201      	str	r2, [sp, #4]
 80019b0:	f7fe fc1c 	bl	80001ec <put_u32>
 80019b4:	9902      	ldr	r1, [sp, #8]
 80019b6:	1d30      	adds	r0, r6, #4
 80019b8:	f7fe fc18 	bl	80001ec <put_u32>
 80019bc:	0030      	movs	r0, r6
 80019be:	9904      	ldr	r1, [sp, #16]
 80019c0:	3008      	adds	r0, #8
 80019c2:	f7fe fc13 	bl	80001ec <put_u32>
 80019c6:	0030      	movs	r0, r6
 80019c8:	9905      	ldr	r1, [sp, #20]
 80019ca:	300c      	adds	r0, #12
 80019cc:	f7fe fc0e 	bl	80001ec <put_u32>
 80019d0:	0030      	movs	r0, r6
 80019d2:	9903      	ldr	r1, [sp, #12]
 80019d4:	3010      	adds	r0, #16
 80019d6:	f7fe fc09 	bl	80001ec <put_u32>
 80019da:	2114      	movs	r1, #20
 80019dc:	0030      	movs	r0, r6
 80019de:	f7fe fc19 	bl	8000214 <crc32_bytes>
 80019e2:	0001      	movs	r1, r0
 80019e4:	0030      	movs	r0, r6
 80019e6:	3014      	adds	r0, #20
 80019e8:	f7fe fc00 	bl	80001ec <put_u32>
 80019ec:	221f      	movs	r2, #31
 80019ee:	5de3      	ldrb	r3, [r4, r7]
 80019f0:	3301      	adds	r3, #1
 80019f2:	4013      	ands	r3, r2
 80019f4:	4a0d      	ldr	r2, [pc, #52]	@ (8001a2c <add_event+0xcc>)
 80019f6:	55e3      	strb	r3, [r4, r7]
 80019f8:	5ca3      	ldrb	r3, [r4, r2]
 80019fa:	2b1f      	cmp	r3, #31
 80019fc:	d801      	bhi.n	8001a02 <add_event+0xa2>
 80019fe:	3301      	adds	r3, #1
 8001a00:	54a3      	strb	r3, [r4, r2]
 8001a02:	9b01      	ldr	r3, [sp, #4]
 8001a04:	9a02      	ldr	r2, [sp, #8]
 8001a06:	9306      	str	r3, [sp, #24]
 8001a08:	9b04      	ldr	r3, [sp, #16]
 8001a0a:	9308      	str	r3, [sp, #32]
 8001a0c:	9b05      	ldr	r3, [sp, #20]
 8001a0e:	9309      	str	r3, [sp, #36]	@ 0x24
 8001a10:	ab06      	add	r3, sp, #24
 8001a12:	741a      	strb	r2, [r3, #16]
 8001a14:	9b03      	ldr	r3, [sp, #12]
 8001a16:	930b      	str	r3, [sp, #44]	@ 0x2c
 8001a18:	f385 8810 	msr	PRIMASK, r5
 8001a1c:	4a04      	ldr	r2, [pc, #16]	@ (8001a30 <add_event+0xd0>)
 8001a1e:	0020      	movs	r0, r4
 8001a20:	a906      	add	r1, sp, #24
 8001a22:	f7ff fe9d 	bl	8001760 <event_line>
 8001a26:	b00d      	add	sp, #52	@ 0x34
 8001a28:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8001a2a:	46c0      	nop			@ (mov r8, r8)
 8001a2c:	00000309 	.word	0x00000309
 8001a30:	080077c9 	.word	0x080077c9

08001a34 <status_line>:
 8001a34:	b5f0      	push	{r4, r5, r6, r7, lr}
 8001a36:	0004      	movs	r4, r0
 8001a38:	b089      	sub	sp, #36	@ 0x24
 8001a3a:	f3ef 8710 	mrs	r7, PRIMASK
 8001a3e:	b672      	cpsid	i
 8001a40:	6800      	ldr	r0, [r0, #0]
 8001a42:	f7ff fe71 	bl	8001728 <clock_us.isra.0>
 8001a46:	4b38      	ldr	r3, [pc, #224]	@ (8001b28 <status_line+0xf4>)
 8001a48:	9107      	str	r1, [sp, #28]
 8001a4a:	5ce3      	ldrb	r3, [r4, r3]
 8001a4c:	0005      	movs	r5, r0
 8001a4e:	9302      	str	r3, [sp, #8]
 8001a50:	4b36      	ldr	r3, [pc, #216]	@ (8001b2c <status_line+0xf8>)
 8001a52:	5ce3      	ldrb	r3, [r4, r3]
 8001a54:	9303      	str	r3, [sp, #12]
 8001a56:	4b36      	ldr	r3, [pc, #216]	@ (8001b30 <status_line+0xfc>)
 8001a58:	58e3      	ldr	r3, [r4, r3]
 8001a5a:	9304      	str	r3, [sp, #16]
 8001a5c:	4b35      	ldr	r3, [pc, #212]	@ (8001b34 <status_line+0x100>)
 8001a5e:	5ce3      	ldrb	r3, [r4, r3]
 8001a60:	9301      	str	r3, [sp, #4]
 8001a62:	23c1      	movs	r3, #193	@ 0xc1
 8001a64:	009b      	lsls	r3, r3, #2
 8001a66:	58e3      	ldr	r3, [r4, r3]
 8001a68:	9305      	str	r3, [sp, #20]
 8001a6a:	238c      	movs	r3, #140	@ 0x8c
 8001a6c:	011b      	lsls	r3, r3, #4
 8001a6e:	5ee3      	ldrsh	r3, [r4, r3]
 8001a70:	9306      	str	r3, [sp, #24]
 8001a72:	4b31      	ldr	r3, [pc, #196]	@ (8001b38 <status_line+0x104>)
 8001a74:	5ce6      	ldrb	r6, [r4, r3]
 8001a76:	f387 8810 	msr	PRIMASK, r7
 8001a7a:	f7ff f81e 	bl	8000aba <rtos_text>
 8001a7e:	492f      	ldr	r1, [pc, #188]	@ (8001b3c <status_line+0x108>)
 8001a80:	f7fe fcd6 	bl	8000430 <text_start>
 8001a84:	f7ff f819 	bl	8000aba <rtos_text>
 8001a88:	002a      	movs	r2, r5
 8001a8a:	9b07      	ldr	r3, [sp, #28]
 8001a8c:	492c      	ldr	r1, [pc, #176]	@ (8001b40 <status_line+0x10c>)
 8001a8e:	f7fe fd13 	bl	80004b8 <text_key>
 8001a92:	f7ff f812 	bl	8000aba <rtos_text>
 8001a96:	492b      	ldr	r1, [pc, #172]	@ (8001b44 <status_line+0x110>)
 8001a98:	f7fe fcb8 	bl	800040c <text_append>
 8001a9c:	f7ff f80d 	bl	8000aba <rtos_text>
 8001aa0:	0005      	movs	r5, r0
 8001aa2:	9802      	ldr	r0, [sp, #8]
 8001aa4:	f7fe fd4c 	bl	8000540 <io_status_name>
 8001aa8:	0001      	movs	r1, r0
 8001aaa:	0028      	movs	r0, r5
 8001aac:	f7fe fcae 	bl	800040c <text_append>
 8001ab0:	f7ff f803 	bl	8000aba <rtos_text>
 8001ab4:	2300      	movs	r3, #0
 8001ab6:	9a04      	ldr	r2, [sp, #16]
 8001ab8:	4923      	ldr	r1, [pc, #140]	@ (8001b48 <status_line+0x114>)
 8001aba:	f7fe fcfd 	bl	80004b8 <text_key>
 8001abe:	f7fe fffc 	bl	8000aba <rtos_text>
 8001ac2:	4922      	ldr	r1, [pc, #136]	@ (8001b4c <status_line+0x118>)
 8001ac4:	f7fe fca2 	bl	800040c <text_append>
 8001ac8:	f7fe fff7 	bl	8000aba <rtos_text>
 8001acc:	0005      	movs	r5, r0
 8001ace:	9803      	ldr	r0, [sp, #12]
 8001ad0:	f7fe fd36 	bl	8000540 <io_status_name>
 8001ad4:	0001      	movs	r1, r0
 8001ad6:	0028      	movs	r0, r5
 8001ad8:	f7fe fc98 	bl	800040c <text_append>
 8001adc:	f7fe ffed 	bl	8000aba <rtos_text>
 8001ae0:	491b      	ldr	r1, [pc, #108]	@ (8001b50 <status_line+0x11c>)
 8001ae2:	f7fe fc93 	bl	800040c <text_append>
 8001ae6:	f7fe ffe8 	bl	8000aba <rtos_text>
 8001aea:	9906      	ldr	r1, [sp, #24]
 8001aec:	f7fe fcd3 	bl	8000496 <text_i32>
 8001af0:	f7fe ffe3 	bl	8000aba <rtos_text>
 8001af4:	4917      	ldr	r1, [pc, #92]	@ (8001b54 <status_line+0x120>)
 8001af6:	2e00      	cmp	r6, #0
 8001af8:	d000      	beq.n	8001afc <status_line+0xc8>
 8001afa:	4917      	ldr	r1, [pc, #92]	@ (8001b58 <status_line+0x124>)
 8001afc:	f7fe fc86 	bl	800040c <text_append>
 8001b00:	f7fe ffdb 	bl	8000aba <rtos_text>
 8001b04:	9a01      	ldr	r2, [sp, #4]
 8001b06:	2300      	movs	r3, #0
 8001b08:	4914      	ldr	r1, [pc, #80]	@ (8001b5c <status_line+0x128>)
 8001b0a:	f7fe fcd5 	bl	80004b8 <text_key>
 8001b0e:	f7fe ffd4 	bl	8000aba <rtos_text>
 8001b12:	2300      	movs	r3, #0
 8001b14:	4912      	ldr	r1, [pc, #72]	@ (8001b60 <status_line+0x12c>)
 8001b16:	9a05      	ldr	r2, [sp, #20]
 8001b18:	f7fe fcce 	bl	80004b8 <text_key>
 8001b1c:	0020      	movs	r0, r4
 8001b1e:	f7ff fe08 	bl	8001732 <send>
 8001b22:	b009      	add	sp, #36	@ 0x24
 8001b24:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8001b26:	46c0      	nop			@ (mov r8, r8)
 8001b28:	000008ce 	.word	0x000008ce
 8001b2c:	000008cf 	.word	0x000008cf
 8001b30:	000007cc 	.word	0x000007cc
 8001b34:	00000309 	.word	0x00000309
 8001b38:	000007b9 	.word	0x000007b9
 8001b3c:	080077e5 	.word	0x080077e5
 8001b40:	080077ec 	.word	0x080077ec
 8001b44:	08007a76 	.word	0x08007a76
 8001b48:	080077f3 	.word	0x080077f3
 8001b4c:	080077fd 	.word	0x080077fd
 8001b50:	08007803 	.word	0x08007803
 8001b54:	080077d9 	.word	0x080077d9
 8001b58:	080077cf 	.word	0x080077cf
 8001b5c:	0800780e 	.word	0x0800780e
 8001b60:	08007777 	.word	0x08007777

08001b64 <prvIdleTask>:
 8001b64:	b510      	push	{r4, lr}
 8001b66:	4b04      	ldr	r3, [pc, #16]	@ (8001b78 <prvIdleTask+0x14>)
 8001b68:	689b      	ldr	r3, [r3, #8]
 8001b6a:	2b01      	cmp	r3, #1
 8001b6c:	d901      	bls.n	8001b72 <prvIdleTask+0xe>
 8001b6e:	f004 f909 	bl	8005d84 <vPortYield>
 8001b72:	46c0      	nop			@ (mov r8, r8)
 8001b74:	e7f7      	b.n	8001b66 <prvIdleTask+0x2>
 8001b76:	46c0      	nop			@ (mov r8, r8)
 8001b78:	200001e0 	.word	0x200001e0

08001b7c <recorder_report>:
 8001b7c:	b5f0      	push	{r4, r5, r6, r7, lr}
 8001b7e:	0007      	movs	r7, r0
 8001b80:	b091      	sub	sp, #68	@ 0x44
 8001b82:	f3ef 8310 	mrs	r3, PRIMASK
 8001b86:	930f      	str	r3, [sp, #60]	@ 0x3c
 8001b88:	b672      	cpsid	i
 8001b8a:	6800      	ldr	r0, [r0, #0]
 8001b8c:	f7ff fdcc 	bl	8001728 <clock_us.isra.0>
 8001b90:	23fb      	movs	r3, #251	@ 0xfb
 8001b92:	00db      	lsls	r3, r3, #3
 8001b94:	18fb      	adds	r3, r7, r3
 8001b96:	681a      	ldr	r2, [r3, #0]
 8001b98:	685b      	ldr	r3, [r3, #4]
 8001b9a:	1a80      	subs	r0, r0, r2
 8001b9c:	4199      	sbcs	r1, r3
 8001b9e:	2381      	movs	r3, #129	@ 0x81
 8001ba0:	011b      	lsls	r3, r3, #4
 8001ba2:	18fb      	adds	r3, r7, r3
 8001ba4:	685c      	ldr	r4, [r3, #4]
 8001ba6:	681b      	ldr	r3, [r3, #0]
 8001ba8:	9300      	str	r3, [sp, #0]
 8001baa:	9401      	str	r4, [sp, #4]
 8001bac:	4bf1      	ldr	r3, [pc, #964]	@ (8001f74 <recorder_report+0x3f8>)
 8001bae:	0005      	movs	r5, r0
 8001bb0:	18fb      	adds	r3, r7, r3
 8001bb2:	685c      	ldr	r4, [r3, #4]
 8001bb4:	681b      	ldr	r3, [r3, #0]
 8001bb6:	9302      	str	r3, [sp, #8]
 8001bb8:	9403      	str	r4, [sp, #12]
 8001bba:	4bef      	ldr	r3, [pc, #956]	@ (8001f78 <recorder_report+0x3fc>)
 8001bbc:	000e      	movs	r6, r1
 8001bbe:	5cfb      	ldrb	r3, [r7, r3]
 8001bc0:	9305      	str	r3, [sp, #20]
 8001bc2:	2382      	movs	r3, #130	@ 0x82
 8001bc4:	011b      	lsls	r3, r3, #4
 8001bc6:	58fb      	ldr	r3, [r7, r3]
 8001bc8:	9306      	str	r3, [sp, #24]
 8001bca:	4bec      	ldr	r3, [pc, #944]	@ (8001f7c <recorder_report+0x400>)
 8001bcc:	58fb      	ldr	r3, [r7, r3]
 8001bce:	9307      	str	r3, [sp, #28]
 8001bd0:	683b      	ldr	r3, [r7, #0]
 8001bd2:	681a      	ldr	r2, [r3, #0]
 8001bd4:	695b      	ldr	r3, [r3, #20]
 8001bd6:	6810      	ldr	r0, [r2, #0]
 8001bd8:	4798      	blx	r3
 8001bda:	4be9      	ldr	r3, [pc, #932]	@ (8001f80 <recorder_report+0x404>)
 8001bdc:	58fb      	ldr	r3, [r7, r3]
 8001bde:	1ac3      	subs	r3, r0, r3
 8001be0:	9308      	str	r3, [sp, #32]
 8001be2:	683b      	ldr	r3, [r7, #0]
 8001be4:	681a      	ldr	r2, [r3, #0]
 8001be6:	699b      	ldr	r3, [r3, #24]
 8001be8:	6810      	ldr	r0, [r2, #0]
 8001bea:	4798      	blx	r3
 8001bec:	4be5      	ldr	r3, [pc, #916]	@ (8001f84 <recorder_report+0x408>)
 8001bee:	58fb      	ldr	r3, [r7, r3]
 8001bf0:	1ac3      	subs	r3, r0, r3
 8001bf2:	9309      	str	r3, [sp, #36]	@ 0x24
 8001bf4:	4be4      	ldr	r3, [pc, #912]	@ (8001f88 <recorder_report+0x40c>)
 8001bf6:	58fb      	ldr	r3, [r7, r3]
 8001bf8:	930a      	str	r3, [sp, #40]	@ 0x28
 8001bfa:	683b      	ldr	r3, [r7, #0]
 8001bfc:	681a      	ldr	r2, [r3, #0]
 8001bfe:	69db      	ldr	r3, [r3, #28]
 8001c00:	6810      	ldr	r0, [r2, #0]
 8001c02:	4798      	blx	r3
 8001c04:	2383      	movs	r3, #131	@ 0x83
 8001c06:	011b      	lsls	r3, r3, #4
 8001c08:	58fb      	ldr	r3, [r7, r3]
 8001c0a:	4ce0      	ldr	r4, [pc, #896]	@ (8001f8c <recorder_report+0x410>)
 8001c0c:	1ac3      	subs	r3, r0, r3
 8001c0e:	930b      	str	r3, [sp, #44]	@ 0x2c
 8001c10:	4bdf      	ldr	r3, [pc, #892]	@ (8001f90 <recorder_report+0x414>)
 8001c12:	2100      	movs	r1, #0
 8001c14:	58fb      	ldr	r3, [r7, r3]
 8001c16:	0020      	movs	r0, r4
 8001c18:	930c      	str	r3, [sp, #48]	@ 0x30
 8001c1a:	2384      	movs	r3, #132	@ 0x84
 8001c1c:	011b      	lsls	r3, r3, #4
 8001c1e:	58fb      	ldr	r3, [r7, r3]
 8001c20:	930d      	str	r3, [sp, #52]	@ 0x34
 8001c22:	4bdc      	ldr	r3, [pc, #880]	@ (8001f94 <recorder_report+0x418>)
 8001c24:	58fa      	ldr	r2, [r7, r3]
 8001c26:	4bdc      	ldr	r3, [pc, #880]	@ (8001f98 <recorder_report+0x41c>)
 8001c28:	58fb      	ldr	r3, [r7, r3]
 8001c2a:	1ad3      	subs	r3, r2, r3
 8001c2c:	22ec      	movs	r2, #236	@ 0xec
 8001c2e:	0052      	lsls	r2, r2, #1
 8001c30:	930e      	str	r3, [sp, #56]	@ 0x38
 8001c32:	f005 fc11 	bl	8007458 <memset>
 8001c36:	23e1      	movs	r3, #225	@ 0xe1
 8001c38:	0020      	movs	r0, r4
 8001c3a:	00db      	lsls	r3, r3, #3
 8001c3c:	18f9      	adds	r1, r7, r3
 8001c3e:	2218      	movs	r2, #24
 8001c40:	30d8      	adds	r0, #216	@ 0xd8
 8001c42:	f005 fc11 	bl	8007468 <memcpy>
 8001c46:	23e4      	movs	r3, #228	@ 0xe4
 8001c48:	0020      	movs	r0, r4
 8001c4a:	00db      	lsls	r3, r3, #3
 8001c4c:	18f9      	adds	r1, r7, r3
 8001c4e:	2218      	movs	r2, #24
 8001c50:	30f0      	adds	r0, #240	@ 0xf0
 8001c52:	f005 fc09 	bl	8007468 <memcpy>
 8001c56:	0020      	movs	r0, r4
 8001c58:	23e7      	movs	r3, #231	@ 0xe7
 8001c5a:	3009      	adds	r0, #9
 8001c5c:	00db      	lsls	r3, r3, #3
 8001c5e:	18f9      	adds	r1, r7, r3
 8001c60:	2240      	movs	r2, #64	@ 0x40
 8001c62:	30ff      	adds	r0, #255	@ 0xff
 8001c64:	f005 fc00 	bl	8007468 <memcpy>
 8001c68:	0020      	movs	r0, r4
 8001c6a:	23ef      	movs	r3, #239	@ 0xef
 8001c6c:	3049      	adds	r0, #73	@ 0x49
 8001c6e:	00db      	lsls	r3, r3, #3
 8001c70:	18f9      	adds	r1, r7, r3
 8001c72:	2240      	movs	r2, #64	@ 0x40
 8001c74:	30ff      	adds	r0, #255	@ 0xff
 8001c76:	f005 fbf7 	bl	8007468 <memcpy>
 8001c7a:	9900      	ldr	r1, [sp, #0]
 8001c7c:	9a01      	ldr	r2, [sp, #4]
 8001c7e:	0023      	movs	r3, r4
 8001c80:	3389      	adds	r3, #137	@ 0x89
 8001c82:	33ff      	adds	r3, #255	@ 0xff
 8001c84:	601d      	str	r5, [r3, #0]
 8001c86:	605e      	str	r6, [r3, #4]
 8001c88:	0023      	movs	r3, r4
 8001c8a:	3399      	adds	r3, #153	@ 0x99
 8001c8c:	33ff      	adds	r3, #255	@ 0xff
 8001c8e:	6019      	str	r1, [r3, #0]
 8001c90:	605a      	str	r2, [r3, #4]
 8001c92:	9902      	ldr	r1, [sp, #8]
 8001c94:	9a03      	ldr	r2, [sp, #12]
 8001c96:	0023      	movs	r3, r4
 8001c98:	33a1      	adds	r3, #161	@ 0xa1
 8001c9a:	33ff      	adds	r3, #255	@ 0xff
 8001c9c:	6019      	str	r1, [r3, #0]
 8001c9e:	605a      	str	r2, [r3, #4]
 8001ca0:	23d4      	movs	r3, #212	@ 0xd4
 8001ca2:	9a05      	ldr	r2, [sp, #20]
 8001ca4:	005b      	lsls	r3, r3, #1
 8001ca6:	50e2      	str	r2, [r4, r3]
 8001ca8:	9a06      	ldr	r2, [sp, #24]
 8001caa:	3304      	adds	r3, #4
 8001cac:	50e2      	str	r2, [r4, r3]
 8001cae:	9a07      	ldr	r2, [sp, #28]
 8001cb0:	330c      	adds	r3, #12
 8001cb2:	50e2      	str	r2, [r4, r3]
 8001cb4:	9a08      	ldr	r2, [sp, #32]
 8001cb6:	3304      	adds	r3, #4
 8001cb8:	50e2      	str	r2, [r4, r3]
 8001cba:	9a09      	ldr	r2, [sp, #36]	@ 0x24
 8001cbc:	3304      	adds	r3, #4
 8001cbe:	50e2      	str	r2, [r4, r3]
 8001cc0:	9a0a      	ldr	r2, [sp, #40]	@ 0x28
 8001cc2:	3304      	adds	r3, #4
 8001cc4:	50e2      	str	r2, [r4, r3]
 8001cc6:	9a0b      	ldr	r2, [sp, #44]	@ 0x2c
 8001cc8:	3304      	adds	r3, #4
 8001cca:	50e2      	str	r2, [r4, r3]
 8001ccc:	9a0c      	ldr	r2, [sp, #48]	@ 0x30
 8001cce:	3304      	adds	r3, #4
 8001cd0:	50e2      	str	r2, [r4, r3]
 8001cd2:	9a0d      	ldr	r2, [sp, #52]	@ 0x34
 8001cd4:	3304      	adds	r3, #4
 8001cd6:	50e2      	str	r2, [r4, r3]
 8001cd8:	9a0e      	ldr	r2, [sp, #56]	@ 0x38
 8001cda:	3304      	adds	r3, #4
 8001cdc:	50e2      	str	r2, [r4, r3]
 8001cde:	23c6      	movs	r3, #198	@ 0xc6
 8001ce0:	00db      	lsls	r3, r3, #3
 8001ce2:	22d8      	movs	r2, #216	@ 0xd8
 8001ce4:	18f9      	adds	r1, r7, r3
 8001ce6:	0020      	movs	r0, r4
 8001ce8:	f005 fbbe 	bl	8007468 <memcpy>
 8001cec:	2005      	movs	r0, #5
 8001cee:	f7fe ff03 	bl	8000af8 <runtime>
 8001cf2:	4baa      	ldr	r3, [pc, #680]	@ (8001f9c <recorder_report+0x420>)
 8001cf4:	9000      	str	r0, [sp, #0]
 8001cf6:	9101      	str	r1, [sp, #4]
 8001cf8:	6f18      	ldr	r0, [r3, #112]	@ 0x70
 8001cfa:	6f59      	ldr	r1, [r3, #116]	@ 0x74
 8001cfc:	9a00      	ldr	r2, [sp, #0]
 8001cfe:	9b01      	ldr	r3, [sp, #4]
 8001d00:	1a12      	subs	r2, r2, r0
 8001d02:	418b      	sbcs	r3, r1
 8001d04:	4694      	mov	ip, r2
 8001d06:	42b3      	cmp	r3, r6
 8001d08:	d802      	bhi.n	8001d10 <recorder_report+0x194>
 8001d0a:	d103      	bne.n	8001d14 <recorder_report+0x198>
 8001d0c:	42aa      	cmp	r2, r5
 8001d0e:	d901      	bls.n	8001d14 <recorder_report+0x198>
 8001d10:	46ac      	mov	ip, r5
 8001d12:	0033      	movs	r3, r6
 8001d14:	429e      	cmp	r6, r3
 8001d16:	d804      	bhi.n	8001d22 <recorder_report+0x1a6>
 8001d18:	d000      	beq.n	8001d1c <recorder_report+0x1a0>
 8001d1a:	e1b3      	b.n	8002084 <recorder_report+0x508>
 8001d1c:	4565      	cmp	r5, ip
 8001d1e:	d800      	bhi.n	8001d22 <recorder_report+0x1a6>
 8001d20:	e1b0      	b.n	8002084 <recorder_report+0x508>
 8001d22:	002a      	movs	r2, r5
 8001d24:	0033      	movs	r3, r6
 8001d26:	9d00      	ldr	r5, [sp, #0]
 8001d28:	9e01      	ldr	r6, [sp, #4]
 8001d2a:	1b52      	subs	r2, r2, r5
 8001d2c:	41b3      	sbcs	r3, r6
 8001d2e:	1812      	adds	r2, r2, r0
 8001d30:	414b      	adcs	r3, r1
 8001d32:	0021      	movs	r1, r4
 8001d34:	3191      	adds	r1, #145	@ 0x91
 8001d36:	31ff      	adds	r1, #255	@ 0xff
 8001d38:	600a      	str	r2, [r1, #0]
 8001d3a:	604b      	str	r3, [r1, #4]
 8001d3c:	9b0f      	ldr	r3, [sp, #60]	@ 0x3c
 8001d3e:	f383 8810 	msr	PRIMASK, r3
 8001d42:	683b      	ldr	r3, [r7, #0]
 8001d44:	2500      	movs	r5, #0
 8001d46:	681a      	ldr	r2, [r3, #0]
 8001d48:	6a1b      	ldr	r3, [r3, #32]
 8001d4a:	6810      	ldr	r0, [r2, #0]
 8001d4c:	4798      	blx	r3
 8001d4e:	23d8      	movs	r3, #216	@ 0xd8
 8001d50:	005b      	lsls	r3, r3, #1
 8001d52:	50e0      	str	r0, [r4, r3]
 8001d54:	683b      	ldr	r3, [r7, #0]
 8001d56:	681a      	ldr	r2, [r3, #0]
 8001d58:	6a5b      	ldr	r3, [r3, #36]	@ 0x24
 8001d5a:	6810      	ldr	r0, [r2, #0]
 8001d5c:	4798      	blx	r3
 8001d5e:	23da      	movs	r3, #218	@ 0xda
 8001d60:	005b      	lsls	r3, r3, #1
 8001d62:	4a8f      	ldr	r2, [pc, #572]	@ (8001fa0 <recorder_report+0x424>)
 8001d64:	50e0      	str	r0, [r4, r3]
 8001d66:	3bb4      	subs	r3, #180	@ 0xb4
 8001d68:	3bff      	subs	r3, #255	@ 0xff
 8001d6a:	54bb      	strb	r3, [r7, r2]
 8001d6c:	f7fe fea5 	bl	8000aba <rtos_text>
 8001d70:	498c      	ldr	r1, [pc, #560]	@ (8001fa4 <recorder_report+0x428>)
 8001d72:	f7fe fb5d 	bl	8000430 <text_start>
 8001d76:	f7fe fea0 	bl	8000aba <rtos_text>
 8001d7a:	683b      	ldr	r3, [r7, #0]
 8001d7c:	6a99      	ldr	r1, [r3, #40]	@ 0x28
 8001d7e:	f7fe fb45 	bl	800040c <text_append>
 8001d82:	f7fe fe9a 	bl	8000aba <rtos_text>
 8001d86:	23d4      	movs	r3, #212	@ 0xd4
 8001d88:	005b      	lsls	r3, r3, #1
 8001d8a:	58e2      	ldr	r2, [r4, r3]
 8001d8c:	4986      	ldr	r1, [pc, #536]	@ (8001fa8 <recorder_report+0x42c>)
 8001d8e:	2300      	movs	r3, #0
 8001d90:	f7fe fb92 	bl	80004b8 <text_key>
 8001d94:	f7fe fe91 	bl	8000aba <rtos_text>
 8001d98:	0023      	movs	r3, r4
 8001d9a:	3389      	adds	r3, #137	@ 0x89
 8001d9c:	33ff      	adds	r3, #255	@ 0xff
 8001d9e:	681a      	ldr	r2, [r3, #0]
 8001da0:	685b      	ldr	r3, [r3, #4]
 8001da2:	4982      	ldr	r1, [pc, #520]	@ (8001fac <recorder_report+0x430>)
 8001da4:	f7fe fb88 	bl	80004b8 <text_key>
 8001da8:	f7fe fe87 	bl	8000aba <rtos_text>
 8001dac:	23d6      	movs	r3, #214	@ 0xd6
 8001dae:	005b      	lsls	r3, r3, #1
 8001db0:	58e2      	ldr	r2, [r4, r3]
 8001db2:	497f      	ldr	r1, [pc, #508]	@ (8001fb0 <recorder_report+0x434>)
 8001db4:	2300      	movs	r3, #0
 8001db6:	f7fe fb7f 	bl	80004b8 <text_key>
 8001dba:	0038      	movs	r0, r7
 8001dbc:	f7ff fcb9 	bl	8001732 <send>
 8001dc0:	4e7c      	ldr	r6, [pc, #496]	@ (8001fb4 <recorder_report+0x438>)
 8001dc2:	2218      	movs	r2, #24
 8001dc4:	436a      	muls	r2, r5
 8001dc6:	00ab      	lsls	r3, r5, #2
 8001dc8:	0038      	movs	r0, r7
 8001dca:	5999      	ldr	r1, [r3, r6]
 8001dcc:	18a2      	adds	r2, r4, r2
 8001dce:	3501      	adds	r5, #1
 8001dd0:	f7ff fd10 	bl	80017f4 <stat_line>
 8001dd4:	2d09      	cmp	r5, #9
 8001dd6:	d1f4      	bne.n	8001dc2 <recorder_report+0x246>
 8001dd8:	0038      	movs	r0, r7
 8001dda:	4a77      	ldr	r2, [pc, #476]	@ (8001fb8 <recorder_report+0x43c>)
 8001ddc:	4977      	ldr	r1, [pc, #476]	@ (8001fbc <recorder_report+0x440>)
 8001dde:	f7ff fd09 	bl	80017f4 <stat_line>
 8001de2:	0038      	movs	r0, r7
 8001de4:	4a76      	ldr	r2, [pc, #472]	@ (8001fc0 <recorder_report+0x444>)
 8001de6:	4977      	ldr	r1, [pc, #476]	@ (8001fc4 <recorder_report+0x448>)
 8001de8:	f7ff fd04 	bl	80017f4 <stat_line>
 8001dec:	0038      	movs	r0, r7
 8001dee:	4a76      	ldr	r2, [pc, #472]	@ (8001fc8 <recorder_report+0x44c>)
 8001df0:	4976      	ldr	r1, [pc, #472]	@ (8001fcc <recorder_report+0x450>)
 8001df2:	f7ff fd45 	bl	8001880 <jitter_line>
 8001df6:	4a76      	ldr	r2, [pc, #472]	@ (8001fd0 <recorder_report+0x454>)
 8001df8:	4976      	ldr	r1, [pc, #472]	@ (8001fd4 <recorder_report+0x458>)
 8001dfa:	0038      	movs	r0, r7
 8001dfc:	f7ff fd40 	bl	8001880 <jitter_line>
 8001e00:	f7fe fe5b 	bl	8000aba <rtos_text>
 8001e04:	4974      	ldr	r1, [pc, #464]	@ (8001fd8 <recorder_report+0x45c>)
 8001e06:	f7fe fb13 	bl	8000430 <text_start>
 8001e0a:	f7fe fe56 	bl	8000aba <rtos_text>
 8001e0e:	0023      	movs	r3, r4
 8001e10:	3391      	adds	r3, #145	@ 0x91
 8001e12:	33ff      	adds	r3, #255	@ 0xff
 8001e14:	681a      	ldr	r2, [r3, #0]
 8001e16:	685b      	ldr	r3, [r3, #4]
 8001e18:	4970      	ldr	r1, [pc, #448]	@ (8001fdc <recorder_report+0x460>)
 8001e1a:	9200      	str	r2, [sp, #0]
 8001e1c:	9301      	str	r3, [sp, #4]
 8001e1e:	f7fe fb4b 	bl	80004b8 <text_key>
 8001e22:	f7fe fe4a 	bl	8000aba <rtos_text>
 8001e26:	0023      	movs	r3, r4
 8001e28:	3389      	adds	r3, #137	@ 0x89
 8001e2a:	33ff      	adds	r3, #255	@ 0xff
 8001e2c:	681e      	ldr	r6, [r3, #0]
 8001e2e:	685d      	ldr	r5, [r3, #4]
 8001e30:	0032      	movs	r2, r6
 8001e32:	002b      	movs	r3, r5
 8001e34:	495d      	ldr	r1, [pc, #372]	@ (8001fac <recorder_report+0x430>)
 8001e36:	f7fe fb3f 	bl	80004b8 <text_key>
 8001e3a:	f7fe fe3e 	bl	8000aba <rtos_text>
 8001e3e:	0033      	movs	r3, r6
 8001e40:	9002      	str	r0, [sp, #8]
 8001e42:	432b      	orrs	r3, r5
 8001e44:	d00c      	beq.n	8001e60 <recorder_report+0x2e4>
 8001e46:	9800      	ldr	r0, [sp, #0]
 8001e48:	9901      	ldr	r1, [sp, #4]
 8001e4a:	22fa      	movs	r2, #250	@ 0xfa
 8001e4c:	2300      	movs	r3, #0
 8001e4e:	0092      	lsls	r2, r2, #2
 8001e50:	f005 f966 	bl	8007120 <__aeabi_lmul>
 8001e54:	0032      	movs	r2, r6
 8001e56:	002b      	movs	r3, r5
 8001e58:	f003 f83a 	bl	8004ed0 <__aeabi_uldivmod>
 8001e5c:	0006      	movs	r6, r0
 8001e5e:	000d      	movs	r5, r1
 8001e60:	0032      	movs	r2, r6
 8001e62:	002b      	movs	r3, r5
 8001e64:	495e      	ldr	r1, [pc, #376]	@ (8001fe0 <recorder_report+0x464>)
 8001e66:	9802      	ldr	r0, [sp, #8]
 8001e68:	f7fe fb26 	bl	80004b8 <text_key>
 8001e6c:	0038      	movs	r0, r7
 8001e6e:	f7ff fc60 	bl	8001732 <send>
 8001e72:	f7fe fe22 	bl	8000aba <rtos_text>
 8001e76:	495b      	ldr	r1, [pc, #364]	@ (8001fe4 <recorder_report+0x468>)
 8001e78:	f7fe fada 	bl	8000430 <text_start>
 8001e7c:	f7fe fe1d 	bl	8000aba <rtos_text>
 8001e80:	23d8      	movs	r3, #216	@ 0xd8
 8001e82:	2500      	movs	r5, #0
 8001e84:	005b      	lsls	r3, r3, #1
 8001e86:	58e2      	ldr	r2, [r4, r3]
 8001e88:	4957      	ldr	r1, [pc, #348]	@ (8001fe8 <recorder_report+0x46c>)
 8001e8a:	002b      	movs	r3, r5
 8001e8c:	f7fe fb14 	bl	80004b8 <text_key>
 8001e90:	f7fe fe13 	bl	8000aba <rtos_text>
 8001e94:	23da      	movs	r3, #218	@ 0xda
 8001e96:	005b      	lsls	r3, r3, #1
 8001e98:	58e2      	ldr	r2, [r4, r3]
 8001e9a:	4954      	ldr	r1, [pc, #336]	@ (8001fec <recorder_report+0x470>)
 8001e9c:	002b      	movs	r3, r5
 8001e9e:	f7fe fb0b 	bl	80004b8 <text_key>
 8001ea2:	f7fe fe0a 	bl	8000aba <rtos_text>
 8001ea6:	0006      	movs	r6, r0
 8001ea8:	4951      	ldr	r1, [pc, #324]	@ (8001ff0 <recorder_report+0x474>)
 8001eaa:	f7fe faaf 	bl	800040c <text_append>
 8001eae:	4b51      	ldr	r3, [pc, #324]	@ (8001ff4 <recorder_report+0x478>)
 8001eb0:	0030      	movs	r0, r6
 8001eb2:	6e9a      	ldr	r2, [r3, #104]	@ 0x68
 8001eb4:	4950      	ldr	r1, [pc, #320]	@ (8001ff8 <recorder_report+0x47c>)
 8001eb6:	002b      	movs	r3, r5
 8001eb8:	f7fe fafe 	bl	80004b8 <text_key>
 8001ebc:	f7fe fdfd 	bl	8000aba <rtos_text>
 8001ec0:	22c2      	movs	r2, #194	@ 0xc2
 8001ec2:	2300      	movs	r3, #0
 8001ec4:	494d      	ldr	r1, [pc, #308]	@ (8001ffc <recorder_report+0x480>)
 8001ec6:	0092      	lsls	r2, r2, #2
 8001ec8:	f7fe faf6 	bl	80004b8 <text_key>
 8001ecc:	f7fe fdf5 	bl	8000aba <rtos_text>
 8001ed0:	22c9      	movs	r2, #201	@ 0xc9
 8001ed2:	2300      	movs	r3, #0
 8001ed4:	0092      	lsls	r2, r2, #2
 8001ed6:	494a      	ldr	r1, [pc, #296]	@ (8002000 <recorder_report+0x484>)
 8001ed8:	f7fe faee 	bl	80004b8 <text_key>
 8001edc:	0038      	movs	r0, r7
 8001ede:	f7ff fc28 	bl	8001732 <send>
 8001ee2:	f7fe fdea 	bl	8000aba <rtos_text>
 8001ee6:	4947      	ldr	r1, [pc, #284]	@ (8002004 <recorder_report+0x488>)
 8001ee8:	f7fe faa2 	bl	8000430 <text_start>
 8001eec:	f7fe fde5 	bl	8000aba <rtos_text>
 8001ef0:	23dc      	movs	r3, #220	@ 0xdc
 8001ef2:	005b      	lsls	r3, r3, #1
 8001ef4:	58e2      	ldr	r2, [r4, r3]
 8001ef6:	4944      	ldr	r1, [pc, #272]	@ (8002008 <recorder_report+0x48c>)
 8001ef8:	002b      	movs	r3, r5
 8001efa:	f7fe fadd 	bl	80004b8 <text_key>
 8001efe:	f7fe fddc 	bl	8000aba <rtos_text>
 8001f02:	23de      	movs	r3, #222	@ 0xde
 8001f04:	005b      	lsls	r3, r3, #1
 8001f06:	58e2      	ldr	r2, [r4, r3]
 8001f08:	4940      	ldr	r1, [pc, #256]	@ (800200c <recorder_report+0x490>)
 8001f0a:	002b      	movs	r3, r5
 8001f0c:	f7fe fad4 	bl	80004b8 <text_key>
 8001f10:	f7fe fdd3 	bl	8000aba <rtos_text>
 8001f14:	23e0      	movs	r3, #224	@ 0xe0
 8001f16:	005b      	lsls	r3, r3, #1
 8001f18:	58e2      	ldr	r2, [r4, r3]
 8001f1a:	493d      	ldr	r1, [pc, #244]	@ (8002010 <recorder_report+0x494>)
 8001f1c:	002b      	movs	r3, r5
 8001f1e:	f7fe facb 	bl	80004b8 <text_key>
 8001f22:	f7fe fdca 	bl	8000aba <rtos_text>
 8001f26:	23e2      	movs	r3, #226	@ 0xe2
 8001f28:	005b      	lsls	r3, r3, #1
 8001f2a:	58e2      	ldr	r2, [r4, r3]
 8001f2c:	4939      	ldr	r1, [pc, #228]	@ (8002014 <recorder_report+0x498>)
 8001f2e:	002b      	movs	r3, r5
 8001f30:	f7fe fac2 	bl	80004b8 <text_key>
 8001f34:	f7fe fdc1 	bl	8000aba <rtos_text>
 8001f38:	23e4      	movs	r3, #228	@ 0xe4
 8001f3a:	005b      	lsls	r3, r3, #1
 8001f3c:	58e2      	ldr	r2, [r4, r3]
 8001f3e:	4936      	ldr	r1, [pc, #216]	@ (8002018 <recorder_report+0x49c>)
 8001f40:	002b      	movs	r3, r5
 8001f42:	f7fe fab9 	bl	80004b8 <text_key>
 8001f46:	f7fe fdb8 	bl	8000aba <rtos_text>
 8001f4a:	23e6      	movs	r3, #230	@ 0xe6
 8001f4c:	005b      	lsls	r3, r3, #1
 8001f4e:	58e2      	ldr	r2, [r4, r3]
 8001f50:	4932      	ldr	r1, [pc, #200]	@ (800201c <recorder_report+0x4a0>)
 8001f52:	002b      	movs	r3, r5
 8001f54:	f7fe fab0 	bl	80004b8 <text_key>
 8001f58:	f7fe fdaf 	bl	8000aba <rtos_text>
 8001f5c:	23e8      	movs	r3, #232	@ 0xe8
 8001f5e:	005b      	lsls	r3, r3, #1
 8001f60:	58e2      	ldr	r2, [r4, r3]
 8001f62:	492f      	ldr	r1, [pc, #188]	@ (8002020 <recorder_report+0x4a4>)
 8001f64:	002b      	movs	r3, r5
 8001f66:	f7fe faa7 	bl	80004b8 <text_key>
 8001f6a:	f7fe fda6 	bl	8000aba <rtos_text>
 8001f6e:	23ea      	movs	r3, #234	@ 0xea
 8001f70:	e058      	b.n	8002024 <recorder_report+0x4a8>
 8001f72:	46c0      	nop			@ (mov r8, r8)
 8001f74:	00000818 	.word	0x00000818
 8001f78:	000008c4 	.word	0x000008c4
 8001f7c:	00000838 	.word	0x00000838
 8001f80:	00000828 	.word	0x00000828
 8001f84:	0000082c 	.word	0x0000082c
 8001f88:	00000834 	.word	0x00000834
 8001f8c:	20000840 	.word	0x20000840
 8001f90:	00000844 	.word	0x00000844
 8001f94:	00000624 	.word	0x00000624
 8001f98:	00000824 	.word	0x00000824
 8001f9c:	200001e0 	.word	0x200001e0
 8001fa0:	000008cb 	.word	0x000008cb
 8001fa4:	08007818 	.word	0x08007818
 8001fa8:	08007826 	.word	0x08007826
 8001fac:	08007832 	.word	0x08007832
 8001fb0:	0800783e 	.word	0x0800783e
 8001fb4:	08007584 	.word	0x08007584
 8001fb8:	20000918 	.word	0x20000918
 8001fbc:	0800784e 	.word	0x0800784e
 8001fc0:	20000930 	.word	0x20000930
 8001fc4:	0800785c 	.word	0x0800785c
 8001fc8:	20000948 	.word	0x20000948
 8001fcc:	0800786c 	.word	0x0800786c
 8001fd0:	20000988 	.word	0x20000988
 8001fd4:	08007870 	.word	0x08007870
 8001fd8:	08007874 	.word	0x08007874
 8001fdc:	08007879 	.word	0x08007879
 8001fe0:	08007883 	.word	0x08007883
 8001fe4:	0800788e 	.word	0x0800788e
 8001fe8:	08007892 	.word	0x08007892
 8001fec:	0800789f 	.word	0x0800789f
 8001ff0:	080078af 	.word	0x080078af
 8001ff4:	200000e0 	.word	0x200000e0
 8001ff8:	080078cf 	.word	0x080078cf
 8001ffc:	080078da 	.word	0x080078da
 8002000:	080078ea 	.word	0x080078ea
 8002004:	08007b6f 	.word	0x08007b6f
 8002008:	080078fb 	.word	0x080078fb
 800200c:	08007906 	.word	0x08007906
 8002010:	08007913 	.word	0x08007913
 8002014:	0800791c 	.word	0x0800791c
 8002018:	08007925 	.word	0x08007925
 800201c:	08007935 	.word	0x08007935
 8002020:	08007945 	.word	0x08007945
 8002024:	005b      	lsls	r3, r3, #1
 8002026:	58e2      	ldr	r2, [r4, r3]
 8002028:	4918      	ldr	r1, [pc, #96]	@ (800208c <recorder_report+0x510>)
 800202a:	002b      	movs	r3, r5
 800202c:	f7fe fa44 	bl	80004b8 <text_key>
 8002030:	0038      	movs	r0, r7
 8002032:	f7ff fb7e 	bl	8001732 <send>
 8002036:	f7fe fd40 	bl	8000aba <rtos_text>
 800203a:	4915      	ldr	r1, [pc, #84]	@ (8002090 <recorder_report+0x514>)
 800203c:	f7fe f9f8 	bl	8000430 <text_start>
 8002040:	f7fe fd3b 	bl	8000aba <rtos_text>
 8002044:	0023      	movs	r3, r4
 8002046:	3399      	adds	r3, #153	@ 0x99
 8002048:	33ff      	adds	r3, #255	@ 0xff
 800204a:	34a1      	adds	r4, #161	@ 0xa1
 800204c:	4911      	ldr	r1, [pc, #68]	@ (8002094 <recorder_report+0x518>)
 800204e:	681a      	ldr	r2, [r3, #0]
 8002050:	685b      	ldr	r3, [r3, #4]
 8002052:	34ff      	adds	r4, #255	@ 0xff
 8002054:	f7fe fa30 	bl	80004b8 <text_key>
 8002058:	f7fe fd2f 	bl	8000aba <rtos_text>
 800205c:	6822      	ldr	r2, [r4, #0]
 800205e:	6863      	ldr	r3, [r4, #4]
 8002060:	490d      	ldr	r1, [pc, #52]	@ (8002098 <recorder_report+0x51c>)
 8002062:	f7fe fa29 	bl	80004b8 <text_key>
 8002066:	0038      	movs	r0, r7
 8002068:	f7ff fb63 	bl	8001732 <send>
 800206c:	f7fe fd25 	bl	8000aba <rtos_text>
 8002070:	490a      	ldr	r1, [pc, #40]	@ (800209c <recorder_report+0x520>)
 8002072:	f7fe f9dd 	bl	8000430 <text_start>
 8002076:	0038      	movs	r0, r7
 8002078:	f7ff fb5b 	bl	8001732 <send>
 800207c:	4b08      	ldr	r3, [pc, #32]	@ (80020a0 <recorder_report+0x524>)
 800207e:	54fd      	strb	r5, [r7, r3]
 8002080:	b011      	add	sp, #68	@ 0x44
 8002082:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8002084:	2200      	movs	r2, #0
 8002086:	2300      	movs	r3, #0
 8002088:	e653      	b.n	8001d32 <recorder_report+0x1b6>
 800208a:	46c0      	nop			@ (mov r8, r8)
 800208c:	0800795a 	.word	0x0800795a
 8002090:	08007bea 	.word	0x08007bea
 8002094:	08007962 	.word	0x08007962
 8002098:	08007971 	.word	0x08007971
 800209c:	08007980 	.word	0x08007980
 80020a0:	000008cb 	.word	0x000008cb

080020a4 <nor_program>:
 80020a4:	b5f0      	push	{r4, r5, r6, r7, lr}
 80020a6:	0006      	movs	r6, r0
 80020a8:	001f      	movs	r7, r3
 80020aa:	b097      	sub	sp, #92	@ 0x5c
 80020ac:	9100      	str	r1, [sp, #0]
 80020ae:	9201      	str	r2, [sp, #4]
 80020b0:	24ff      	movs	r4, #255	@ 0xff
 80020b2:	9b00      	ldr	r3, [sp, #0]
 80020b4:	401c      	ands	r4, r3
 80020b6:	2380      	movs	r3, #128	@ 0x80
 80020b8:	005b      	lsls	r3, r3, #1
 80020ba:	1b1c      	subs	r4, r3, r4
 80020bc:	003b      	movs	r3, r7
 80020be:	2f20      	cmp	r7, #32
 80020c0:	d900      	bls.n	80020c4 <nor_program+0x20>
 80020c2:	2320      	movs	r3, #32
 80020c4:	429c      	cmp	r4, r3
 80020c6:	d900      	bls.n	80020ca <nor_program+0x26>
 80020c8:	001c      	movs	r4, r3
 80020ca:	212c      	movs	r1, #44	@ 0x2c
 80020cc:	2302      	movs	r3, #2
 80020ce:	aa02      	add	r2, sp, #8
 80020d0:	1852      	adds	r2, r2, r1
 80020d2:	7013      	strb	r3, [r2, #0]
 80020d4:	9b00      	ldr	r3, [sp, #0]
 80020d6:	3101      	adds	r1, #1
 80020d8:	aa02      	add	r2, sp, #8
 80020da:	1852      	adds	r2, r2, r1
 80020dc:	0c1b      	lsrs	r3, r3, #16
 80020de:	7013      	strb	r3, [r2, #0]
 80020e0:	9b00      	ldr	r3, [sp, #0]
 80020e2:	aa02      	add	r2, sp, #8
 80020e4:	ba5b      	rev16	r3, r3
 80020e6:	85d3      	strh	r3, [r2, #46]	@ 0x2e
 80020e8:	9901      	ldr	r1, [sp, #4]
 80020ea:	0022      	movs	r2, r4
 80020ec:	a80e      	add	r0, sp, #56	@ 0x38
 80020ee:	f005 f9bb 	bl	8007468 <memcpy>
 80020f2:	4b12      	ldr	r3, [pc, #72]	@ (800213c <nor_program+0x98>)
 80020f4:	a903      	add	r1, sp, #12
 80020f6:	781b      	ldrb	r3, [r3, #0]
 80020f8:	6830      	ldr	r0, [r6, #0]
 80020fa:	700b      	strb	r3, [r1, #0]
 80020fc:	6873      	ldr	r3, [r6, #4]
 80020fe:	aa04      	add	r2, sp, #16
 8002100:	001d      	movs	r5, r3
 8002102:	2301      	movs	r3, #1
 8002104:	47a8      	blx	r5
 8002106:	2800      	cmp	r0, #0
 8002108:	d116      	bne.n	8002138 <nor_program+0x94>
 800210a:	6872      	ldr	r2, [r6, #4]
 800210c:	6830      	ldr	r0, [r6, #0]
 800210e:	0015      	movs	r5, r2
 8002110:	1d23      	adds	r3, r4, #4
 8002112:	aa04      	add	r2, sp, #16
 8002114:	a90d      	add	r1, sp, #52	@ 0x34
 8002116:	47a8      	blx	r5
 8002118:	2800      	cmp	r0, #0
 800211a:	d10d      	bne.n	8002138 <nor_program+0x94>
 800211c:	0030      	movs	r0, r6
 800211e:	f7fe f9d7 	bl	80004d0 <wait_ready>
 8002122:	2800      	cmp	r0, #0
 8002124:	d108      	bne.n	8002138 <nor_program+0x94>
 8002126:	9b00      	ldr	r3, [sp, #0]
 8002128:	1b3f      	subs	r7, r7, r4
 800212a:	191b      	adds	r3, r3, r4
 800212c:	9300      	str	r3, [sp, #0]
 800212e:	9b01      	ldr	r3, [sp, #4]
 8002130:	191b      	adds	r3, r3, r4
 8002132:	9301      	str	r3, [sp, #4]
 8002134:	2f00      	cmp	r7, #0
 8002136:	d1bb      	bne.n	80020b0 <nor_program+0xc>
 8002138:	b017      	add	sp, #92	@ 0x5c
 800213a:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800213c:	0800798b 	.word	0x0800798b

08002140 <read_scratch>:
 8002140:	b530      	push	{r4, r5, lr}
 8002142:	4b0b      	ldr	r3, [pc, #44]	@ (8002170 <read_scratch+0x30>)
 8002144:	b085      	sub	sp, #20
 8002146:	9302      	str	r3, [sp, #8]
 8002148:	2300      	movs	r3, #0
 800214a:	6844      	ldr	r4, [r0, #4]
 800214c:	9303      	str	r3, [sp, #12]
 800214e:	000d      	movs	r5, r1
 8002150:	466a      	mov	r2, sp
 8002152:	6800      	ldr	r0, [r0, #0]
 8002154:	3308      	adds	r3, #8
 8002156:	a902      	add	r1, sp, #8
 8002158:	47a0      	blx	r4
 800215a:	1e04      	subs	r4, r0, #0
 800215c:	d104      	bne.n	8002168 <read_scratch+0x28>
 800215e:	2204      	movs	r2, #4
 8002160:	0028      	movs	r0, r5
 8002162:	a901      	add	r1, sp, #4
 8002164:	f005 f980 	bl	8007468 <memcpy>
 8002168:	0020      	movs	r0, r4
 800216a:	b005      	add	sp, #20
 800216c:	bd30      	pop	{r4, r5, pc}
 800216e:	46c0      	nop			@ (mov r8, r8)
 8002170:	00f07f03 	.word	0x00f07f03

08002174 <nor_read.constprop.0>:
 8002174:	b5f0      	push	{r4, r5, r6, r7, lr}
 8002176:	25c6      	movs	r5, #198	@ 0xc6
 8002178:	000e      	movs	r6, r1
 800217a:	b095      	sub	sp, #84	@ 0x54
 800217c:	9001      	str	r0, [sp, #4]
 800217e:	9200      	str	r2, [sp, #0]
 8002180:	00ad      	lsls	r5, r5, #2
 8002182:	002c      	movs	r4, r5
 8002184:	2d20      	cmp	r5, #32
 8002186:	d900      	bls.n	800218a <nor_read.constprop.0+0x16>
 8002188:	2420      	movs	r4, #32
 800218a:	2224      	movs	r2, #36	@ 0x24
 800218c:	2100      	movs	r1, #0
 800218e:	a802      	add	r0, sp, #8
 8002190:	f005 f962 	bl	8007458 <memset>
 8002194:	2203      	movs	r2, #3
 8002196:	ab02      	add	r3, sp, #8
 8002198:	701a      	strb	r2, [r3, #0]
 800219a:	aa02      	add	r2, sp, #8
 800219c:	0c33      	lsrs	r3, r6, #16
 800219e:	7053      	strb	r3, [r2, #1]
 80021a0:	ba73      	rev16	r3, r6
 80021a2:	8053      	strh	r3, [r2, #2]
 80021a4:	9a01      	ldr	r2, [sp, #4]
 80021a6:	9801      	ldr	r0, [sp, #4]
 80021a8:	6852      	ldr	r2, [r2, #4]
 80021aa:	6800      	ldr	r0, [r0, #0]
 80021ac:	0017      	movs	r7, r2
 80021ae:	1d23      	adds	r3, r4, #4
 80021b0:	aa0b      	add	r2, sp, #44	@ 0x2c
 80021b2:	a902      	add	r1, sp, #8
 80021b4:	47b8      	blx	r7
 80021b6:	1e07      	subs	r7, r0, #0
 80021b8:	d10a      	bne.n	80021d0 <nor_read.constprop.0+0x5c>
 80021ba:	0022      	movs	r2, r4
 80021bc:	9800      	ldr	r0, [sp, #0]
 80021be:	a90c      	add	r1, sp, #48	@ 0x30
 80021c0:	f005 f952 	bl	8007468 <memcpy>
 80021c4:	9b00      	ldr	r3, [sp, #0]
 80021c6:	1936      	adds	r6, r6, r4
 80021c8:	191b      	adds	r3, r3, r4
 80021ca:	9300      	str	r3, [sp, #0]
 80021cc:	1b2d      	subs	r5, r5, r4
 80021ce:	d1d8      	bne.n	8002182 <nor_read.constprop.0+0xe>
 80021d0:	0038      	movs	r0, r7
 80021d2:	b015      	add	sp, #84	@ 0x54
 80021d4:	bdf0      	pop	{r4, r5, r6, r7, pc}

080021d6 <snapshot_scan>:
 80021d6:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 80021d8:	23c8      	movs	r3, #200	@ 0xc8
 80021da:	2201      	movs	r2, #1
 80021dc:	2500      	movs	r5, #0
 80021de:	0004      	movs	r4, r0
 80021e0:	2701      	movs	r7, #1
 80021e2:	009b      	lsls	r3, r3, #2
 80021e4:	4252      	negs	r2, r2
 80021e6:	50c2      	str	r2, [r0, r3]
 80021e8:	3b04      	subs	r3, #4
 80021ea:	50c5      	str	r5, [r0, r3]
 80021ec:	3b04      	subs	r3, #4
 80021ee:	9101      	str	r1, [sp, #4]
 80021f0:	50c5      	str	r5, [r0, r3]
 80021f2:	4b15      	ldr	r3, [pc, #84]	@ (8002248 <snapshot_scan+0x72>)
 80021f4:	0329      	lsls	r1, r5, #12
 80021f6:	0022      	movs	r2, r4
 80021f8:	9801      	ldr	r0, [sp, #4]
 80021fa:	18c9      	adds	r1, r1, r3
 80021fc:	f7ff ffba 	bl	8002174 <nor_read.constprop.0>
 8002200:	1e06      	subs	r6, r0, #0
 8002202:	d11d      	bne.n	8002240 <snapshot_scan+0x6a>
 8002204:	0020      	movs	r0, r4
 8002206:	f7fe f8c3 	bl	8000390 <valid>
 800220a:	2800      	cmp	r0, #0
 800220c:	d016      	beq.n	800223c <snapshot_scan+0x66>
 800220e:	1d20      	adds	r0, r4, #4
 8002210:	f7fd fff4 	bl	80001fc <get_u32>
 8002214:	21c8      	movs	r1, #200	@ 0xc8
 8002216:	22c6      	movs	r2, #198	@ 0xc6
 8002218:	0089      	lsls	r1, r1, #2
 800221a:	5863      	ldr	r3, [r4, r1]
 800221c:	0092      	lsls	r2, r2, #2
 800221e:	2b00      	cmp	r3, #0
 8002220:	db03      	blt.n	800222a <snapshot_scan+0x54>
 8002222:	58a3      	ldr	r3, [r4, r2]
 8002224:	1ac3      	subs	r3, r0, r3
 8002226:	2b00      	cmp	r3, #0
 8002228:	dd08      	ble.n	800223c <snapshot_scan+0x66>
 800222a:	5065      	str	r5, [r4, r1]
 800222c:	50a0      	str	r0, [r4, r2]
 800222e:	0020      	movs	r0, r4
 8002230:	3008      	adds	r0, #8
 8002232:	f7fd ffe3 	bl	80001fc <get_u32>
 8002236:	23c7      	movs	r3, #199	@ 0xc7
 8002238:	009b      	lsls	r3, r3, #2
 800223a:	50e0      	str	r0, [r4, r3]
 800223c:	2d00      	cmp	r5, #0
 800223e:	d001      	beq.n	8002244 <snapshot_scan+0x6e>
 8002240:	0030      	movs	r0, r6
 8002242:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8002244:	003d      	movs	r5, r7
 8002246:	e7d4      	b.n	80021f2 <snapshot_scan+0x1c>
 8002248:	007fd000 	.word	0x007fd000

0800224c <recorder_poll_imu>:
 800224c:	b5f0      	push	{r4, r5, r6, r7, lr}
 800224e:	0004      	movs	r4, r0
 8002250:	b08b      	sub	sp, #44	@ 0x2c
 8002252:	6800      	ldr	r0, [r0, #0]
 8002254:	f7ff fa68 	bl	8001728 <clock_us.isra.0>
 8002258:	23fd      	movs	r3, #253	@ 0xfd
 800225a:	00db      	lsls	r3, r3, #3
 800225c:	18e3      	adds	r3, r4, r3
 800225e:	9002      	str	r0, [sp, #8]
 8002260:	9103      	str	r1, [sp, #12]
 8002262:	681e      	ldr	r6, [r3, #0]
 8002264:	685f      	ldr	r7, [r3, #4]
 8002266:	428f      	cmp	r7, r1
 8002268:	d900      	bls.n	800226c <recorder_poll_imu+0x20>
 800226a:	e0df      	b.n	800242c <recorder_poll_imu+0x1e0>
 800226c:	d102      	bne.n	8002274 <recorder_poll_imu+0x28>
 800226e:	4286      	cmp	r6, r0
 8002270:	d900      	bls.n	8002274 <recorder_poll_imu+0x28>
 8002272:	e0db      	b.n	800242c <recorder_poll_imu+0x1e0>
 8002274:	9802      	ldr	r0, [sp, #8]
 8002276:	9903      	ldr	r1, [sp, #12]
 8002278:	2382      	movs	r3, #130	@ 0x82
 800227a:	011b      	lsls	r3, r3, #4
 800227c:	58e5      	ldr	r5, [r4, r3]
 800227e:	1b80      	subs	r0, r0, r6
 8002280:	41b9      	sbcs	r1, r7
 8002282:	002a      	movs	r2, r5
 8002284:	2300      	movs	r3, #0
 8002286:	f002 fe23 	bl	8004ed0 <__aeabi_uldivmod>
 800228a:	23fd      	movs	r3, #253	@ 0xfd
 800228c:	00db      	lsls	r3, r3, #3
 800228e:	18e3      	adds	r3, r4, r3
 8002290:	9307      	str	r3, [sp, #28]
 8002292:	2300      	movs	r3, #0
 8002294:	9004      	str	r0, [sp, #16]
 8002296:	9006      	str	r0, [sp, #24]
 8002298:	2100      	movs	r1, #0
 800229a:	2001      	movs	r0, #1
 800229c:	9305      	str	r3, [sp, #20]
 800229e:	9a04      	ldr	r2, [sp, #16]
 80022a0:	9b05      	ldr	r3, [sp, #20]
 80022a2:	1880      	adds	r0, r0, r2
 80022a4:	4159      	adcs	r1, r3
 80022a6:	002a      	movs	r2, r5
 80022a8:	2300      	movs	r3, #0
 80022aa:	f004 ff39 	bl	8007120 <__aeabi_lmul>
 80022ae:	1980      	adds	r0, r0, r6
 80022b0:	4179      	adcs	r1, r7
 80022b2:	9b07      	ldr	r3, [sp, #28]
 80022b4:	4f63      	ldr	r7, [pc, #396]	@ (8002444 <recorder_poll_imu+0x1f8>)
 80022b6:	6018      	str	r0, [r3, #0]
 80022b8:	6059      	str	r1, [r3, #4]
 80022ba:	21e7      	movs	r1, #231	@ 0xe7
 80022bc:	9b06      	ldr	r3, [sp, #24]
 80022be:	00c9      	lsls	r1, r1, #3
 80022c0:	1860      	adds	r0, r4, r1
 80022c2:	9301      	str	r3, [sp, #4]
 80022c4:	9500      	str	r5, [sp, #0]
 80022c6:	9a02      	ldr	r2, [sp, #8]
 80022c8:	9b03      	ldr	r3, [sp, #12]
 80022ca:	f7fe f80a 	bl	80002e2 <jitter_add>
 80022ce:	2201      	movs	r2, #1
 80022d0:	6823      	ldr	r3, [r4, #0]
 80022d2:	0011      	movs	r1, r2
 80022d4:	6818      	ldr	r0, [r3, #0]
 80022d6:	691b      	ldr	r3, [r3, #16]
 80022d8:	6800      	ldr	r0, [r0, #0]
 80022da:	4798      	blx	r3
 80022dc:	5de6      	ldrb	r6, [r4, r7]
 80022de:	4d5a      	ldr	r5, [pc, #360]	@ (8002448 <recorder_poll_imu+0x1fc>)
 80022e0:	2e00      	cmp	r6, #0
 80022e2:	d032      	beq.n	800234a <recorder_poll_imu+0xfe>
 80022e4:	9802      	ldr	r0, [sp, #8]
 80022e6:	9903      	ldr	r1, [sp, #12]
 80022e8:	22fa      	movs	r2, #250	@ 0xfa
 80022ea:	2300      	movs	r3, #0
 80022ec:	0092      	lsls	r2, r2, #2
 80022ee:	f002 fdef 	bl	8004ed0 <__aeabi_uldivmod>
 80022f2:	4b56      	ldr	r3, [pc, #344]	@ (800244c <recorder_poll_imu+0x200>)
 80022f4:	58e3      	ldr	r3, [r4, r3]
 80022f6:	1ac0      	subs	r0, r0, r3
 80022f8:	d527      	bpl.n	800234a <recorder_poll_imu+0xfe>
 80022fa:	5566      	strb	r6, [r4, r5]
 80022fc:	2e02      	cmp	r6, #2
 80022fe:	d105      	bne.n	800230c <recorder_poll_imu+0xc0>
 8002300:	6823      	ldr	r3, [r4, #0]
 8002302:	210f      	movs	r1, #15
 8002304:	681b      	ldr	r3, [r3, #0]
 8002306:	6a5a      	ldr	r2, [r3, #36]	@ 0x24
 8002308:	6818      	ldr	r0, [r3, #0]
 800230a:	4790      	blx	r2
 800230c:	6823      	ldr	r3, [r4, #0]
 800230e:	2200      	movs	r2, #0
 8002310:	6818      	ldr	r0, [r3, #0]
 8002312:	2101      	movs	r1, #1
 8002314:	691b      	ldr	r3, [r3, #16]
 8002316:	6800      	ldr	r0, [r0, #0]
 8002318:	4798      	blx	r3
 800231a:	5d62      	ldrb	r2, [r4, r5]
 800231c:	4d4c      	ldr	r5, [pc, #304]	@ (8002450 <recorder_poll_imu+0x204>)
 800231e:	2a00      	cmp	r2, #0
 8002320:	d059      	beq.n	80023d6 <recorder_poll_imu+0x18a>
 8002322:	494c      	ldr	r1, [pc, #304]	@ (8002454 <recorder_poll_imu+0x208>)
 8002324:	5863      	ldr	r3, [r4, r1]
 8002326:	3301      	adds	r3, #1
 8002328:	5063      	str	r3, [r4, r1]
 800232a:	5d63      	ldrb	r3, [r4, r5]
 800232c:	2b02      	cmp	r3, #2
 800232e:	d873      	bhi.n	8002418 <recorder_poll_imu+0x1cc>
 8002330:	3301      	adds	r3, #1
 8002332:	b2db      	uxtb	r3, r3
 8002334:	5563      	strb	r3, [r4, r5]
 8002336:	2b03      	cmp	r3, #3
 8002338:	d16e      	bne.n	8002418 <recorder_poll_imu+0x1cc>
 800233a:	2100      	movs	r1, #0
 800233c:	4b46      	ldr	r3, [pc, #280]	@ (8002458 <recorder_poll_imu+0x20c>)
 800233e:	54e1      	strb	r1, [r4, r3]
 8002340:	3104      	adds	r1, #4
 8002342:	0020      	movs	r0, r4
 8002344:	f7ff fb0c 	bl	8001960 <add_event>
 8002348:	e066      	b.n	8002418 <recorder_poll_imu+0x1cc>
 800234a:	2300      	movs	r3, #0
 800234c:	4a42      	ldr	r2, [pc, #264]	@ (8002458 <recorder_poll_imu+0x20c>)
 800234e:	55e3      	strb	r3, [r4, r7]
 8002350:	5ca2      	ldrb	r2, [r4, r2]
 8002352:	6820      	ldr	r0, [r4, #0]
 8002354:	429a      	cmp	r2, r3
 8002356:	d038      	beq.n	80023ca <recorder_poll_imu+0x17e>
 8002358:	5563      	strb	r3, [r4, r5]
 800235a:	6823      	ldr	r3, [r4, #0]
 800235c:	223b      	movs	r2, #59	@ 0x3b
 800235e:	6818      	ldr	r0, [r3, #0]
 8002360:	2306      	movs	r3, #6
 8002362:	9300      	str	r3, [sp, #0]
 8002364:	6886      	ldr	r6, [r0, #8]
 8002366:	2168      	movs	r1, #104	@ 0x68
 8002368:	6840      	ldr	r0, [r0, #4]
 800236a:	ab08      	add	r3, sp, #32
 800236c:	47b0      	blx	r6
 800236e:	9006      	str	r0, [sp, #24]
 8002370:	2800      	cmp	r0, #0
 8002372:	d127      	bne.n	80023c4 <recorder_poll_imu+0x178>
 8002374:	a808      	add	r0, sp, #32
 8002376:	f7ff f907 	bl	8001588 <axis_mg.constprop.0>
 800237a:	0007      	movs	r7, r0
 800237c:	200a      	movs	r0, #10
 800237e:	ab06      	add	r3, sp, #24
 8002380:	18c0      	adds	r0, r0, r3
 8002382:	f7ff f901 	bl	8001588 <axis_mg.constprop.0>
 8002386:	0006      	movs	r6, r0
 8002388:	a809      	add	r0, sp, #36	@ 0x24
 800238a:	f7ff f8fd 	bl	8001588 <axis_mg.constprop.0>
 800238e:	0033      	movs	r3, r6
 8002390:	9004      	str	r0, [sp, #16]
 8002392:	0038      	movs	r0, r7
 8002394:	4373      	muls	r3, r6
 8002396:	4378      	muls	r0, r7
 8002398:	18c0      	adds	r0, r0, r3
 800239a:	9b04      	ldr	r3, [sp, #16]
 800239c:	435b      	muls	r3, r3
 800239e:	18c0      	adds	r0, r0, r3
 80023a0:	f004 fe74 	bl	800708c <__aeabi_i2f>
 80023a4:	f003 fe46 	bl	8006034 <__ieee754_sqrtf>
 80023a8:	23f8      	movs	r3, #248	@ 0xf8
 80023aa:	21fc      	movs	r1, #252	@ 0xfc
 80023ac:	00db      	lsls	r3, r3, #3
 80023ae:	50e7      	str	r7, [r4, r3]
 80023b0:	18e7      	adds	r7, r4, r3
 80023b2:	9b04      	ldr	r3, [sp, #16]
 80023b4:	0589      	lsls	r1, r1, #22
 80023b6:	60bb      	str	r3, [r7, #8]
 80023b8:	607e      	str	r6, [r7, #4]
 80023ba:	f003 fff5 	bl	80063a8 <__aeabi_fadd>
 80023be:	f004 fedd 	bl	800717c <__aeabi_f2uiz>
 80023c2:	60f8      	str	r0, [r7, #12]
 80023c4:	9b06      	ldr	r3, [sp, #24]
 80023c6:	5563      	strb	r3, [r4, r5]
 80023c8:	e7a0      	b.n	800230c <recorder_poll_imu+0xc0>
 80023ca:	f7ff f975 	bl	80016b8 <initialize_mpu.isra.0>
 80023ce:	5560      	strb	r0, [r4, r5]
 80023d0:	2800      	cmp	r0, #0
 80023d2:	d19b      	bne.n	800230c <recorder_poll_imu+0xc0>
 80023d4:	e7c1      	b.n	800235a <recorder_poll_imu+0x10e>
 80023d6:	2381      	movs	r3, #129	@ 0x81
 80023d8:	011b      	lsls	r3, r3, #4
 80023da:	18e6      	adds	r6, r4, r3
 80023dc:	6833      	ldr	r3, [r6, #0]
 80023de:	6872      	ldr	r2, [r6, #4]
 80023e0:	4313      	orrs	r3, r2
 80023e2:	d104      	bne.n	80023ee <recorder_poll_imu+0x1a2>
 80023e4:	6820      	ldr	r0, [r4, #0]
 80023e6:	f7ff f99f 	bl	8001728 <clock_us.isra.0>
 80023ea:	6030      	str	r0, [r6, #0]
 80023ec:	6071      	str	r1, [r6, #4]
 80023ee:	5d63      	ldrb	r3, [r4, r5]
 80023f0:	2b02      	cmp	r3, #2
 80023f2:	d904      	bls.n	80023fe <recorder_poll_imu+0x1b2>
 80023f4:	2200      	movs	r2, #0
 80023f6:	2105      	movs	r1, #5
 80023f8:	0020      	movs	r0, r4
 80023fa:	f7ff fab1 	bl	8001960 <add_event>
 80023fe:	2000      	movs	r0, #0
 8002400:	2101      	movs	r1, #1
 8002402:	5560      	strb	r0, [r4, r5]
 8002404:	25e1      	movs	r5, #225	@ 0xe1
 8002406:	4b14      	ldr	r3, [pc, #80]	@ (8002458 <recorder_poll_imu+0x20c>)
 8002408:	00ed      	lsls	r5, r5, #3
 800240a:	54e1      	strb	r1, [r4, r3]
 800240c:	4b13      	ldr	r3, [pc, #76]	@ (800245c <recorder_poll_imu+0x210>)
 800240e:	58e2      	ldr	r2, [r4, r3]
 8002410:	4b13      	ldr	r3, [pc, #76]	@ (8002460 <recorder_poll_imu+0x214>)
 8002412:	42aa      	cmp	r2, r5
 8002414:	d20c      	bcs.n	8002430 <recorder_poll_imu+0x1e4>
 8002416:	54e1      	strb	r1, [r4, r3]
 8002418:	6820      	ldr	r0, [r4, #0]
 800241a:	f7ff f985 	bl	8001728 <clock_us.isra.0>
 800241e:	9b02      	ldr	r3, [sp, #8]
 8002420:	1ac1      	subs	r1, r0, r3
 8002422:	23c6      	movs	r3, #198	@ 0xc6
 8002424:	00db      	lsls	r3, r3, #3
 8002426:	18e0      	adds	r0, r4, r3
 8002428:	f7fd ff3f 	bl	80002aa <perf_add>
 800242c:	b00b      	add	sp, #44	@ 0x2c
 800242e:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8002430:	5ce5      	ldrb	r5, [r4, r3]
 8002432:	2d00      	cmp	r5, #0
 8002434:	d0f0      	beq.n	8002418 <recorder_poll_imu+0x1cc>
 8002436:	25fa      	movs	r5, #250	@ 0xfa
 8002438:	00ed      	lsls	r5, r5, #3
 800243a:	42aa      	cmp	r2, r5
 800243c:	d3ec      	bcc.n	8002418 <recorder_poll_imu+0x1cc>
 800243e:	54e0      	strb	r0, [r4, r3]
 8002440:	e77f      	b.n	8002342 <recorder_poll_imu+0xf6>
 8002442:	46c0      	nop			@ (mov r8, r8)
 8002444:	000008d1 	.word	0x000008d1
 8002448:	000008ce 	.word	0x000008ce
 800244c:	0000084c 	.word	0x0000084c
 8002450:	000008c5 	.word	0x000008c5
 8002454:	00000844 	.word	0x00000844
 8002458:	000008c9 	.word	0x000008c9
 800245c:	000007cc 	.word	0x000007cc
 8002460:	000008c7 	.word	0x000008c7

08002464 <recorder_poll_ntc>:
 8002464:	b5f0      	push	{r4, r5, r6, r7, lr}
 8002466:	0005      	movs	r5, r0
 8002468:	b089      	sub	sp, #36	@ 0x24
 800246a:	6800      	ldr	r0, [r0, #0]
 800246c:	f7ff f95c 	bl	8001728 <clock_us.isra.0>
 8002470:	23fe      	movs	r3, #254	@ 0xfe
 8002472:	00db      	lsls	r3, r3, #3
 8002474:	18eb      	adds	r3, r5, r3
 8002476:	9002      	str	r0, [sp, #8]
 8002478:	9103      	str	r1, [sp, #12]
 800247a:	681e      	ldr	r6, [r3, #0]
 800247c:	685f      	ldr	r7, [r3, #4]
 800247e:	428f      	cmp	r7, r1
 8002480:	d843      	bhi.n	800250a <recorder_poll_ntc+0xa6>
 8002482:	d101      	bne.n	8002488 <recorder_poll_ntc+0x24>
 8002484:	4286      	cmp	r6, r0
 8002486:	d840      	bhi.n	800250a <recorder_poll_ntc+0xa6>
 8002488:	9802      	ldr	r0, [sp, #8]
 800248a:	9903      	ldr	r1, [sp, #12]
 800248c:	2300      	movs	r3, #0
 800248e:	1b80      	subs	r0, r0, r6
 8002490:	41b9      	sbcs	r1, r7
 8002492:	4a62      	ldr	r2, [pc, #392]	@ (800261c <recorder_poll_ntc+0x1b8>)
 8002494:	f002 fd1c 	bl	8004ed0 <__aeabi_uldivmod>
 8002498:	23fe      	movs	r3, #254	@ 0xfe
 800249a:	00db      	lsls	r3, r3, #3
 800249c:	18ec      	adds	r4, r5, r3
 800249e:	2201      	movs	r2, #1
 80024a0:	2300      	movs	r3, #0
 80024a2:	2100      	movs	r1, #0
 80024a4:	9005      	str	r0, [sp, #20]
 80024a6:	9805      	ldr	r0, [sp, #20]
 80024a8:	1880      	adds	r0, r0, r2
 80024aa:	4159      	adcs	r1, r3
 80024ac:	2300      	movs	r3, #0
 80024ae:	4a5b      	ldr	r2, [pc, #364]	@ (800261c <recorder_poll_ntc+0x1b8>)
 80024b0:	f004 fe36 	bl	8007120 <__aeabi_lmul>
 80024b4:	1980      	adds	r0, r0, r6
 80024b6:	4179      	adcs	r1, r7
 80024b8:	6020      	str	r0, [r4, #0]
 80024ba:	6061      	str	r1, [r4, #4]
 80024bc:	21ef      	movs	r1, #239	@ 0xef
 80024be:	240e      	movs	r4, #14
 80024c0:	9b05      	ldr	r3, [sp, #20]
 80024c2:	00c9      	lsls	r1, r1, #3
 80024c4:	9301      	str	r3, [sp, #4]
 80024c6:	4b55      	ldr	r3, [pc, #340]	@ (800261c <recorder_poll_ntc+0x1b8>)
 80024c8:	1868      	adds	r0, r5, r1
 80024ca:	9300      	str	r3, [sp, #0]
 80024cc:	9a02      	ldr	r2, [sp, #8]
 80024ce:	9b03      	ldr	r3, [sp, #12]
 80024d0:	f7fd ff07 	bl	80002e2 <jitter_add>
 80024d4:	682b      	ldr	r3, [r5, #0]
 80024d6:	aa04      	add	r2, sp, #16
 80024d8:	681b      	ldr	r3, [r3, #0]
 80024da:	18a4      	adds	r4, r4, r2
 80024dc:	0021      	movs	r1, r4
 80024de:	6a9a      	ldr	r2, [r3, #40]	@ 0x28
 80024e0:	6818      	ldr	r0, [r3, #0]
 80024e2:	4790      	blx	r2
 80024e4:	4f4e      	ldr	r7, [pc, #312]	@ (8002620 <recorder_poll_ntc+0x1bc>)
 80024e6:	4e4f      	ldr	r6, [pc, #316]	@ (8002624 <recorder_poll_ntc+0x1c0>)
 80024e8:	55e8      	strb	r0, [r5, r7]
 80024ea:	2800      	cmp	r0, #0
 80024ec:	d00f      	beq.n	800250e <recorder_poll_ntc+0xaa>
 80024ee:	2300      	movs	r3, #0
 80024f0:	4a4d      	ldr	r2, [pc, #308]	@ (8002628 <recorder_poll_ntc+0x1c4>)
 80024f2:	53ab      	strh	r3, [r5, r6]
 80024f4:	54ab      	strb	r3, [r5, r2]
 80024f6:	6828      	ldr	r0, [r5, #0]
 80024f8:	f7ff f916 	bl	8001728 <clock_us.isra.0>
 80024fc:	9b02      	ldr	r3, [sp, #8]
 80024fe:	1ac1      	subs	r1, r0, r3
 8002500:	23c9      	movs	r3, #201	@ 0xc9
 8002502:	00db      	lsls	r3, r3, #3
 8002504:	18e8      	adds	r0, r5, r3
 8002506:	f7fd fed0 	bl	80002aa <perf_add>
 800250a:	b009      	add	sp, #36	@ 0x24
 800250c:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800250e:	8824      	ldrh	r4, [r4, #0]
 8002510:	4a46      	ldr	r2, [pc, #280]	@ (800262c <recorder_poll_ntc+0x1c8>)
 8002512:	1e63      	subs	r3, r4, #1
 8002514:	b29b      	uxth	r3, r3
 8002516:	4293      	cmp	r3, r2
 8002518:	d902      	bls.n	8002520 <recorder_poll_ntc+0xbc>
 800251a:	2305      	movs	r3, #5
 800251c:	55eb      	strb	r3, [r5, r7]
 800251e:	e7e6      	b.n	80024ee <recorder_poll_ntc+0x8a>
 8002520:	0020      	movs	r0, r4
 8002522:	f004 ff2f 	bl	8007384 <__aeabi_ui2f>
 8002526:	9005      	str	r0, [sp, #20]
 8002528:	4841      	ldr	r0, [pc, #260]	@ (8002630 <recorder_poll_ntc+0x1cc>)
 800252a:	1b00      	subs	r0, r0, r4
 800252c:	f004 fdae 	bl	800708c <__aeabi_i2f>
 8002530:	1c01      	adds	r1, r0, #0
 8002532:	9805      	ldr	r0, [sp, #20]
 8002534:	f004 f8d8 	bl	80066e8 <__aeabi_fdiv>
 8002538:	f003 fdf0 	bl	800611c <__ieee754_logf>
 800253c:	493d      	ldr	r1, [pc, #244]	@ (8002634 <recorder_poll_ntc+0x1d0>)
 800253e:	f004 f8d3 	bl	80066e8 <__aeabi_fdiv>
 8002542:	493d      	ldr	r1, [pc, #244]	@ (8002638 <recorder_poll_ntc+0x1d4>)
 8002544:	f003 ff30 	bl	80063a8 <__aeabi_fadd>
 8002548:	1c01      	adds	r1, r0, #0
 800254a:	20fe      	movs	r0, #254	@ 0xfe
 800254c:	0580      	lsls	r0, r0, #22
 800254e:	f004 f8cb 	bl	80066e8 <__aeabi_fdiv>
 8002552:	493a      	ldr	r1, [pc, #232]	@ (800263c <recorder_poll_ntc+0x1d8>)
 8002554:	f004 fbd4 	bl	8006d00 <__aeabi_fsub>
 8002558:	4939      	ldr	r1, [pc, #228]	@ (8002640 <recorder_poll_ntc+0x1dc>)
 800255a:	1c04      	adds	r4, r0, #0
 800255c:	f002 fbe8 	bl	8004d30 <__aeabi_fcmplt>
 8002560:	2800      	cmp	r0, #0
 8002562:	d1da      	bne.n	800251a <recorder_poll_ntc+0xb6>
 8002564:	4937      	ldr	r1, [pc, #220]	@ (8002644 <recorder_poll_ntc+0x1e0>)
 8002566:	1c20      	adds	r0, r4, #0
 8002568:	f002 fbf6 	bl	8004d58 <__aeabi_fcmpgt>
 800256c:	2800      	cmp	r0, #0
 800256e:	d1d4      	bne.n	800251a <recorder_poll_ntc+0xb6>
 8002570:	4935      	ldr	r1, [pc, #212]	@ (8002648 <recorder_poll_ntc+0x1e4>)
 8002572:	1c20      	adds	r0, r4, #0
 8002574:	f004 fa84 	bl	8006a80 <__aeabi_fmul>
 8002578:	2100      	movs	r1, #0
 800257a:	1c04      	adds	r4, r0, #0
 800257c:	f002 fbd8 	bl	8004d30 <__aeabi_fcmplt>
 8002580:	2800      	cmp	r0, #0
 8002582:	d044      	beq.n	800260e <recorder_poll_ntc+0x1aa>
 8002584:	21bf      	movs	r1, #191	@ 0xbf
 8002586:	0609      	lsls	r1, r1, #24
 8002588:	1c20      	adds	r0, r4, #0
 800258a:	f003 ff0d 	bl	80063a8 <__aeabi_fadd>
 800258e:	f004 fed9 	bl	8007344 <__aeabi_f2iz>
 8002592:	238c      	movs	r3, #140	@ 0x8c
 8002594:	011b      	lsls	r3, r3, #4
 8002596:	52e8      	strh	r0, [r5, r3]
 8002598:	2300      	movs	r3, #0
 800259a:	55eb      	strb	r3, [r5, r7]
 800259c:	4b2b      	ldr	r3, [pc, #172]	@ (800264c <recorder_poll_ntc+0x1e8>)
 800259e:	18ec      	adds	r4, r5, r3
 80025a0:	6823      	ldr	r3, [r4, #0]
 80025a2:	6862      	ldr	r2, [r4, #4]
 80025a4:	4313      	orrs	r3, r2
 80025a6:	d104      	bne.n	80025b2 <recorder_poll_ntc+0x14e>
 80025a8:	6828      	ldr	r0, [r5, #0]
 80025aa:	f7ff f8bd 	bl	8001728 <clock_us.isra.0>
 80025ae:	6020      	str	r0, [r4, #0]
 80025b0:	6061      	str	r1, [r4, #4]
 80025b2:	238c      	movs	r3, #140	@ 0x8c
 80025b4:	011b      	lsls	r3, r3, #4
 80025b6:	5eea      	ldrsh	r2, [r5, r3]
 80025b8:	2a31      	cmp	r2, #49	@ 0x31
 80025ba:	dd2b      	ble.n	8002614 <recorder_poll_ntc+0x1b0>
 80025bc:	2196      	movs	r1, #150	@ 0x96
 80025be:	2301      	movs	r3, #1
 80025c0:	0049      	lsls	r1, r1, #1
 80025c2:	428a      	cmp	r2, r1
 80025c4:	dc00      	bgt.n	80025c8 <recorder_poll_ntc+0x164>
 80025c6:	2300      	movs	r3, #0
 80025c8:	b25b      	sxtb	r3, r3
 80025ca:	57a9      	ldrsb	r1, [r5, r6]
 80025cc:	4299      	cmp	r1, r3
 80025ce:	d005      	beq.n	80025dc <recorder_poll_ntc+0x178>
 80025d0:	2100      	movs	r1, #0
 80025d2:	481f      	ldr	r0, [pc, #124]	@ (8002650 <recorder_poll_ntc+0x1ec>)
 80025d4:	5429      	strb	r1, [r5, r0]
 80025d6:	4814      	ldr	r0, [pc, #80]	@ (8002628 <recorder_poll_ntc+0x1c4>)
 80025d8:	5429      	strb	r1, [r5, r0]
 80025da:	55ab      	strb	r3, [r5, r6]
 80025dc:	2b00      	cmp	r3, #0
 80025de:	d100      	bne.n	80025e2 <recorder_poll_ntc+0x17e>
 80025e0:	e789      	b.n	80024f6 <recorder_poll_ntc+0x92>
 80025e2:	491b      	ldr	r1, [pc, #108]	@ (8002650 <recorder_poll_ntc+0x1ec>)
 80025e4:	5c6b      	ldrb	r3, [r5, r1]
 80025e6:	2b02      	cmp	r3, #2
 80025e8:	d801      	bhi.n	80025ee <recorder_poll_ntc+0x18a>
 80025ea:	3301      	adds	r3, #1
 80025ec:	546b      	strb	r3, [r5, r1]
 80025ee:	5c6b      	ldrb	r3, [r5, r1]
 80025f0:	2b03      	cmp	r3, #3
 80025f2:	d000      	beq.n	80025f6 <recorder_poll_ntc+0x192>
 80025f4:	e77f      	b.n	80024f6 <recorder_poll_ntc+0x92>
 80025f6:	4b0c      	ldr	r3, [pc, #48]	@ (8002628 <recorder_poll_ntc+0x1c4>)
 80025f8:	5ce9      	ldrb	r1, [r5, r3]
 80025fa:	2900      	cmp	r1, #0
 80025fc:	d000      	beq.n	8002600 <recorder_poll_ntc+0x19c>
 80025fe:	e77a      	b.n	80024f6 <recorder_poll_ntc+0x92>
 8002600:	3101      	adds	r1, #1
 8002602:	54e9      	strb	r1, [r5, r3]
 8002604:	0028      	movs	r0, r5
 8002606:	3101      	adds	r1, #1
 8002608:	f7ff f9aa 	bl	8001960 <add_event>
 800260c:	e773      	b.n	80024f6 <recorder_poll_ntc+0x92>
 800260e:	21fc      	movs	r1, #252	@ 0xfc
 8002610:	0589      	lsls	r1, r1, #22
 8002612:	e7b9      	b.n	8002588 <recorder_poll_ntc+0x124>
 8002614:	2301      	movs	r3, #1
 8002616:	425b      	negs	r3, r3
 8002618:	e7d7      	b.n	80025ca <recorder_poll_ntc+0x166>
 800261a:	46c0      	nop			@ (mov r8, r8)
 800261c:	000f4240 	.word	0x000f4240
 8002620:	000008cf 	.word	0x000008cf
 8002624:	000008c2 	.word	0x000008c2
 8002628:	000008c8 	.word	0x000008c8
 800262c:	00000ffd 	.word	0x00000ffd
 8002630:	00000fff 	.word	0x00000fff
 8002634:	45789000 	.word	0x45789000
 8002638:	3b5bcf0f 	.word	0x3b5bcf0f
 800263c:	43889333 	.word	0x43889333
 8002640:	c2200000 	.word	0xc2200000
 8002644:	42fa0000 	.word	0x42fa0000
 8002648:	41200000 	.word	0x41200000
 800264c:	00000818 	.word	0x00000818
 8002650:	000008c3 	.word	0x000008c3

08002654 <sqrtf>:
 8002654:	b510      	push	{r4, lr}
 8002656:	f003 fced 	bl	8006034 <__ieee754_sqrtf>
 800265a:	bd10      	pop	{r4, pc}

0800265c <logf>:
 800265c:	b510      	push	{r4, lr}
 800265e:	f003 fd5d 	bl	800611c <__ieee754_logf>
 8002662:	bd10      	pop	{r4, pc}

08002664 <_write>:
 8002664:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8002666:	3801      	subs	r0, #1
 8002668:	000d      	movs	r5, r1
 800266a:	0016      	movs	r6, r2
 800266c:	2801      	cmp	r0, #1
 800266e:	d84a      	bhi.n	8002706 <_write+0xa2>
 8002670:	2380      	movs	r3, #128	@ 0x80
 8002672:	025b      	lsls	r3, r3, #9
 8002674:	429a      	cmp	r2, r3
 8002676:	d246      	bcs.n	8002706 <_write+0xa2>
 8002678:	2a00      	cmp	r2, #0
 800267a:	d03a      	beq.n	80026f2 <_write+0x8e>
 800267c:	4b2d      	ldr	r3, [pc, #180]	@ (8002734 <_write+0xd0>)
 800267e:	4c2e      	ldr	r4, [pc, #184]	@ (8002738 <_write+0xd4>)
 8002680:	681b      	ldr	r3, [r3, #0]
 8002682:	2b20      	cmp	r3, #32
 8002684:	d13f      	bne.n	8002706 <_write+0xa2>
 8002686:	2900      	cmp	r1, #0
 8002688:	d03d      	beq.n	8002706 <_write+0xa2>
 800268a:	2380      	movs	r3, #128	@ 0x80
 800268c:	68a2      	ldr	r2, [r4, #8]
 800268e:	015b      	lsls	r3, r3, #5
 8002690:	429a      	cmp	r2, r3
 8002692:	d104      	bne.n	800269e <_write+0x3a>
 8002694:	6923      	ldr	r3, [r4, #16]
 8002696:	2b00      	cmp	r3, #0
 8002698:	d101      	bne.n	800269e <_write+0x3a>
 800269a:	07cb      	lsls	r3, r1, #31
 800269c:	d433      	bmi.n	8002706 <_write+0xa2>
 800269e:	0021      	movs	r1, r4
 80026a0:	2700      	movs	r7, #0
 80026a2:	3190      	adds	r1, #144	@ 0x90
 80026a4:	600f      	str	r7, [r1, #0]
 80026a6:	0021      	movs	r1, r4
 80026a8:	2021      	movs	r0, #33	@ 0x21
 80026aa:	3188      	adds	r1, #136	@ 0x88
 80026ac:	6008      	str	r0, [r1, #0]
 80026ae:	4923      	ldr	r1, [pc, #140]	@ (800273c <_write+0xd8>)
 80026b0:	b2b3      	uxth	r3, r6
 80026b2:	68c9      	ldr	r1, [r1, #12]
 80026b4:	9101      	str	r1, [sp, #4]
 80026b6:	0021      	movs	r1, r4
 80026b8:	3154      	adds	r1, #84	@ 0x54
 80026ba:	800b      	strh	r3, [r1, #0]
 80026bc:	0021      	movs	r1, r4
 80026be:	3156      	adds	r1, #86	@ 0x56
 80026c0:	800b      	strh	r3, [r1, #0]
 80026c2:	2380      	movs	r3, #128	@ 0x80
 80026c4:	015b      	lsls	r3, r3, #5
 80026c6:	429a      	cmp	r2, r3
 80026c8:	d104      	bne.n	80026d4 <_write+0x70>
 80026ca:	6923      	ldr	r3, [r4, #16]
 80026cc:	42bb      	cmp	r3, r7
 80026ce:	d101      	bne.n	80026d4 <_write+0x70>
 80026d0:	002f      	movs	r7, r5
 80026d2:	001d      	movs	r5, r3
 80026d4:	0023      	movs	r3, r4
 80026d6:	3356      	adds	r3, #86	@ 0x56
 80026d8:	881b      	ldrh	r3, [r3, #0]
 80026da:	2232      	movs	r2, #50	@ 0x32
 80026dc:	9901      	ldr	r1, [sp, #4]
 80026de:	2b00      	cmp	r3, #0
 80026e0:	d109      	bne.n	80026f6 <_write+0x92>
 80026e2:	2040      	movs	r0, #64	@ 0x40
 80026e4:	f7fe ffa6 	bl	8001634 <UART_WaitOnFlagUntilTimeout.constprop.0>
 80026e8:	2320      	movs	r3, #32
 80026ea:	3488      	adds	r4, #136	@ 0x88
 80026ec:	6023      	str	r3, [r4, #0]
 80026ee:	2800      	cmp	r0, #0
 80026f0:	d109      	bne.n	8002706 <_write+0xa2>
 80026f2:	0030      	movs	r0, r6
 80026f4:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 80026f6:	2080      	movs	r0, #128	@ 0x80
 80026f8:	f7fe ff9c 	bl	8001634 <UART_WaitOnFlagUntilTimeout.constprop.0>
 80026fc:	2800      	cmp	r0, #0
 80026fe:	d005      	beq.n	800270c <_write+0xa8>
 8002700:	2320      	movs	r3, #32
 8002702:	3488      	adds	r4, #136	@ 0x88
 8002704:	6023      	str	r3, [r4, #0]
 8002706:	2601      	movs	r6, #1
 8002708:	4276      	negs	r6, r6
 800270a:	e7f2      	b.n	80026f2 <_write+0x8e>
 800270c:	6822      	ldr	r2, [r4, #0]
 800270e:	2d00      	cmp	r5, #0
 8002710:	d10b      	bne.n	800272a <_write+0xc6>
 8002712:	883b      	ldrh	r3, [r7, #0]
 8002714:	3702      	adds	r7, #2
 8002716:	05db      	lsls	r3, r3, #23
 8002718:	0ddb      	lsrs	r3, r3, #23
 800271a:	6293      	str	r3, [r2, #40]	@ 0x28
 800271c:	0022      	movs	r2, r4
 800271e:	3256      	adds	r2, #86	@ 0x56
 8002720:	8813      	ldrh	r3, [r2, #0]
 8002722:	3b01      	subs	r3, #1
 8002724:	b29b      	uxth	r3, r3
 8002726:	8013      	strh	r3, [r2, #0]
 8002728:	e7d4      	b.n	80026d4 <_write+0x70>
 800272a:	782b      	ldrb	r3, [r5, #0]
 800272c:	3501      	adds	r5, #1
 800272e:	6293      	str	r3, [r2, #40]	@ 0x28
 8002730:	e7f4      	b.n	800271c <_write+0xb8>
 8002732:	46c0      	nop			@ (mov r8, r8)
 8002734:	20000bd0 	.word	0x20000bd0
 8002738:	20000b48 	.word	0x20000b48
 800273c:	200000e0 	.word	0x200000e0

08002740 <board_emergency_write>:
 8002740:	21c0      	movs	r1, #192	@ 0xc0
 8002742:	4a07      	ldr	r2, [pc, #28]	@ (8002760 <board_emergency_write+0x20>)
 8002744:	b510      	push	{r4, lr}
 8002746:	6813      	ldr	r3, [r2, #0]
 8002748:	0004      	movs	r4, r0
 800274a:	438b      	bics	r3, r1
 800274c:	6013      	str	r3, [r2, #0]
 800274e:	f002 fbf5 	bl	8004f3c <strlen>
 8002752:	0021      	movs	r1, r4
 8002754:	0002      	movs	r2, r0
 8002756:	2001      	movs	r0, #1
 8002758:	f7ff ff84 	bl	8002664 <_write>
 800275c:	bd10      	pop	{r4, pc}
 800275e:	46c0      	nop			@ (mov r8, r8)
 8002760:	40004400 	.word	0x40004400

08002764 <fatal>:
 8002764:	b570      	push	{r4, r5, r6, lr}
 8002766:	0005      	movs	r5, r0
 8002768:	000c      	movs	r4, r1
 800276a:	b672      	cpsid	i
 800276c:	480a      	ldr	r0, [pc, #40]	@ (8002798 <fatal+0x34>)
 800276e:	f7ff ffe7 	bl	8002740 <board_emergency_write>
 8002772:	0028      	movs	r0, r5
 8002774:	f7ff ffe4 	bl	8002740 <board_emergency_write>
 8002778:	2c00      	cmp	r4, #0
 800277a:	d005      	beq.n	8002788 <fatal+0x24>
 800277c:	4807      	ldr	r0, [pc, #28]	@ (800279c <fatal+0x38>)
 800277e:	f7ff ffdf 	bl	8002740 <board_emergency_write>
 8002782:	0020      	movs	r0, r4
 8002784:	f7ff ffdc 	bl	8002740 <board_emergency_write>
 8002788:	4805      	ldr	r0, [pc, #20]	@ (80027a0 <fatal+0x3c>)
 800278a:	f7ff ffd9 	bl	8002740 <board_emergency_write>
 800278e:	2200      	movs	r2, #0
 8002790:	4b04      	ldr	r3, [pc, #16]	@ (80027a4 <fatal+0x40>)
 8002792:	601a      	str	r2, [r3, #0]
 8002794:	46c0      	nop			@ (mov r8, r8)
 8002796:	e7fd      	b.n	8002794 <fatal+0x30>
 8002798:	0800798d 	.word	0x0800798d
 800279c:	08007996 	.word	0x08007996
 80027a0:	08007cd5 	.word	0x08007cd5
 80027a4:	e000e010 	.word	0xe000e010

080027a8 <rtos_ready_failure>:
 80027a8:	b570      	push	{r4, r5, r6, lr}
 80027aa:	0006      	movs	r6, r0
 80027ac:	b672      	cpsid	i
 80027ae:	2500      	movs	r5, #0
 80027b0:	4c0a      	ldr	r4, [pc, #40]	@ (80027dc <rtos_ready_failure+0x34>)
 80027b2:	490b      	ldr	r1, [pc, #44]	@ (80027e0 <rtos_ready_failure+0x38>)
 80027b4:	0020      	movs	r0, r4
 80027b6:	f7fd fe3b 	bl	8000430 <text_start>
 80027ba:	4b0a      	ldr	r3, [pc, #40]	@ (80027e4 <rtos_ready_failure+0x3c>)
 80027bc:	0020      	movs	r0, r4
 80027be:	681a      	ldr	r2, [r3, #0]
 80027c0:	4909      	ldr	r1, [pc, #36]	@ (80027e8 <rtos_ready_failure+0x40>)
 80027c2:	002b      	movs	r3, r5
 80027c4:	f7fd fe78 	bl	80004b8 <text_key>
 80027c8:	0020      	movs	r0, r4
 80027ca:	4908      	ldr	r1, [pc, #32]	@ (80027ec <rtos_ready_failure+0x44>)
 80027cc:	0032      	movs	r2, r6
 80027ce:	002b      	movs	r3, r5
 80027d0:	f7fd fe72 	bl	80004b8 <text_key>
 80027d4:	0029      	movs	r1, r5
 80027d6:	0020      	movs	r0, r4
 80027d8:	f7ff ffc4 	bl	8002764 <fatal>
 80027dc:	20000840 	.word	0x20000840
 80027e0:	0800799d 	.word	0x0800799d
 80027e4:	20002bc4 	.word	0x20002bc4
 80027e8:	080079a3 	.word	0x080079a3
 80027ec:	080079ab 	.word	0x080079ab

080027f0 <SysTick_Handler>:
 80027f0:	b570      	push	{r4, r5, r6, lr}
 80027f2:	4c14      	ldr	r4, [pc, #80]	@ (8002844 <SysTick_Handler+0x54>)
 80027f4:	2000      	movs	r0, #0
 80027f6:	68e3      	ldr	r3, [r4, #12]
 80027f8:	3301      	adds	r3, #1
 80027fa:	60e3      	str	r3, [r4, #12]
 80027fc:	f7fd fc60 	bl	80000c0 <metrics_now_us>
 8002800:	f7fe f996 	bl	8000b30 <rtos_irq_enter>
 8002804:	7c23      	ldrb	r3, [r4, #16]
 8002806:	2b00      	cmp	r3, #0
 8002808:	d005      	beq.n	8002816 <SysTick_Handler+0x26>
 800280a:	2200      	movs	r2, #0
 800280c:	4b0e      	ldr	r3, [pc, #56]	@ (8002848 <SysTick_Handler+0x58>)
 800280e:	6f99      	ldr	r1, [r3, #120]	@ 0x78
 8002810:	679a      	str	r2, [r3, #120]	@ 0x78
 8002812:	3101      	adds	r1, #1
 8002814:	d102      	bne.n	800281c <SysTick_Handler+0x2c>
 8002816:	f7fe fa01 	bl	8000c1c <rtos_irq_exit>
 800281a:	bd70      	pop	{r4, r5, r6, pc}
 800281c:	24a0      	movs	r4, #160	@ 0xa0
 800281e:	2380      	movs	r3, #128	@ 0x80
 8002820:	05e4      	lsls	r4, r4, #23
 8002822:	021b      	lsls	r3, r3, #8
 8002824:	61a3      	str	r3, [r4, #24]
 8002826:	f7fe f943 	bl	8000ab0 <now>
 800282a:	0005      	movs	r5, r0
 800282c:	f003 fad4 	bl	8005dd8 <FreeRTOS_SysTick_Handler>
 8002830:	f7fe f93e 	bl	8000ab0 <now>
 8002834:	1b41      	subs	r1, r0, r5
 8002836:	4805      	ldr	r0, [pc, #20]	@ (800284c <SysTick_Handler+0x5c>)
 8002838:	f7fd fd37 	bl	80002aa <perf_add>
 800283c:	2380      	movs	r3, #128	@ 0x80
 800283e:	061b      	lsls	r3, r3, #24
 8002840:	61a3      	str	r3, [r4, #24]
 8002842:	e7e8      	b.n	8002816 <SysTick_Handler+0x26>
 8002844:	200000e0 	.word	0x200000e0
 8002848:	200001e0 	.word	0x200001e0
 800284c:	20000260 	.word	0x20000260

08002850 <_sbrk>:
 8002850:	4a05      	ldr	r2, [pc, #20]	@ (8002868 <_sbrk+0x18>)
 8002852:	b510      	push	{r4, lr}
 8002854:	6a53      	ldr	r3, [r2, #36]	@ 0x24
 8002856:	3301      	adds	r3, #1
 8002858:	6253      	str	r3, [r2, #36]	@ 0x24
 800285a:	f004 fdd3 	bl	8007404 <__errno>
 800285e:	230c      	movs	r3, #12
 8002860:	6003      	str	r3, [r0, #0]
 8002862:	2001      	movs	r0, #1
 8002864:	4240      	negs	r0, r0
 8002866:	bd10      	pop	{r4, pc}
 8002868:	20000060 	.word	0x20000060

0800286c <vPortSetupTimerInterrupt>:
 800286c:	21fa      	movs	r1, #250	@ 0xfa
 800286e:	4b06      	ldr	r3, [pc, #24]	@ (8002888 <vPortSetupTimerInterrupt+0x1c>)
 8002870:	b510      	push	{r4, lr}
 8002872:	6818      	ldr	r0, [r3, #0]
 8002874:	0089      	lsls	r1, r1, #2
 8002876:	f002 faa1 	bl	8004dbc <__udivsi3>
 800287a:	2207      	movs	r2, #7
 800287c:	4b03      	ldr	r3, [pc, #12]	@ (800288c <vPortSetupTimerInterrupt+0x20>)
 800287e:	3801      	subs	r0, #1
 8002880:	6058      	str	r0, [r3, #4]
 8002882:	601a      	str	r2, [r3, #0]
 8002884:	bd10      	pop	{r4, pc}
 8002886:	46c0      	nop			@ (mov r8, r8)
 8002888:	20000000 	.word	0x20000000
 800288c:	e000e010 	.word	0xe000e010

08002890 <rtos_assert>:
 8002890:	2100      	movs	r1, #0
 8002892:	b510      	push	{r4, lr}
 8002894:	4801      	ldr	r0, [pc, #4]	@ (800289c <rtos_assert+0xc>)
 8002896:	f7ff ff65 	bl	8002764 <fatal>
 800289a:	46c0      	nop			@ (mov r8, r8)
 800289c:	080079b1 	.word	0x080079b1

080028a0 <initialize_task>:
 80028a0:	b570      	push	{r4, r5, r6, lr}
 80028a2:	4c0b      	ldr	r4, [pc, #44]	@ (80028d0 <initialize_task+0x30>)
 80028a4:	0005      	movs	r5, r0
 80028a6:	69a3      	ldr	r3, [r4, #24]
 80028a8:	69e2      	ldr	r2, [r4, #28]
 80028aa:	4313      	orrs	r3, r2
 80028ac:	d103      	bne.n	80028b6 <initialize_task+0x16>
 80028ae:	f7fe f8ff 	bl	8000ab0 <now>
 80028b2:	61a0      	str	r0, [r4, #24]
 80028b4:	61e1      	str	r1, [r4, #28]
 80028b6:	4b07      	ldr	r3, [pc, #28]	@ (80028d4 <initialize_task+0x34>)
 80028b8:	695b      	ldr	r3, [r3, #20]
 80028ba:	2b00      	cmp	r3, #0
 80028bc:	d101      	bne.n	80028c2 <initialize_task+0x22>
 80028be:	f7ff ffe7 	bl	8002890 <rtos_assert>
 80028c2:	649d      	str	r5, [r3, #72]	@ 0x48
 80028c4:	6a23      	ldr	r3, [r4, #32]
 80028c6:	2b00      	cmp	r3, #0
 80028c8:	d0f9      	beq.n	80028be <initialize_task+0x1e>
 80028ca:	63a3      	str	r3, [r4, #56]	@ 0x38
 80028cc:	bd70      	pop	{r4, r5, r6, pc}
 80028ce:	46c0      	nop			@ (mov r8, r8)
 80028d0:	20000260 	.word	0x20000260
 80028d4:	200000e0 	.word	0x200000e0

080028d8 <rtos_trace_in>:
 80028d8:	b5f0      	push	{r4, r5, r6, r7, lr}
 80028da:	4c2b      	ldr	r4, [pc, #172]	@ (8002988 <rtos_trace_in+0xb0>)
 80028dc:	b085      	sub	sp, #20
 80028de:	7c23      	ldrb	r3, [r4, #16]
 80028e0:	9003      	str	r0, [sp, #12]
 80028e2:	b2da      	uxtb	r2, r3
 80028e4:	9201      	str	r2, [sp, #4]
 80028e6:	2b00      	cmp	r3, #0
 80028e8:	d047      	beq.n	800297a <rtos_trace_in+0xa2>
 80028ea:	f3ef 8310 	mrs	r3, PRIMASK
 80028ee:	2b00      	cmp	r3, #0
 80028f0:	d101      	bne.n	80028f6 <rtos_trace_in+0x1e>
 80028f2:	f7ff ffcd 	bl	8002890 <rtos_assert>
 80028f6:	f7fe f8db 	bl	8000ab0 <now>
 80028fa:	4d24      	ldr	r5, [pc, #144]	@ (800298c <rtos_trace_in+0xb4>)
 80028fc:	0006      	movs	r6, r0
 80028fe:	000f      	movs	r7, r1
 8002900:	6c28      	ldr	r0, [r5, #64]	@ 0x40
 8002902:	6c69      	ldr	r1, [r5, #68]	@ 0x44
 8002904:	0003      	movs	r3, r0
 8002906:	430b      	orrs	r3, r1
 8002908:	d007      	beq.n	800291a <rtos_trace_in+0x42>
 800290a:	6caa      	ldr	r2, [r5, #72]	@ 0x48
 800290c:	6ceb      	ldr	r3, [r5, #76]	@ 0x4c
 800290e:	1a12      	subs	r2, r2, r0
 8002910:	418b      	sbcs	r3, r1
 8002912:	1992      	adds	r2, r2, r6
 8002914:	417b      	adcs	r3, r7
 8002916:	64aa      	str	r2, [r5, #72]	@ 0x48
 8002918:	64eb      	str	r3, [r5, #76]	@ 0x4c
 800291a:	2201      	movs	r2, #1
 800291c:	4b1c      	ldr	r3, [pc, #112]	@ (8002990 <rtos_trace_in+0xb8>)
 800291e:	4252      	negs	r2, r2
 8002920:	605a      	str	r2, [r3, #4]
 8002922:	2200      	movs	r2, #0
 8002924:	491b      	ldr	r1, [pc, #108]	@ (8002994 <rtos_trace_in+0xbc>)
 8002926:	0013      	movs	r3, r2
 8002928:	468c      	mov	ip, r1
 800292a:	4661      	mov	r1, ip
 800292c:	0098      	lsls	r0, r3, #2
 800292e:	5840      	ldr	r0, [r0, r1]
 8002930:	9903      	ldr	r1, [sp, #12]
 8002932:	4281      	cmp	r1, r0
 8002934:	d101      	bne.n	800293a <rtos_trace_in+0x62>
 8002936:	9a01      	ldr	r2, [sp, #4]
 8002938:	9302      	str	r3, [sp, #8]
 800293a:	3301      	adds	r3, #1
 800293c:	2b06      	cmp	r3, #6
 800293e:	d1f4      	bne.n	800292a <rtos_trace_in+0x52>
 8002940:	4b13      	ldr	r3, [pc, #76]	@ (8002990 <rtos_trace_in+0xb8>)
 8002942:	2a00      	cmp	r2, #0
 8002944:	d001      	beq.n	800294a <rtos_trace_in+0x72>
 8002946:	9a02      	ldr	r2, [sp, #8]
 8002948:	605a      	str	r2, [r3, #4]
 800294a:	2000      	movs	r0, #0
 800294c:	2100      	movs	r1, #0
 800294e:	685b      	ldr	r3, [r3, #4]
 8002950:	2280      	movs	r2, #128	@ 0x80
 8002952:	65a6      	str	r6, [r4, #88]	@ 0x58
 8002954:	65e7      	str	r7, [r4, #92]	@ 0x5c
 8002956:	6428      	str	r0, [r5, #64]	@ 0x40
 8002958:	6469      	str	r1, [r5, #68]	@ 0x44
 800295a:	2b01      	cmp	r3, #1
 800295c:	d00f      	beq.n	800297e <rtos_trace_in+0xa6>
 800295e:	0512      	lsls	r2, r2, #20
 8002960:	2b03      	cmp	r3, #3
 8002962:	d10d      	bne.n	8002980 <rtos_trace_in+0xa8>
 8002964:	2380      	movs	r3, #128	@ 0x80
 8002966:	015b      	lsls	r3, r3, #5
 8002968:	4313      	orrs	r3, r2
 800296a:	22a0      	movs	r2, #160	@ 0xa0
 800296c:	05d2      	lsls	r2, r2, #23
 800296e:	6193      	str	r3, [r2, #24]
 8002970:	2302      	movs	r3, #2
 8002972:	4a09      	ldr	r2, [pc, #36]	@ (8002998 <rtos_trace_in+0xc0>)
 8002974:	6951      	ldr	r1, [r2, #20]
 8002976:	404b      	eors	r3, r1
 8002978:	6153      	str	r3, [r2, #20]
 800297a:	b005      	add	sp, #20
 800297c:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800297e:	0112      	lsls	r2, r2, #4
 8002980:	2380      	movs	r3, #128	@ 0x80
 8002982:	055b      	lsls	r3, r3, #21
 8002984:	e7f0      	b.n	8002968 <rtos_trace_in+0x90>
 8002986:	46c0      	nop			@ (mov r8, r8)
 8002988:	200000e0 	.word	0x200000e0
 800298c:	20000260 	.word	0x20000260
 8002990:	20000000 	.word	0x20000000
 8002994:	20000284 	.word	0x20000284
 8002998:	50000400 	.word	0x50000400

0800299c <xTaskCheckForTimeOut>:
 800299c:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 800299e:	000d      	movs	r5, r1
 80029a0:	0004      	movs	r4, r0
 80029a2:	f003 f9fb 	bl	8005d9c <vPortEnterCritical>
 80029a6:	4811      	ldr	r0, [pc, #68]	@ (80029ec <xTaskCheckForTimeOut+0x50>)
 80029a8:	682b      	ldr	r3, [r5, #0]
 80029aa:	6841      	ldr	r1, [r0, #4]
 80029ac:	1c5a      	adds	r2, r3, #1
 80029ae:	d01b      	beq.n	80029e8 <xTaskCheckForTimeOut+0x4c>
 80029b0:	4e0f      	ldr	r6, [pc, #60]	@ (80029f0 <xTaskCheckForTimeOut+0x54>)
 80029b2:	6862      	ldr	r2, [r4, #4]
 80029b4:	6d37      	ldr	r7, [r6, #80]	@ 0x50
 80029b6:	9701      	str	r7, [sp, #4]
 80029b8:	6827      	ldr	r7, [r4, #0]
 80029ba:	46bc      	mov	ip, r7
 80029bc:	9f01      	ldr	r7, [sp, #4]
 80029be:	45bc      	cmp	ip, r7
 80029c0:	d008      	beq.n	80029d4 <xTaskCheckForTimeOut+0x38>
 80029c2:	428a      	cmp	r2, r1
 80029c4:	d806      	bhi.n	80029d4 <xTaskCheckForTimeOut+0x38>
 80029c6:	2300      	movs	r3, #0
 80029c8:	2401      	movs	r4, #1
 80029ca:	602b      	str	r3, [r5, #0]
 80029cc:	f003 f9f2 	bl	8005db4 <vPortExitCritical>
 80029d0:	0020      	movs	r0, r4
 80029d2:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 80029d4:	1a8f      	subs	r7, r1, r2
 80029d6:	42bb      	cmp	r3, r7
 80029d8:	d9f5      	bls.n	80029c6 <xTaskCheckForTimeOut+0x2a>
 80029da:	1a5b      	subs	r3, r3, r1
 80029dc:	189b      	adds	r3, r3, r2
 80029de:	602b      	str	r3, [r5, #0]
 80029e0:	6d33      	ldr	r3, [r6, #80]	@ 0x50
 80029e2:	6023      	str	r3, [r4, #0]
 80029e4:	6843      	ldr	r3, [r0, #4]
 80029e6:	6063      	str	r3, [r4, #4]
 80029e8:	2400      	movs	r4, #0
 80029ea:	e7ef      	b.n	80029cc <xTaskCheckForTimeOut+0x30>
 80029ec:	20000160 	.word	0x20000160
 80029f0:	20000260 	.word	0x20000260

080029f4 <vTaskGenericNotifyGiveFromISR.constprop.0>:
 80029f4:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 80029f6:	0004      	movs	r4, r0
 80029f8:	000d      	movs	r5, r1
 80029fa:	0016      	movs	r6, r2
 80029fc:	2800      	cmp	r0, #0
 80029fe:	d101      	bne.n	8002a04 <vTaskGenericNotifyGiveFromISR.constprop.0+0x10>
 8002a00:	f7ff ff46 	bl	8002890 <rtos_assert>
 8002a04:	f003 faac 	bl	8005f60 <ulSetInterruptMask>
 8002a08:	2102      	movs	r1, #2
 8002a0a:	1963      	adds	r3, r4, r5
 8002a0c:	408d      	lsls	r5, r1
 8002a0e:	3360      	adds	r3, #96	@ 0x60
 8002a10:	781a      	ldrb	r2, [r3, #0]
 8002a12:	1965      	adds	r5, r4, r5
 8002a14:	7019      	strb	r1, [r3, #0]
 8002a16:	6dab      	ldr	r3, [r5, #88]	@ 0x58
 8002a18:	9001      	str	r0, [sp, #4]
 8002a1a:	3301      	adds	r3, #1
 8002a1c:	65ab      	str	r3, [r5, #88]	@ 0x58
 8002a1e:	2a01      	cmp	r2, #1
 8002a20:	d134      	bne.n	8002a8c <vTaskGenericNotifyGiveFromISR.constprop.0+0x98>
 8002a22:	6aa3      	ldr	r3, [r4, #40]	@ 0x28
 8002a24:	2b00      	cmp	r3, #0
 8002a26:	d1eb      	bne.n	8002a00 <vTaskGenericNotifyGiveFromISR.constprop.0+0xc>
 8002a28:	4b22      	ldr	r3, [pc, #136]	@ (8002ab4 <vTaskGenericNotifyGiveFromISR.constprop.0+0xc0>)
 8002a2a:	6f9b      	ldr	r3, [r3, #120]	@ 0x78
 8002a2c:	2b00      	cmp	r3, #0
 8002a2e:	d131      	bne.n	8002a94 <vTaskGenericNotifyGiveFromISR.constprop.0+0xa0>
 8002a30:	6963      	ldr	r3, [r4, #20]
 8002a32:	68a2      	ldr	r2, [r4, #8]
 8002a34:	68e1      	ldr	r1, [r4, #12]
 8002a36:	685d      	ldr	r5, [r3, #4]
 8002a38:	6091      	str	r1, [r2, #8]
 8002a3a:	604a      	str	r2, [r1, #4]
 8002a3c:	1d22      	adds	r2, r4, #4
 8002a3e:	4295      	cmp	r5, r2
 8002a40:	d100      	bne.n	8002a44 <vTaskGenericNotifyGiveFromISR.constprop.0+0x50>
 8002a42:	6059      	str	r1, [r3, #4]
 8002a44:	6819      	ldr	r1, [r3, #0]
 8002a46:	6ae5      	ldr	r5, [r4, #44]	@ 0x2c
 8002a48:	3901      	subs	r1, #1
 8002a4a:	6019      	str	r1, [r3, #0]
 8002a4c:	2301      	movs	r3, #1
 8002a4e:	40ab      	lsls	r3, r5
 8002a50:	4919      	ldr	r1, [pc, #100]	@ (8002ab8 <vTaskGenericNotifyGiveFromISR.constprop.0+0xc4>)
 8002a52:	68cf      	ldr	r7, [r1, #12]
 8002a54:	433b      	orrs	r3, r7
 8002a56:	60cb      	str	r3, [r1, #12]
 8002a58:	2114      	movs	r1, #20
 8002a5a:	4369      	muls	r1, r5
 8002a5c:	4b17      	ldr	r3, [pc, #92]	@ (8002abc <vTaskGenericNotifyGiveFromISR.constprop.0+0xc8>)
 8002a5e:	185d      	adds	r5, r3, r1
 8002a60:	68ef      	ldr	r7, [r5, #12]
 8002a62:	3308      	adds	r3, #8
 8002a64:	68b8      	ldr	r0, [r7, #8]
 8002a66:	185b      	adds	r3, r3, r1
 8002a68:	60a7      	str	r7, [r4, #8]
 8002a6a:	60e0      	str	r0, [r4, #12]
 8002a6c:	6042      	str	r2, [r0, #4]
 8002a6e:	60ba      	str	r2, [r7, #8]
 8002a70:	6163      	str	r3, [r4, #20]
 8002a72:	68ab      	ldr	r3, [r5, #8]
 8002a74:	3301      	adds	r3, #1
 8002a76:	60ab      	str	r3, [r5, #8]
 8002a78:	4b0e      	ldr	r3, [pc, #56]	@ (8002ab4 <vTaskGenericNotifyGiveFromISR.constprop.0+0xc0>)
 8002a7a:	6ae2      	ldr	r2, [r4, #44]	@ 0x2c
 8002a7c:	695b      	ldr	r3, [r3, #20]
 8002a7e:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8002a80:	429a      	cmp	r2, r3
 8002a82:	d903      	bls.n	8002a8c <vTaskGenericNotifyGiveFromISR.constprop.0+0x98>
 8002a84:	2301      	movs	r3, #1
 8002a86:	4a0e      	ldr	r2, [pc, #56]	@ (8002ac0 <vTaskGenericNotifyGiveFromISR.constprop.0+0xcc>)
 8002a88:	6033      	str	r3, [r6, #0]
 8002a8a:	6693      	str	r3, [r2, #104]	@ 0x68
 8002a8c:	9801      	ldr	r0, [sp, #4]
 8002a8e:	f003 fa6b 	bl	8005f68 <vClearInterruptMask>
 8002a92:	bdf7      	pop	{r0, r1, r2, r4, r5, r6, r7, pc}
 8002a94:	0021      	movs	r1, r4
 8002a96:	4b0a      	ldr	r3, [pc, #40]	@ (8002ac0 <vTaskGenericNotifyGiveFromISR.constprop.0+0xcc>)
 8002a98:	3118      	adds	r1, #24
 8002a9a:	6d9a      	ldr	r2, [r3, #88]	@ 0x58
 8002a9c:	6895      	ldr	r5, [r2, #8]
 8002a9e:	61e2      	str	r2, [r4, #28]
 8002aa0:	6225      	str	r5, [r4, #32]
 8002aa2:	6069      	str	r1, [r5, #4]
 8002aa4:	6091      	str	r1, [r2, #8]
 8002aa6:	001a      	movs	r2, r3
 8002aa8:	3254      	adds	r2, #84	@ 0x54
 8002aaa:	62a2      	str	r2, [r4, #40]	@ 0x28
 8002aac:	6d5a      	ldr	r2, [r3, #84]	@ 0x54
 8002aae:	3201      	adds	r2, #1
 8002ab0:	655a      	str	r2, [r3, #84]	@ 0x54
 8002ab2:	e7e1      	b.n	8002a78 <vTaskGenericNotifyGiveFromISR.constprop.0+0x84>
 8002ab4:	200000e0 	.word	0x200000e0
 8002ab8:	20000160 	.word	0x20000160
 8002abc:	200001e0 	.word	0x200001e0
 8002ac0:	20000260 	.word	0x20000260

08002ac4 <EXTI4_15_IRQHandler>:
 8002ac4:	b537      	push	{r0, r1, r2, r4, r5, lr}
 8002ac6:	f7fe f833 	bl	8000b30 <rtos_irq_enter>
 8002aca:	2280      	movs	r2, #128	@ 0x80
 8002acc:	4b17      	ldr	r3, [pc, #92]	@ (8002b2c <EXTI4_15_IRQHandler+0x68>)
 8002ace:	0092      	lsls	r2, r2, #2
 8002ad0:	68d9      	ldr	r1, [r3, #12]
 8002ad2:	4211      	tst	r1, r2
 8002ad4:	d008      	beq.n	8002ae8 <EXTI4_15_IRQHandler+0x24>
 8002ad6:	4c16      	ldr	r4, [pc, #88]	@ (8002b30 <EXTI4_15_IRQHandler+0x6c>)
 8002ad8:	60da      	str	r2, [r3, #12]
 8002ada:	7b23      	ldrb	r3, [r4, #12]
 8002adc:	b2dd      	uxtb	r5, r3
 8002ade:	2b00      	cmp	r3, #0
 8002ae0:	d005      	beq.n	8002aee <EXTI4_15_IRQHandler+0x2a>
 8002ae2:	6a23      	ldr	r3, [r4, #32]
 8002ae4:	3301      	adds	r3, #1
 8002ae6:	6223      	str	r3, [r4, #32]
 8002ae8:	f7fe f898 	bl	8000c1c <rtos_irq_exit>
 8002aec:	bd37      	pop	{r0, r1, r2, r4, r5, pc}
 8002aee:	0028      	movs	r0, r5
 8002af0:	f7fd fae6 	bl	80000c0 <metrics_now_us>
 8002af4:	0002      	movs	r2, r0
 8002af6:	000b      	movs	r3, r1
 8002af8:	6122      	str	r2, [r4, #16]
 8002afa:	6163      	str	r3, [r4, #20]
 8002afc:	f3bf 8f5f 	dmb	sy
 8002b00:	2301      	movs	r3, #1
 8002b02:	7323      	strb	r3, [r4, #12]
 8002b04:	4b0b      	ldr	r3, [pc, #44]	@ (8002b34 <EXTI4_15_IRQHandler+0x70>)
 8002b06:	7c1b      	ldrb	r3, [r3, #16]
 8002b08:	2b00      	cmp	r3, #0
 8002b0a:	d0ed      	beq.n	8002ae8 <EXTI4_15_IRQHandler+0x24>
 8002b0c:	4b0a      	ldr	r3, [pc, #40]	@ (8002b38 <EXTI4_15_IRQHandler+0x74>)
 8002b0e:	0029      	movs	r1, r5
 8002b10:	6a58      	ldr	r0, [r3, #36]	@ 0x24
 8002b12:	aa01      	add	r2, sp, #4
 8002b14:	9501      	str	r5, [sp, #4]
 8002b16:	f7ff ff6d 	bl	80029f4 <vTaskGenericNotifyGiveFromISR.constprop.0>
 8002b1a:	9b01      	ldr	r3, [sp, #4]
 8002b1c:	2b00      	cmp	r3, #0
 8002b1e:	d0e3      	beq.n	8002ae8 <EXTI4_15_IRQHandler+0x24>
 8002b20:	2280      	movs	r2, #128	@ 0x80
 8002b22:	4b06      	ldr	r3, [pc, #24]	@ (8002b3c <EXTI4_15_IRQHandler+0x78>)
 8002b24:	0552      	lsls	r2, r2, #21
 8002b26:	601a      	str	r2, [r3, #0]
 8002b28:	e7de      	b.n	8002ae8 <EXTI4_15_IRQHandler+0x24>
 8002b2a:	46c0      	nop			@ (mov r8, r8)
 8002b2c:	40021800 	.word	0x40021800
 8002b30:	20000060 	.word	0x20000060
 8002b34:	200000e0 	.word	0x200000e0
 8002b38:	20000260 	.word	0x20000260
 8002b3c:	e000ed04 	.word	0xe000ed04

08002b40 <rtos_rx_wake_from_isr.part.0>:
 8002b40:	b507      	push	{r0, r1, r2, lr}
 8002b42:	2100      	movs	r1, #0
 8002b44:	4b06      	ldr	r3, [pc, #24]	@ (8002b60 <rtos_rx_wake_from_isr.part.0+0x20>)
 8002b46:	aa01      	add	r2, sp, #4
 8002b48:	6ad8      	ldr	r0, [r3, #44]	@ 0x2c
 8002b4a:	9101      	str	r1, [sp, #4]
 8002b4c:	f7ff ff52 	bl	80029f4 <vTaskGenericNotifyGiveFromISR.constprop.0>
 8002b50:	9b01      	ldr	r3, [sp, #4]
 8002b52:	2b00      	cmp	r3, #0
 8002b54:	d003      	beq.n	8002b5e <rtos_rx_wake_from_isr.part.0+0x1e>
 8002b56:	2280      	movs	r2, #128	@ 0x80
 8002b58:	4b02      	ldr	r3, [pc, #8]	@ (8002b64 <rtos_rx_wake_from_isr.part.0+0x24>)
 8002b5a:	0552      	lsls	r2, r2, #21
 8002b5c:	601a      	str	r2, [r3, #0]
 8002b5e:	bd07      	pop	{r0, r1, r2, pc}
 8002b60:	20000260 	.word	0x20000260
 8002b64:	e000ed04 	.word	0xe000ed04

08002b68 <USART2_IRQHandler>:
 8002b68:	b513      	push	{r0, r1, r4, lr}
 8002b6a:	2100      	movs	r1, #0
 8002b6c:	4824      	ldr	r0, [pc, #144]	@ (8002c00 <USART2_IRQHandler+0x98>)
 8002b6e:	f7fe f80b 	bl	8000b88 <receive_irq>
 8002b72:	2800      	cmp	r0, #0
 8002b74:	d005      	beq.n	8002b82 <USART2_IRQHandler+0x1a>
 8002b76:	4b23      	ldr	r3, [pc, #140]	@ (8002c04 <USART2_IRQHandler+0x9c>)
 8002b78:	7c1b      	ldrb	r3, [r3, #16]
 8002b7a:	2b00      	cmp	r3, #0
 8002b7c:	d001      	beq.n	8002b82 <USART2_IRQHandler+0x1a>
 8002b7e:	f7ff ffdf 	bl	8002b40 <rtos_rx_wake_from_isr.part.0>
 8002b82:	2280      	movs	r2, #128	@ 0x80
 8002b84:	4b1e      	ldr	r3, [pc, #120]	@ (8002c00 <USART2_IRQHandler+0x98>)
 8002b86:	6819      	ldr	r1, [r3, #0]
 8002b88:	4211      	tst	r1, r2
 8002b8a:	d01f      	beq.n	8002bcc <USART2_IRQHandler+0x64>
 8002b8c:	69d9      	ldr	r1, [r3, #28]
 8002b8e:	4211      	tst	r1, r2
 8002b90:	d01c      	beq.n	8002bcc <USART2_IRQHandler+0x64>
 8002b92:	481d      	ldr	r0, [pc, #116]	@ (8002c08 <USART2_IRQHandler+0xa0>)
 8002b94:	4a1d      	ldr	r2, [pc, #116]	@ (8002c0c <USART2_IRQHandler+0xa4>)
 8002b96:	8801      	ldrh	r1, [r0, #0]
 8002b98:	2900      	cmp	r1, #0
 8002b9a:	d008      	beq.n	8002bae <USART2_IRQHandler+0x46>
 8002b9c:	6f11      	ldr	r1, [r2, #112]	@ 0x70
 8002b9e:	1c4c      	adds	r4, r1, #1
 8002ba0:	7809      	ldrb	r1, [r1, #0]
 8002ba2:	6714      	str	r4, [r2, #112]	@ 0x70
 8002ba4:	6299      	str	r1, [r3, #40]	@ 0x28
 8002ba6:	8801      	ldrh	r1, [r0, #0]
 8002ba8:	3901      	subs	r1, #1
 8002baa:	b289      	uxth	r1, r1
 8002bac:	8001      	strh	r1, [r0, #0]
 8002bae:	326c      	adds	r2, #108	@ 0x6c
 8002bb0:	8812      	ldrh	r2, [r2, #0]
 8002bb2:	2a00      	cmp	r2, #0
 8002bb4:	d107      	bne.n	8002bc6 <USART2_IRQHandler+0x5e>
 8002bb6:	2180      	movs	r1, #128	@ 0x80
 8002bb8:	681a      	ldr	r2, [r3, #0]
 8002bba:	438a      	bics	r2, r1
 8002bbc:	601a      	str	r2, [r3, #0]
 8002bbe:	2240      	movs	r2, #64	@ 0x40
 8002bc0:	6819      	ldr	r1, [r3, #0]
 8002bc2:	430a      	orrs	r2, r1
 8002bc4:	601a      	str	r2, [r3, #0]
 8002bc6:	f7fe f829 	bl	8000c1c <rtos_irq_exit>
 8002bca:	bd13      	pop	{r0, r1, r4, pc}
 8002bcc:	2240      	movs	r2, #64	@ 0x40
 8002bce:	6819      	ldr	r1, [r3, #0]
 8002bd0:	4211      	tst	r1, r2
 8002bd2:	d0f8      	beq.n	8002bc6 <USART2_IRQHandler+0x5e>
 8002bd4:	69d9      	ldr	r1, [r3, #28]
 8002bd6:	4211      	tst	r1, r2
 8002bd8:	d0f5      	beq.n	8002bc6 <USART2_IRQHandler+0x5e>
 8002bda:	6819      	ldr	r1, [r3, #0]
 8002bdc:	4391      	bics	r1, r2
 8002bde:	6019      	str	r1, [r3, #0]
 8002be0:	621a      	str	r2, [r3, #32]
 8002be2:	2300      	movs	r3, #0
 8002be4:	9301      	str	r3, [sp, #4]
 8002be6:	4b09      	ldr	r3, [pc, #36]	@ (8002c0c <USART2_IRQHandler+0xa4>)
 8002be8:	2101      	movs	r1, #1
 8002bea:	6b58      	ldr	r0, [r3, #52]	@ 0x34
 8002bec:	aa01      	add	r2, sp, #4
 8002bee:	f7ff ff01 	bl	80029f4 <vTaskGenericNotifyGiveFromISR.constprop.0>
 8002bf2:	9b01      	ldr	r3, [sp, #4]
 8002bf4:	2b00      	cmp	r3, #0
 8002bf6:	d0e6      	beq.n	8002bc6 <USART2_IRQHandler+0x5e>
 8002bf8:	2280      	movs	r2, #128	@ 0x80
 8002bfa:	4b05      	ldr	r3, [pc, #20]	@ (8002c10 <USART2_IRQHandler+0xa8>)
 8002bfc:	0552      	lsls	r2, r2, #21
 8002bfe:	e7e1      	b.n	8002bc4 <USART2_IRQHandler+0x5c>
 8002c00:	40004400 	.word	0x40004400
 8002c04:	200000e0 	.word	0x200000e0
 8002c08:	200002cc 	.word	0x200002cc
 8002c0c:	20000260 	.word	0x20000260
 8002c10:	e000ed04 	.word	0xe000ed04

08002c14 <USART1_IRQHandler>:
 8002c14:	b510      	push	{r4, lr}
 8002c16:	2101      	movs	r1, #1
 8002c18:	4806      	ldr	r0, [pc, #24]	@ (8002c34 <USART1_IRQHandler+0x20>)
 8002c1a:	f7fd ffb5 	bl	8000b88 <receive_irq>
 8002c1e:	2800      	cmp	r0, #0
 8002c20:	d005      	beq.n	8002c2e <USART1_IRQHandler+0x1a>
 8002c22:	4b05      	ldr	r3, [pc, #20]	@ (8002c38 <USART1_IRQHandler+0x24>)
 8002c24:	7c1b      	ldrb	r3, [r3, #16]
 8002c26:	2b00      	cmp	r3, #0
 8002c28:	d001      	beq.n	8002c2e <USART1_IRQHandler+0x1a>
 8002c2a:	f7ff ff89 	bl	8002b40 <rtos_rx_wake_from_isr.part.0>
 8002c2e:	f7fd fff5 	bl	8000c1c <rtos_irq_exit>
 8002c32:	bd10      	pop	{r4, pc}
 8002c34:	40013800 	.word	0x40013800
 8002c38:	200000e0 	.word	0x200000e0

08002c3c <xTaskCreateStatic.constprop.0>:
 8002c3c:	b5f0      	push	{r4, r5, r6, r7, lr}
 8002c3e:	b085      	sub	sp, #20
 8002c40:	001e      	movs	r6, r3
 8002c42:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
 8002c44:	000f      	movs	r7, r1
 8002c46:	0015      	movs	r5, r2
 8002c48:	9c0b      	ldr	r4, [sp, #44]	@ 0x2c
 8002c4a:	9001      	str	r0, [sp, #4]
 8002c4c:	2b00      	cmp	r3, #0
 8002c4e:	d101      	bne.n	8002c54 <xTaskCreateStatic.constprop.0+0x18>
 8002c50:	f7ff fe1e 	bl	8002890 <rtos_assert>
 8002c54:	2c00      	cmp	r4, #0
 8002c56:	d0fb      	beq.n	8002c50 <xTaskCreateStatic.constprop.0+0x14>
 8002c58:	2368      	movs	r3, #104	@ 0x68
 8002c5a:	9303      	str	r3, [sp, #12]
 8002c5c:	9a03      	ldr	r2, [sp, #12]
 8002c5e:	429a      	cmp	r2, r3
 8002c60:	d1f6      	bne.n	8002c50 <xTaskCreateStatic.constprop.0+0x14>
 8002c62:	2100      	movs	r1, #0
 8002c64:	0020      	movs	r0, r4
 8002c66:	9b03      	ldr	r3, [sp, #12]
 8002c68:	f004 fbf6 	bl	8007458 <memset>
 8002c6c:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
 8002c6e:	00ad      	lsls	r5, r5, #2
 8002c70:	002a      	movs	r2, r5
 8002c72:	21a5      	movs	r1, #165	@ 0xa5
 8002c74:	0018      	movs	r0, r3
 8002c76:	6323      	str	r3, [r4, #48]	@ 0x30
 8002c78:	f004 fbee 	bl	8007458 <memset>
 8002c7c:	2307      	movs	r3, #7
 8002c7e:	6b20      	ldr	r0, [r4, #48]	@ 0x30
 8002c80:	3d04      	subs	r5, #4
 8002c82:	0021      	movs	r1, r4
 8002c84:	1940      	adds	r0, r0, r5
 8002c86:	4398      	bics	r0, r3
 8002c88:	2300      	movs	r3, #0
 8002c8a:	3134      	adds	r1, #52	@ 0x34
 8002c8c:	5cfa      	ldrb	r2, [r7, r3]
 8002c8e:	54ca      	strb	r2, [r1, r3]
 8002c90:	2a00      	cmp	r2, #0
 8002c92:	d002      	beq.n	8002c9a <xTaskCreateStatic.constprop.0+0x5e>
 8002c94:	3301      	adds	r3, #1
 8002c96:	2b0c      	cmp	r3, #12
 8002c98:	d1f8      	bne.n	8002c8c <xTaskCreateStatic.constprop.0+0x50>
 8002c9a:	0023      	movs	r3, r4
 8002c9c:	2200      	movs	r2, #0
 8002c9e:	333f      	adds	r3, #63	@ 0x3f
 8002ca0:	701a      	strb	r2, [r3, #0]
 8002ca2:	2305      	movs	r3, #5
 8002ca4:	1b9b      	subs	r3, r3, r6
 8002ca6:	6162      	str	r2, [r4, #20]
 8002ca8:	62a2      	str	r2, [r4, #40]	@ 0x28
 8002caa:	61a3      	str	r3, [r4, #24]
 8002cac:	9901      	ldr	r1, [sp, #4]
 8002cae:	62e6      	str	r6, [r4, #44]	@ 0x2c
 8002cb0:	6124      	str	r4, [r4, #16]
 8002cb2:	6264      	str	r4, [r4, #36]	@ 0x24
 8002cb4:	f003 f8ae 	bl	8005e14 <pxPortInitialiseStack>
 8002cb8:	6020      	str	r0, [r4, #0]
 8002cba:	f003 f86f 	bl	8005d9c <vPortEnterCritical>
 8002cbe:	4b3d      	ldr	r3, [pc, #244]	@ (8002db4 <xTaskCreateStatic.constprop.0+0x178>)
 8002cc0:	6f5a      	ldr	r2, [r3, #116]	@ 0x74
 8002cc2:	3201      	adds	r2, #1
 8002cc4:	675a      	str	r2, [r3, #116]	@ 0x74
 8002cc6:	4a3c      	ldr	r2, [pc, #240]	@ (8002db8 <xTaskCreateStatic.constprop.0+0x17c>)
 8002cc8:	6955      	ldr	r5, [r2, #20]
 8002cca:	2d00      	cmp	r5, #0
 8002ccc:	d167      	bne.n	8002d9e <xTaskCreateStatic.constprop.0+0x162>
 8002cce:	6154      	str	r4, [r2, #20]
 8002cd0:	6f5a      	ldr	r2, [r3, #116]	@ 0x74
 8002cd2:	2a01      	cmp	r2, #1
 8002cd4:	d136      	bne.n	8002d44 <xTaskCreateStatic.constprop.0+0x108>
 8002cd6:	2001      	movs	r0, #1
 8002cd8:	0029      	movs	r1, r5
 8002cda:	4a38      	ldr	r2, [pc, #224]	@ (8002dbc <xTaskCreateStatic.constprop.0+0x180>)
 8002cdc:	4240      	negs	r0, r0
 8002cde:	0016      	movs	r6, r2
 8002ce0:	3501      	adds	r5, #1
 8002ce2:	3608      	adds	r6, #8
 8002ce4:	6056      	str	r6, [r2, #4]
 8002ce6:	6090      	str	r0, [r2, #8]
 8002ce8:	60d6      	str	r6, [r2, #12]
 8002cea:	6116      	str	r6, [r2, #16]
 8002cec:	6011      	str	r1, [r2, #0]
 8002cee:	3214      	adds	r2, #20
 8002cf0:	2d05      	cmp	r5, #5
 8002cf2:	d1f4      	bne.n	8002cde <xTaskCreateStatic.constprop.0+0xa2>
 8002cf4:	1d1d      	adds	r5, r3, #4
 8002cf6:	001a      	movs	r2, r3
 8002cf8:	67e8      	str	r0, [r5, #124]	@ 0x7c
 8002cfa:	001d      	movs	r5, r3
 8002cfc:	3280      	adds	r2, #128	@ 0x80
 8002cfe:	3508      	adds	r5, #8
 8002d00:	67ea      	str	r2, [r5, #124]	@ 0x7c
 8002d02:	001d      	movs	r5, r3
 8002d04:	3588      	adds	r5, #136	@ 0x88
 8002d06:	67da      	str	r2, [r3, #124]	@ 0x7c
 8002d08:	602a      	str	r2, [r5, #0]
 8002d0a:	4a2d      	ldr	r2, [pc, #180]	@ (8002dc0 <xTaskCreateStatic.constprop.0+0x184>)
 8002d0c:	001e      	movs	r6, r3
 8002d0e:	0017      	movs	r7, r2
 8002d10:	3714      	adds	r7, #20
 8002d12:	6117      	str	r7, [r2, #16]
 8002d14:	6150      	str	r0, [r2, #20]
 8002d16:	6197      	str	r7, [r2, #24]
 8002d18:	61d7      	str	r7, [r2, #28]
 8002d1a:	60d1      	str	r1, [r2, #12]
 8002d1c:	001a      	movs	r2, r3
 8002d1e:	325c      	adds	r2, #92	@ 0x5c
 8002d20:	659a      	str	r2, [r3, #88]	@ 0x58
 8002d22:	661a      	str	r2, [r3, #96]	@ 0x60
 8002d24:	665a      	str	r2, [r3, #100]	@ 0x64
 8002d26:	6799      	str	r1, [r3, #120]	@ 0x78
 8002d28:	4a26      	ldr	r2, [pc, #152]	@ (8002dc4 <xTaskCreateStatic.constprop.0+0x188>)
 8002d2a:	65d8      	str	r0, [r3, #92]	@ 0x5c
 8002d2c:	6559      	str	r1, [r3, #84]	@ 0x54
 8002d2e:	4b26      	ldr	r3, [pc, #152]	@ (8002dc8 <xTaskCreateStatic.constprop.0+0x18c>)
 8002d30:	4d26      	ldr	r5, [pc, #152]	@ (8002dcc <xTaskCreateStatic.constprop.0+0x190>)
 8002d32:	615a      	str	r2, [r3, #20]
 8002d34:	61da      	str	r2, [r3, #28]
 8002d36:	621a      	str	r2, [r3, #32]
 8002d38:	4a1f      	ldr	r2, [pc, #124]	@ (8002db8 <xTaskCreateStatic.constprop.0+0x17c>)
 8002d3a:	3678      	adds	r6, #120	@ 0x78
 8002d3c:	67d6      	str	r6, [r2, #124]	@ 0x7c
 8002d3e:	6198      	str	r0, [r3, #24]
 8002d40:	6119      	str	r1, [r3, #16]
 8002d42:	609d      	str	r5, [r3, #8]
 8002d44:	4d1e      	ldr	r5, [pc, #120]	@ (8002dc0 <xTaskCreateStatic.constprop.0+0x184>)
 8002d46:	6ae1      	ldr	r1, [r4, #44]	@ 0x2c
 8002d48:	6a6b      	ldr	r3, [r5, #36]	@ 0x24
 8002d4a:	4a1f      	ldr	r2, [pc, #124]	@ (8002dc8 <xTaskCreateStatic.constprop.0+0x18c>)
 8002d4c:	3301      	adds	r3, #1
 8002d4e:	6423      	str	r3, [r4, #64]	@ 0x40
 8002d50:	626b      	str	r3, [r5, #36]	@ 0x24
 8002d52:	2301      	movs	r3, #1
 8002d54:	408b      	lsls	r3, r1
 8002d56:	68d0      	ldr	r0, [r2, #12]
 8002d58:	1d26      	adds	r6, r4, #4
 8002d5a:	4303      	orrs	r3, r0
 8002d5c:	60d3      	str	r3, [r2, #12]
 8002d5e:	2214      	movs	r2, #20
 8002d60:	434a      	muls	r2, r1
 8002d62:	4b1b      	ldr	r3, [pc, #108]	@ (8002dd0 <xTaskCreateStatic.constprop.0+0x194>)
 8002d64:	1899      	adds	r1, r3, r2
 8002d66:	68c8      	ldr	r0, [r1, #12]
 8002d68:	3308      	adds	r3, #8
 8002d6a:	6887      	ldr	r7, [r0, #8]
 8002d6c:	189b      	adds	r3, r3, r2
 8002d6e:	60a0      	str	r0, [r4, #8]
 8002d70:	60e7      	str	r7, [r4, #12]
 8002d72:	607e      	str	r6, [r7, #4]
 8002d74:	6086      	str	r6, [r0, #8]
 8002d76:	6163      	str	r3, [r4, #20]
 8002d78:	688b      	ldr	r3, [r1, #8]
 8002d7a:	3301      	adds	r3, #1
 8002d7c:	608b      	str	r3, [r1, #8]
 8002d7e:	f003 f819 	bl	8005db4 <vPortExitCritical>
 8002d82:	6a2b      	ldr	r3, [r5, #32]
 8002d84:	2b00      	cmp	r3, #0
 8002d86:	d007      	beq.n	8002d98 <xTaskCreateStatic.constprop.0+0x15c>
 8002d88:	4b0b      	ldr	r3, [pc, #44]	@ (8002db8 <xTaskCreateStatic.constprop.0+0x17c>)
 8002d8a:	695b      	ldr	r3, [r3, #20]
 8002d8c:	6ada      	ldr	r2, [r3, #44]	@ 0x2c
 8002d8e:	6ae3      	ldr	r3, [r4, #44]	@ 0x2c
 8002d90:	429a      	cmp	r2, r3
 8002d92:	d201      	bcs.n	8002d98 <xTaskCreateStatic.constprop.0+0x15c>
 8002d94:	f002 fff6 	bl	8005d84 <vPortYield>
 8002d98:	0020      	movs	r0, r4
 8002d9a:	b005      	add	sp, #20
 8002d9c:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8002d9e:	4b08      	ldr	r3, [pc, #32]	@ (8002dc0 <xTaskCreateStatic.constprop.0+0x184>)
 8002da0:	6a19      	ldr	r1, [r3, #32]
 8002da2:	6ae3      	ldr	r3, [r4, #44]	@ 0x2c
 8002da4:	2900      	cmp	r1, #0
 8002da6:	d1cd      	bne.n	8002d44 <xTaskCreateStatic.constprop.0+0x108>
 8002da8:	6951      	ldr	r1, [r2, #20]
 8002daa:	6ac9      	ldr	r1, [r1, #44]	@ 0x2c
 8002dac:	4299      	cmp	r1, r3
 8002dae:	d8c9      	bhi.n	8002d44 <xTaskCreateStatic.constprop.0+0x108>
 8002db0:	6154      	str	r4, [r2, #20]
 8002db2:	e7c7      	b.n	8002d44 <xTaskCreateStatic.constprop.0+0x108>
 8002db4:	20000260 	.word	0x20000260
 8002db8:	200000e0 	.word	0x200000e0
 8002dbc:	200001e8 	.word	0x200001e8
 8002dc0:	200002e0 	.word	0x200002e0
 8002dc4:	20000178 	.word	0x20000178
 8002dc8:	20000160 	.word	0x20000160
 8002dcc:	200002ec 	.word	0x200002ec
 8002dd0:	200001e0 	.word	0x200001e0

08002dd4 <xQueueGenericReset.constprop.0.isra.0>:
 8002dd4:	6bc1      	ldr	r1, [r0, #60]	@ 0x3c
 8002dd6:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8002dd8:	0004      	movs	r4, r0
 8002dda:	2900      	cmp	r1, #0
 8002ddc:	d03b      	beq.n	8002e56 <xQueueGenericReset.constprop.0.isra.0+0x82>
 8002dde:	2500      	movs	r5, #0
 8002de0:	6c02      	ldr	r2, [r0, #64]	@ 0x40
 8002de2:	0c0b      	lsrs	r3, r1, #16
 8002de4:	0c17      	lsrs	r7, r2, #16
 8002de6:	42ab      	cmp	r3, r5
 8002de8:	d131      	bne.n	8002e4e <xQueueGenericReset.constprop.0.isra.0+0x7a>
 8002dea:	42af      	cmp	r7, r5
 8002dec:	d00b      	beq.n	8002e06 <xQueueGenericReset.constprop.0.isra.0+0x32>
 8002dee:	1c3b      	adds	r3, r7, #0
 8002df0:	1c08      	adds	r0, r1, #0
 8002df2:	b289      	uxth	r1, r1
 8002df4:	b292      	uxth	r2, r2
 8002df6:	434a      	muls	r2, r1
 8002df8:	b280      	uxth	r0, r0
 8002dfa:	b29b      	uxth	r3, r3
 8002dfc:	4343      	muls	r3, r0
 8002dfe:	0c12      	lsrs	r2, r2, #16
 8002e00:	189b      	adds	r3, r3, r2
 8002e02:	0c1b      	lsrs	r3, r3, #16
 8002e04:	d127      	bne.n	8002e56 <xQueueGenericReset.constprop.0.isra.0+0x82>
 8002e06:	f002 ffc9 	bl	8005d9c <vPortEnterCritical>
 8002e0a:	6c21      	ldr	r1, [r4, #64]	@ 0x40
 8002e0c:	6be3      	ldr	r3, [r4, #60]	@ 0x3c
 8002e0e:	6822      	ldr	r2, [r4, #0]
 8002e10:	434b      	muls	r3, r1
 8002e12:	18d0      	adds	r0, r2, r3
 8002e14:	1a5b      	subs	r3, r3, r1
 8002e16:	6062      	str	r2, [r4, #4]
 8002e18:	18d2      	adds	r2, r2, r3
 8002e1a:	60e2      	str	r2, [r4, #12]
 8002e1c:	0022      	movs	r2, r4
 8002e1e:	23ff      	movs	r3, #255	@ 0xff
 8002e20:	3244      	adds	r2, #68	@ 0x44
 8002e22:	63a5      	str	r5, [r4, #56]	@ 0x38
 8002e24:	60a0      	str	r0, [r4, #8]
 8002e26:	7013      	strb	r3, [r2, #0]
 8002e28:	7053      	strb	r3, [r2, #1]
 8002e2a:	0023      	movs	r3, r4
 8002e2c:	2201      	movs	r2, #1
 8002e2e:	3318      	adds	r3, #24
 8002e30:	4252      	negs	r2, r2
 8002e32:	6163      	str	r3, [r4, #20]
 8002e34:	61e3      	str	r3, [r4, #28]
 8002e36:	6223      	str	r3, [r4, #32]
 8002e38:	3314      	adds	r3, #20
 8002e3a:	6125      	str	r5, [r4, #16]
 8002e3c:	6265      	str	r5, [r4, #36]	@ 0x24
 8002e3e:	61a2      	str	r2, [r4, #24]
 8002e40:	62a3      	str	r3, [r4, #40]	@ 0x28
 8002e42:	62e2      	str	r2, [r4, #44]	@ 0x2c
 8002e44:	6323      	str	r3, [r4, #48]	@ 0x30
 8002e46:	6363      	str	r3, [r4, #52]	@ 0x34
 8002e48:	f002 ffb4 	bl	8005db4 <vPortExitCritical>
 8002e4c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8002e4e:	2f00      	cmp	r7, #0
 8002e50:	d101      	bne.n	8002e56 <xQueueGenericReset.constprop.0.isra.0+0x82>
 8002e52:	1c10      	adds	r0, r2, #0
 8002e54:	e7cd      	b.n	8002df2 <xQueueGenericReset.constprop.0.isra.0+0x1e>
 8002e56:	f7ff fd1b 	bl	8002890 <rtos_assert>

08002e5a <xTaskGenericNotify.constprop.0.isra.0>:
 8002e5a:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8002e5c:	1e04      	subs	r4, r0, #0
 8002e5e:	d101      	bne.n	8002e64 <xTaskGenericNotify.constprop.0.isra.0+0xa>
 8002e60:	f7ff fd16 	bl	8002890 <rtos_assert>
 8002e64:	f002 ff9a 	bl	8005d9c <vPortEnterCritical>
 8002e68:	0023      	movs	r3, r4
 8002e6a:	2102      	movs	r1, #2
 8002e6c:	3360      	adds	r3, #96	@ 0x60
 8002e6e:	781a      	ldrb	r2, [r3, #0]
 8002e70:	7019      	strb	r1, [r3, #0]
 8002e72:	6da3      	ldr	r3, [r4, #88]	@ 0x58
 8002e74:	3301      	adds	r3, #1
 8002e76:	65a3      	str	r3, [r4, #88]	@ 0x58
 8002e78:	2a01      	cmp	r2, #1
 8002e7a:	d002      	beq.n	8002e82 <xTaskGenericNotify.constprop.0.isra.0+0x28>
 8002e7c:	f002 ff9a 	bl	8005db4 <vPortExitCritical>
 8002e80:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8002e82:	6963      	ldr	r3, [r4, #20]
 8002e84:	68a1      	ldr	r1, [r4, #8]
 8002e86:	68e2      	ldr	r2, [r4, #12]
 8002e88:	1d20      	adds	r0, r4, #4
 8002e8a:	608a      	str	r2, [r1, #8]
 8002e8c:	6051      	str	r1, [r2, #4]
 8002e8e:	6859      	ldr	r1, [r3, #4]
 8002e90:	4281      	cmp	r1, r0
 8002e92:	d100      	bne.n	8002e96 <xTaskGenericNotify.constprop.0.isra.0+0x3c>
 8002e94:	605a      	str	r2, [r3, #4]
 8002e96:	681a      	ldr	r2, [r3, #0]
 8002e98:	4911      	ldr	r1, [pc, #68]	@ (8002ee0 <xTaskGenericNotify.constprop.0.isra.0+0x86>)
 8002e9a:	3a01      	subs	r2, #1
 8002e9c:	601a      	str	r2, [r3, #0]
 8002e9e:	2301      	movs	r3, #1
 8002ea0:	6ae2      	ldr	r2, [r4, #44]	@ 0x2c
 8002ea2:	68cd      	ldr	r5, [r1, #12]
 8002ea4:	4093      	lsls	r3, r2
 8002ea6:	432b      	orrs	r3, r5
 8002ea8:	60cb      	str	r3, [r1, #12]
 8002eaa:	2114      	movs	r1, #20
 8002eac:	4351      	muls	r1, r2
 8002eae:	4b0d      	ldr	r3, [pc, #52]	@ (8002ee4 <xTaskGenericNotify.constprop.0.isra.0+0x8a>)
 8002eb0:	185d      	adds	r5, r3, r1
 8002eb2:	68ee      	ldr	r6, [r5, #12]
 8002eb4:	3308      	adds	r3, #8
 8002eb6:	68b7      	ldr	r7, [r6, #8]
 8002eb8:	185b      	adds	r3, r3, r1
 8002eba:	60a6      	str	r6, [r4, #8]
 8002ebc:	60e7      	str	r7, [r4, #12]
 8002ebe:	6078      	str	r0, [r7, #4]
 8002ec0:	60b0      	str	r0, [r6, #8]
 8002ec2:	6163      	str	r3, [r4, #20]
 8002ec4:	68ab      	ldr	r3, [r5, #8]
 8002ec6:	3301      	adds	r3, #1
 8002ec8:	60ab      	str	r3, [r5, #8]
 8002eca:	6aa3      	ldr	r3, [r4, #40]	@ 0x28
 8002ecc:	2b00      	cmp	r3, #0
 8002ece:	d1c7      	bne.n	8002e60 <xTaskGenericNotify.constprop.0.isra.0+0x6>
 8002ed0:	4b05      	ldr	r3, [pc, #20]	@ (8002ee8 <xTaskGenericNotify.constprop.0.isra.0+0x8e>)
 8002ed2:	695b      	ldr	r3, [r3, #20]
 8002ed4:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8002ed6:	429a      	cmp	r2, r3
 8002ed8:	d9d0      	bls.n	8002e7c <xTaskGenericNotify.constprop.0.isra.0+0x22>
 8002eda:	f002 ff53 	bl	8005d84 <vPortYield>
 8002ede:	e7cd      	b.n	8002e7c <xTaskGenericNotify.constprop.0.isra.0+0x22>
 8002ee0:	20000160 	.word	0x20000160
 8002ee4:	200001e0 	.word	0x200001e0
 8002ee8:	200000e0 	.word	0x200000e0

08002eec <xTaskRemoveFromEventList.isra.0>:
 8002eec:	68c3      	ldr	r3, [r0, #12]
 8002eee:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8002ef0:	2b00      	cmp	r3, #0
 8002ef2:	d101      	bne.n	8002ef8 <xTaskRemoveFromEventList.isra.0+0xc>
 8002ef4:	f7ff fccc 	bl	8002890 <rtos_assert>
 8002ef8:	001d      	movs	r5, r3
 8002efa:	6a9a      	ldr	r2, [r3, #40]	@ 0x28
 8002efc:	69d8      	ldr	r0, [r3, #28]
 8002efe:	6a19      	ldr	r1, [r3, #32]
 8002f00:	3518      	adds	r5, #24
 8002f02:	6081      	str	r1, [r0, #8]
 8002f04:	6048      	str	r0, [r1, #4]
 8002f06:	6850      	ldr	r0, [r2, #4]
 8002f08:	42a8      	cmp	r0, r5
 8002f0a:	d100      	bne.n	8002f0e <xTaskRemoveFromEventList.isra.0+0x22>
 8002f0c:	6051      	str	r1, [r2, #4]
 8002f0e:	2100      	movs	r1, #0
 8002f10:	6299      	str	r1, [r3, #40]	@ 0x28
 8002f12:	6811      	ldr	r1, [r2, #0]
 8002f14:	4821      	ldr	r0, [pc, #132]	@ (8002f9c <xTaskRemoveFromEventList.isra.0+0xb0>)
 8002f16:	3901      	subs	r1, #1
 8002f18:	6011      	str	r1, [r2, #0]
 8002f1a:	6f82      	ldr	r2, [r0, #120]	@ 0x78
 8002f1c:	6ad9      	ldr	r1, [r3, #44]	@ 0x2c
 8002f1e:	2a00      	cmp	r2, #0
 8002f20:	d12d      	bne.n	8002f7e <xTaskRemoveFromEventList.isra.0+0x92>
 8002f22:	695a      	ldr	r2, [r3, #20]
 8002f24:	689c      	ldr	r4, [r3, #8]
 8002f26:	68dd      	ldr	r5, [r3, #12]
 8002f28:	6856      	ldr	r6, [r2, #4]
 8002f2a:	60a5      	str	r5, [r4, #8]
 8002f2c:	606c      	str	r4, [r5, #4]
 8002f2e:	1d1c      	adds	r4, r3, #4
 8002f30:	42a6      	cmp	r6, r4
 8002f32:	d100      	bne.n	8002f36 <xTaskRemoveFromEventList.isra.0+0x4a>
 8002f34:	6055      	str	r5, [r2, #4]
 8002f36:	6815      	ldr	r5, [r2, #0]
 8002f38:	3d01      	subs	r5, #1
 8002f3a:	6015      	str	r5, [r2, #0]
 8002f3c:	2201      	movs	r2, #1
 8002f3e:	408a      	lsls	r2, r1
 8002f40:	4d17      	ldr	r5, [pc, #92]	@ (8002fa0 <xTaskRemoveFromEventList.isra.0+0xb4>)
 8002f42:	68ee      	ldr	r6, [r5, #12]
 8002f44:	4332      	orrs	r2, r6
 8002f46:	60ea      	str	r2, [r5, #12]
 8002f48:	2514      	movs	r5, #20
 8002f4a:	434d      	muls	r5, r1
 8002f4c:	4a15      	ldr	r2, [pc, #84]	@ (8002fa4 <xTaskRemoveFromEventList.isra.0+0xb8>)
 8002f4e:	1956      	adds	r6, r2, r5
 8002f50:	68f7      	ldr	r7, [r6, #12]
 8002f52:	9201      	str	r2, [sp, #4]
 8002f54:	68ba      	ldr	r2, [r7, #8]
 8002f56:	609f      	str	r7, [r3, #8]
 8002f58:	60da      	str	r2, [r3, #12]
 8002f5a:	6054      	str	r4, [r2, #4]
 8002f5c:	9a01      	ldr	r2, [sp, #4]
 8002f5e:	60bc      	str	r4, [r7, #8]
 8002f60:	3208      	adds	r2, #8
 8002f62:	1952      	adds	r2, r2, r5
 8002f64:	615a      	str	r2, [r3, #20]
 8002f66:	68b3      	ldr	r3, [r6, #8]
 8002f68:	3301      	adds	r3, #1
 8002f6a:	60b3      	str	r3, [r6, #8]
 8002f6c:	6943      	ldr	r3, [r0, #20]
 8002f6e:	2000      	movs	r0, #0
 8002f70:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8002f72:	4299      	cmp	r1, r3
 8002f74:	d902      	bls.n	8002f7c <xTaskRemoveFromEventList.isra.0+0x90>
 8002f76:	4b0c      	ldr	r3, [pc, #48]	@ (8002fa8 <xTaskRemoveFromEventList.isra.0+0xbc>)
 8002f78:	3001      	adds	r0, #1
 8002f7a:	6698      	str	r0, [r3, #104]	@ 0x68
 8002f7c:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8002f7e:	4a0a      	ldr	r2, [pc, #40]	@ (8002fa8 <xTaskRemoveFromEventList.isra.0+0xbc>)
 8002f80:	6d94      	ldr	r4, [r2, #88]	@ 0x58
 8002f82:	68a6      	ldr	r6, [r4, #8]
 8002f84:	61dc      	str	r4, [r3, #28]
 8002f86:	621e      	str	r6, [r3, #32]
 8002f88:	6075      	str	r5, [r6, #4]
 8002f8a:	60a5      	str	r5, [r4, #8]
 8002f8c:	0014      	movs	r4, r2
 8002f8e:	3454      	adds	r4, #84	@ 0x54
 8002f90:	629c      	str	r4, [r3, #40]	@ 0x28
 8002f92:	6d53      	ldr	r3, [r2, #84]	@ 0x54
 8002f94:	3301      	adds	r3, #1
 8002f96:	6553      	str	r3, [r2, #84]	@ 0x54
 8002f98:	e7e8      	b.n	8002f6c <xTaskRemoveFromEventList.isra.0+0x80>
 8002f9a:	46c0      	nop			@ (mov r8, r8)
 8002f9c:	200000e0 	.word	0x200000e0
 8002fa0:	20000160 	.word	0x20000160
 8002fa4:	200001e0 	.word	0x200001e0
 8002fa8:	20000260 	.word	0x20000260

08002fac <prvUnlockQueue>:
 8002fac:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 8002fae:	0004      	movs	r4, r0
 8002fb0:	0026      	movs	r6, r4
 8002fb2:	2701      	movs	r7, #1
 8002fb4:	3645      	adds	r6, #69	@ 0x45
 8002fb6:	f002 fef1 	bl	8005d9c <vPortEnterCritical>
 8002fba:	7835      	ldrb	r5, [r6, #0]
 8002fbc:	b26d      	sxtb	r5, r5
 8002fbe:	2d00      	cmp	r5, #0
 8002fc0:	dd02      	ble.n	8002fc8 <prvUnlockQueue+0x1c>
 8002fc2:	6a63      	ldr	r3, [r4, #36]	@ 0x24
 8002fc4:	2b00      	cmp	r3, #0
 8002fc6:	d114      	bne.n	8002ff2 <prvUnlockQueue+0x46>
 8002fc8:	23ff      	movs	r3, #255	@ 0xff
 8002fca:	7033      	strb	r3, [r6, #0]
 8002fcc:	0026      	movs	r6, r4
 8002fce:	2701      	movs	r7, #1
 8002fd0:	3644      	adds	r6, #68	@ 0x44
 8002fd2:	f002 feef 	bl	8005db4 <vPortExitCritical>
 8002fd6:	f002 fee1 	bl	8005d9c <vPortEnterCritical>
 8002fda:	7835      	ldrb	r5, [r6, #0]
 8002fdc:	b26d      	sxtb	r5, r5
 8002fde:	2d00      	cmp	r5, #0
 8002fe0:	dd02      	ble.n	8002fe8 <prvUnlockQueue+0x3c>
 8002fe2:	6923      	ldr	r3, [r4, #16]
 8002fe4:	2b00      	cmp	r3, #0
 8002fe6:	d10e      	bne.n	8003006 <prvUnlockQueue+0x5a>
 8002fe8:	23ff      	movs	r3, #255	@ 0xff
 8002fea:	7033      	strb	r3, [r6, #0]
 8002fec:	f002 fee2 	bl	8005db4 <vPortExitCritical>
 8002ff0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 8002ff2:	6b20      	ldr	r0, [r4, #48]	@ 0x30
 8002ff4:	f7ff ff7a 	bl	8002eec <xTaskRemoveFromEventList.isra.0>
 8002ff8:	2800      	cmp	r0, #0
 8002ffa:	d001      	beq.n	8003000 <prvUnlockQueue+0x54>
 8002ffc:	4b07      	ldr	r3, [pc, #28]	@ (800301c <prvUnlockQueue+0x70>)
 8002ffe:	669f      	str	r7, [r3, #104]	@ 0x68
 8003000:	3d01      	subs	r5, #1
 8003002:	b26d      	sxtb	r5, r5
 8003004:	e7db      	b.n	8002fbe <prvUnlockQueue+0x12>
 8003006:	69e0      	ldr	r0, [r4, #28]
 8003008:	f7ff ff70 	bl	8002eec <xTaskRemoveFromEventList.isra.0>
 800300c:	2800      	cmp	r0, #0
 800300e:	d001      	beq.n	8003014 <prvUnlockQueue+0x68>
 8003010:	4b02      	ldr	r3, [pc, #8]	@ (800301c <prvUnlockQueue+0x70>)
 8003012:	669f      	str	r7, [r3, #104]	@ 0x68
 8003014:	3d01      	subs	r5, #1
 8003016:	b26d      	sxtb	r5, r5
 8003018:	e7e1      	b.n	8002fde <prvUnlockQueue+0x32>
 800301a:	46c0      	nop			@ (mov r8, r8)
 800301c:	20000260 	.word	0x20000260

08003020 <__aeabi_idiv0>:
 8003020:	2100      	movs	r1, #0
 8003022:	b510      	push	{r4, lr}
 8003024:	4801      	ldr	r0, [pc, #4]	@ (800302c <__aeabi_idiv0+0xc>)
 8003026:	f7ff fb9d 	bl	8002764 <fatal>
 800302a:	46c0      	nop			@ (mov r8, r8)
 800302c:	080079b8 	.word	0x080079b8

08003030 <__aeabi_ldiv0>:
 8003030:	2100      	movs	r1, #0
 8003032:	b510      	push	{r4, lr}
 8003034:	4801      	ldr	r0, [pc, #4]	@ (800303c <__aeabi_ldiv0+0xc>)
 8003036:	f7ff fb95 	bl	8002764 <fatal>
 800303a:	46c0      	nop			@ (mov r8, r8)
 800303c:	080079b8 	.word	0x080079b8

08003040 <_close>:
 8003040:	b510      	push	{r4, lr}
 8003042:	f004 f9df 	bl	8007404 <__errno>
 8003046:	2309      	movs	r3, #9
 8003048:	6003      	str	r3, [r0, #0]
 800304a:	2001      	movs	r0, #1
 800304c:	4240      	negs	r0, r0
 800304e:	bd10      	pop	{r4, pc}

08003050 <_lseek>:
 8003050:	b510      	push	{r4, lr}
 8003052:	f004 f9d7 	bl	8007404 <__errno>
 8003056:	231d      	movs	r3, #29
 8003058:	6003      	str	r3, [r0, #0]
 800305a:	2001      	movs	r0, #1
 800305c:	4240      	negs	r0, r0
 800305e:	bd10      	pop	{r4, pc}

08003060 <_read>:
 8003060:	b510      	push	{r4, lr}
 8003062:	f004 f9cf 	bl	8007404 <__errno>
 8003066:	2309      	movs	r3, #9
 8003068:	6003      	str	r3, [r0, #0]
 800306a:	2001      	movs	r0, #1
 800306c:	4240      	negs	r0, r0
 800306e:	bd10      	pop	{r4, pc}

08003070 <SystemInit>:
 8003070:	2280      	movs	r2, #128	@ 0x80
 8003072:	4b02      	ldr	r3, [pc, #8]	@ (800307c <SystemInit+0xc>)
 8003074:	0512      	lsls	r2, r2, #20
 8003076:	609a      	str	r2, [r3, #8]
 8003078:	4770      	bx	lr
 800307a:	46c0      	nop			@ (mov r8, r8)
 800307c:	e000ed00 	.word	0xe000ed00

08003080 <xTaskIncrementTick>:
 8003080:	b5f0      	push	{r4, r5, r6, r7, lr}
 8003082:	4b48      	ldr	r3, [pc, #288]	@ (80031a4 <xTaskIncrementTick+0x124>)
 8003084:	b085      	sub	sp, #20
 8003086:	6f9a      	ldr	r2, [r3, #120]	@ 0x78
 8003088:	2a00      	cmp	r2, #0
 800308a:	d000      	beq.n	800308e <xTaskIncrementTick+0xe>
 800308c:	e081      	b.n	8003192 <xTaskIncrementTick+0x112>
 800308e:	4d46      	ldr	r5, [pc, #280]	@ (80031a8 <xTaskIncrementTick+0x128>)
 8003090:	686c      	ldr	r4, [r5, #4]
 8003092:	3401      	adds	r4, #1
 8003094:	606c      	str	r4, [r5, #4]
 8003096:	2c00      	cmp	r4, #0
 8003098:	d10f      	bne.n	80030ba <xTaskIncrementTick+0x3a>
 800309a:	6fda      	ldr	r2, [r3, #124]	@ 0x7c
 800309c:	6812      	ldr	r2, [r2, #0]
 800309e:	2a00      	cmp	r2, #0
 80030a0:	d001      	beq.n	80030a6 <xTaskIncrementTick+0x26>
 80030a2:	f7ff fbf5 	bl	8002890 <rtos_assert>
 80030a6:	6fda      	ldr	r2, [r3, #124]	@ 0x7c
 80030a8:	68a9      	ldr	r1, [r5, #8]
 80030aa:	67d9      	str	r1, [r3, #124]	@ 0x7c
 80030ac:	60aa      	str	r2, [r5, #8]
 80030ae:	4a3f      	ldr	r2, [pc, #252]	@ (80031ac <xTaskIncrementTick+0x12c>)
 80030b0:	6d13      	ldr	r3, [r2, #80]	@ 0x50
 80030b2:	3301      	adds	r3, #1
 80030b4:	6513      	str	r3, [r2, #80]	@ 0x50
 80030b6:	f7fd ffa5 	bl	8001004 <prvResetNextTaskUnblockTime>
 80030ba:	682b      	ldr	r3, [r5, #0]
 80030bc:	2000      	movs	r0, #0
 80030be:	429c      	cmp	r4, r3
 80030c0:	d210      	bcs.n	80030e4 <xTaskIncrementTick+0x64>
 80030c2:	4b38      	ldr	r3, [pc, #224]	@ (80031a4 <xTaskIncrementTick+0x124>)
 80030c4:	695a      	ldr	r2, [r3, #20]
 80030c6:	4b3a      	ldr	r3, [pc, #232]	@ (80031b0 <xTaskIncrementTick+0x130>)
 80030c8:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 80030ca:	2214      	movs	r2, #20
 80030cc:	434a      	muls	r2, r1
 80030ce:	189b      	adds	r3, r3, r2
 80030d0:	689b      	ldr	r3, [r3, #8]
 80030d2:	2b01      	cmp	r3, #1
 80030d4:	d900      	bls.n	80030d8 <xTaskIncrementTick+0x58>
 80030d6:	2001      	movs	r0, #1
 80030d8:	4b34      	ldr	r3, [pc, #208]	@ (80031ac <xTaskIncrementTick+0x12c>)
 80030da:	6e9b      	ldr	r3, [r3, #104]	@ 0x68
 80030dc:	2b00      	cmp	r3, #0
 80030de:	d15e      	bne.n	800319e <xTaskIncrementTick+0x11e>
 80030e0:	b005      	add	sp, #20
 80030e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
 80030e4:	4b32      	ldr	r3, [pc, #200]	@ (80031b0 <xTaskIncrementTick+0x130>)
 80030e6:	9302      	str	r3, [sp, #8]
 80030e8:	4b32      	ldr	r3, [pc, #200]	@ (80031b4 <xTaskIncrementTick+0x134>)
 80030ea:	9303      	str	r3, [sp, #12]
 80030ec:	e047      	b.n	800317e <xTaskIncrementTick+0xfe>
 80030ee:	6fdb      	ldr	r3, [r3, #124]	@ 0x7c
 80030f0:	68db      	ldr	r3, [r3, #12]
 80030f2:	68db      	ldr	r3, [r3, #12]
 80030f4:	685a      	ldr	r2, [r3, #4]
 80030f6:	4294      	cmp	r4, r2
 80030f8:	d201      	bcs.n	80030fe <xTaskIncrementTick+0x7e>
 80030fa:	600a      	str	r2, [r1, #0]
 80030fc:	e7e1      	b.n	80030c2 <xTaskIncrementTick+0x42>
 80030fe:	695a      	ldr	r2, [r3, #20]
 8003100:	689e      	ldr	r6, [r3, #8]
 8003102:	68dd      	ldr	r5, [r3, #12]
 8003104:	6857      	ldr	r7, [r2, #4]
 8003106:	60b5      	str	r5, [r6, #8]
 8003108:	606e      	str	r6, [r5, #4]
 800310a:	1d1e      	adds	r6, r3, #4
 800310c:	42b7      	cmp	r7, r6
 800310e:	d100      	bne.n	8003112 <xTaskIncrementTick+0x92>
 8003110:	6055      	str	r5, [r2, #4]
 8003112:	2500      	movs	r5, #0
 8003114:	615d      	str	r5, [r3, #20]
 8003116:	6815      	ldr	r5, [r2, #0]
 8003118:	3d01      	subs	r5, #1
 800311a:	6015      	str	r5, [r2, #0]
 800311c:	6a9a      	ldr	r2, [r3, #40]	@ 0x28
 800311e:	2a00      	cmp	r2, #0
 8003120:	d00f      	beq.n	8003142 <xTaskIncrementTick+0xc2>
 8003122:	69df      	ldr	r7, [r3, #28]
 8003124:	6a1d      	ldr	r5, [r3, #32]
 8003126:	60bd      	str	r5, [r7, #8]
 8003128:	606f      	str	r7, [r5, #4]
 800312a:	6857      	ldr	r7, [r2, #4]
 800312c:	46bc      	mov	ip, r7
 800312e:	001f      	movs	r7, r3
 8003130:	3718      	adds	r7, #24
 8003132:	45bc      	cmp	ip, r7
 8003134:	d100      	bne.n	8003138 <xTaskIncrementTick+0xb8>
 8003136:	6055      	str	r5, [r2, #4]
 8003138:	2500      	movs	r5, #0
 800313a:	629d      	str	r5, [r3, #40]	@ 0x28
 800313c:	6815      	ldr	r5, [r2, #0]
 800313e:	3d01      	subs	r5, #1
 8003140:	6015      	str	r5, [r2, #0]
 8003142:	2201      	movs	r2, #1
 8003144:	6add      	ldr	r5, [r3, #44]	@ 0x2c
 8003146:	68cf      	ldr	r7, [r1, #12]
 8003148:	40aa      	lsls	r2, r5
 800314a:	433a      	orrs	r2, r7
 800314c:	60ca      	str	r2, [r1, #12]
 800314e:	2214      	movs	r2, #20
 8003150:	436a      	muls	r2, r5
 8003152:	9902      	ldr	r1, [sp, #8]
 8003154:	9201      	str	r2, [sp, #4]
 8003156:	1889      	adds	r1, r1, r2
 8003158:	68cf      	ldr	r7, [r1, #12]
 800315a:	68ba      	ldr	r2, [r7, #8]
 800315c:	609f      	str	r7, [r3, #8]
 800315e:	60da      	str	r2, [r3, #12]
 8003160:	6056      	str	r6, [r2, #4]
 8003162:	60be      	str	r6, [r7, #8]
 8003164:	9a03      	ldr	r2, [sp, #12]
 8003166:	9e01      	ldr	r6, [sp, #4]
 8003168:	1992      	adds	r2, r2, r6
 800316a:	615a      	str	r2, [r3, #20]
 800316c:	688b      	ldr	r3, [r1, #8]
 800316e:	3301      	adds	r3, #1
 8003170:	608b      	str	r3, [r1, #8]
 8003172:	4b0c      	ldr	r3, [pc, #48]	@ (80031a4 <xTaskIncrementTick+0x124>)
 8003174:	695b      	ldr	r3, [r3, #20]
 8003176:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8003178:	429d      	cmp	r5, r3
 800317a:	d900      	bls.n	800317e <xTaskIncrementTick+0xfe>
 800317c:	2001      	movs	r0, #1
 800317e:	4b09      	ldr	r3, [pc, #36]	@ (80031a4 <xTaskIncrementTick+0x124>)
 8003180:	4909      	ldr	r1, [pc, #36]	@ (80031a8 <xTaskIncrementTick+0x128>)
 8003182:	6fda      	ldr	r2, [r3, #124]	@ 0x7c
 8003184:	6812      	ldr	r2, [r2, #0]
 8003186:	2a00      	cmp	r2, #0
 8003188:	d1b1      	bne.n	80030ee <xTaskIncrementTick+0x6e>
 800318a:	2301      	movs	r3, #1
 800318c:	425b      	negs	r3, r3
 800318e:	600b      	str	r3, [r1, #0]
 8003190:	e797      	b.n	80030c2 <xTaskIncrementTick+0x42>
 8003192:	4a09      	ldr	r2, [pc, #36]	@ (80031b8 <xTaskIncrementTick+0x138>)
 8003194:	2000      	movs	r0, #0
 8003196:	6a93      	ldr	r3, [r2, #40]	@ 0x28
 8003198:	3301      	adds	r3, #1
 800319a:	6293      	str	r3, [r2, #40]	@ 0x28
 800319c:	e7a0      	b.n	80030e0 <xTaskIncrementTick+0x60>
 800319e:	2001      	movs	r0, #1
 80031a0:	e79e      	b.n	80030e0 <xTaskIncrementTick+0x60>
 80031a2:	46c0      	nop			@ (mov r8, r8)
 80031a4:	200000e0 	.word	0x200000e0
 80031a8:	20000160 	.word	0x20000160
 80031ac:	20000260 	.word	0x20000260
 80031b0:	200001e0 	.word	0x200001e0
 80031b4:	200001e8 	.word	0x200001e8
 80031b8:	200002e0 	.word	0x200002e0

080031bc <xTaskResumeAll>:
 80031bc:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 80031be:	f002 fded 	bl	8005d9c <vPortEnterCritical>
 80031c2:	4b3a      	ldr	r3, [pc, #232]	@ (80032ac <xTaskResumeAll+0xf0>)
 80031c4:	6f9a      	ldr	r2, [r3, #120]	@ 0x78
 80031c6:	2a00      	cmp	r2, #0
 80031c8:	d101      	bne.n	80031ce <xTaskResumeAll+0x12>
 80031ca:	f7ff fb61 	bl	8002890 <rtos_assert>
 80031ce:	6f9a      	ldr	r2, [r3, #120]	@ 0x78
 80031d0:	3a01      	subs	r2, #1
 80031d2:	679a      	str	r2, [r3, #120]	@ 0x78
 80031d4:	6f9b      	ldr	r3, [r3, #120]	@ 0x78
 80031d6:	2b00      	cmp	r3, #0
 80031d8:	d004      	beq.n	80031e4 <xTaskResumeAll+0x28>
 80031da:	2400      	movs	r4, #0
 80031dc:	f002 fdea 	bl	8005db4 <vPortExitCritical>
 80031e0:	0020      	movs	r0, r4
 80031e2:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 80031e4:	4c32      	ldr	r4, [pc, #200]	@ (80032b0 <xTaskResumeAll+0xf4>)
 80031e6:	6f62      	ldr	r2, [r4, #116]	@ 0x74
 80031e8:	2a00      	cmp	r2, #0
 80031ea:	d0f6      	beq.n	80031da <xTaskResumeAll+0x1e>
 80031ec:	6d62      	ldr	r2, [r4, #84]	@ 0x54
 80031ee:	2a00      	cmp	r2, #0
 80031f0:	d11a      	bne.n	8003228 <xTaskResumeAll+0x6c>
 80031f2:	2b00      	cmp	r3, #0
 80031f4:	d001      	beq.n	80031fa <xTaskResumeAll+0x3e>
 80031f6:	f7fd ff05 	bl	8001004 <prvResetNextTaskUnblockTime>
 80031fa:	4e2e      	ldr	r6, [pc, #184]	@ (80032b4 <xTaskResumeAll+0xf8>)
 80031fc:	6ab5      	ldr	r5, [r6, #40]	@ 0x28
 80031fe:	2d00      	cmp	r5, #0
 8003200:	d009      	beq.n	8003216 <xTaskResumeAll+0x5a>
 8003202:	2701      	movs	r7, #1
 8003204:	f7ff ff3c 	bl	8003080 <xTaskIncrementTick>
 8003208:	2800      	cmp	r0, #0
 800320a:	d000      	beq.n	800320e <xTaskResumeAll+0x52>
 800320c:	66a7      	str	r7, [r4, #104]	@ 0x68
 800320e:	3d01      	subs	r5, #1
 8003210:	2d00      	cmp	r5, #0
 8003212:	d1f7      	bne.n	8003204 <xTaskResumeAll+0x48>
 8003214:	62b5      	str	r5, [r6, #40]	@ 0x28
 8003216:	6ea3      	ldr	r3, [r4, #104]	@ 0x68
 8003218:	2b00      	cmp	r3, #0
 800321a:	d0de      	beq.n	80031da <xTaskResumeAll+0x1e>
 800321c:	4b23      	ldr	r3, [pc, #140]	@ (80032ac <xTaskResumeAll+0xf0>)
 800321e:	2401      	movs	r4, #1
 8003220:	695b      	ldr	r3, [r3, #20]
 8003222:	f002 fdaf 	bl	8005d84 <vPortYield>
 8003226:	e7d9      	b.n	80031dc <xTaskResumeAll+0x20>
 8003228:	6e23      	ldr	r3, [r4, #96]	@ 0x60
 800322a:	68db      	ldr	r3, [r3, #12]
 800322c:	69d8      	ldr	r0, [r3, #28]
 800322e:	6a19      	ldr	r1, [r3, #32]
 8003230:	6a9a      	ldr	r2, [r3, #40]	@ 0x28
 8003232:	6081      	str	r1, [r0, #8]
 8003234:	6048      	str	r0, [r1, #4]
 8003236:	0018      	movs	r0, r3
 8003238:	6855      	ldr	r5, [r2, #4]
 800323a:	3018      	adds	r0, #24
 800323c:	4285      	cmp	r5, r0
 800323e:	d100      	bne.n	8003242 <xTaskResumeAll+0x86>
 8003240:	6051      	str	r1, [r2, #4]
 8003242:	2100      	movs	r1, #0
 8003244:	6299      	str	r1, [r3, #40]	@ 0x28
 8003246:	6811      	ldr	r1, [r2, #0]
 8003248:	3901      	subs	r1, #1
 800324a:	6011      	str	r1, [r2, #0]
 800324c:	695a      	ldr	r2, [r3, #20]
 800324e:	6898      	ldr	r0, [r3, #8]
 8003250:	68d9      	ldr	r1, [r3, #12]
 8003252:	1d1e      	adds	r6, r3, #4
 8003254:	6081      	str	r1, [r0, #8]
 8003256:	6048      	str	r0, [r1, #4]
 8003258:	6850      	ldr	r0, [r2, #4]
 800325a:	42b0      	cmp	r0, r6
 800325c:	d100      	bne.n	8003260 <xTaskResumeAll+0xa4>
 800325e:	6051      	str	r1, [r2, #4]
 8003260:	6811      	ldr	r1, [r2, #0]
 8003262:	2714      	movs	r7, #20
 8003264:	3901      	subs	r1, #1
 8003266:	6011      	str	r1, [r2, #0]
 8003268:	2201      	movs	r2, #1
 800326a:	6ad9      	ldr	r1, [r3, #44]	@ 0x2c
 800326c:	4812      	ldr	r0, [pc, #72]	@ (80032b8 <xTaskResumeAll+0xfc>)
 800326e:	408a      	lsls	r2, r1
 8003270:	68c5      	ldr	r5, [r0, #12]
 8003272:	434f      	muls	r7, r1
 8003274:	432a      	orrs	r2, r5
 8003276:	60c2      	str	r2, [r0, #12]
 8003278:	4a10      	ldr	r2, [pc, #64]	@ (80032bc <xTaskResumeAll+0x100>)
 800327a:	19d0      	adds	r0, r2, r7
 800327c:	68c5      	ldr	r5, [r0, #12]
 800327e:	9201      	str	r2, [sp, #4]
 8003280:	68aa      	ldr	r2, [r5, #8]
 8003282:	609d      	str	r5, [r3, #8]
 8003284:	60da      	str	r2, [r3, #12]
 8003286:	6056      	str	r6, [r2, #4]
 8003288:	9a01      	ldr	r2, [sp, #4]
 800328a:	60ae      	str	r6, [r5, #8]
 800328c:	3208      	adds	r2, #8
 800328e:	19d2      	adds	r2, r2, r7
 8003290:	615a      	str	r2, [r3, #20]
 8003292:	6882      	ldr	r2, [r0, #8]
 8003294:	3201      	adds	r2, #1
 8003296:	6082      	str	r2, [r0, #8]
 8003298:	4a04      	ldr	r2, [pc, #16]	@ (80032ac <xTaskResumeAll+0xf0>)
 800329a:	6952      	ldr	r2, [r2, #20]
 800329c:	6ad2      	ldr	r2, [r2, #44]	@ 0x2c
 800329e:	4291      	cmp	r1, r2
 80032a0:	d9a4      	bls.n	80031ec <xTaskResumeAll+0x30>
 80032a2:	2101      	movs	r1, #1
 80032a4:	4a02      	ldr	r2, [pc, #8]	@ (80032b0 <xTaskResumeAll+0xf4>)
 80032a6:	6691      	str	r1, [r2, #104]	@ 0x68
 80032a8:	e7a0      	b.n	80031ec <xTaskResumeAll+0x30>
 80032aa:	46c0      	nop			@ (mov r8, r8)
 80032ac:	200000e0 	.word	0x200000e0
 80032b0:	20000260 	.word	0x20000260
 80032b4:	200002e0 	.word	0x200002e0
 80032b8:	20000160 	.word	0x20000160
 80032bc:	200001e0 	.word	0x200001e0

080032c0 <serial_write>:
 80032c0:	b5f0      	push	{r4, r5, r6, r7, lr}
 80032c2:	4e70      	ldr	r6, [pc, #448]	@ (8003484 <serial_write+0x1c4>)
 80032c4:	000c      	movs	r4, r1
 80032c6:	7c33      	ldrb	r3, [r6, #16]
 80032c8:	b0b7      	sub	sp, #220	@ 0xdc
 80032ca:	2b00      	cmp	r3, #0
 80032cc:	d100      	bne.n	80032d0 <serial_write+0x10>
 80032ce:	e0cf      	b.n	8003470 <serial_write+0x1b0>
 80032d0:	4f6d      	ldr	r7, [pc, #436]	@ (8003488 <serial_write+0x1c8>)
 80032d2:	6973      	ldr	r3, [r6, #20]
 80032d4:	6b7a      	ldr	r2, [r7, #52]	@ 0x34
 80032d6:	429a      	cmp	r2, r3
 80032d8:	d100      	bne.n	80032dc <serial_write+0x1c>
 80032da:	e0c9      	b.n	8003470 <serial_write+0x1b0>
 80032dc:	22c0      	movs	r2, #192	@ 0xc0
 80032de:	496b      	ldr	r1, [pc, #428]	@ (800348c <serial_write+0x1cc>)
 80032e0:	a806      	add	r0, sp, #24
 80032e2:	f004 f8c1 	bl	8007468 <memcpy>
 80032e6:	0020      	movs	r0, r4
 80032e8:	f001 fe28 	bl	8004f3c <strlen>
 80032ec:	0002      	movs	r2, r0
 80032ee:	28bf      	cmp	r0, #191	@ 0xbf
 80032f0:	d900      	bls.n	80032f4 <serial_write+0x34>
 80032f2:	22bf      	movs	r2, #191	@ 0xbf
 80032f4:	0021      	movs	r1, r4
 80032f6:	a806      	add	r0, sp, #24
 80032f8:	f004 f8b6 	bl	8007468 <memcpy>
 80032fc:	f002 fd4e 	bl	8005d9c <vPortEnterCritical>
 8003300:	6973      	ldr	r3, [r6, #20]
 8003302:	6adc      	ldr	r4, [r3, #44]	@ 0x2c
 8003304:	f002 fd56 	bl	8005db4 <vPortExitCritical>
 8003308:	2202      	movs	r2, #2
 800330a:	2300      	movs	r3, #0
 800330c:	42a2      	cmp	r2, r4
 800330e:	415b      	adcs	r3, r3
 8003310:	425b      	negs	r3, r3
 8003312:	f3ef 8110 	mrs	r1, PRIMASK
 8003316:	b672      	cpsid	i
 8003318:	4d5d      	ldr	r5, [pc, #372]	@ (8003490 <serial_write+0x1d0>)
 800331a:	6aea      	ldr	r2, [r5, #44]	@ 0x2c
 800331c:	3201      	adds	r2, #1
 800331e:	62ea      	str	r2, [r5, #44]	@ 0x2c
 8003320:	f381 8810 	msr	PRIMASK, r1
 8003324:	2c02      	cmp	r4, #2
 8003326:	d905      	bls.n	8003334 <serial_write+0x74>
 8003328:	6b2c      	ldr	r4, [r5, #48]	@ 0x30
 800332a:	9303      	str	r3, [sp, #12]
 800332c:	2c00      	cmp	r4, #0
 800332e:	d103      	bne.n	8003338 <serial_write+0x78>
 8003330:	f7ff faae 	bl	8002890 <rtos_assert>
 8003334:	6b6c      	ldr	r4, [r5, #52]	@ 0x34
 8003336:	e7f8      	b.n	800332a <serial_write+0x6a>
 8003338:	6a2a      	ldr	r2, [r5, #32]
 800333a:	9201      	str	r2, [sp, #4]
 800333c:	2a00      	cmp	r2, #0
 800333e:	d11e      	bne.n	800337e <serial_write+0xbe>
 8003340:	f002 fd2c 	bl	8005d9c <vPortEnterCritical>
 8003344:	6ba2      	ldr	r2, [r4, #56]	@ 0x38
 8003346:	6be3      	ldr	r3, [r4, #60]	@ 0x3c
 8003348:	429a      	cmp	r2, r3
 800334a:	d22d      	bcs.n	80033a8 <serial_write+0xe8>
 800334c:	6c22      	ldr	r2, [r4, #64]	@ 0x40
 800334e:	6ba5      	ldr	r5, [r4, #56]	@ 0x38
 8003350:	2a00      	cmp	r2, #0
 8003352:	d11b      	bne.n	800338c <serial_write+0xcc>
 8003354:	6a63      	ldr	r3, [r4, #36]	@ 0x24
 8003356:	3501      	adds	r5, #1
 8003358:	63a5      	str	r5, [r4, #56]	@ 0x38
 800335a:	2b00      	cmp	r3, #0
 800335c:	d006      	beq.n	800336c <serial_write+0xac>
 800335e:	6b20      	ldr	r0, [r4, #48]	@ 0x30
 8003360:	f7ff fdc4 	bl	8002eec <xTaskRemoveFromEventList.isra.0>
 8003364:	2800      	cmp	r0, #0
 8003366:	d001      	beq.n	800336c <serial_write+0xac>
 8003368:	f002 fd0c 	bl	8005d84 <vPortYield>
 800336c:	f002 fd22 	bl	8005db4 <vPortExitCritical>
 8003370:	6b78      	ldr	r0, [r7, #52]	@ 0x34
 8003372:	f7ff fd72 	bl	8002e5a <xTaskGenericNotify.constprop.0.isra.0>
 8003376:	b037      	add	sp, #220	@ 0xdc
 8003378:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800337a:	9201      	str	r2, [sp, #4]
 800337c:	e7e0      	b.n	8003340 <serial_write+0x80>
 800337e:	6fb2      	ldr	r2, [r6, #120]	@ 0x78
 8003380:	2a00      	cmp	r2, #0
 8003382:	d0fa      	beq.n	800337a <serial_write+0xba>
 8003384:	2b00      	cmp	r3, #0
 8003386:	d1d3      	bne.n	8003330 <serial_write+0x70>
 8003388:	9301      	str	r3, [sp, #4]
 800338a:	e7d9      	b.n	8003340 <serial_write+0x80>
 800338c:	6860      	ldr	r0, [r4, #4]
 800338e:	a906      	add	r1, sp, #24
 8003390:	f004 f86a 	bl	8007468 <memcpy>
 8003394:	6863      	ldr	r3, [r4, #4]
 8003396:	6c22      	ldr	r2, [r4, #64]	@ 0x40
 8003398:	189b      	adds	r3, r3, r2
 800339a:	68a2      	ldr	r2, [r4, #8]
 800339c:	6063      	str	r3, [r4, #4]
 800339e:	4293      	cmp	r3, r2
 80033a0:	d3d8      	bcc.n	8003354 <serial_write+0x94>
 80033a2:	6823      	ldr	r3, [r4, #0]
 80033a4:	6063      	str	r3, [r4, #4]
 80033a6:	e7d5      	b.n	8003354 <serial_write+0x94>
 80033a8:	9b03      	ldr	r3, [sp, #12]
 80033aa:	2b00      	cmp	r3, #0
 80033ac:	d10d      	bne.n	80033ca <serial_write+0x10a>
 80033ae:	f002 fd01 	bl	8005db4 <vPortExitCritical>
 80033b2:	f3ef 8210 	mrs	r2, PRIMASK
 80033b6:	b672      	cpsid	i
 80033b8:	6bab      	ldr	r3, [r5, #56]	@ 0x38
 80033ba:	3301      	adds	r3, #1
 80033bc:	63ab      	str	r3, [r5, #56]	@ 0x38
 80033be:	6aeb      	ldr	r3, [r5, #44]	@ 0x2c
 80033c0:	3b01      	subs	r3, #1
 80033c2:	62eb      	str	r3, [r5, #44]	@ 0x2c
 80033c4:	f382 8810 	msr	PRIMASK, r2
 80033c8:	e7d5      	b.n	8003376 <serial_write+0xb6>
 80033ca:	9b01      	ldr	r3, [sp, #4]
 80033cc:	2b00      	cmp	r3, #0
 80033ce:	d104      	bne.n	80033da <serial_write+0x11a>
 80033d0:	6d3b      	ldr	r3, [r7, #80]	@ 0x50
 80033d2:	9304      	str	r3, [sp, #16]
 80033d4:	4b2f      	ldr	r3, [pc, #188]	@ (8003494 <serial_write+0x1d4>)
 80033d6:	685b      	ldr	r3, [r3, #4]
 80033d8:	9305      	str	r3, [sp, #20]
 80033da:	f002 fceb 	bl	8005db4 <vPortExitCritical>
 80033de:	f7fd fe09 	bl	8000ff4 <vTaskSuspendAll>
 80033e2:	f002 fcdb 	bl	8005d9c <vPortEnterCritical>
 80033e6:	0022      	movs	r2, r4
 80033e8:	3244      	adds	r2, #68	@ 0x44
 80033ea:	7813      	ldrb	r3, [r2, #0]
 80033ec:	b25b      	sxtb	r3, r3
 80033ee:	3301      	adds	r3, #1
 80033f0:	d101      	bne.n	80033f6 <serial_write+0x136>
 80033f2:	2300      	movs	r3, #0
 80033f4:	7013      	strb	r3, [r2, #0]
 80033f6:	0022      	movs	r2, r4
 80033f8:	3245      	adds	r2, #69	@ 0x45
 80033fa:	7813      	ldrb	r3, [r2, #0]
 80033fc:	b25b      	sxtb	r3, r3
 80033fe:	3301      	adds	r3, #1
 8003400:	d101      	bne.n	8003406 <serial_write+0x146>
 8003402:	2300      	movs	r3, #0
 8003404:	7013      	strb	r3, [r2, #0]
 8003406:	f002 fcd5 	bl	8005db4 <vPortExitCritical>
 800340a:	a903      	add	r1, sp, #12
 800340c:	a804      	add	r0, sp, #16
 800340e:	f7ff fac5 	bl	800299c <xTaskCheckForTimeOut>
 8003412:	2800      	cmp	r0, #0
 8003414:	d126      	bne.n	8003464 <serial_write+0x1a4>
 8003416:	f002 fcc1 	bl	8005d9c <vPortEnterCritical>
 800341a:	6ba2      	ldr	r2, [r4, #56]	@ 0x38
 800341c:	6be3      	ldr	r3, [r4, #60]	@ 0x3c
 800341e:	429a      	cmp	r2, r3
 8003420:	d008      	beq.n	8003434 <serial_write+0x174>
 8003422:	f002 fcc7 	bl	8005db4 <vPortExitCritical>
 8003426:	0020      	movs	r0, r4
 8003428:	f7ff fdc0 	bl	8002fac <prvUnlockQueue>
 800342c:	f7ff fec6 	bl	80031bc <xTaskResumeAll>
 8003430:	2301      	movs	r3, #1
 8003432:	e7a9      	b.n	8003388 <serial_write+0xc8>
 8003434:	f002 fcbe 	bl	8005db4 <vPortExitCritical>
 8003438:	0020      	movs	r0, r4
 800343a:	6971      	ldr	r1, [r6, #20]
 800343c:	9b03      	ldr	r3, [sp, #12]
 800343e:	3118      	adds	r1, #24
 8003440:	3010      	adds	r0, #16
 8003442:	9301      	str	r3, [sp, #4]
 8003444:	f7fd fdf0 	bl	8001028 <vListInsert>
 8003448:	2101      	movs	r1, #1
 800344a:	9801      	ldr	r0, [sp, #4]
 800344c:	f7fd fe03 	bl	8001056 <prvAddCurrentTaskToDelayedList>
 8003450:	0020      	movs	r0, r4
 8003452:	f7ff fdab 	bl	8002fac <prvUnlockQueue>
 8003456:	f7ff feb1 	bl	80031bc <xTaskResumeAll>
 800345a:	2800      	cmp	r0, #0
 800345c:	d1e8      	bne.n	8003430 <serial_write+0x170>
 800345e:	f002 fc91 	bl	8005d84 <vPortYield>
 8003462:	e7e5      	b.n	8003430 <serial_write+0x170>
 8003464:	0020      	movs	r0, r4
 8003466:	f7ff fda1 	bl	8002fac <prvUnlockQueue>
 800346a:	f7ff fea7 	bl	80031bc <xTaskResumeAll>
 800346e:	e7a0      	b.n	80033b2 <serial_write+0xf2>
 8003470:	0020      	movs	r0, r4
 8003472:	f001 fd63 	bl	8004f3c <strlen>
 8003476:	0021      	movs	r1, r4
 8003478:	0002      	movs	r2, r0
 800347a:	2001      	movs	r0, #1
 800347c:	f7ff f8f2 	bl	8002664 <_write>
 8003480:	e779      	b.n	8003376 <serial_write+0xb6>
 8003482:	46c0      	nop			@ (mov r8, r8)
 8003484:	200000e0 	.word	0x200000e0
 8003488:	20000260 	.word	0x20000260
 800348c:	080075a8 	.word	0x080075a8
 8003490:	200002e0 	.word	0x200002e0
 8003494:	20000160 	.word	0x20000160

08003498 <sensor_task>:
 8003498:	b5f0      	push	{r4, r5, r6, r7, lr}
 800349a:	b0b3      	sub	sp, #204	@ 0xcc
 800349c:	a801      	add	r0, sp, #4
 800349e:	f7ff f9ff 	bl	80028a0 <initialize_task>
 80034a2:	4e23      	ldr	r6, [pc, #140]	@ (8003530 <sensor_task+0x98>)
 80034a4:	6875      	ldr	r5, [r6, #4]
 80034a6:	4c23      	ldr	r4, [pc, #140]	@ (8003534 <sensor_task+0x9c>)
 80034a8:	69a0      	ldr	r0, [r4, #24]
 80034aa:	f7fe fecf 	bl	800224c <recorder_poll_imu>
 80034ae:	69a0      	ldr	r0, [r4, #24]
 80034b0:	f7fe ffd8 	bl	8002464 <recorder_poll_ntc>
 80034b4:	2282      	movs	r2, #130	@ 0x82
 80034b6:	21fa      	movs	r1, #250	@ 0xfa
 80034b8:	69a3      	ldr	r3, [r4, #24]
 80034ba:	0112      	lsls	r2, r2, #4
 80034bc:	5898      	ldr	r0, [r3, r2]
 80034be:	0089      	lsls	r1, r1, #2
 80034c0:	f001 fc7c 	bl	8004dbc <__udivsi3>
 80034c4:	22fa      	movs	r2, #250	@ 0xfa
 80034c6:	2300      	movs	r3, #0
 80034c8:	0092      	lsls	r2, r2, #2
 80034ca:	2100      	movs	r1, #0
 80034cc:	f003 fe28 	bl	8007120 <__aeabi_lmul>
 80034d0:	2300      	movs	r3, #0
 80034d2:	4a19      	ldr	r2, [pc, #100]	@ (8003538 <sensor_task+0xa0>)
 80034d4:	1880      	adds	r0, r0, r2
 80034d6:	4159      	adcs	r1, r3
 80034d8:	22fa      	movs	r2, #250	@ 0xfa
 80034da:	2300      	movs	r3, #0
 80034dc:	0092      	lsls	r2, r2, #2
 80034de:	f001 fcf7 	bl	8004ed0 <__aeabi_uldivmod>
 80034e2:	1e07      	subs	r7, r0, #0
 80034e4:	d100      	bne.n	80034e8 <sensor_task+0x50>
 80034e6:	3701      	adds	r7, #1
 80034e8:	6873      	ldr	r3, [r6, #4]
 80034ea:	1b5a      	subs	r2, r3, r5
 80034ec:	42ba      	cmp	r2, r7
 80034ee:	d301      	bcc.n	80034f4 <sensor_task+0x5c>
 80034f0:	3301      	adds	r3, #1
 80034f2:	1bdd      	subs	r5, r3, r7
 80034f4:	f7fd fd7e 	bl	8000ff4 <vTaskSuspendAll>
 80034f8:	6870      	ldr	r0, [r6, #4]
 80034fa:	6fa3      	ldr	r3, [r4, #120]	@ 0x78
 80034fc:	2b01      	cmp	r3, #1
 80034fe:	d001      	beq.n	8003504 <sensor_task+0x6c>
 8003500:	f7ff f9c6 	bl	8002890 <rtos_assert>
 8003504:	197f      	adds	r7, r7, r5
 8003506:	42a8      	cmp	r0, r5
 8003508:	d20b      	bcs.n	8003522 <sensor_task+0x8a>
 800350a:	42af      	cmp	r7, r5
 800350c:	d201      	bcs.n	8003512 <sensor_task+0x7a>
 800350e:	42b8      	cmp	r0, r7
 8003510:	d309      	bcc.n	8003526 <sensor_task+0x8e>
 8003512:	f7ff fe53 	bl	80031bc <xTaskResumeAll>
 8003516:	2800      	cmp	r0, #0
 8003518:	d101      	bne.n	800351e <sensor_task+0x86>
 800351a:	f002 fc33 	bl	8005d84 <vPortYield>
 800351e:	003d      	movs	r5, r7
 8003520:	e7c1      	b.n	80034a6 <sensor_task+0xe>
 8003522:	42af      	cmp	r7, r5
 8003524:	d2f3      	bcs.n	800350e <sensor_task+0x76>
 8003526:	2100      	movs	r1, #0
 8003528:	1a38      	subs	r0, r7, r0
 800352a:	f7fd fd94 	bl	8001056 <prvAddCurrentTaskToDelayedList>
 800352e:	e7f0      	b.n	8003512 <sensor_task+0x7a>
 8003530:	20000160 	.word	0x20000160
 8003534:	200000e0 	.word	0x200000e0
 8003538:	000003e7 	.word	0x000003e7

0800353c <vTaskDelay>:
 800353c:	b510      	push	{r4, lr}
 800353e:	1e04      	subs	r4, r0, #0
 8003540:	d102      	bne.n	8003548 <vTaskDelay+0xc>
 8003542:	f002 fc1f 	bl	8005d84 <vPortYield>
 8003546:	bd10      	pop	{r4, pc}
 8003548:	f7fd fd54 	bl	8000ff4 <vTaskSuspendAll>
 800354c:	4b07      	ldr	r3, [pc, #28]	@ (800356c <vTaskDelay+0x30>)
 800354e:	6f9b      	ldr	r3, [r3, #120]	@ 0x78
 8003550:	2b01      	cmp	r3, #1
 8003552:	d001      	beq.n	8003558 <vTaskDelay+0x1c>
 8003554:	f7ff f99c 	bl	8002890 <rtos_assert>
 8003558:	2100      	movs	r1, #0
 800355a:	0020      	movs	r0, r4
 800355c:	f7fd fd7b 	bl	8001056 <prvAddCurrentTaskToDelayedList>
 8003560:	f7ff fe2c 	bl	80031bc <xTaskResumeAll>
 8003564:	2800      	cmp	r0, #0
 8003566:	d0ec      	beq.n	8003542 <vTaskDelay+0x6>
 8003568:	e7ed      	b.n	8003546 <vTaskDelay+0xa>
 800356a:	46c0      	nop			@ (mov r8, r8)
 800356c:	200000e0 	.word	0x200000e0

08003570 <recorder_scenario>:
 8003570:	b5f0      	push	{r4, r5, r6, r7, lr}
 8003572:	4e88      	ldr	r6, [pc, #544]	@ (8003794 <recorder_scenario+0x224>)
 8003574:	b085      	sub	sp, #20
 8003576:	7c33      	ldrb	r3, [r6, #16]
 8003578:	0004      	movs	r4, r0
 800357a:	4d87      	ldr	r5, [pc, #540]	@ (8003798 <recorder_scenario+0x228>)
 800357c:	9101      	str	r1, [sp, #4]
 800357e:	9202      	str	r2, [sp, #8]
 8003580:	2b00      	cmp	r3, #0
 8003582:	d000      	beq.n	8003586 <recorder_scenario+0x16>
 8003584:	e0da      	b.n	800373c <recorder_scenario+0x1cc>
 8003586:	f7fd fa98 	bl	8000aba <rtos_text>
 800358a:	4984      	ldr	r1, [pc, #528]	@ (800379c <recorder_scenario+0x22c>)
 800358c:	f7fc ff50 	bl	8000430 <text_start>
 8003590:	f7fd fa93 	bl	8000aba <rtos_text>
 8003594:	2300      	movs	r3, #0
 8003596:	4982      	ldr	r1, [pc, #520]	@ (80037a0 <recorder_scenario+0x230>)
 8003598:	9a01      	ldr	r2, [sp, #4]
 800359a:	f7fc ff8d 	bl	80004b8 <text_key>
 800359e:	f7fd fa8c 	bl	8000aba <rtos_text>
 80035a2:	2300      	movs	r3, #0
 80035a4:	9a02      	ldr	r2, [sp, #8]
 80035a6:	497f      	ldr	r1, [pc, #508]	@ (80037a4 <recorder_scenario+0x234>)
 80035a8:	f7fc ff86 	bl	80004b8 <text_key>
 80035ac:	f7fd fa85 	bl	8000aba <rtos_text>
 80035b0:	0007      	movs	r7, r0
 80035b2:	6820      	ldr	r0, [r4, #0]
 80035b4:	f7fe f8b8 	bl	8001728 <clock_us.isra.0>
 80035b8:	0002      	movs	r2, r0
 80035ba:	000b      	movs	r3, r1
 80035bc:	0038      	movs	r0, r7
 80035be:	497a      	ldr	r1, [pc, #488]	@ (80037a8 <recorder_scenario+0x238>)
 80035c0:	f7fc ff7a 	bl	80004b8 <text_key>
 80035c4:	f7fd fa79 	bl	8000aba <rtos_text>
 80035c8:	4978      	ldr	r1, [pc, #480]	@ (80037ac <recorder_scenario+0x23c>)
 80035ca:	f7fc ff1f 	bl	800040c <text_append>
 80035ce:	f7fd fa74 	bl	8000aba <rtos_text>
 80035d2:	6823      	ldr	r3, [r4, #0]
 80035d4:	6ad9      	ldr	r1, [r3, #44]	@ 0x2c
 80035d6:	f7fc ff19 	bl	800040c <text_append>
 80035da:	0020      	movs	r0, r4
 80035dc:	f7fe f8a9 	bl	8001732 <send>
 80035e0:	7c33      	ldrb	r3, [r6, #16]
 80035e2:	2b00      	cmp	r3, #0
 80035e4:	d000      	beq.n	80035e8 <recorder_scenario+0x78>
 80035e6:	e0c5      	b.n	8003774 <recorder_scenario+0x204>
 80035e8:	f3ef 8310 	mrs	r3, PRIMASK
 80035ec:	9303      	str	r3, [sp, #12]
 80035ee:	b672      	cpsid	i
 80035f0:	4b6f      	ldr	r3, [pc, #444]	@ (80037b0 <recorder_scenario+0x240>)
 80035f2:	9a01      	ldr	r2, [sp, #4]
 80035f4:	54e2      	strb	r2, [r4, r3]
 80035f6:	3a03      	subs	r2, #3
 80035f8:	4251      	negs	r1, r2
 80035fa:	414a      	adcs	r2, r1
 80035fc:	6823      	ldr	r3, [r4, #0]
 80035fe:	2104      	movs	r1, #4
 8003600:	6818      	ldr	r0, [r3, #0]
 8003602:	b2d2      	uxtb	r2, r2
 8003604:	691b      	ldr	r3, [r3, #16]
 8003606:	6800      	ldr	r0, [r0, #0]
 8003608:	4798      	blx	r3
 800360a:	23c6      	movs	r3, #198	@ 0xc6
 800360c:	00db      	lsls	r3, r3, #3
 800360e:	22d8      	movs	r2, #216	@ 0xd8
 8003610:	2100      	movs	r1, #0
 8003612:	18e0      	adds	r0, r4, r3
 8003614:	f003 ff20 	bl	8007458 <memset>
 8003618:	23e1      	movs	r3, #225	@ 0xe1
 800361a:	00db      	lsls	r3, r3, #3
 800361c:	2218      	movs	r2, #24
 800361e:	2100      	movs	r1, #0
 8003620:	18e0      	adds	r0, r4, r3
 8003622:	f003 ff19 	bl	8007458 <memset>
 8003626:	23e4      	movs	r3, #228	@ 0xe4
 8003628:	00db      	lsls	r3, r3, #3
 800362a:	2218      	movs	r2, #24
 800362c:	2100      	movs	r1, #0
 800362e:	18e0      	adds	r0, r4, r3
 8003630:	f003 ff12 	bl	8007458 <memset>
 8003634:	23e7      	movs	r3, #231	@ 0xe7
 8003636:	00db      	lsls	r3, r3, #3
 8003638:	2240      	movs	r2, #64	@ 0x40
 800363a:	2100      	movs	r1, #0
 800363c:	18e0      	adds	r0, r4, r3
 800363e:	f003 ff0b 	bl	8007458 <memset>
 8003642:	23ef      	movs	r3, #239	@ 0xef
 8003644:	00db      	lsls	r3, r3, #3
 8003646:	18e0      	adds	r0, r4, r3
 8003648:	2240      	movs	r2, #64	@ 0x40
 800364a:	2100      	movs	r1, #0
 800364c:	f003 ff04 	bl	8007458 <memset>
 8003650:	6820      	ldr	r0, [r4, #0]
 8003652:	f7fe f869 	bl	8001728 <clock_us.isra.0>
 8003656:	23fb      	movs	r3, #251	@ 0xfb
 8003658:	0006      	movs	r6, r0
 800365a:	000f      	movs	r7, r1
 800365c:	00db      	lsls	r3, r3, #3
 800365e:	18e3      	adds	r3, r4, r3
 8003660:	601e      	str	r6, [r3, #0]
 8003662:	605f      	str	r7, [r3, #4]
 8003664:	9b02      	ldr	r3, [sp, #8]
 8003666:	2b00      	cmp	r3, #0
 8003668:	d000      	beq.n	800366c <recorder_scenario+0xfc>
 800366a:	e087      	b.n	800377c <recorder_scenario+0x20c>
 800366c:	2001      	movs	r0, #1
 800366e:	4240      	negs	r0, r0
 8003670:	17c1      	asrs	r1, r0, #31
 8003672:	4b50      	ldr	r3, [pc, #320]	@ (80037b4 <recorder_scenario+0x244>)
 8003674:	4a50      	ldr	r2, [pc, #320]	@ (80037b8 <recorder_scenario+0x248>)
 8003676:	18e3      	adds	r3, r4, r3
 8003678:	6018      	str	r0, [r3, #0]
 800367a:	6059      	str	r1, [r3, #4]
 800367c:	23fc      	movs	r3, #252	@ 0xfc
 800367e:	2100      	movs	r1, #0
 8003680:	2000      	movs	r0, #0
 8003682:	00db      	lsls	r3, r3, #3
 8003684:	18e3      	adds	r3, r4, r3
 8003686:	6018      	str	r0, [r3, #0]
 8003688:	6059      	str	r1, [r3, #4]
 800368a:	23fe      	movs	r3, #254	@ 0xfe
 800368c:	00db      	lsls	r3, r3, #3
 800368e:	18e3      	adds	r3, r4, r3
 8003690:	601e      	str	r6, [r3, #0]
 8003692:	605f      	str	r7, [r3, #4]
 8003694:	23fd      	movs	r3, #253	@ 0xfd
 8003696:	00db      	lsls	r3, r3, #3
 8003698:	18e3      	adds	r3, r4, r3
 800369a:	601e      	str	r6, [r3, #0]
 800369c:	605f      	str	r7, [r3, #4]
 800369e:	23ff      	movs	r3, #255	@ 0xff
 80036a0:	00db      	lsls	r3, r3, #3
 80036a2:	18e1      	adds	r1, r4, r3
 80036a4:	2300      	movs	r3, #0
 80036a6:	1992      	adds	r2, r2, r6
 80036a8:	417b      	adcs	r3, r7
 80036aa:	600a      	str	r2, [r1, #0]
 80036ac:	604b      	str	r3, [r1, #4]
 80036ae:	9b01      	ldr	r3, [sp, #4]
 80036b0:	2b03      	cmp	r3, #3
 80036b2:	d000      	beq.n	80036b6 <recorder_scenario+0x146>
 80036b4:	e06b      	b.n	800378e <recorder_scenario+0x21e>
 80036b6:	4a41      	ldr	r2, [pc, #260]	@ (80037bc <recorder_scenario+0x24c>)
 80036b8:	2300      	movs	r3, #0
 80036ba:	2180      	movs	r1, #128	@ 0x80
 80036bc:	18b6      	adds	r6, r6, r2
 80036be:	415f      	adcs	r7, r3
 80036c0:	0109      	lsls	r1, r1, #4
 80036c2:	1861      	adds	r1, r4, r1
 80036c4:	2384      	movs	r3, #132	@ 0x84
 80036c6:	600e      	str	r6, [r1, #0]
 80036c8:	604f      	str	r7, [r1, #4]
 80036ca:	2600      	movs	r6, #0
 80036cc:	011b      	lsls	r3, r3, #4
 80036ce:	50e6      	str	r6, [r4, r3]
 80036d0:	4b3b      	ldr	r3, [pc, #236]	@ (80037c0 <recorder_scenario+0x250>)
 80036d2:	50e6      	str	r6, [r4, r3]
 80036d4:	4b3b      	ldr	r3, [pc, #236]	@ (80037c4 <recorder_scenario+0x254>)
 80036d6:	50e6      	str	r6, [r4, r3]
 80036d8:	4b3b      	ldr	r3, [pc, #236]	@ (80037c8 <recorder_scenario+0x258>)
 80036da:	50e6      	str	r6, [r4, r3]
 80036dc:	4b3b      	ldr	r3, [pc, #236]	@ (80037cc <recorder_scenario+0x25c>)
 80036de:	50e6      	str	r6, [r4, r3]
 80036e0:	4b3b      	ldr	r3, [pc, #236]	@ (80037d0 <recorder_scenario+0x260>)
 80036e2:	58e2      	ldr	r2, [r4, r3]
 80036e4:	4b3b      	ldr	r3, [pc, #236]	@ (80037d4 <recorder_scenario+0x264>)
 80036e6:	50e2      	str	r2, [r4, r3]
 80036e8:	6823      	ldr	r3, [r4, #0]
 80036ea:	681a      	ldr	r2, [r3, #0]
 80036ec:	695b      	ldr	r3, [r3, #20]
 80036ee:	6810      	ldr	r0, [r2, #0]
 80036f0:	4798      	blx	r3
 80036f2:	4b39      	ldr	r3, [pc, #228]	@ (80037d8 <recorder_scenario+0x268>)
 80036f4:	50e0      	str	r0, [r4, r3]
 80036f6:	6823      	ldr	r3, [r4, #0]
 80036f8:	681a      	ldr	r2, [r3, #0]
 80036fa:	699b      	ldr	r3, [r3, #24]
 80036fc:	6810      	ldr	r0, [r2, #0]
 80036fe:	4798      	blx	r3
 8003700:	4b36      	ldr	r3, [pc, #216]	@ (80037dc <recorder_scenario+0x26c>)
 8003702:	50e0      	str	r0, [r4, r3]
 8003704:	6823      	ldr	r3, [r4, #0]
 8003706:	681a      	ldr	r2, [r3, #0]
 8003708:	69db      	ldr	r3, [r3, #28]
 800370a:	6810      	ldr	r0, [r2, #0]
 800370c:	4798      	blx	r3
 800370e:	2383      	movs	r3, #131	@ 0x83
 8003710:	011b      	lsls	r3, r3, #4
 8003712:	50e0      	str	r0, [r4, r3]
 8003714:	4b32      	ldr	r3, [pc, #200]	@ (80037e0 <recorder_scenario+0x270>)
 8003716:	54e6      	strb	r6, [r4, r3]
 8003718:	9b03      	ldr	r3, [sp, #12]
 800371a:	f383 8810 	msr	PRIMASK, r3
 800371e:	f3ef 8410 	mrs	r4, PRIMASK
 8003722:	b672      	cpsid	i
 8003724:	2005      	movs	r0, #5
 8003726:	f7fd f9e7 	bl	8000af8 <runtime>
 800372a:	4b2e      	ldr	r3, [pc, #184]	@ (80037e4 <recorder_scenario+0x274>)
 800372c:	6718      	str	r0, [r3, #112]	@ 0x70
 800372e:	6759      	str	r1, [r3, #116]	@ 0x74
 8003730:	6bab      	ldr	r3, [r5, #56]	@ 0x38
 8003732:	642b      	str	r3, [r5, #64]	@ 0x40
 8003734:	f384 8810 	msr	PRIMASK, r4
 8003738:	b005      	add	sp, #20
 800373a:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800373c:	2000      	movs	r0, #0
 800373e:	2100      	movs	r1, #0
 8003740:	4b1c      	ldr	r3, [pc, #112]	@ (80037b4 <recorder_scenario+0x244>)
 8003742:	18e3      	adds	r3, r4, r3
 8003744:	6018      	str	r0, [r3, #0]
 8003746:	6059      	str	r1, [r3, #4]
 8003748:	7c33      	ldrb	r3, [r6, #16]
 800374a:	2b00      	cmp	r3, #0
 800374c:	d100      	bne.n	8003750 <recorder_scenario+0x1e0>
 800374e:	e71a      	b.n	8003586 <recorder_scenario+0x16>
 8003750:	002b      	movs	r3, r5
 8003752:	333c      	adds	r3, #60	@ 0x3c
 8003754:	781b      	ldrb	r3, [r3, #0]
 8003756:	2b00      	cmp	r3, #0
 8003758:	d105      	bne.n	8003766 <recorder_scenario+0x1f6>
 800375a:	69b2      	ldr	r2, [r6, #24]
 800375c:	4b22      	ldr	r3, [pc, #136]	@ (80037e8 <recorder_scenario+0x278>)
 800375e:	5ad3      	ldrh	r3, [r2, r3]
 8003760:	2b00      	cmp	r3, #0
 8003762:	d100      	bne.n	8003766 <recorder_scenario+0x1f6>
 8003764:	e70f      	b.n	8003586 <recorder_scenario+0x16>
 8003766:	2001      	movs	r0, #1
 8003768:	f7ff fee8 	bl	800353c <vTaskDelay>
 800376c:	e7f0      	b.n	8003750 <recorder_scenario+0x1e0>
 800376e:	2001      	movs	r0, #1
 8003770:	f7ff fee4 	bl	800353c <vTaskDelay>
 8003774:	6aeb      	ldr	r3, [r5, #44]	@ 0x2c
 8003776:	2b00      	cmp	r3, #0
 8003778:	d1f9      	bne.n	800376e <recorder_scenario+0x1fe>
 800377a:	e735      	b.n	80035e8 <recorder_scenario+0x78>
 800377c:	2300      	movs	r3, #0
 800377e:	2100      	movs	r1, #0
 8003780:	4a0d      	ldr	r2, [pc, #52]	@ (80037b8 <recorder_scenario+0x248>)
 8003782:	9802      	ldr	r0, [sp, #8]
 8003784:	f003 fccc 	bl	8007120 <__aeabi_lmul>
 8003788:	1980      	adds	r0, r0, r6
 800378a:	4179      	adcs	r1, r7
 800378c:	e771      	b.n	8003672 <recorder_scenario+0x102>
 800378e:	4a17      	ldr	r2, [pc, #92]	@ (80037ec <recorder_scenario+0x27c>)
 8003790:	e792      	b.n	80036b8 <recorder_scenario+0x148>
 8003792:	46c0      	nop			@ (mov r8, r8)
 8003794:	200000e0 	.word	0x200000e0
 8003798:	200002e0 	.word	0x200002e0
 800379c:	080079c9 	.word	0x080079c9
 80037a0:	08007826 	.word	0x08007826
 80037a4:	080079cd 	.word	0x080079cd
 80037a8:	080077ec 	.word	0x080077ec
 80037ac:	08007a3d 	.word	0x08007a3d
 80037b0:	000008c4 	.word	0x000008c4
 80037b4:	00000808 	.word	0x00000808
 80037b8:	000f4240 	.word	0x000f4240
 80037bc:	0007a120 	.word	0x0007a120
 80037c0:	00000844 	.word	0x00000844
 80037c4:	00000838 	.word	0x00000838
 80037c8:	00000834 	.word	0x00000834
 80037cc:	0000083c 	.word	0x0000083c
 80037d0:	00000624 	.word	0x00000624
 80037d4:	00000824 	.word	0x00000824
 80037d8:	00000828 	.word	0x00000828
 80037dc:	0000082c 	.word	0x0000082c
 80037e0:	000008c6 	.word	0x000008c6
 80037e4:	200001e0 	.word	0x200001e0
 80037e8:	000008cc 	.word	0x000008cc
 80037ec:	00989680 	.word	0x00989680

080037f0 <delay_ms>:
 80037f0:	4b13      	ldr	r3, [pc, #76]	@ (8003840 <delay_ms+0x50>)
 80037f2:	0008      	movs	r0, r1
 80037f4:	7c1a      	ldrb	r2, [r3, #16]
 80037f6:	b510      	push	{r4, lr}
 80037f8:	2a00      	cmp	r2, #0
 80037fa:	d017      	beq.n	800382c <delay_ms+0x3c>
 80037fc:	7c1b      	ldrb	r3, [r3, #16]
 80037fe:	2b00      	cmp	r3, #0
 8003800:	d013      	beq.n	800382a <delay_ms+0x3a>
 8003802:	22fa      	movs	r2, #250	@ 0xfa
 8003804:	2300      	movs	r3, #0
 8003806:	0092      	lsls	r2, r2, #2
 8003808:	2100      	movs	r1, #0
 800380a:	f003 fc89 	bl	8007120 <__aeabi_lmul>
 800380e:	2300      	movs	r3, #0
 8003810:	4a0c      	ldr	r2, [pc, #48]	@ (8003844 <delay_ms+0x54>)
 8003812:	1880      	adds	r0, r0, r2
 8003814:	4159      	adcs	r1, r3
 8003816:	22fa      	movs	r2, #250	@ 0xfa
 8003818:	2300      	movs	r3, #0
 800381a:	0092      	lsls	r2, r2, #2
 800381c:	f001 fb58 	bl	8004ed0 <__aeabi_uldivmod>
 8003820:	2800      	cmp	r0, #0
 8003822:	d100      	bne.n	8003826 <delay_ms+0x36>
 8003824:	3001      	adds	r0, #1
 8003826:	f7ff fe89 	bl	800353c <vTaskDelay>
 800382a:	bd10      	pop	{r4, pc}
 800382c:	1c42      	adds	r2, r0, #1
 800382e:	1e54      	subs	r4, r2, #1
 8003830:	41a2      	sbcs	r2, r4
 8003832:	68d9      	ldr	r1, [r3, #12]
 8003834:	1880      	adds	r0, r0, r2
 8003836:	68da      	ldr	r2, [r3, #12]
 8003838:	1a52      	subs	r2, r2, r1
 800383a:	4282      	cmp	r2, r0
 800383c:	d3fb      	bcc.n	8003836 <delay_ms+0x46>
 800383e:	e7f4      	b.n	800382a <delay_ms+0x3a>
 8003840:	200000e0 	.word	0x200000e0
 8003844:	000003e7 	.word	0x000003e7

08003848 <prvListTasksWithinSingleList>:
 8003848:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 800384a:	680e      	ldr	r6, [r1, #0]
 800384c:	0004      	movs	r4, r0
 800384e:	9200      	str	r2, [sp, #0]
 8003850:	2e00      	cmp	r6, #0
 8003852:	d007      	beq.n	8003864 <prvListTasksWithinSingleList+0x1c>
 8003854:	000b      	movs	r3, r1
 8003856:	2600      	movs	r6, #0
 8003858:	3308      	adds	r3, #8
 800385a:	68cf      	ldr	r7, [r1, #12]
 800385c:	9301      	str	r3, [sp, #4]
 800385e:	9b01      	ldr	r3, [sp, #4]
 8003860:	429f      	cmp	r7, r3
 8003862:	d101      	bne.n	8003868 <prvListTasksWithinSingleList+0x20>
 8003864:	0030      	movs	r0, r6
 8003866:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8003868:	68fd      	ldr	r5, [r7, #12]
 800386a:	2d00      	cmp	r5, #0
 800386c:	d101      	bne.n	8003872 <prvListTasksWithinSingleList+0x2a>
 800386e:	4b23      	ldr	r3, [pc, #140]	@ (80038fc <prvListTasksWithinSingleList+0xb4>)
 8003870:	695d      	ldr	r5, [r3, #20]
 8003872:	002b      	movs	r3, r5
 8003874:	6d28      	ldr	r0, [r5, #80]	@ 0x50
 8003876:	6d69      	ldr	r1, [r5, #84]	@ 0x54
 8003878:	3334      	adds	r3, #52	@ 0x34
 800387a:	6063      	str	r3, [r4, #4]
 800387c:	6aeb      	ldr	r3, [r5, #44]	@ 0x2c
 800387e:	4a1f      	ldr	r2, [pc, #124]	@ (80038fc <prvListTasksWithinSingleList+0xb4>)
 8003880:	6123      	str	r3, [r4, #16]
 8003882:	6b2b      	ldr	r3, [r5, #48]	@ 0x30
 8003884:	6025      	str	r5, [r4, #0]
 8003886:	6223      	str	r3, [r4, #32]
 8003888:	6c2b      	ldr	r3, [r5, #64]	@ 0x40
 800388a:	6952      	ldr	r2, [r2, #20]
 800388c:	60a3      	str	r3, [r4, #8]
 800388e:	2300      	movs	r3, #0
 8003890:	61a0      	str	r0, [r4, #24]
 8003892:	61e1      	str	r1, [r4, #28]
 8003894:	6163      	str	r3, [r4, #20]
 8003896:	4295      	cmp	r5, r2
 8003898:	d10b      	bne.n	80038b2 <prvListTasksWithinSingleList+0x6a>
 800389a:	7323      	strb	r3, [r4, #12]
 800389c:	2300      	movs	r3, #0
 800389e:	6b29      	ldr	r1, [r5, #48]	@ 0x30
 80038a0:	5cca      	ldrb	r2, [r1, r3]
 80038a2:	2aa5      	cmp	r2, #165	@ 0xa5
 80038a4:	d027      	beq.n	80038f6 <prvListTasksWithinSingleList+0xae>
 80038a6:	089b      	lsrs	r3, r3, #2
 80038a8:	6263      	str	r3, [r4, #36]	@ 0x24
 80038aa:	687f      	ldr	r7, [r7, #4]
 80038ac:	3601      	adds	r6, #1
 80038ae:	3428      	adds	r4, #40	@ 0x28
 80038b0:	e7d5      	b.n	800385e <prvListTasksWithinSingleList+0x16>
 80038b2:	9b00      	ldr	r3, [sp, #0]
 80038b4:	7323      	strb	r3, [r4, #12]
 80038b6:	2b03      	cmp	r3, #3
 80038b8:	d112      	bne.n	80038e0 <prvListTasksWithinSingleList+0x98>
 80038ba:	f7fd fb9b 	bl	8000ff4 <vTaskSuspendAll>
 80038be:	6aab      	ldr	r3, [r5, #40]	@ 0x28
 80038c0:	2b00      	cmp	r3, #0
 80038c2:	d109      	bne.n	80038d8 <prvListTasksWithinSingleList+0x90>
 80038c4:	002b      	movs	r3, r5
 80038c6:	3360      	adds	r3, #96	@ 0x60
 80038c8:	781b      	ldrb	r3, [r3, #0]
 80038ca:	2b01      	cmp	r3, #1
 80038cc:	d004      	beq.n	80038d8 <prvListTasksWithinSingleList+0x90>
 80038ce:	002b      	movs	r3, r5
 80038d0:	3361      	adds	r3, #97	@ 0x61
 80038d2:	781b      	ldrb	r3, [r3, #0]
 80038d4:	2b01      	cmp	r3, #1
 80038d6:	d101      	bne.n	80038dc <prvListTasksWithinSingleList+0x94>
 80038d8:	2302      	movs	r3, #2
 80038da:	7323      	strb	r3, [r4, #12]
 80038dc:	f7ff fc6e 	bl	80031bc <xTaskResumeAll>
 80038e0:	f002 fa5c 	bl	8005d9c <vPortEnterCritical>
 80038e4:	4b06      	ldr	r3, [pc, #24]	@ (8003900 <prvListTasksWithinSingleList+0xb8>)
 80038e6:	6aaa      	ldr	r2, [r5, #40]	@ 0x28
 80038e8:	429a      	cmp	r2, r3
 80038ea:	d101      	bne.n	80038f0 <prvListTasksWithinSingleList+0xa8>
 80038ec:	2301      	movs	r3, #1
 80038ee:	7323      	strb	r3, [r4, #12]
 80038f0:	f002 fa60 	bl	8005db4 <vPortExitCritical>
 80038f4:	e7d2      	b.n	800389c <prvListTasksWithinSingleList+0x54>
 80038f6:	3301      	adds	r3, #1
 80038f8:	e7d2      	b.n	80038a0 <prvListTasksWithinSingleList+0x58>
 80038fa:	46c0      	nop			@ (mov r8, r8)
 80038fc:	200000e0 	.word	0x200000e0
 8003900:	200002b4 	.word	0x200002b4

08003904 <task_report>:
 8003904:	b5f0      	push	{r4, r5, r6, r7, lr}
 8003906:	b0d1      	sub	sp, #324	@ 0x144
 8003908:	f7fd fb74 	bl	8000ff4 <vTaskSuspendAll>
 800390c:	4ba1      	ldr	r3, [pc, #644]	@ (8003b94 <task_report+0x290>)
 800390e:	6f5b      	ldr	r3, [r3, #116]	@ 0x74
 8003910:	2b06      	cmp	r3, #6
 8003912:	d83c      	bhi.n	800398e <task_report+0x8a>
 8003914:	2505      	movs	r5, #5
 8003916:	2600      	movs	r6, #0
 8003918:	2714      	movs	r7, #20
 800391a:	4b9f      	ldr	r3, [pc, #636]	@ (8003b98 <task_report+0x294>)
 800391c:	9300      	str	r3, [sp, #0]
 800391e:	0039      	movs	r1, r7
 8003920:	2428      	movs	r4, #40	@ 0x28
 8003922:	3d01      	subs	r5, #1
 8003924:	4369      	muls	r1, r5
 8003926:	9b00      	ldr	r3, [sp, #0]
 8003928:	aa14      	add	r2, sp, #80	@ 0x50
 800392a:	18c9      	adds	r1, r1, r3
 800392c:	0023      	movs	r3, r4
 800392e:	4373      	muls	r3, r6
 8003930:	18d0      	adds	r0, r2, r3
 8003932:	2201      	movs	r2, #1
 8003934:	f7ff ff88 	bl	8003848 <prvListTasksWithinSingleList>
 8003938:	1836      	adds	r6, r6, r0
 800393a:	2d00      	cmp	r5, #0
 800393c:	d1ef      	bne.n	800391e <task_report+0x1a>
 800393e:	4b97      	ldr	r3, [pc, #604]	@ (8003b9c <task_report+0x298>)
 8003940:	aa14      	add	r2, sp, #80	@ 0x50
 8003942:	6fd9      	ldr	r1, [r3, #124]	@ 0x7c
 8003944:	0023      	movs	r3, r4
 8003946:	4373      	muls	r3, r6
 8003948:	18d0      	adds	r0, r2, r3
 800394a:	2202      	movs	r2, #2
 800394c:	f7ff ff7c 	bl	8003848 <prvListTasksWithinSingleList>
 8003950:	0023      	movs	r3, r4
 8003952:	1836      	adds	r6, r6, r0
 8003954:	4373      	muls	r3, r6
 8003956:	4f92      	ldr	r7, [pc, #584]	@ (8003ba0 <task_report+0x29c>)
 8003958:	aa14      	add	r2, sp, #80	@ 0x50
 800395a:	68b9      	ldr	r1, [r7, #8]
 800395c:	18d0      	adds	r0, r2, r3
 800395e:	2202      	movs	r2, #2
 8003960:	f7ff ff72 	bl	8003848 <prvListTasksWithinSingleList>
 8003964:	0039      	movs	r1, r7
 8003966:	1836      	adds	r6, r6, r0
 8003968:	4374      	muls	r4, r6
 800396a:	ab14      	add	r3, sp, #80	@ 0x50
 800396c:	2203      	movs	r2, #3
 800396e:	3110      	adds	r1, #16
 8003970:	1918      	adds	r0, r3, r4
 8003972:	f7ff ff69 	bl	8003848 <prvListTasksWithinSingleList>
 8003976:	1836      	adds	r6, r6, r0
 8003978:	0028      	movs	r0, r5
 800397a:	f7fc fba1 	bl	80000c0 <metrics_now_us>
 800397e:	0007      	movs	r7, r0
 8003980:	9100      	str	r1, [sp, #0]
 8003982:	f7ff fc1b 	bl	80031bc <xTaskResumeAll>
 8003986:	2e06      	cmp	r6, #6
 8003988:	d005      	beq.n	8003996 <task_report+0x92>
 800398a:	f7fe ff81 	bl	8002890 <rtos_assert>
 800398e:	2700      	movs	r7, #0
 8003990:	003e      	movs	r6, r7
 8003992:	9700      	str	r7, [sp, #0]
 8003994:	e7f5      	b.n	8003982 <task_report+0x7e>
 8003996:	f7fd f88b 	bl	8000ab0 <now>
 800399a:	2300      	movs	r3, #0
 800399c:	9304      	str	r3, [sp, #16]
 800399e:	4b81      	ldr	r3, [pc, #516]	@ (8003ba4 <task_report+0x2a0>)
 80039a0:	9006      	str	r0, [sp, #24]
 80039a2:	9107      	str	r1, [sp, #28]
 80039a4:	ac14      	add	r4, sp, #80	@ 0x50
 80039a6:	9305      	str	r3, [sp, #20]
 80039a8:	2600      	movs	r6, #0
 80039aa:	6823      	ldr	r3, [r4, #0]
 80039ac:	e003      	b.n	80039b6 <task_report+0xb2>
 80039ae:	3601      	adds	r6, #1
 80039b0:	2e06      	cmp	r6, #6
 80039b2:	d100      	bne.n	80039b6 <task_report+0xb2>
 80039b4:	e0e9      	b.n	8003b8a <task_report+0x286>
 80039b6:	9905      	ldr	r1, [sp, #20]
 80039b8:	00b2      	lsls	r2, r6, #2
 80039ba:	5852      	ldr	r2, [r2, r1]
 80039bc:	429a      	cmp	r2, r3
 80039be:	d1f6      	bne.n	80039ae <task_report+0xaa>
 80039c0:	f7fd f87b 	bl	8000aba <rtos_text>
 80039c4:	0005      	movs	r5, r0
 80039c6:	4978      	ldr	r1, [pc, #480]	@ (8003ba8 <task_report+0x2a4>)
 80039c8:	f7fc fd32 	bl	8000430 <text_start>
 80039cc:	0028      	movs	r0, r5
 80039ce:	6861      	ldr	r1, [r4, #4]
 80039d0:	f7fc fd1c 	bl	800040c <text_append>
 80039d4:	2300      	movs	r3, #0
 80039d6:	0028      	movs	r0, r5
 80039d8:	6922      	ldr	r2, [r4, #16]
 80039da:	4974      	ldr	r1, [pc, #464]	@ (8003bac <task_report+0x2a8>)
 80039dc:	f7fc fd6c 	bl	80004b8 <text_key>
 80039e0:	2300      	movs	r3, #0
 80039e2:	0028      	movs	r0, r5
 80039e4:	7b22      	ldrb	r2, [r4, #12]
 80039e6:	4972      	ldr	r1, [pc, #456]	@ (8003bb0 <task_report+0x2ac>)
 80039e8:	f7fc fd66 	bl	80004b8 <text_key>
 80039ec:	69a2      	ldr	r2, [r4, #24]
 80039ee:	69e3      	ldr	r3, [r4, #28]
 80039f0:	4970      	ldr	r1, [pc, #448]	@ (8003bb4 <task_report+0x2b0>)
 80039f2:	0028      	movs	r0, r5
 80039f4:	9202      	str	r2, [sp, #8]
 80039f6:	9303      	str	r3, [sp, #12]
 80039f8:	f7fc fd5e 	bl	80004b8 <text_key>
 80039fc:	9b00      	ldr	r3, [sp, #0]
 80039fe:	003a      	movs	r2, r7
 8003a00:	0019      	movs	r1, r3
 8003a02:	4339      	orrs	r1, r7
 8003a04:	d00c      	beq.n	8003a20 <task_report+0x11c>
 8003a06:	9802      	ldr	r0, [sp, #8]
 8003a08:	9903      	ldr	r1, [sp, #12]
 8003a0a:	22fa      	movs	r2, #250	@ 0xfa
 8003a0c:	2300      	movs	r3, #0
 8003a0e:	0092      	lsls	r2, r2, #2
 8003a10:	f003 fb86 	bl	8007120 <__aeabi_lmul>
 8003a14:	003a      	movs	r2, r7
 8003a16:	9b00      	ldr	r3, [sp, #0]
 8003a18:	f001 fa5a 	bl	8004ed0 <__aeabi_uldivmod>
 8003a1c:	0002      	movs	r2, r0
 8003a1e:	000b      	movs	r3, r1
 8003a20:	0028      	movs	r0, r5
 8003a22:	4965      	ldr	r1, [pc, #404]	@ (8003bb8 <task_report+0x2b4>)
 8003a24:	f7fc fd48 	bl	80004b8 <text_key>
 8003a28:	4b64      	ldr	r3, [pc, #400]	@ (8003bbc <task_report+0x2b8>)
 8003a2a:	0072      	lsls	r2, r6, #1
 8003a2c:	5ad2      	ldrh	r2, [r2, r3]
 8003a2e:	0028      	movs	r0, r5
 8003a30:	2300      	movs	r3, #0
 8003a32:	4963      	ldr	r1, [pc, #396]	@ (8003bc0 <task_report+0x2bc>)
 8003a34:	0092      	lsls	r2, r2, #2
 8003a36:	f7fc fd3f 	bl	80004b8 <text_key>
 8003a3a:	6a62      	ldr	r2, [r4, #36]	@ 0x24
 8003a3c:	2300      	movs	r3, #0
 8003a3e:	0028      	movs	r0, r5
 8003a40:	4960      	ldr	r1, [pc, #384]	@ (8003bc4 <task_report+0x2c0>)
 8003a42:	0092      	lsls	r2, r2, #2
 8003a44:	f7fc fd38 	bl	80004b8 <text_key>
 8003a48:	f3ef 8310 	mrs	r3, PRIMASK
 8003a4c:	9302      	str	r3, [sp, #8]
 8003a4e:	b672      	cpsid	i
 8003a50:	0030      	movs	r0, r6
 8003a52:	f7fd f851 	bl	8000af8 <runtime>
 8003a56:	000b      	movs	r3, r1
 8003a58:	0002      	movs	r2, r0
 8003a5a:	9902      	ldr	r1, [sp, #8]
 8003a5c:	f381 8810 	msr	PRIMASK, r1
 8003a60:	4e59      	ldr	r6, [pc, #356]	@ (8003bc8 <task_report+0x2c4>)
 8003a62:	0028      	movs	r0, r5
 8003a64:	0031      	movs	r1, r6
 8003a66:	f7fc fd27 	bl	80004b8 <text_key>
 8003a6a:	0028      	movs	r0, r5
 8003a6c:	f7fd f832 	bl	8000ad4 <line_send>
 8003a70:	9b04      	ldr	r3, [sp, #16]
 8003a72:	3428      	adds	r4, #40	@ 0x28
 8003a74:	3301      	adds	r3, #1
 8003a76:	9304      	str	r3, [sp, #16]
 8003a78:	2b06      	cmp	r3, #6
 8003a7a:	d195      	bne.n	80039a8 <task_report+0xa4>
 8003a7c:	f7fd f81d 	bl	8000aba <rtos_text>
 8003a80:	0004      	movs	r4, r0
 8003a82:	4952      	ldr	r1, [pc, #328]	@ (8003bcc <task_report+0x2c8>)
 8003a84:	f7fc fcd4 	bl	8000430 <text_start>
 8003a88:	0020      	movs	r0, r4
 8003a8a:	4951      	ldr	r1, [pc, #324]	@ (8003bd0 <task_report+0x2cc>)
 8003a8c:	f7fc fcbe 	bl	800040c <text_append>
 8003a90:	2200      	movs	r2, #0
 8003a92:	2300      	movs	r3, #0
 8003a94:	0020      	movs	r0, r4
 8003a96:	494f      	ldr	r1, [pc, #316]	@ (8003bd4 <task_report+0x2d0>)
 8003a98:	f7fc fd0e 	bl	80004b8 <text_key>
 8003a9c:	0020      	movs	r0, r4
 8003a9e:	f7fd f819 	bl	8000ad4 <line_send>
 8003aa2:	0020      	movs	r0, r4
 8003aa4:	494c      	ldr	r1, [pc, #304]	@ (8003bd8 <task_report+0x2d4>)
 8003aa6:	f7fc fcc3 	bl	8000430 <text_start>
 8003aaa:	0020      	movs	r0, r4
 8003aac:	9a06      	ldr	r2, [sp, #24]
 8003aae:	9b07      	ldr	r3, [sp, #28]
 8003ab0:	494a      	ldr	r1, [pc, #296]	@ (8003bdc <task_report+0x2d8>)
 8003ab2:	f7fc fd01 	bl	80004b8 <text_key>
 8003ab6:	003a      	movs	r2, r7
 8003ab8:	0020      	movs	r0, r4
 8003aba:	9b00      	ldr	r3, [sp, #0]
 8003abc:	4948      	ldr	r1, [pc, #288]	@ (8003be0 <task_report+0x2dc>)
 8003abe:	f7fc fcfb 	bl	80004b8 <text_key>
 8003ac2:	22fa      	movs	r2, #250	@ 0xfa
 8003ac4:	0020      	movs	r0, r4
 8003ac6:	2300      	movs	r3, #0
 8003ac8:	4946      	ldr	r1, [pc, #280]	@ (8003be4 <task_report+0x2e0>)
 8003aca:	0092      	lsls	r2, r2, #2
 8003acc:	f7fc fcf4 	bl	80004b8 <text_key>
 8003ad0:	4b32      	ldr	r3, [pc, #200]	@ (8003b9c <task_report+0x298>)
 8003ad2:	0020      	movs	r0, r4
 8003ad4:	6f1a      	ldr	r2, [r3, #112]	@ 0x70
 8003ad6:	6f5b      	ldr	r3, [r3, #116]	@ 0x74
 8003ad8:	4943      	ldr	r1, [pc, #268]	@ (8003be8 <task_report+0x2e4>)
 8003ada:	f7fc fced 	bl	80004b8 <text_key>
 8003ade:	4d2d      	ldr	r5, [pc, #180]	@ (8003b94 <task_report+0x290>)
 8003ae0:	0020      	movs	r0, r4
 8003ae2:	6caa      	ldr	r2, [r5, #72]	@ 0x48
 8003ae4:	6ceb      	ldr	r3, [r5, #76]	@ 0x4c
 8003ae6:	4941      	ldr	r1, [pc, #260]	@ (8003bec <task_report+0x2e8>)
 8003ae8:	f7fc fce6 	bl	80004b8 <text_key>
 8003aec:	4e40      	ldr	r6, [pc, #256]	@ (8003bf0 <task_report+0x2ec>)
 8003aee:	0020      	movs	r0, r4
 8003af0:	6c33      	ldr	r3, [r6, #64]	@ 0x40
 8003af2:	6bb2      	ldr	r2, [r6, #56]	@ 0x38
 8003af4:	493f      	ldr	r1, [pc, #252]	@ (8003bf4 <task_report+0x2f0>)
 8003af6:	1ad2      	subs	r2, r2, r3
 8003af8:	2300      	movs	r3, #0
 8003afa:	f7fc fcdd 	bl	80004b8 <text_key>
 8003afe:	0020      	movs	r0, r4
 8003b00:	f7fc ffe8 	bl	8000ad4 <line_send>
 8003b04:	f3ef 8710 	mrs	r7, PRIMASK
 8003b08:	b672      	cpsid	i
 8003b0a:	2218      	movs	r2, #24
 8003b0c:	0029      	movs	r1, r5
 8003b0e:	a80e      	add	r0, sp, #56	@ 0x38
 8003b10:	f003 fcaa 	bl	8007468 <memcpy>
 8003b14:	2218      	movs	r2, #24
 8003b16:	4938      	ldr	r1, [pc, #224]	@ (8003bf8 <task_report+0x2f4>)
 8003b18:	a808      	add	r0, sp, #32
 8003b1a:	f003 fca5 	bl	8007468 <memcpy>
 8003b1e:	f387 8810 	msr	PRIMASK, r7
 8003b22:	4836      	ldr	r0, [pc, #216]	@ (8003bfc <task_report+0x2f8>)
 8003b24:	a90e      	add	r1, sp, #56	@ 0x38
 8003b26:	f7fd f89b 	bl	8000c60 <os_stat>
 8003b2a:	a908      	add	r1, sp, #32
 8003b2c:	4834      	ldr	r0, [pc, #208]	@ (8003c00 <task_report+0x2fc>)
 8003b2e:	f7fd f897 	bl	8000c60 <os_stat>
 8003b32:	0020      	movs	r0, r4
 8003b34:	4933      	ldr	r1, [pc, #204]	@ (8003c04 <task_report+0x300>)
 8003b36:	f7fc fc7b 	bl	8000430 <text_start>
 8003b3a:	6fb2      	ldr	r2, [r6, #120]	@ 0x78
 8003b3c:	6ff3      	ldr	r3, [r6, #124]	@ 0x7c
 8003b3e:	0020      	movs	r0, r4
 8003b40:	4931      	ldr	r1, [pc, #196]	@ (8003c08 <task_report+0x304>)
 8003b42:	9200      	str	r2, [sp, #0]
 8003b44:	9301      	str	r3, [sp, #4]
 8003b46:	f7fc fcb7 	bl	80004b8 <text_key>
 8003b4a:	69ae      	ldr	r6, [r5, #24]
 8003b4c:	69ef      	ldr	r7, [r5, #28]
 8003b4e:	0020      	movs	r0, r4
 8003b50:	0032      	movs	r2, r6
 8003b52:	003b      	movs	r3, r7
 8003b54:	492d      	ldr	r1, [pc, #180]	@ (8003c0c <task_report+0x308>)
 8003b56:	f7fc fcaf 	bl	80004b8 <text_key>
 8003b5a:	9800      	ldr	r0, [sp, #0]
 8003b5c:	9901      	ldr	r1, [sp, #4]
 8003b5e:	0032      	movs	r2, r6
 8003b60:	003b      	movs	r3, r7
 8003b62:	1a12      	subs	r2, r2, r0
 8003b64:	418b      	sbcs	r3, r1
 8003b66:	492a      	ldr	r1, [pc, #168]	@ (8003c10 <task_report+0x30c>)
 8003b68:	0020      	movs	r0, r4
 8003b6a:	f7fc fca5 	bl	80004b8 <text_key>
 8003b6e:	0020      	movs	r0, r4
 8003b70:	f7fc ffb0 	bl	8000ad4 <line_send>
 8003b74:	f7fc ffa1 	bl	8000aba <rtos_text>
 8003b78:	0004      	movs	r4, r0
 8003b7a:	4926      	ldr	r1, [pc, #152]	@ (8003c14 <task_report+0x310>)
 8003b7c:	f7fc fc58 	bl	8000430 <text_start>
 8003b80:	0020      	movs	r0, r4
 8003b82:	f7fc ffa7 	bl	8000ad4 <line_send>
 8003b86:	b051      	add	sp, #324	@ 0x144
 8003b88:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8003b8a:	2100      	movs	r1, #0
 8003b8c:	4822      	ldr	r0, [pc, #136]	@ (8003c18 <task_report+0x314>)
 8003b8e:	f7fe fde9 	bl	8002764 <fatal>
 8003b92:	46c0      	nop			@ (mov r8, r8)
 8003b94:	20000260 	.word	0x20000260
 8003b98:	200001e8 	.word	0x200001e8
 8003b9c:	200000e0 	.word	0x200000e0
 8003ba0:	20000160 	.word	0x20000160
 8003ba4:	20000284 	.word	0x20000284
 8003ba8:	08007ade 	.word	0x08007ade
 8003bac:	08007ae9 	.word	0x08007ae9
 8003bb0:	08007af4 	.word	0x08007af4
 8003bb4:	08007afc 	.word	0x08007afc
 8003bb8:	08007883 	.word	0x08007883
 8003bbc:	0800772c 	.word	0x0800772c
 8003bc0:	08007b09 	.word	0x08007b09
 8003bc4:	08007b20 	.word	0x08007b20
 8003bc8:	08007b37 	.word	0x08007b37
 8003bcc:	08007b47 	.word	0x08007b47
 8003bd0:	08007b4c 	.word	0x08007b4c
 8003bd4:	08007b64 	.word	0x08007b64
 8003bd8:	08007b6c 	.word	0x08007b6c
 8003bdc:	08007b76 	.word	0x08007b76
 8003be0:	08007b7e 	.word	0x08007b7e
 8003be4:	08007b90 	.word	0x08007b90
 8003be8:	08007ba1 	.word	0x08007ba1
 8003bec:	08007baa 	.word	0x08007baa
 8003bf0:	200002e0 	.word	0x200002e0
 8003bf4:	08007bc0 	.word	0x08007bc0
 8003bf8:	20000400 	.word	0x20000400
 8003bfc:	08007bcd 	.word	0x08007bcd
 8003c00:	08007bd7 	.word	0x08007bd7
 8003c04:	08007be7 	.word	0x08007be7
 8003c08:	08007bf2 	.word	0x08007bf2
 8003c0c:	08007c07 	.word	0x08007c07
 8003c10:	08007c17 	.word	0x08007c17
 8003c14:	08007c26 	.word	0x08007c26
 8003c18:	08007ad6 	.word	0x08007ad6

08003c1c <xQueueReceive.constprop.0>:
 8003c1c:	b570      	push	{r4, r5, r6, lr}
 8003c1e:	0004      	movs	r4, r0
 8003c20:	000e      	movs	r6, r1
 8003c22:	2800      	cmp	r0, #0
 8003c24:	d101      	bne.n	8003c2a <xQueueReceive.constprop.0+0xe>
 8003c26:	f7fe fe33 	bl	8002890 <rtos_assert>
 8003c2a:	4b17      	ldr	r3, [pc, #92]	@ (8003c88 <xQueueReceive.constprop.0+0x6c>)
 8003c2c:	6a1b      	ldr	r3, [r3, #32]
 8003c2e:	2b00      	cmp	r3, #0
 8003c30:	d001      	beq.n	8003c36 <xQueueReceive.constprop.0+0x1a>
 8003c32:	4b16      	ldr	r3, [pc, #88]	@ (8003c8c <xQueueReceive.constprop.0+0x70>)
 8003c34:	6f9b      	ldr	r3, [r3, #120]	@ 0x78
 8003c36:	f002 f8b1 	bl	8005d9c <vPortEnterCritical>
 8003c3a:	6ba5      	ldr	r5, [r4, #56]	@ 0x38
 8003c3c:	2d00      	cmp	r5, #0
 8003c3e:	d01e      	beq.n	8003c7e <xQueueReceive.constprop.0+0x62>
 8003c40:	6c22      	ldr	r2, [r4, #64]	@ 0x40
 8003c42:	2a00      	cmp	r2, #0
 8003c44:	d00b      	beq.n	8003c5e <xQueueReceive.constprop.0+0x42>
 8003c46:	68e3      	ldr	r3, [r4, #12]
 8003c48:	68a1      	ldr	r1, [r4, #8]
 8003c4a:	189b      	adds	r3, r3, r2
 8003c4c:	60e3      	str	r3, [r4, #12]
 8003c4e:	428b      	cmp	r3, r1
 8003c50:	d301      	bcc.n	8003c56 <xQueueReceive.constprop.0+0x3a>
 8003c52:	6823      	ldr	r3, [r4, #0]
 8003c54:	60e3      	str	r3, [r4, #12]
 8003c56:	0030      	movs	r0, r6
 8003c58:	68e1      	ldr	r1, [r4, #12]
 8003c5a:	f003 fc05 	bl	8007468 <memcpy>
 8003c5e:	6923      	ldr	r3, [r4, #16]
 8003c60:	3d01      	subs	r5, #1
 8003c62:	63a5      	str	r5, [r4, #56]	@ 0x38
 8003c64:	2b00      	cmp	r3, #0
 8003c66:	d006      	beq.n	8003c76 <xQueueReceive.constprop.0+0x5a>
 8003c68:	69e0      	ldr	r0, [r4, #28]
 8003c6a:	f7ff f93f 	bl	8002eec <xTaskRemoveFromEventList.isra.0>
 8003c6e:	2800      	cmp	r0, #0
 8003c70:	d001      	beq.n	8003c76 <xQueueReceive.constprop.0+0x5a>
 8003c72:	f002 f887 	bl	8005d84 <vPortYield>
 8003c76:	f002 f89d 	bl	8005db4 <vPortExitCritical>
 8003c7a:	2001      	movs	r0, #1
 8003c7c:	bd70      	pop	{r4, r5, r6, pc}
 8003c7e:	f002 f899 	bl	8005db4 <vPortExitCritical>
 8003c82:	0028      	movs	r0, r5
 8003c84:	e7fa      	b.n	8003c7c <xQueueReceive.constprop.0+0x60>
 8003c86:	46c0      	nop			@ (mov r8, r8)
 8003c88:	200002e0 	.word	0x200002e0
 8003c8c:	200000e0 	.word	0x200000e0

08003c90 <ulTaskGenericNotifyTake.constprop.0>:
 8003c90:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
 8003c92:	0005      	movs	r5, r0
 8003c94:	002f      	movs	r7, r5
 8003c96:	9101      	str	r1, [sp, #4]
 8003c98:	f7fd f9ac 	bl	8000ff4 <vTaskSuspendAll>
 8003c9c:	f002 f87e 	bl	8005d9c <vPortEnterCritical>
 8003ca0:	4e18      	ldr	r6, [pc, #96]	@ (8003d04 <ulTaskGenericNotifyTake.constprop.0+0x74>)
 8003ca2:	3716      	adds	r7, #22
 8003ca4:	6973      	ldr	r3, [r6, #20]
 8003ca6:	00ba      	lsls	r2, r7, #2
 8003ca8:	58d3      	ldr	r3, [r2, r3]
 8003caa:	2b00      	cmp	r3, #0
 8003cac:	d01d      	beq.n	8003cea <ulTaskGenericNotifyTake.constprop.0+0x5a>
 8003cae:	f002 f881 	bl	8005db4 <vPortExitCritical>
 8003cb2:	2400      	movs	r4, #0
 8003cb4:	f7ff fa82 	bl	80031bc <xTaskResumeAll>
 8003cb8:	2c01      	cmp	r4, #1
 8003cba:	d103      	bne.n	8003cc4 <ulTaskGenericNotifyTake.constprop.0+0x34>
 8003cbc:	2800      	cmp	r0, #0
 8003cbe:	d101      	bne.n	8003cc4 <ulTaskGenericNotifyTake.constprop.0+0x34>
 8003cc0:	f002 f860 	bl	8005d84 <vPortYield>
 8003cc4:	f002 f86a 	bl	8005d9c <vPortEnterCritical>
 8003cc8:	6973      	ldr	r3, [r6, #20]
 8003cca:	00bf      	lsls	r7, r7, #2
 8003ccc:	58fc      	ldr	r4, [r7, r3]
 8003cce:	2c00      	cmp	r4, #0
 8003cd0:	d002      	beq.n	8003cd8 <ulTaskGenericNotifyTake.constprop.0+0x48>
 8003cd2:	2200      	movs	r2, #0
 8003cd4:	6973      	ldr	r3, [r6, #20]
 8003cd6:	50fa      	str	r2, [r7, r3]
 8003cd8:	2200      	movs	r2, #0
 8003cda:	6973      	ldr	r3, [r6, #20]
 8003cdc:	195b      	adds	r3, r3, r5
 8003cde:	3360      	adds	r3, #96	@ 0x60
 8003ce0:	701a      	strb	r2, [r3, #0]
 8003ce2:	f002 f867 	bl	8005db4 <vPortExitCritical>
 8003ce6:	0020      	movs	r0, r4
 8003ce8:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
 8003cea:	2401      	movs	r4, #1
 8003cec:	6973      	ldr	r3, [r6, #20]
 8003cee:	195b      	adds	r3, r3, r5
 8003cf0:	3360      	adds	r3, #96	@ 0x60
 8003cf2:	701c      	strb	r4, [r3, #0]
 8003cf4:	f002 f85e 	bl	8005db4 <vPortExitCritical>
 8003cf8:	0021      	movs	r1, r4
 8003cfa:	9801      	ldr	r0, [sp, #4]
 8003cfc:	f7fd f9ab 	bl	8001056 <prvAddCurrentTaskToDelayedList>
 8003d00:	e7d8      	b.n	8003cb4 <ulTaskGenericNotifyTake.constprop.0+0x24>
 8003d02:	46c0      	nop			@ (mov r8, r8)
 8003d04:	200000e0 	.word	0x200000e0

08003d08 <fast_task>:
 8003d08:	b5f0      	push	{r4, r5, r6, r7, lr}
 8003d0a:	b0b7      	sub	sp, #220	@ 0xdc
 8003d0c:	a805      	add	r0, sp, #20
 8003d0e:	f7fe fdc7 	bl	80028a0 <initialize_task>
 8003d12:	2102      	movs	r1, #2
 8003d14:	2000      	movs	r0, #0
 8003d16:	f7ff ffbb 	bl	8003c90 <ulTaskGenericNotifyTake.constprop.0>
 8003d1a:	4d51      	ldr	r5, [pc, #324]	@ (8003e60 <fast_task+0x158>)
 8003d1c:	4c51      	ldr	r4, [pc, #324]	@ (8003e64 <fast_task+0x15c>)
 8003d1e:	782b      	ldrb	r3, [r5, #0]
 8003d20:	2b00      	cmp	r3, #0
 8003d22:	d00d      	beq.n	8003d40 <fast_task+0x38>
 8003d24:	f7fc fec4 	bl	8000ab0 <now>
 8003d28:	2280      	movs	r2, #128	@ 0x80
 8003d2a:	6c21      	ldr	r1, [r4, #64]	@ 0x40
 8003d2c:	4b4e      	ldr	r3, [pc, #312]	@ (8003e68 <fast_task+0x160>)
 8003d2e:	03d2      	lsls	r2, r2, #15
 8003d30:	1a41      	subs	r1, r0, r1
 8003d32:	0020      	movs	r0, r4
 8003d34:	619a      	str	r2, [r3, #24]
 8003d36:	2300      	movs	r3, #0
 8003d38:	3020      	adds	r0, #32
 8003d3a:	702b      	strb	r3, [r5, #0]
 8003d3c:	f7fc fab5 	bl	80002aa <perf_add>
 8003d40:	4d4a      	ldr	r5, [pc, #296]	@ (8003e6c <fast_task+0x164>)
 8003d42:	a902      	add	r1, sp, #8
 8003d44:	69ac      	ldr	r4, [r5, #24]
 8003d46:	6823      	ldr	r3, [r4, #0]
 8003d48:	681a      	ldr	r2, [r3, #0]
 8003d4a:	68db      	ldr	r3, [r3, #12]
 8003d4c:	6810      	ldr	r0, [r2, #0]
 8003d4e:	4798      	blx	r3
 8003d50:	2800      	cmp	r0, #0
 8003d52:	d049      	beq.n	8003de8 <fast_task+0xe0>
 8003d54:	6820      	ldr	r0, [r4, #0]
 8003d56:	f7fd fce7 	bl	8001728 <clock_us.isra.0>
 8003d5a:	6823      	ldr	r3, [r4, #0]
 8003d5c:	0007      	movs	r7, r0
 8003d5e:	6818      	ldr	r0, [r3, #0]
 8003d60:	2201      	movs	r2, #1
 8003d62:	691b      	ldr	r3, [r3, #16]
 8003d64:	6800      	ldr	r0, [r0, #0]
 8003d66:	9101      	str	r1, [sp, #4]
 8003d68:	2103      	movs	r1, #3
 8003d6a:	4798      	blx	r3
 8003d6c:	23e1      	movs	r3, #225	@ 0xe1
 8003d6e:	9e02      	ldr	r6, [sp, #8]
 8003d70:	00db      	lsls	r3, r3, #3
 8003d72:	1bbe      	subs	r6, r7, r6
 8003d74:	18e0      	adds	r0, r4, r3
 8003d76:	0031      	movs	r1, r6
 8003d78:	f7fc fa97 	bl	80002aa <perf_add>
 8003d7c:	4a3c      	ldr	r2, [pc, #240]	@ (8003e70 <fast_task+0x168>)
 8003d7e:	2103      	movs	r1, #3
 8003d80:	58a3      	ldr	r3, [r4, r2]
 8003d82:	3301      	adds	r3, #1
 8003d84:	50a3      	str	r3, [r4, r2]
 8003d86:	6823      	ldr	r3, [r4, #0]
 8003d88:	2200      	movs	r2, #0
 8003d8a:	6818      	ldr	r0, [r3, #0]
 8003d8c:	691b      	ldr	r3, [r3, #16]
 8003d8e:	6800      	ldr	r0, [r0, #0]
 8003d90:	4798      	blx	r3
 8003d92:	f7fc fe92 	bl	8000aba <rtos_text>
 8003d96:	4937      	ldr	r1, [pc, #220]	@ (8003e74 <fast_task+0x16c>)
 8003d98:	f7fc fb4a 	bl	8000430 <text_start>
 8003d9c:	f7fc fe8d 	bl	8000aba <rtos_text>
 8003da0:	003a      	movs	r2, r7
 8003da2:	4935      	ldr	r1, [pc, #212]	@ (8003e78 <fast_task+0x170>)
 8003da4:	9b01      	ldr	r3, [sp, #4]
 8003da6:	f7fc fb87 	bl	80004b8 <text_key>
 8003daa:	f7fc fe86 	bl	8000aba <rtos_text>
 8003dae:	9a02      	ldr	r2, [sp, #8]
 8003db0:	9b03      	ldr	r3, [sp, #12]
 8003db2:	4932      	ldr	r1, [pc, #200]	@ (8003e7c <fast_task+0x174>)
 8003db4:	f7fc fb80 	bl	80004b8 <text_key>
 8003db8:	f7fc fe7f 	bl	8000aba <rtos_text>
 8003dbc:	2300      	movs	r3, #0
 8003dbe:	0032      	movs	r2, r6
 8003dc0:	492f      	ldr	r1, [pc, #188]	@ (8003e80 <fast_task+0x178>)
 8003dc2:	f7fc fb79 	bl	80004b8 <text_key>
 8003dc6:	f7fc fe78 	bl	8000aba <rtos_text>
 8003dca:	492e      	ldr	r1, [pc, #184]	@ (8003e84 <fast_task+0x17c>)
 8003dcc:	f7fc fb1e 	bl	800040c <text_append>
 8003dd0:	0020      	movs	r0, r4
 8003dd2:	f7fd fcae 	bl	8001732 <send>
 8003dd6:	6820      	ldr	r0, [r4, #0]
 8003dd8:	f7fd fca6 	bl	8001728 <clock_us.isra.0>
 8003ddc:	23d5      	movs	r3, #213	@ 0xd5
 8003dde:	00db      	lsls	r3, r3, #3
 8003de0:	1bc1      	subs	r1, r0, r7
 8003de2:	18e0      	adds	r0, r4, r3
 8003de4:	f7fc fa61 	bl	80002aa <perf_add>
 8003de8:	69ac      	ldr	r4, [r5, #24]
 8003dea:	6820      	ldr	r0, [r4, #0]
 8003dec:	f7fd fc9c 	bl	8001728 <clock_us.isra.0>
 8003df0:	6823      	ldr	r3, [r4, #0]
 8003df2:	0007      	movs	r7, r0
 8003df4:	681e      	ldr	r6, [r3, #0]
 8003df6:	9101      	str	r1, [sp, #4]
 8003df8:	6af3      	ldr	r3, [r6, #44]	@ 0x2c
 8003dfa:	6830      	ldr	r0, [r6, #0]
 8003dfc:	4798      	blx	r3
 8003dfe:	22fa      	movs	r2, #250	@ 0xfa
 8003e00:	2300      	movs	r3, #0
 8003e02:	0092      	lsls	r2, r2, #2
 8003e04:	0005      	movs	r5, r0
 8003e06:	9901      	ldr	r1, [sp, #4]
 8003e08:	0038      	movs	r0, r7
 8003e0a:	f001 f861 	bl	8004ed0 <__aeabi_uldivmod>
 8003e0e:	22f7      	movs	r2, #247	@ 0xf7
 8003e10:	00d2      	lsls	r2, r2, #3
 8003e12:	5ca1      	ldrb	r1, [r4, r2]
 8003e14:	18a3      	adds	r3, r4, r2
 8003e16:	42a9      	cmp	r1, r5
 8003e18:	d001      	beq.n	8003e1e <fast_task+0x116>
 8003e1a:	54a5      	strb	r5, [r4, r2]
 8003e1c:	6058      	str	r0, [r3, #4]
 8003e1e:	5ca1      	ldrb	r1, [r4, r2]
 8003e20:	785a      	ldrb	r2, [r3, #1]
 8003e22:	428a      	cmp	r2, r1
 8003e24:	d012      	beq.n	8003e4c <fast_task+0x144>
 8003e26:	685a      	ldr	r2, [r3, #4]
 8003e28:	1a80      	subs	r0, r0, r2
 8003e2a:	281d      	cmp	r0, #29
 8003e2c:	d90e      	bls.n	8003e4c <fast_task+0x144>
 8003e2e:	6822      	ldr	r2, [r4, #0]
 8003e30:	7059      	strb	r1, [r3, #1]
 8003e32:	6812      	ldr	r2, [r2, #0]
 8003e34:	6b33      	ldr	r3, [r6, #48]	@ 0x30
 8003e36:	6810      	ldr	r0, [r2, #0]
 8003e38:	4798      	blx	r3
 8003e3a:	4b13      	ldr	r3, [pc, #76]	@ (8003e88 <fast_task+0x180>)
 8003e3c:	5ce3      	ldrb	r3, [r4, r3]
 8003e3e:	2b00      	cmp	r3, #0
 8003e40:	d004      	beq.n	8003e4c <fast_task+0x144>
 8003e42:	2201      	movs	r2, #1
 8003e44:	2103      	movs	r1, #3
 8003e46:	0020      	movs	r0, r4
 8003e48:	f7fd fd8a 	bl	8001960 <add_event>
 8003e4c:	6820      	ldr	r0, [r4, #0]
 8003e4e:	f7fd fc6b 	bl	8001728 <clock_us.isra.0>
 8003e52:	23cc      	movs	r3, #204	@ 0xcc
 8003e54:	00db      	lsls	r3, r3, #3
 8003e56:	1bc1      	subs	r1, r0, r7
 8003e58:	18e0      	adds	r0, r4, r3
 8003e5a:	f7fc fa26 	bl	80002aa <perf_add>
 8003e5e:	e758      	b.n	8003d12 <fast_task+0xa>
 8003e60:	20000418 	.word	0x20000418
 8003e64:	200003e0 	.word	0x200003e0
 8003e68:	50000400 	.word	0x50000400
 8003e6c:	200000e0 	.word	0x200000e0
 8003e70:	00000834 	.word	0x00000834
 8003e74:	08007c30 	.word	0x08007c30
 8003e78:	080077ec 	.word	0x080077ec
 8003e7c:	08007c34 	.word	0x08007c34
 8003e80:	08007c3f 	.word	0x08007c3f
 8003e84:	08007c4c 	.word	0x08007c4c
 8003e88:	000007b9 	.word	0x000007b9

08003e8c <command_task>:
 8003e8c:	b5f0      	push	{r4, r5, r6, r7, lr}
 8003e8e:	b0bf      	sub	sp, #252	@ 0xfc
 8003e90:	a80d      	add	r0, sp, #52	@ 0x34
 8003e92:	f7fe fd05 	bl	80028a0 <initialize_task>
 8003e96:	4dc3      	ldr	r5, [pc, #780]	@ (80041a4 <command_task+0x318>)
 8003e98:	69ac      	ldr	r4, [r5, #24]
 8003e9a:	6820      	ldr	r0, [r4, #0]
 8003e9c:	f7fd fc44 	bl	8001728 <clock_us.isra.0>
 8003ea0:	000b      	movs	r3, r1
 8003ea2:	49c1      	ldr	r1, [pc, #772]	@ (80041a8 <command_task+0x31c>)
 8003ea4:	0002      	movs	r2, r0
 8003ea6:	1861      	adds	r1, r4, r1
 8003ea8:	6848      	ldr	r0, [r1, #4]
 8003eaa:	4298      	cmp	r0, r3
 8003eac:	d84d      	bhi.n	8003f4a <command_task+0xbe>
 8003eae:	d102      	bne.n	8003eb6 <command_task+0x2a>
 8003eb0:	6809      	ldr	r1, [r1, #0]
 8003eb2:	4291      	cmp	r1, r2
 8003eb4:	d849      	bhi.n	8003f4a <command_task+0xbe>
 8003eb6:	6823      	ldr	r3, [r4, #0]
 8003eb8:	2200      	movs	r2, #0
 8003eba:	6818      	ldr	r0, [r3, #0]
 8003ebc:	2104      	movs	r1, #4
 8003ebe:	691b      	ldr	r3, [r3, #16]
 8003ec0:	6800      	ldr	r0, [r0, #0]
 8003ec2:	4798      	blx	r3
 8003ec4:	0020      	movs	r0, r4
 8003ec6:	f7fd fe59 	bl	8001b7c <recorder_report>
 8003eca:	7c2b      	ldrb	r3, [r5, #16]
 8003ecc:	2b00      	cmp	r3, #0
 8003ece:	d115      	bne.n	8003efc <command_task+0x70>
 8003ed0:	4bb6      	ldr	r3, [pc, #728]	@ (80041ac <command_task+0x320>)
 8003ed2:	5ce2      	ldrb	r2, [r4, r3]
 8003ed4:	2a00      	cmp	r2, #0
 8003ed6:	d116      	bne.n	8003f06 <command_task+0x7a>
 8003ed8:	2200      	movs	r2, #0
 8003eda:	2101      	movs	r1, #1
 8003edc:	54e2      	strb	r2, [r4, r3]
 8003ede:	0020      	movs	r0, r4
 8003ee0:	f7ff fb46 	bl	8003570 <recorder_scenario>
 8003ee4:	f7fc fde9 	bl	8000aba <rtos_text>
 8003ee8:	49b1      	ldr	r1, [pc, #708]	@ (80041b0 <command_task+0x324>)
 8003eea:	f7fc faa1 	bl	8000430 <text_start>
 8003eee:	0020      	movs	r0, r4
 8003ef0:	f7fd fc1f 	bl	8001732 <send>
 8003ef4:	e010      	b.n	8003f18 <command_task+0x8c>
 8003ef6:	2001      	movs	r0, #1
 8003ef8:	f7ff fb20 	bl	800353c <vTaskDelay>
 8003efc:	4bad      	ldr	r3, [pc, #692]	@ (80041b4 <command_task+0x328>)
 8003efe:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8003f00:	2b00      	cmp	r3, #0
 8003f02:	d1f8      	bne.n	8003ef6 <command_task+0x6a>
 8003f04:	e7e4      	b.n	8003ed0 <command_task+0x44>
 8003f06:	4aac      	ldr	r2, [pc, #688]	@ (80041b8 <command_task+0x32c>)
 8003f08:	5ca1      	ldrb	r1, [r4, r2]
 8003f0a:	2902      	cmp	r1, #2
 8003f0c:	d8e4      	bhi.n	8003ed8 <command_task+0x4c>
 8003f0e:	223c      	movs	r2, #60	@ 0x3c
 8003f10:	0020      	movs	r0, r4
 8003f12:	3101      	adds	r1, #1
 8003f14:	f7ff fb2c 	bl	8003570 <recorder_scenario>
 8003f18:	4ba2      	ldr	r3, [pc, #648]	@ (80041a4 <command_task+0x318>)
 8003f1a:	2640      	movs	r6, #64	@ 0x40
 8003f1c:	699c      	ldr	r4, [r3, #24]
 8003f1e:	2500      	movs	r5, #0
 8003f20:	6820      	ldr	r0, [r4, #0]
 8003f22:	f7fd fc01 	bl	8001728 <clock_us.isra.0>
 8003f26:	9003      	str	r0, [sp, #12]
 8003f28:	6823      	ldr	r3, [r4, #0]
 8003f2a:	a904      	add	r1, sp, #16
 8003f2c:	681a      	ldr	r2, [r3, #0]
 8003f2e:	689b      	ldr	r3, [r3, #8]
 8003f30:	6810      	ldr	r0, [r2, #0]
 8003f32:	4798      	blx	r3
 8003f34:	002f      	movs	r7, r5
 8003f36:	1e05      	subs	r5, r0, #0
 8003f38:	d132      	bne.n	8003fa0 <command_task+0x114>
 8003f3a:	2f00      	cmp	r7, #0
 8003f3c:	d000      	beq.n	8003f40 <command_task+0xb4>
 8003f3e:	e125      	b.n	800418c <command_task+0x300>
 8003f40:	2101      	movs	r1, #1
 8003f42:	2000      	movs	r0, #0
 8003f44:	f7ff fea4 	bl	8003c90 <ulTaskGenericNotifyTake.constprop.0>
 8003f48:	e7a5      	b.n	8003e96 <command_task+0xa>
 8003f4a:	499b      	ldr	r1, [pc, #620]	@ (80041b8 <command_task+0x32c>)
 8003f4c:	5c61      	ldrb	r1, [r4, r1]
 8003f4e:	2901      	cmp	r1, #1
 8003f50:	d9e2      	bls.n	8003f18 <command_task+0x8c>
 8003f52:	21ff      	movs	r1, #255	@ 0xff
 8003f54:	00c9      	lsls	r1, r1, #3
 8003f56:	1865      	adds	r5, r4, r1
 8003f58:	682e      	ldr	r6, [r5, #0]
 8003f5a:	686f      	ldr	r7, [r5, #4]
 8003f5c:	429f      	cmp	r7, r3
 8003f5e:	d8db      	bhi.n	8003f18 <command_task+0x8c>
 8003f60:	d101      	bne.n	8003f66 <command_task+0xda>
 8003f62:	4296      	cmp	r6, r2
 8003f64:	d8d8      	bhi.n	8003f18 <command_task+0x8c>
 8003f66:	1b92      	subs	r2, r2, r6
 8003f68:	41bb      	sbcs	r3, r7
 8003f6a:	0010      	movs	r0, r2
 8003f6c:	0019      	movs	r1, r3
 8003f6e:	4a93      	ldr	r2, [pc, #588]	@ (80041bc <command_task+0x330>)
 8003f70:	2300      	movs	r3, #0
 8003f72:	f000 ffad 	bl	8004ed0 <__aeabi_uldivmod>
 8003f76:	2300      	movs	r3, #0
 8003f78:	9000      	str	r0, [sp, #0]
 8003f7a:	2100      	movs	r1, #0
 8003f7c:	2001      	movs	r0, #1
 8003f7e:	9301      	str	r3, [sp, #4]
 8003f80:	9a00      	ldr	r2, [sp, #0]
 8003f82:	9b01      	ldr	r3, [sp, #4]
 8003f84:	1880      	adds	r0, r0, r2
 8003f86:	4159      	adcs	r1, r3
 8003f88:	2300      	movs	r3, #0
 8003f8a:	4a8c      	ldr	r2, [pc, #560]	@ (80041bc <command_task+0x330>)
 8003f8c:	f003 f8c8 	bl	8007120 <__aeabi_lmul>
 8003f90:	1980      	adds	r0, r0, r6
 8003f92:	4179      	adcs	r1, r7
 8003f94:	6028      	str	r0, [r5, #0]
 8003f96:	6069      	str	r1, [r5, #4]
 8003f98:	0020      	movs	r0, r4
 8003f9a:	f7fd fd4b 	bl	8001a34 <status_line>
 8003f9e:	e7bb      	b.n	8003f18 <command_task+0x8c>
 8003fa0:	aa04      	add	r2, sp, #16
 8003fa2:	7952      	ldrb	r2, [r2, #5]
 8003fa4:	ab04      	add	r3, sp, #16
 8003fa6:	2701      	movs	r7, #1
 8003fa8:	791b      	ldrb	r3, [r3, #4]
 8003faa:	2a00      	cmp	r2, #0
 8003fac:	d162      	bne.n	8004074 <command_task+0x1e8>
 8003fae:	4884      	ldr	r0, [pc, #528]	@ (80041c0 <command_task+0x334>)
 8003fb0:	5c21      	ldrb	r1, [r4, r0]
 8003fb2:	2900      	cmp	r1, #0
 8003fb4:	d003      	beq.n	8003fbe <command_task+0x132>
 8003fb6:	001a      	movs	r2, r3
 8003fb8:	3a0a      	subs	r2, #10
 8003fba:	4251      	negs	r1, r2
 8003fbc:	414a      	adcs	r2, r1
 8003fbe:	0019      	movs	r1, r3
 8003fc0:	390d      	subs	r1, #13
 8003fc2:	424f      	negs	r7, r1
 8003fc4:	4179      	adcs	r1, r7
 8003fc6:	5421      	strb	r1, [r4, r0]
 8003fc8:	2a00      	cmp	r2, #0
 8003fca:	d10b      	bne.n	8003fe4 <command_task+0x158>
 8003fcc:	497d      	ldr	r1, [pc, #500]	@ (80041c4 <command_task+0x338>)
 8003fce:	5c62      	ldrb	r2, [r4, r1]
 8003fd0:	2a00      	cmp	r2, #0
 8003fd2:	d010      	beq.n	8003ff6 <command_task+0x16a>
 8003fd4:	2a01      	cmp	r2, #1
 8003fd6:	d109      	bne.n	8003fec <command_task+0x160>
 8003fd8:	2b5b      	cmp	r3, #91	@ 0x5b
 8003fda:	d001      	beq.n	8003fe0 <command_task+0x154>
 8003fdc:	2b4f      	cmp	r3, #79	@ 0x4f
 8003fde:	d108      	bne.n	8003ff2 <command_task+0x166>
 8003fe0:	2302      	movs	r3, #2
 8003fe2:	5463      	strb	r3, [r4, r1]
 8003fe4:	3e01      	subs	r6, #1
 8003fe6:	2e00      	cmp	r6, #0
 8003fe8:	d19e      	bne.n	8003f28 <command_task+0x9c>
 8003fea:	e0cf      	b.n	800418c <command_task+0x300>
 8003fec:	3b40      	subs	r3, #64	@ 0x40
 8003fee:	2b3e      	cmp	r3, #62	@ 0x3e
 8003ff0:	d8f8      	bhi.n	8003fe4 <command_task+0x158>
 8003ff2:	2300      	movs	r3, #0
 8003ff4:	e7f5      	b.n	8003fe2 <command_task+0x156>
 8003ff6:	2b1b      	cmp	r3, #27
 8003ff8:	d101      	bne.n	8003ffe <command_task+0x172>
 8003ffa:	3b1a      	subs	r3, #26
 8003ffc:	e7f1      	b.n	8003fe2 <command_task+0x156>
 8003ffe:	2b08      	cmp	r3, #8
 8004000:	d001      	beq.n	8004006 <command_task+0x17a>
 8004002:	2b7f      	cmp	r3, #127	@ 0x7f
 8004004:	d10e      	bne.n	8004024 <command_task+0x198>
 8004006:	4a70      	ldr	r2, [pc, #448]	@ (80041c8 <command_task+0x33c>)
 8004008:	5ca3      	ldrb	r3, [r4, r2]
 800400a:	2b00      	cmp	r3, #0
 800400c:	d0ea      	beq.n	8003fe4 <command_task+0x158>
 800400e:	496f      	ldr	r1, [pc, #444]	@ (80041cc <command_task+0x340>)
 8004010:	5c61      	ldrb	r1, [r4, r1]
 8004012:	2900      	cmp	r1, #0
 8004014:	d1e6      	bne.n	8003fe4 <command_task+0x158>
 8004016:	3b01      	subs	r3, #1
 8004018:	496d      	ldr	r1, [pc, #436]	@ (80041d0 <command_task+0x344>)
 800401a:	54a3      	strb	r3, [r4, r2]
 800401c:	6820      	ldr	r0, [r4, #0]
 800401e:	f7fd fb7d 	bl	800171c <console_echo.isra.0>
 8004022:	e7df      	b.n	8003fe4 <command_task+0x158>
 8004024:	2b15      	cmp	r3, #21
 8004026:	d001      	beq.n	800402c <command_task+0x1a0>
 8004028:	2b03      	cmp	r3, #3
 800402a:	d108      	bne.n	800403e <command_task+0x1b2>
 800402c:	2300      	movs	r3, #0
 800402e:	4a66      	ldr	r2, [pc, #408]	@ (80041c8 <command_task+0x33c>)
 8004030:	4968      	ldr	r1, [pc, #416]	@ (80041d4 <command_task+0x348>)
 8004032:	54a3      	strb	r3, [r4, r2]
 8004034:	4a65      	ldr	r2, [pc, #404]	@ (80041cc <command_task+0x340>)
 8004036:	54a3      	strb	r3, [r4, r2]
 8004038:	4a67      	ldr	r2, [pc, #412]	@ (80041d8 <command_task+0x34c>)
 800403a:	54a3      	strb	r3, [r4, r2]
 800403c:	e7ee      	b.n	800401c <command_task+0x190>
 800403e:	b25a      	sxtb	r2, r3
 8004040:	2a00      	cmp	r2, #0
 8004042:	da03      	bge.n	800404c <command_task+0x1c0>
 8004044:	2201      	movs	r2, #1
 8004046:	4b64      	ldr	r3, [pc, #400]	@ (80041d8 <command_task+0x34c>)
 8004048:	54e2      	strb	r2, [r4, r3]
 800404a:	e7cb      	b.n	8003fe4 <command_task+0x158>
 800404c:	2b09      	cmp	r3, #9
 800404e:	d102      	bne.n	8004056 <command_task+0x1ca>
 8004050:	3317      	adds	r3, #23
 8004052:	aa04      	add	r2, sp, #16
 8004054:	7113      	strb	r3, [r2, #4]
 8004056:	ab04      	add	r3, sp, #16
 8004058:	791b      	ldrb	r3, [r3, #4]
 800405a:	001a      	movs	r2, r3
 800405c:	3a20      	subs	r2, #32
 800405e:	2a5e      	cmp	r2, #94	@ 0x5e
 8004060:	d807      	bhi.n	8004072 <command_task+0x1e6>
 8004062:	aa04      	add	r2, sp, #16
 8004064:	7213      	strb	r3, [r2, #8]
 8004066:	2300      	movs	r3, #0
 8004068:	7253      	strb	r3, [r2, #9]
 800406a:	6820      	ldr	r0, [r4, #0]
 800406c:	a906      	add	r1, sp, #24
 800406e:	f7fd fb55 	bl	800171c <console_echo.isra.0>
 8004072:	2700      	movs	r7, #0
 8004074:	ab04      	add	r3, sp, #16
 8004076:	791a      	ldrb	r2, [r3, #4]
 8004078:	2a0d      	cmp	r2, #13
 800407a:	d002      	beq.n	8004082 <command_task+0x1f6>
 800407c:	2a0a      	cmp	r2, #10
 800407e:	d000      	beq.n	8004082 <command_task+0x1f6>
 8004080:	e29c      	b.n	80045bc <command_task+0x730>
 8004082:	6820      	ldr	r0, [r4, #0]
 8004084:	2f00      	cmp	r7, #0
 8004086:	d000      	beq.n	800408a <command_task+0x1fe>
 8004088:	e0d5      	b.n	8004236 <command_task+0x3aa>
 800408a:	4954      	ldr	r1, [pc, #336]	@ (80041dc <command_task+0x350>)
 800408c:	f7fd fb46 	bl	800171c <console_echo.isra.0>
 8004090:	4b51      	ldr	r3, [pc, #324]	@ (80041d8 <command_task+0x34c>)
 8004092:	4d4e      	ldr	r5, [pc, #312]	@ (80041cc <command_task+0x340>)
 8004094:	5ce3      	ldrb	r3, [r4, r3]
 8004096:	2b00      	cmp	r3, #0
 8004098:	d05a      	beq.n	8004150 <command_task+0x2c4>
 800409a:	4951      	ldr	r1, [pc, #324]	@ (80041e0 <command_task+0x354>)
 800409c:	6820      	ldr	r0, [r4, #0]
 800409e:	f7fd fb3d 	bl	800171c <console_echo.isra.0>
 80040a2:	4b49      	ldr	r3, [pc, #292]	@ (80041c8 <command_task+0x33c>)
 80040a4:	54e7      	strb	r7, [r4, r3]
 80040a6:	5567      	strb	r7, [r4, r5]
 80040a8:	4a47      	ldr	r2, [pc, #284]	@ (80041c8 <command_task+0x33c>)
 80040aa:	19e3      	adds	r3, r4, r7
 80040ac:	189b      	adds	r3, r3, r2
 80040ae:	781a      	ldrb	r2, [r3, #0]
 80040b0:	2a00      	cmp	r2, #0
 80040b2:	d05b      	beq.n	800416c <command_task+0x2e0>
 80040b4:	2330      	movs	r3, #48	@ 0x30
 80040b6:	437b      	muls	r3, r7
 80040b8:	18e3      	adds	r3, r4, r3
 80040ba:	189b      	adds	r3, r3, r2
 80040bc:	2285      	movs	r2, #133	@ 0x85
 80040be:	0112      	lsls	r2, r2, #4
 80040c0:	189b      	adds	r3, r3, r2
 80040c2:	2200      	movs	r2, #0
 80040c4:	701a      	strb	r2, [r3, #0]
 80040c6:	4a47      	ldr	r2, [pc, #284]	@ (80041e4 <command_task+0x358>)
 80040c8:	58a3      	ldr	r3, [r4, r2]
 80040ca:	3301      	adds	r3, #1
 80040cc:	50a3      	str	r3, [r4, r2]
 80040ce:	2f01      	cmp	r7, #1
 80040d0:	d103      	bne.n	80040da <command_task+0x24e>
 80040d2:	4a45      	ldr	r2, [pc, #276]	@ (80041e8 <command_task+0x35c>)
 80040d4:	58a3      	ldr	r3, [r4, r2]
 80040d6:	3301      	adds	r3, #1
 80040d8:	50a3      	str	r3, [r4, r2]
 80040da:	6820      	ldr	r0, [r4, #0]
 80040dc:	f7fd fb24 	bl	8001728 <clock_us.isra.0>
 80040e0:	238b      	movs	r3, #139	@ 0x8b
 80040e2:	009b      	lsls	r3, r3, #2
 80040e4:	18fb      	adds	r3, r7, r3
 80040e6:	009b      	lsls	r3, r3, #2
 80040e8:	5919      	ldr	r1, [r3, r4]
 80040ea:	23e4      	movs	r3, #228	@ 0xe4
 80040ec:	00db      	lsls	r3, r3, #3
 80040ee:	1a41      	subs	r1, r0, r1
 80040f0:	18e0      	adds	r0, r4, r3
 80040f2:	f7fc f8da 	bl	80002aa <perf_add>
 80040f6:	2f00      	cmp	r7, #0
 80040f8:	d113      	bne.n	8004122 <command_task+0x296>
 80040fa:	f7fc fcde 	bl	8000aba <rtos_text>
 80040fe:	493b      	ldr	r1, [pc, #236]	@ (80041ec <command_task+0x360>)
 8004100:	f7fc f996 	bl	8000430 <text_start>
 8004104:	f7fc fcd9 	bl	8000aba <rtos_text>
 8004108:	2385      	movs	r3, #133	@ 0x85
 800410a:	011b      	lsls	r3, r3, #4
 800410c:	18e1      	adds	r1, r4, r3
 800410e:	f7fc f97d 	bl	800040c <text_append>
 8004112:	f7fc fcd2 	bl	8000aba <rtos_text>
 8004116:	4936      	ldr	r1, [pc, #216]	@ (80041f0 <command_task+0x364>)
 8004118:	f7fc f978 	bl	800040c <text_append>
 800411c:	0020      	movs	r0, r4
 800411e:	f7fd fb08 	bl	8001732 <send>
 8004122:	2330      	movs	r3, #48	@ 0x30
 8004124:	427e      	negs	r6, r7
 8004126:	401e      	ands	r6, r3
 8004128:	2385      	movs	r3, #133	@ 0x85
 800412a:	011b      	lsls	r3, r3, #4
 800412c:	18f6      	adds	r6, r6, r3
 800412e:	19a6      	adds	r6, r4, r6
 8004130:	0030      	movs	r0, r6
 8004132:	4930      	ldr	r1, [pc, #192]	@ (80041f4 <command_task+0x368>)
 8004134:	f000 fef8 	bl	8004f28 <strcmp>
 8004138:	2800      	cmp	r0, #0
 800413a:	d006      	beq.n	800414a <command_task+0x2be>
 800413c:	0030      	movs	r0, r6
 800413e:	492e      	ldr	r1, [pc, #184]	@ (80041f8 <command_task+0x36c>)
 8004140:	f000 fef2 	bl	8004f28 <strcmp>
 8004144:	2800      	cmp	r0, #0
 8004146:	d000      	beq.n	800414a <command_task+0x2be>
 8004148:	e092      	b.n	8004270 <command_task+0x3e4>
 800414a:	f7ff fbdb 	bl	8003904 <task_report>
 800414e:	e00d      	b.n	800416c <command_task+0x2e0>
 8004150:	5d63      	ldrb	r3, [r4, r5]
 8004152:	2b00      	cmp	r3, #0
 8004154:	d056      	beq.n	8004204 <command_task+0x378>
 8004156:	2284      	movs	r2, #132	@ 0x84
 8004158:	0112      	lsls	r2, r2, #4
 800415a:	58a3      	ldr	r3, [r4, r2]
 800415c:	6820      	ldr	r0, [r4, #0]
 800415e:	3301      	adds	r3, #1
 8004160:	50a3      	str	r3, [r4, r2]
 8004162:	2f00      	cmp	r7, #0
 8004164:	d102      	bne.n	800416c <command_task+0x2e0>
 8004166:	4925      	ldr	r1, [pc, #148]	@ (80041fc <command_task+0x370>)
 8004168:	f7fd fad8 	bl	800171c <console_echo.isra.0>
 800416c:	4a16      	ldr	r2, [pc, #88]	@ (80041c8 <command_task+0x33c>)
 800416e:	19e3      	adds	r3, r4, r7
 8004170:	1899      	adds	r1, r3, r2
 8004172:	2200      	movs	r2, #0
 8004174:	700a      	strb	r2, [r1, #0]
 8004176:	4915      	ldr	r1, [pc, #84]	@ (80041cc <command_task+0x340>)
 8004178:	6820      	ldr	r0, [r4, #0]
 800417a:	185b      	adds	r3, r3, r1
 800417c:	701a      	strb	r2, [r3, #0]
 800417e:	4297      	cmp	r7, r2
 8004180:	d104      	bne.n	800418c <command_task+0x300>
 8004182:	4b15      	ldr	r3, [pc, #84]	@ (80041d8 <command_task+0x34c>)
 8004184:	491e      	ldr	r1, [pc, #120]	@ (8004200 <command_task+0x374>)
 8004186:	54e7      	strb	r7, [r4, r3]
 8004188:	f7fd fac8 	bl	800171c <console_echo.isra.0>
 800418c:	6820      	ldr	r0, [r4, #0]
 800418e:	f7fd facb 	bl	8001728 <clock_us.isra.0>
 8004192:	9b03      	ldr	r3, [sp, #12]
 8004194:	1ac1      	subs	r1, r0, r3
 8004196:	23cf      	movs	r3, #207	@ 0xcf
 8004198:	00db      	lsls	r3, r3, #3
 800419a:	18e0      	adds	r0, r4, r3
 800419c:	f7fc f885 	bl	80002aa <perf_add>
 80041a0:	e6ce      	b.n	8003f40 <command_task+0xb4>
 80041a2:	46c0      	nop			@ (mov r8, r8)
 80041a4:	200000e0 	.word	0x200000e0
 80041a8:	00000808 	.word	0x00000808
 80041ac:	000008ca 	.word	0x000008ca
 80041b0:	08007c6c 	.word	0x08007c6c
 80041b4:	200002e0 	.word	0x200002e0
 80041b8:	000008c4 	.word	0x000008c4
 80041bc:	000f4240 	.word	0x000f4240
 80041c0:	000008bd 	.word	0x000008bd
 80041c4:	000008bc 	.word	0x000008bc
 80041c8:	000008b8 	.word	0x000008b8
 80041cc:	000008ba 	.word	0x000008ba
 80041d0:	08007cad 	.word	0x08007cad
 80041d4:	08007a98 	.word	0x08007a98
 80041d8:	000008be 	.word	0x000008be
 80041dc:	08007cd5 	.word	0x08007cd5
 80041e0:	08007cb1 	.word	0x08007cb1
 80041e4:	00000838 	.word	0x00000838
 80041e8:	0000083c 	.word	0x0000083c
 80041ec:	08007cd8 	.word	0x08007cd8
 80041f0:	08007ce5 	.word	0x08007ce5
 80041f4:	08007ce7 	.word	0x08007ce7
 80041f8:	08007c2a 	.word	0x08007c2a
 80041fc:	08007cc7 	.word	0x08007cc7
 8004200:	08007a9a 	.word	0x08007a9a
 8004204:	2385      	movs	r3, #133	@ 0x85
 8004206:	4ac4      	ldr	r2, [pc, #784]	@ (8004518 <command_task+0x68c>)
 8004208:	011b      	lsls	r3, r3, #4
 800420a:	18e1      	adds	r1, r4, r3
 800420c:	0008      	movs	r0, r1
 800420e:	003b      	movs	r3, r7
 8004210:	4694      	mov	ip, r2
 8004212:	4dc2      	ldr	r5, [pc, #776]	@ (800451c <command_task+0x690>)
 8004214:	1b2d      	subs	r5, r5, r4
 8004216:	4662      	mov	r2, ip
 8004218:	5ca6      	ldrb	r6, [r4, r2]
 800421a:	182a      	adds	r2, r5, r0
 800421c:	4296      	cmp	r6, r2
 800421e:	d812      	bhi.n	8004246 <command_task+0x3ba>
 8004220:	2b00      	cmp	r3, #0
 8004222:	d004      	beq.n	800422e <command_task+0x3a2>
 8004224:	1e5a      	subs	r2, r3, #1
 8004226:	5c88      	ldrb	r0, [r1, r2]
 8004228:	2820      	cmp	r0, #32
 800422a:	d100      	bne.n	800422e <command_task+0x3a2>
 800422c:	0013      	movs	r3, r2
 800422e:	2200      	movs	r2, #0
 8004230:	54ca      	strb	r2, [r1, r3]
 8004232:	4662      	mov	r2, ip
 8004234:	54a3      	strb	r3, [r4, r2]
 8004236:	4aba      	ldr	r2, [pc, #744]	@ (8004520 <command_task+0x694>)
 8004238:	19e3      	adds	r3, r4, r7
 800423a:	189b      	adds	r3, r3, r2
 800423c:	781b      	ldrb	r3, [r3, #0]
 800423e:	2b00      	cmp	r3, #0
 8004240:	d100      	bne.n	8004244 <command_task+0x3b8>
 8004242:	e731      	b.n	80040a8 <command_task+0x21c>
 8004244:	e787      	b.n	8004156 <command_task+0x2ca>
 8004246:	7802      	ldrb	r2, [r0, #0]
 8004248:	2a20      	cmp	r2, #32
 800424a:	d108      	bne.n	800425e <command_task+0x3d2>
 800424c:	2b00      	cmp	r3, #0
 800424e:	d004      	beq.n	800425a <command_task+0x3ce>
 8004250:	18ce      	adds	r6, r1, r3
 8004252:	3e01      	subs	r6, #1
 8004254:	7836      	ldrb	r6, [r6, #0]
 8004256:	2e20      	cmp	r6, #32
 8004258:	d107      	bne.n	800426a <command_task+0x3de>
 800425a:	3001      	adds	r0, #1
 800425c:	e7db      	b.n	8004216 <command_task+0x38a>
 800425e:	0016      	movs	r6, r2
 8004260:	3e41      	subs	r6, #65	@ 0x41
 8004262:	2e19      	cmp	r6, #25
 8004264:	d801      	bhi.n	800426a <command_task+0x3de>
 8004266:	3220      	adds	r2, #32
 8004268:	b2d2      	uxtb	r2, r2
 800426a:	54ca      	strb	r2, [r1, r3]
 800426c:	3301      	adds	r3, #1
 800426e:	e7f4      	b.n	800425a <command_task+0x3ce>
 8004270:	49ac      	ldr	r1, [pc, #688]	@ (8004524 <command_task+0x698>)
 8004272:	0030      	movs	r0, r6
 8004274:	f000 fe58 	bl	8004f28 <strcmp>
 8004278:	1e01      	subs	r1, r0, #0
 800427a:	d120      	bne.n	80042be <command_task+0x432>
 800427c:	2218      	movs	r2, #24
 800427e:	48aa      	ldr	r0, [pc, #680]	@ (8004528 <command_task+0x69c>)
 8004280:	f003 f8ea 	bl	8007458 <memset>
 8004284:	2632      	movs	r6, #50	@ 0x32
 8004286:	f7fc fc13 	bl	8000ab0 <now>
 800428a:	4da8      	ldr	r5, [pc, #672]	@ (800452c <command_task+0x6a0>)
 800428c:	2201      	movs	r2, #1
 800428e:	002b      	movs	r3, r5
 8004290:	3338      	adds	r3, #56	@ 0x38
 8004292:	701a      	strb	r2, [r3, #0]
 8004294:	4ba6      	ldr	r3, [pc, #664]	@ (8004530 <command_task+0x6a4>)
 8004296:	323f      	adds	r2, #63	@ 0x3f
 8004298:	6428      	str	r0, [r5, #64]	@ 0x40
 800429a:	6469      	str	r1, [r5, #68]	@ 0x44
 800429c:	619a      	str	r2, [r3, #24]
 800429e:	4ba5      	ldr	r3, [pc, #660]	@ (8004534 <command_task+0x6a8>)
 80042a0:	3e01      	subs	r6, #1
 80042a2:	6a58      	ldr	r0, [r3, #36]	@ 0x24
 80042a4:	f7fe fdd9 	bl	8002e5a <xTaskGenericNotify.constprop.0.isra.0>
 80042a8:	2002      	movs	r0, #2
 80042aa:	f7ff f947 	bl	800353c <vTaskDelay>
 80042ae:	2e00      	cmp	r6, #0
 80042b0:	d1e9      	bne.n	8004286 <command_task+0x3fa>
 80042b2:	0029      	movs	r1, r5
 80042b4:	48a0      	ldr	r0, [pc, #640]	@ (8004538 <command_task+0x6ac>)
 80042b6:	3120      	adds	r1, #32
 80042b8:	f7fc fcd2 	bl	8000c60 <os_stat>
 80042bc:	e756      	b.n	800416c <command_task+0x2e0>
 80042be:	0030      	movs	r0, r6
 80042c0:	499e      	ldr	r1, [pc, #632]	@ (800453c <command_task+0x6b0>)
 80042c2:	f000 fe31 	bl	8004f28 <strcmp>
 80042c6:	2800      	cmp	r0, #0
 80042c8:	d103      	bne.n	80042d2 <command_task+0x446>
 80042ca:	0020      	movs	r0, r4
 80042cc:	f7fd fbb2 	bl	8001a34 <status_line>
 80042d0:	e74c      	b.n	800416c <command_task+0x2e0>
 80042d2:	0030      	movs	r0, r6
 80042d4:	499a      	ldr	r1, [pc, #616]	@ (8004540 <command_task+0x6b4>)
 80042d6:	f000 fe27 	bl	8004f28 <strcmp>
 80042da:	1e05      	subs	r5, r0, #0
 80042dc:	d148      	bne.n	8004370 <command_task+0x4e4>
 80042de:	f3ef 8310 	mrs	r3, PRIMASK
 80042e2:	9302      	str	r3, [sp, #8]
 80042e4:	b672      	cpsid	i
 80042e6:	22c2      	movs	r2, #194	@ 0xc2
 80042e8:	4e96      	ldr	r6, [pc, #600]	@ (8004544 <command_task+0x6b8>)
 80042ea:	1d21      	adds	r1, r4, #4
 80042ec:	0030      	movs	r0, r6
 80042ee:	0092      	lsls	r2, r2, #2
 80042f0:	f003 f8ba 	bl	8007468 <memcpy>
 80042f4:	9b02      	ldr	r3, [sp, #8]
 80042f6:	f383 8810 	msr	PRIMASK, r3
 80042fa:	f7fc fbde 	bl	8000aba <rtos_text>
 80042fe:	4992      	ldr	r1, [pc, #584]	@ (8004548 <command_task+0x6bc>)
 8004300:	f7fc f896 	bl	8000430 <text_start>
 8004304:	f7fc fbd9 	bl	8000aba <rtos_text>
 8004308:	4b90      	ldr	r3, [pc, #576]	@ (800454c <command_task+0x6c0>)
 800430a:	4991      	ldr	r1, [pc, #580]	@ (8004550 <command_task+0x6c4>)
 800430c:	5cf2      	ldrb	r2, [r6, r3]
 800430e:	002b      	movs	r3, r5
 8004310:	f7fc f8d2 	bl	80004b8 <text_key>
 8004314:	2620      	movs	r6, #32
 8004316:	0020      	movs	r0, r4
 8004318:	f7fd fa0b 	bl	8001732 <send>
 800431c:	4276      	negs	r6, r6
 800431e:	4b89      	ldr	r3, [pc, #548]	@ (8004544 <command_task+0x6b8>)
 8004320:	4a8a      	ldr	r2, [pc, #552]	@ (800454c <command_task+0x6c0>)
 8004322:	5c9a      	ldrb	r2, [r3, r2]
 8004324:	4295      	cmp	r5, r2
 8004326:	d305      	bcc.n	8004334 <command_task+0x4a8>
 8004328:	f7fc fbc7 	bl	8000aba <rtos_text>
 800432c:	4989      	ldr	r1, [pc, #548]	@ (8004554 <command_task+0x6c8>)
 800432e:	f7fc f87f 	bl	8000430 <text_start>
 8004332:	e0e9      	b.n	8004508 <command_task+0x67c>
 8004334:	21c1      	movs	r1, #193	@ 0xc1
 8004336:	0089      	lsls	r1, r1, #2
 8004338:	5c5b      	ldrb	r3, [r3, r1]
 800433a:	3320      	adds	r3, #32
 800433c:	1a9b      	subs	r3, r3, r2
 800433e:	4a86      	ldr	r2, [pc, #536]	@ (8004558 <command_task+0x6cc>)
 8004340:	4013      	ands	r3, r2
 8004342:	d502      	bpl.n	800434a <command_task+0x4be>
 8004344:	3b01      	subs	r3, #1
 8004346:	4333      	orrs	r3, r6
 8004348:	3301      	adds	r3, #1
 800434a:	221f      	movs	r2, #31
 800434c:	2018      	movs	r0, #24
 800434e:	195b      	adds	r3, r3, r5
 8004350:	4013      	ands	r3, r2
 8004352:	4358      	muls	r0, r3
 8004354:	4b7b      	ldr	r3, [pc, #492]	@ (8004544 <command_task+0x6b8>)
 8004356:	a906      	add	r1, sp, #24
 8004358:	18c0      	adds	r0, r0, r3
 800435a:	f7fb ff75 	bl	8000248 <record_decode>
 800435e:	2800      	cmp	r0, #0
 8004360:	d004      	beq.n	800436c <command_task+0x4e0>
 8004362:	0020      	movs	r0, r4
 8004364:	4a7d      	ldr	r2, [pc, #500]	@ (800455c <command_task+0x6d0>)
 8004366:	a906      	add	r1, sp, #24
 8004368:	f7fd f9fa 	bl	8001760 <event_line>
 800436c:	3501      	adds	r5, #1
 800436e:	e7d6      	b.n	800431e <command_task+0x492>
 8004370:	0030      	movs	r0, r6
 8004372:	497b      	ldr	r1, [pc, #492]	@ (8004560 <command_task+0x6d4>)
 8004374:	f000 fdd8 	bl	8004f28 <strcmp>
 8004378:	2800      	cmp	r0, #0
 800437a:	d103      	bne.n	8004384 <command_task+0x4f8>
 800437c:	0020      	movs	r0, r4
 800437e:	f7fd fbfd 	bl	8001b7c <recorder_report>
 8004382:	e6f3      	b.n	800416c <command_task+0x2e0>
 8004384:	0030      	movs	r0, r6
 8004386:	4977      	ldr	r1, [pc, #476]	@ (8004564 <command_task+0x6d8>)
 8004388:	f000 fdce 	bl	8004f28 <strcmp>
 800438c:	2800      	cmp	r0, #0
 800438e:	d103      	bne.n	8004398 <command_task+0x50c>
 8004390:	4b75      	ldr	r3, [pc, #468]	@ (8004568 <command_task+0x6dc>)
 8004392:	2201      	movs	r2, #1
 8004394:	54e2      	strb	r2, [r4, r3]
 8004396:	e6e9      	b.n	800416c <command_task+0x2e0>
 8004398:	0030      	movs	r0, r6
 800439a:	4974      	ldr	r1, [pc, #464]	@ (800456c <command_task+0x6e0>)
 800439c:	f000 fdc4 	bl	8004f28 <strcmp>
 80043a0:	2800      	cmp	r0, #0
 80043a2:	d101      	bne.n	80043a8 <command_task+0x51c>
 80043a4:	4b72      	ldr	r3, [pc, #456]	@ (8004570 <command_task+0x6e4>)
 80043a6:	e7f4      	b.n	8004392 <command_task+0x506>
 80043a8:	0030      	movs	r0, r6
 80043aa:	4972      	ldr	r1, [pc, #456]	@ (8004574 <command_task+0x6e8>)
 80043ac:	f000 fdbc 	bl	8004f28 <strcmp>
 80043b0:	2800      	cmp	r0, #0
 80043b2:	d109      	bne.n	80043c8 <command_task+0x53c>
 80043b4:	4b70      	ldr	r3, [pc, #448]	@ (8004578 <command_task+0x6ec>)
 80043b6:	54e0      	strb	r0, [r4, r3]
 80043b8:	2001      	movs	r0, #1
 80043ba:	4240      	negs	r0, r0
 80043bc:	17c1      	asrs	r1, r0, #31
 80043be:	4b6f      	ldr	r3, [pc, #444]	@ (800457c <command_task+0x6f0>)
 80043c0:	18e3      	adds	r3, r4, r3
 80043c2:	6018      	str	r0, [r3, #0]
 80043c4:	6059      	str	r1, [r3, #4]
 80043c6:	e6d1      	b.n	800416c <command_task+0x2e0>
 80043c8:	0030      	movs	r0, r6
 80043ca:	496d      	ldr	r1, [pc, #436]	@ (8004580 <command_task+0x6f4>)
 80043cc:	f000 fdac 	bl	8004f28 <strcmp>
 80043d0:	2800      	cmp	r0, #0
 80043d2:	d107      	bne.n	80043e4 <command_task+0x558>
 80043d4:	2101      	movs	r1, #1
 80043d6:	223c      	movs	r2, #60	@ 0x3c
 80043d8:	4b67      	ldr	r3, [pc, #412]	@ (8004578 <command_task+0x6ec>)
 80043da:	54e1      	strb	r1, [r4, r3]
 80043dc:	0020      	movs	r0, r4
 80043de:	f7ff f8c7 	bl	8003570 <recorder_scenario>
 80043e2:	e6c3      	b.n	800416c <command_task+0x2e0>
 80043e4:	0030      	movs	r0, r6
 80043e6:	4967      	ldr	r1, [pc, #412]	@ (8004584 <command_task+0x6f8>)
 80043e8:	f000 fd9e 	bl	8004f28 <strcmp>
 80043ec:	2800      	cmp	r0, #0
 80043ee:	d105      	bne.n	80043fc <command_task+0x570>
 80043f0:	22e1      	movs	r2, #225	@ 0xe1
 80043f2:	4b61      	ldr	r3, [pc, #388]	@ (8004578 <command_task+0x6ec>)
 80043f4:	2102      	movs	r1, #2
 80043f6:	54e0      	strb	r0, [r4, r3]
 80043f8:	0112      	lsls	r2, r2, #4
 80043fa:	e7ef      	b.n	80043dc <command_task+0x550>
 80043fc:	0030      	movs	r0, r6
 80043fe:	4962      	ldr	r1, [pc, #392]	@ (8004588 <command_task+0x6fc>)
 8004400:	f000 fd92 	bl	8004f28 <strcmp>
 8004404:	2800      	cmp	r0, #0
 8004406:	d00b      	beq.n	8004420 <command_task+0x594>
 8004408:	0030      	movs	r0, r6
 800440a:	4960      	ldr	r1, [pc, #384]	@ (800458c <command_task+0x700>)
 800440c:	f000 fd8c 	bl	8004f28 <strcmp>
 8004410:	2800      	cmp	r0, #0
 8004412:	d005      	beq.n	8004420 <command_task+0x594>
 8004414:	0030      	movs	r0, r6
 8004416:	495e      	ldr	r1, [pc, #376]	@ (8004590 <command_task+0x704>)
 8004418:	f000 fd86 	bl	8004f28 <strcmp>
 800441c:	2800      	cmp	r0, #0
 800441e:	d106      	bne.n	800442e <command_task+0x5a2>
 8004420:	2200      	movs	r2, #0
 8004422:	4b55      	ldr	r3, [pc, #340]	@ (8004578 <command_task+0x6ec>)
 8004424:	54e2      	strb	r2, [r4, r3]
 8004426:	7871      	ldrb	r1, [r6, #1]
 8004428:	323c      	adds	r2, #60	@ 0x3c
 800442a:	3930      	subs	r1, #48	@ 0x30
 800442c:	e7d6      	b.n	80043dc <command_task+0x550>
 800442e:	2207      	movs	r2, #7
 8004430:	0030      	movs	r0, r6
 8004432:	4958      	ldr	r1, [pc, #352]	@ (8004594 <command_task+0x708>)
 8004434:	f003 f821 	bl	800747a <strncmp>
 8004438:	1e03      	subs	r3, r0, #0
 800443a:	d135      	bne.n	80044a8 <command_task+0x61c>
 800443c:	79f2      	ldrb	r2, [r6, #7]
 800443e:	2a00      	cmp	r2, #0
 8004440:	d100      	bne.n	8004444 <command_task+0x5b8>
 8004442:	e693      	b.n	800416c <command_task+0x2e0>
 8004444:	210a      	movs	r1, #10
 8004446:	4a54      	ldr	r2, [pc, #336]	@ (8004598 <command_task+0x70c>)
 8004448:	3607      	adds	r6, #7
 800444a:	7835      	ldrb	r5, [r6, #0]
 800444c:	0028      	movs	r0, r5
 800444e:	3830      	subs	r0, #48	@ 0x30
 8004450:	2809      	cmp	r0, #9
 8004452:	d807      	bhi.n	8004464 <command_task+0x5d8>
 8004454:	4293      	cmp	r3, r2
 8004456:	d900      	bls.n	800445a <command_task+0x5ce>
 8004458:	e688      	b.n	800416c <command_task+0x2e0>
 800445a:	434b      	muls	r3, r1
 800445c:	3b30      	subs	r3, #48	@ 0x30
 800445e:	3601      	adds	r6, #1
 8004460:	18eb      	adds	r3, r5, r3
 8004462:	e7f2      	b.n	800444a <command_task+0x5be>
 8004464:	2d00      	cmp	r5, #0
 8004466:	d000      	beq.n	800446a <command_task+0x5de>
 8004468:	e680      	b.n	800416c <command_task+0x2e0>
 800446a:	22fa      	movs	r2, #250	@ 0xfa
 800446c:	1e59      	subs	r1, r3, #1
 800446e:	0092      	lsls	r2, r2, #2
 8004470:	4291      	cmp	r1, r2
 8004472:	d300      	bcc.n	8004476 <command_task+0x5ea>
 8004474:	e67a      	b.n	800416c <command_task+0x2e0>
 8004476:	f3ef 8610 	mrs	r6, PRIMASK
 800447a:	b672      	cpsid	i
 800447c:	435a      	muls	r2, r3
 800447e:	2382      	movs	r3, #130	@ 0x82
 8004480:	011b      	lsls	r3, r3, #4
 8004482:	50e2      	str	r2, [r4, r3]
 8004484:	6820      	ldr	r0, [r4, #0]
 8004486:	f7fd f94f 	bl	8001728 <clock_us.isra.0>
 800448a:	23fd      	movs	r3, #253	@ 0xfd
 800448c:	00db      	lsls	r3, r3, #3
 800448e:	18e3      	adds	r3, r4, r3
 8004490:	6018      	str	r0, [r3, #0]
 8004492:	6059      	str	r1, [r3, #4]
 8004494:	23e7      	movs	r3, #231	@ 0xe7
 8004496:	00db      	lsls	r3, r3, #3
 8004498:	2240      	movs	r2, #64	@ 0x40
 800449a:	0029      	movs	r1, r5
 800449c:	18e0      	adds	r0, r4, r3
 800449e:	f002 ffdb 	bl	8007458 <memset>
 80044a2:	f386 8810 	msr	PRIMASK, r6
 80044a6:	e661      	b.n	800416c <command_task+0x2e0>
 80044a8:	0030      	movs	r0, r6
 80044aa:	493c      	ldr	r1, [pc, #240]	@ (800459c <command_task+0x710>)
 80044ac:	f000 fd3c 	bl	8004f28 <strcmp>
 80044b0:	2800      	cmp	r0, #0
 80044b2:	d005      	beq.n	80044c0 <command_task+0x634>
 80044b4:	0030      	movs	r0, r6
 80044b6:	493a      	ldr	r1, [pc, #232]	@ (80045a0 <command_task+0x714>)
 80044b8:	f000 fd36 	bl	8004f28 <strcmp>
 80044bc:	2800      	cmp	r0, #0
 80044be:	d127      	bne.n	8004510 <command_task+0x684>
 80044c0:	4938      	ldr	r1, [pc, #224]	@ (80045a4 <command_task+0x718>)
 80044c2:	1db0      	adds	r0, r6, #6
 80044c4:	f000 fd30 	bl	8004f28 <strcmp>
 80044c8:	1e43      	subs	r3, r0, #1
 80044ca:	4198      	sbcs	r0, r3
 80044cc:	4e36      	ldr	r6, [pc, #216]	@ (80045a8 <command_task+0x71c>)
 80044ce:	3001      	adds	r0, #1
 80044d0:	55a0      	strb	r0, [r4, r6]
 80044d2:	6820      	ldr	r0, [r4, #0]
 80044d4:	f7fd f928 	bl	8001728 <clock_us.isra.0>
 80044d8:	22fa      	movs	r2, #250	@ 0xfa
 80044da:	2300      	movs	r3, #0
 80044dc:	0092      	lsls	r2, r2, #2
 80044de:	f000 fcf7 	bl	8004ed0 <__aeabi_uldivmod>
 80044e2:	4b32      	ldr	r3, [pc, #200]	@ (80045ac <command_task+0x720>)
 80044e4:	18c0      	adds	r0, r0, r3
 80044e6:	4b32      	ldr	r3, [pc, #200]	@ (80045b0 <command_task+0x724>)
 80044e8:	50e0      	str	r0, [r4, r3]
 80044ea:	f7fc fae6 	bl	8000aba <rtos_text>
 80044ee:	4931      	ldr	r1, [pc, #196]	@ (80045b4 <command_task+0x728>)
 80044f0:	f7fb ff9e 	bl	8000430 <text_start>
 80044f4:	f7fc fae1 	bl	8000aba <rtos_text>
 80044f8:	0005      	movs	r5, r0
 80044fa:	5da0      	ldrb	r0, [r4, r6]
 80044fc:	f7fc f820 	bl	8000540 <io_status_name>
 8004500:	0001      	movs	r1, r0
 8004502:	0028      	movs	r0, r5
 8004504:	f7fb ff82 	bl	800040c <text_append>
 8004508:	0020      	movs	r0, r4
 800450a:	f7fd f912 	bl	8001732 <send>
 800450e:	e62d      	b.n	800416c <command_task+0x2e0>
 8004510:	f7fc fad3 	bl	8000aba <rtos_text>
 8004514:	4928      	ldr	r1, [pc, #160]	@ (80045b8 <command_task+0x72c>)
 8004516:	e70a      	b.n	800432e <command_task+0x4a2>
 8004518:	000008b8 	.word	0x000008b8
 800451c:	fffff7b0 	.word	0xfffff7b0
 8004520:	000008ba 	.word	0x000008ba
 8004524:	08007ced 	.word	0x08007ced
 8004528:	20000400 	.word	0x20000400
 800452c:	200003e0 	.word	0x200003e0
 8004530:	50000400 	.word	0x50000400
 8004534:	20000260 	.word	0x20000260
 8004538:	08007bd7 	.word	0x08007bd7
 800453c:	08007cf6 	.word	0x08007cf6
 8004540:	08007cfd 	.word	0x08007cfd
 8004544:	20000840 	.word	0x20000840
 8004548:	08007d01 	.word	0x08007d01
 800454c:	00000305 	.word	0x00000305
 8004550:	08007d0b 	.word	0x08007d0b
 8004554:	08007d1a 	.word	0x08007d1a
 8004558:	8000001f 	.word	0x8000001f
 800455c:	08007d13 	.word	0x08007d13
 8004560:	08007d22 	.word	0x08007d22
 8004564:	08007d28 	.word	0x08007d28
 8004568:	000008cc 	.word	0x000008cc
 800456c:	08007d2d 	.word	0x08007d2d
 8004570:	000008cd 	.word	0x000008cd
 8004574:	08007d34 	.word	0x08007d34
 8004578:	000008ca 	.word	0x000008ca
 800457c:	00000808 	.word	0x00000808
 8004580:	08007d3d 	.word	0x08007d3d
 8004584:	08007de7 	.word	0x08007de7
 8004588:	08007d43 	.word	0x08007d43
 800458c:	08007d46 	.word	0x08007d46
 8004590:	08007d49 	.word	0x08007d49
 8004594:	08007d4c 	.word	0x08007d4c
 8004598:	000186a0 	.word	0x000186a0
 800459c:	08007d54 	.word	0x08007d54
 80045a0:	08007d5f 	.word	0x08007d5f
 80045a4:	08007d5a 	.word	0x08007d5a
 80045a8:	000008d1 	.word	0x000008d1
 80045ac:	00000bb8 	.word	0x00000bb8
 80045b0:	0000084c 	.word	0x0000084c
 80045b4:	08007d6d 	.word	0x08007d6d
 80045b8:	08007d90 	.word	0x08007d90
 80045bc:	4916      	ldr	r1, [pc, #88]	@ (8004618 <command_task+0x78c>)
 80045be:	19e3      	adds	r3, r4, r7
 80045c0:	185b      	adds	r3, r3, r1
 80045c2:	7819      	ldrb	r1, [r3, #0]
 80045c4:	2900      	cmp	r1, #0
 80045c6:	d105      	bne.n	80045d4 <command_task+0x748>
 80045c8:	238b      	movs	r3, #139	@ 0x8b
 80045ca:	009b      	lsls	r3, r3, #2
 80045cc:	9804      	ldr	r0, [sp, #16]
 80045ce:	18fb      	adds	r3, r7, r3
 80045d0:	009b      	lsls	r3, r3, #2
 80045d2:	5118      	str	r0, [r3, r4]
 80045d4:	4811      	ldr	r0, [pc, #68]	@ (800461c <command_task+0x790>)
 80045d6:	19e3      	adds	r3, r4, r7
 80045d8:	1818      	adds	r0, r3, r0
 80045da:	9302      	str	r3, [sp, #8]
 80045dc:	7803      	ldrb	r3, [r0, #0]
 80045de:	2b00      	cmp	r3, #0
 80045e0:	d000      	beq.n	80045e4 <command_task+0x758>
 80045e2:	e4ff      	b.n	8003fe4 <command_task+0x158>
 80045e4:	3b20      	subs	r3, #32
 80045e6:	469c      	mov	ip, r3
 80045e8:	4494      	add	ip, r2
 80045ea:	4663      	mov	r3, ip
 80045ec:	2b5e      	cmp	r3, #94	@ 0x5e
 80045ee:	d900      	bls.n	80045f2 <command_task+0x766>
 80045f0:	e4f8      	b.n	8003fe4 <command_task+0x158>
 80045f2:	292f      	cmp	r1, #47	@ 0x2f
 80045f4:	d102      	bne.n	80045fc <command_task+0x770>
 80045f6:	2301      	movs	r3, #1
 80045f8:	7003      	strb	r3, [r0, #0]
 80045fa:	e4f3      	b.n	8003fe4 <command_task+0x158>
 80045fc:	4b06      	ldr	r3, [pc, #24]	@ (8004618 <command_task+0x78c>)
 80045fe:	19e0      	adds	r0, r4, r7
 8004600:	18c3      	adds	r3, r0, r3
 8004602:	1c48      	adds	r0, r1, #1
 8004604:	7018      	strb	r0, [r3, #0]
 8004606:	2330      	movs	r3, #48	@ 0x30
 8004608:	437b      	muls	r3, r7
 800460a:	18e3      	adds	r3, r4, r3
 800460c:	185b      	adds	r3, r3, r1
 800460e:	2185      	movs	r1, #133	@ 0x85
 8004610:	0109      	lsls	r1, r1, #4
 8004612:	185b      	adds	r3, r3, r1
 8004614:	701a      	strb	r2, [r3, #0]
 8004616:	e4e5      	b.n	8003fe4 <command_task+0x158>
 8004618:	000008b8 	.word	0x000008b8
 800461c:	000008ba 	.word	0x000008ba

08004620 <storage_task>:
 8004620:	b5f0      	push	{r4, r5, r6, r7, lr}
 8004622:	b0c1      	sub	sp, #260	@ 0x104
 8004624:	a80f      	add	r0, sp, #60	@ 0x3c
 8004626:	f7fe f93b 	bl	80028a0 <initialize_task>
 800462a:	f7fc fa41 	bl	8000ab0 <now>
 800462e:	0002      	movs	r2, r0
 8004630:	000b      	movs	r3, r1
 8004632:	f3ef 8710 	mrs	r7, PRIMASK
 8004636:	b672      	cpsid	i
 8004638:	492b      	ldr	r1, [pc, #172]	@ (80046e8 <storage_task+0xc8>)
 800463a:	698d      	ldr	r5, [r1, #24]
 800463c:	492b      	ldr	r1, [pc, #172]	@ (80046ec <storage_task+0xcc>)
 800463e:	5c69      	ldrb	r1, [r5, r1]
 8004640:	468c      	mov	ip, r1
 8004642:	492b      	ldr	r1, [pc, #172]	@ (80046f0 <storage_task+0xd0>)
 8004644:	1868      	adds	r0, r5, r1
 8004646:	6844      	ldr	r4, [r0, #4]
 8004648:	429c      	cmp	r4, r3
 800464a:	d803      	bhi.n	8004654 <storage_task+0x34>
 800464c:	d15a      	bne.n	8004704 <storage_task+0xe4>
 800464e:	6800      	ldr	r0, [r0, #0]
 8004650:	4290      	cmp	r0, r2
 8004652:	d957      	bls.n	8004704 <storage_task+0xe4>
 8004654:	4827      	ldr	r0, [pc, #156]	@ (80046f4 <storage_task+0xd4>)
 8004656:	5c2c      	ldrb	r4, [r5, r0]
 8004658:	2c01      	cmp	r4, #1
 800465a:	d953      	bls.n	8004704 <storage_task+0xe4>
 800465c:	2c02      	cmp	r4, #2
 800465e:	d040      	beq.n	80046e2 <storage_task+0xc2>
 8004660:	4825      	ldr	r0, [pc, #148]	@ (80046f8 <storage_task+0xd8>)
 8004662:	5c28      	ldrb	r0, [r5, r0]
 8004664:	2822      	cmp	r0, #34	@ 0x22
 8004666:	d84d      	bhi.n	8004704 <storage_task+0xe4>
 8004668:	3c03      	subs	r4, #3
 800466a:	4260      	negs	r0, r4
 800466c:	4144      	adcs	r4, r0
 800466e:	4823      	ldr	r0, [pc, #140]	@ (80046fc <storage_task+0xdc>)
 8004670:	4923      	ldr	r1, [pc, #140]	@ (8004700 <storage_task+0xe0>)
 8004672:	4264      	negs	r4, r4
 8004674:	4004      	ands	r4, r0
 8004676:	1864      	adds	r4, r4, r1
 8004678:	2180      	movs	r1, #128	@ 0x80
 800467a:	0109      	lsls	r1, r1, #4
 800467c:	186e      	adds	r6, r5, r1
 800467e:	6830      	ldr	r0, [r6, #0]
 8004680:	6871      	ldr	r1, [r6, #4]
 8004682:	9000      	str	r0, [sp, #0]
 8004684:	9101      	str	r1, [sp, #4]
 8004686:	9901      	ldr	r1, [sp, #4]
 8004688:	4299      	cmp	r1, r3
 800468a:	d83b      	bhi.n	8004704 <storage_task+0xe4>
 800468c:	d102      	bne.n	8004694 <storage_task+0x74>
 800468e:	9900      	ldr	r1, [sp, #0]
 8004690:	4291      	cmp	r1, r2
 8004692:	d837      	bhi.n	8004704 <storage_task+0xe4>
 8004694:	9800      	ldr	r0, [sp, #0]
 8004696:	9901      	ldr	r1, [sp, #4]
 8004698:	1a12      	subs	r2, r2, r0
 800469a:	418b      	sbcs	r3, r1
 800469c:	0010      	movs	r0, r2
 800469e:	0019      	movs	r1, r3
 80046a0:	0022      	movs	r2, r4
 80046a2:	2300      	movs	r3, #0
 80046a4:	f000 fc14 	bl	8004ed0 <__aeabi_uldivmod>
 80046a8:	2300      	movs	r3, #0
 80046aa:	9004      	str	r0, [sp, #16]
 80046ac:	2100      	movs	r1, #0
 80046ae:	2001      	movs	r0, #1
 80046b0:	9305      	str	r3, [sp, #20]
 80046b2:	9a04      	ldr	r2, [sp, #16]
 80046b4:	9b05      	ldr	r3, [sp, #20]
 80046b6:	1880      	adds	r0, r0, r2
 80046b8:	4159      	adcs	r1, r3
 80046ba:	0022      	movs	r2, r4
 80046bc:	2300      	movs	r3, #0
 80046be:	f002 fd2f 	bl	8007120 <__aeabi_lmul>
 80046c2:	9b00      	ldr	r3, [sp, #0]
 80046c4:	9c01      	ldr	r4, [sp, #4]
 80046c6:	18c0      	adds	r0, r0, r3
 80046c8:	4161      	adcs	r1, r4
 80046ca:	6030      	str	r0, [r6, #0]
 80046cc:	6071      	str	r1, [r6, #4]
 80046ce:	2200      	movs	r2, #0
 80046d0:	4b06      	ldr	r3, [pc, #24]	@ (80046ec <storage_task+0xcc>)
 80046d2:	54ea      	strb	r2, [r5, r3]
 80046d4:	4a08      	ldr	r2, [pc, #32]	@ (80046f8 <storage_task+0xd8>)
 80046d6:	5cab      	ldrb	r3, [r5, r2]
 80046d8:	3301      	adds	r3, #1
 80046da:	54ab      	strb	r3, [r5, r2]
 80046dc:	2301      	movs	r3, #1
 80046de:	469c      	mov	ip, r3
 80046e0:	e013      	b.n	800470a <storage_task+0xea>
 80046e2:	4c07      	ldr	r4, [pc, #28]	@ (8004700 <storage_task+0xe0>)
 80046e4:	e7c8      	b.n	8004678 <storage_task+0x58>
 80046e6:	46c0      	nop			@ (mov r8, r8)
 80046e8:	200000e0 	.word	0x200000e0
 80046ec:	000008cc 	.word	0x000008cc
 80046f0:	00000808 	.word	0x00000808
 80046f4:	000008c4 	.word	0x000008c4
 80046f8:	000008c6 	.word	0x000008c6
 80046fc:	ff7e4ce0 	.word	0xff7e4ce0
 8004700:	00989680 	.word	0x00989680
 8004704:	4663      	mov	r3, ip
 8004706:	2b00      	cmp	r3, #0
 8004708:	d1e1      	bne.n	80046ce <storage_task+0xae>
 800470a:	4bc4      	ldr	r3, [pc, #784]	@ (8004a1c <storage_task+0x3fc>)
 800470c:	5cea      	ldrb	r2, [r5, r3]
 800470e:	9206      	str	r2, [sp, #24]
 8004710:	2200      	movs	r2, #0
 8004712:	54ea      	strb	r2, [r5, r3]
 8004714:	f387 8810 	msr	PRIMASK, r7
 8004718:	4663      	mov	r3, ip
 800471a:	9a06      	ldr	r2, [sp, #24]
 800471c:	431a      	orrs	r2, r3
 800471e:	4bc0      	ldr	r3, [pc, #768]	@ (8004a20 <storage_task+0x400>)
 8004720:	701a      	strb	r2, [r3, #0]
 8004722:	4663      	mov	r3, ip
 8004724:	2b00      	cmp	r3, #0
 8004726:	d100      	bne.n	800472a <storage_task+0x10a>
 8004728:	e11f      	b.n	800496a <storage_task+0x34a>
 800472a:	4bbe      	ldr	r3, [pc, #760]	@ (8004a24 <storage_task+0x404>)
 800472c:	699c      	ldr	r4, [r3, #24]
 800472e:	6820      	ldr	r0, [r4, #0]
 8004730:	f7fc fffa 	bl	8001728 <clock_us.isra.0>
 8004734:	6823      	ldr	r3, [r4, #0]
 8004736:	9009      	str	r0, [sp, #36]	@ 0x24
 8004738:	6818      	ldr	r0, [r3, #0]
 800473a:	910b      	str	r1, [sp, #44]	@ 0x2c
 800473c:	2201      	movs	r2, #1
 800473e:	2102      	movs	r1, #2
 8004740:	691b      	ldr	r3, [r3, #16]
 8004742:	6800      	ldr	r0, [r0, #0]
 8004744:	4798      	blx	r3
 8004746:	23c3      	movs	r3, #195	@ 0xc3
 8004748:	22c6      	movs	r2, #198	@ 0xc6
 800474a:	009b      	lsls	r3, r3, #2
 800474c:	18e3      	adds	r3, r4, r3
 800474e:	21ff      	movs	r1, #255	@ 0xff
 8004750:	0018      	movs	r0, r3
 8004752:	0092      	lsls	r2, r2, #2
 8004754:	9300      	str	r3, [sp, #0]
 8004756:	f002 fe7f 	bl	8007458 <memset>
 800475a:	f3ef 8710 	mrs	r7, PRIMASK
 800475e:	b672      	cpsid	i
 8004760:	49b1      	ldr	r1, [pc, #708]	@ (8004a28 <storage_task+0x408>)
 8004762:	9800      	ldr	r0, [sp, #0]
 8004764:	f7fb fd42 	bl	80001ec <put_u32>
 8004768:	23c4      	movs	r3, #196	@ 0xc4
 800476a:	009b      	lsls	r3, r3, #2
 800476c:	18e3      	adds	r3, r4, r3
 800476e:	9307      	str	r3, [sp, #28]
 8004770:	4bae      	ldr	r3, [pc, #696]	@ (8004a2c <storage_task+0x40c>)
 8004772:	9807      	ldr	r0, [sp, #28]
 8004774:	18e3      	adds	r3, r4, r3
 8004776:	6819      	ldr	r1, [r3, #0]
 8004778:	2500      	movs	r5, #0
 800477a:	3101      	adds	r1, #1
 800477c:	f7fb fd36 	bl	80001ec <put_u32>
 8004780:	23c5      	movs	r3, #197	@ 0xc5
 8004782:	009b      	lsls	r3, r3, #2
 8004784:	18e3      	adds	r3, r4, r3
 8004786:	9308      	str	r3, [sp, #32]
 8004788:	4ba9      	ldr	r3, [pc, #676]	@ (8004a30 <storage_task+0x410>)
 800478a:	9808      	ldr	r0, [sp, #32]
 800478c:	5ce1      	ldrb	r1, [r4, r3]
 800478e:	f7fb fd2d 	bl	80001ec <put_u32>
 8004792:	23c6      	movs	r3, #198	@ 0xc6
 8004794:	009b      	lsls	r3, r3, #2
 8004796:	18e0      	adds	r0, r4, r3
 8004798:	3b14      	subs	r3, #20
 800479a:	58e1      	ldr	r1, [r4, r3]
 800479c:	f7fb fd26 	bl	80001ec <put_u32>
 80047a0:	23c7      	movs	r3, #199	@ 0xc7
 80047a2:	009b      	lsls	r3, r3, #2
 80047a4:	18e6      	adds	r6, r4, r3
 80047a6:	4ba2      	ldr	r3, [pc, #648]	@ (8004a30 <storage_task+0x410>)
 80047a8:	5ce2      	ldrb	r2, [r4, r3]
 80047aa:	4295      	cmp	r5, r2
 80047ac:	d200      	bcs.n	80047b0 <storage_task+0x190>
 80047ae:	e118      	b.n	80049e2 <storage_task+0x3c2>
 80047b0:	f387 8810 	msr	PRIMASK, r7
 80047b4:	21c4      	movs	r1, #196	@ 0xc4
 80047b6:	9800      	ldr	r0, [sp, #0]
 80047b8:	0089      	lsls	r1, r1, #2
 80047ba:	f7fb fd2b 	bl	8000214 <crc32_bytes>
 80047be:	4b9d      	ldr	r3, [pc, #628]	@ (8004a34 <storage_task+0x414>)
 80047c0:	0001      	movs	r1, r0
 80047c2:	18e0      	adds	r0, r4, r3
 80047c4:	f7fb fd12 	bl	80001ec <put_u32>
 80047c8:	6823      	ldr	r3, [r4, #0]
 80047ca:	a90c      	add	r1, sp, #48	@ 0x30
 80047cc:	681e      	ldr	r6, [r3, #0]
 80047ce:	4b9a      	ldr	r3, [pc, #616]	@ (8004a38 <storage_task+0x418>)
 80047d0:	6975      	ldr	r5, [r6, #20]
 80047d2:	18e7      	adds	r7, r4, r3
 80047d4:	683b      	ldr	r3, [r7, #0]
 80047d6:	6930      	ldr	r0, [r6, #16]
 80047d8:	425a      	negs	r2, r3
 80047da:	4153      	adcs	r3, r2
 80047dc:	b2da      	uxtb	r2, r3
 80047de:	920a      	str	r2, [sp, #40]	@ 0x28
 80047e0:	4a96      	ldr	r2, [pc, #600]	@ (8004a3c <storage_task+0x41c>)
 80047e2:	189b      	adds	r3, r3, r2
 80047e4:	031a      	lsls	r2, r3, #12
 80047e6:	9203      	str	r2, [sp, #12]
 80047e8:	4a95      	ldr	r2, [pc, #596]	@ (8004a40 <storage_task+0x420>)
 80047ea:	011b      	lsls	r3, r3, #4
 80047ec:	808a      	strh	r2, [r1, #4]
 80047ee:	2200      	movs	r2, #0
 80047f0:	718b      	strb	r3, [r1, #6]
 80047f2:	4b94      	ldr	r3, [pc, #592]	@ (8004a44 <storage_task+0x424>)
 80047f4:	71ca      	strb	r2, [r1, #7]
 80047f6:	781b      	ldrb	r3, [r3, #0]
 80047f8:	aa0e      	add	r2, sp, #56	@ 0x38
 80047fa:	700b      	strb	r3, [r1, #0]
 80047fc:	2301      	movs	r3, #1
 80047fe:	47a8      	blx	r5
 8004800:	1e05      	subs	r5, r0, #0
 8004802:	d144      	bne.n	800488e <storage_task+0x26e>
 8004804:	6975      	ldr	r5, [r6, #20]
 8004806:	2304      	movs	r3, #4
 8004808:	6930      	ldr	r0, [r6, #16]
 800480a:	aa0e      	add	r2, sp, #56	@ 0x38
 800480c:	a90d      	add	r1, sp, #52	@ 0x34
 800480e:	47a8      	blx	r5
 8004810:	1e05      	subs	r5, r0, #0
 8004812:	d13c      	bne.n	800488e <storage_task+0x26e>
 8004814:	3610      	adds	r6, #16
 8004816:	0030      	movs	r0, r6
 8004818:	f7fb fe5a 	bl	80004d0 <wait_ready>
 800481c:	1e05      	subs	r5, r0, #0
 800481e:	d136      	bne.n	800488e <storage_task+0x26e>
 8004820:	23c5      	movs	r3, #197	@ 0xc5
 8004822:	0030      	movs	r0, r6
 8004824:	9a00      	ldr	r2, [sp, #0]
 8004826:	9903      	ldr	r1, [sp, #12]
 8004828:	009b      	lsls	r3, r3, #2
 800482a:	f7fd fc3b 	bl	80020a4 <nor_program>
 800482e:	1e05      	subs	r5, r0, #0
 8004830:	d12d      	bne.n	800488e <storage_task+0x26e>
 8004832:	23c4      	movs	r3, #196	@ 0xc4
 8004834:	00db      	lsls	r3, r3, #3
 8004836:	18e5      	adds	r5, r4, r3
 8004838:	0028      	movs	r0, r5
 800483a:	4983      	ldr	r1, [pc, #524]	@ (8004a48 <storage_task+0x428>)
 800483c:	f7fb fcd6 	bl	80001ec <put_u32>
 8004840:	20c5      	movs	r0, #197	@ 0xc5
 8004842:	9903      	ldr	r1, [sp, #12]
 8004844:	0080      	lsls	r0, r0, #2
 8004846:	002a      	movs	r2, r5
 8004848:	1809      	adds	r1, r1, r0
 800484a:	2304      	movs	r3, #4
 800484c:	0030      	movs	r0, r6
 800484e:	f7fd fc29 	bl	80020a4 <nor_program>
 8004852:	1e05      	subs	r5, r0, #0
 8004854:	d11b      	bne.n	800488e <storage_task+0x26e>
 8004856:	0030      	movs	r0, r6
 8004858:	9a00      	ldr	r2, [sp, #0]
 800485a:	9903      	ldr	r1, [sp, #12]
 800485c:	f7fd fc8a 	bl	8002174 <nor_read.constprop.0>
 8004860:	1e05      	subs	r5, r0, #0
 8004862:	d114      	bne.n	800488e <storage_task+0x26e>
 8004864:	9800      	ldr	r0, [sp, #0]
 8004866:	f7fb fd93 	bl	8000390 <valid>
 800486a:	2800      	cmp	r0, #0
 800486c:	d100      	bne.n	8004870 <storage_task+0x250>
 800486e:	e0d2      	b.n	8004a16 <storage_task+0x3f6>
 8004870:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
 8004872:	9807      	ldr	r0, [sp, #28]
 8004874:	603b      	str	r3, [r7, #0]
 8004876:	f7fb fcc1 	bl	80001fc <get_u32>
 800487a:	4b6c      	ldr	r3, [pc, #432]	@ (8004a2c <storage_task+0x40c>)
 800487c:	18e3      	adds	r3, r4, r3
 800487e:	6018      	str	r0, [r3, #0]
 8004880:	9808      	ldr	r0, [sp, #32]
 8004882:	f7fb fcbb 	bl	80001fc <get_u32>
 8004886:	23c5      	movs	r3, #197	@ 0xc5
 8004888:	00db      	lsls	r3, r3, #3
 800488a:	18e3      	adds	r3, r4, r3
 800488c:	6018      	str	r0, [r3, #0]
 800488e:	268d      	movs	r6, #141	@ 0x8d
 8004890:	0136      	lsls	r6, r6, #4
 8004892:	55a5      	strb	r5, [r4, r6]
 8004894:	6823      	ldr	r3, [r4, #0]
 8004896:	2200      	movs	r2, #0
 8004898:	6818      	ldr	r0, [r3, #0]
 800489a:	2102      	movs	r1, #2
 800489c:	691b      	ldr	r3, [r3, #16]
 800489e:	6800      	ldr	r0, [r0, #0]
 80048a0:	4798      	blx	r3
 80048a2:	6820      	ldr	r0, [r4, #0]
 80048a4:	f7fc ff40 	bl	8001728 <clock_us.isra.0>
 80048a8:	9b09      	ldr	r3, [sp, #36]	@ 0x24
 80048aa:	1ac5      	subs	r5, r0, r3
 80048ac:	23d2      	movs	r3, #210	@ 0xd2
 80048ae:	00db      	lsls	r3, r3, #3
 80048b0:	18e0      	adds	r0, r4, r3
 80048b2:	0029      	movs	r1, r5
 80048b4:	f7fb fcf9 	bl	80002aa <perf_add>
 80048b8:	f7fc f8ff 	bl	8000aba <rtos_text>
 80048bc:	4963      	ldr	r1, [pc, #396]	@ (8004a4c <storage_task+0x42c>)
 80048be:	f7fb fdb7 	bl	8000430 <text_start>
 80048c2:	f7fc f8fa 	bl	8000aba <rtos_text>
 80048c6:	4962      	ldr	r1, [pc, #392]	@ (8004a50 <storage_task+0x430>)
 80048c8:	9a09      	ldr	r2, [sp, #36]	@ 0x24
 80048ca:	9b0b      	ldr	r3, [sp, #44]	@ 0x2c
 80048cc:	f7fb fdf4 	bl	80004b8 <text_key>
 80048d0:	f7fc f8f3 	bl	8000aba <rtos_text>
 80048d4:	002a      	movs	r2, r5
 80048d6:	2300      	movs	r3, #0
 80048d8:	495e      	ldr	r1, [pc, #376]	@ (8004a54 <storage_task+0x434>)
 80048da:	f7fb fded 	bl	80004b8 <text_key>
 80048de:	f7fc f8ec 	bl	8000aba <rtos_text>
 80048e2:	495d      	ldr	r1, [pc, #372]	@ (8004a58 <storage_task+0x438>)
 80048e4:	f7fb fd92 	bl	800040c <text_append>
 80048e8:	f7fc f8e7 	bl	8000aba <rtos_text>
 80048ec:	0005      	movs	r5, r0
 80048ee:	5da0      	ldrb	r0, [r4, r6]
 80048f0:	f7fb fe26 	bl	8000540 <io_status_name>
 80048f4:	0001      	movs	r1, r0
 80048f6:	0028      	movs	r0, r5
 80048f8:	f7fb fd88 	bl	800040c <text_append>
 80048fc:	f7fc f8dd 	bl	8000aba <rtos_text>
 8004900:	4b4a      	ldr	r3, [pc, #296]	@ (8004a2c <storage_task+0x40c>)
 8004902:	4956      	ldr	r1, [pc, #344]	@ (8004a5c <storage_task+0x43c>)
 8004904:	58e2      	ldr	r2, [r4, r3]
 8004906:	2300      	movs	r3, #0
 8004908:	f7fb fdd6 	bl	80004b8 <text_key>
 800490c:	0020      	movs	r0, r4
 800490e:	f7fc ff10 	bl	8001732 <send>
 8004912:	4b53      	ldr	r3, [pc, #332]	@ (8004a60 <storage_task+0x440>)
 8004914:	4a53      	ldr	r2, [pc, #332]	@ (8004a64 <storage_task+0x444>)
 8004916:	58e3      	ldr	r3, [r4, r3]
 8004918:	4013      	ands	r3, r2
 800491a:	4a53      	ldr	r2, [pc, #332]	@ (8004a68 <storage_task+0x448>)
 800491c:	4293      	cmp	r3, r2
 800491e:	d124      	bne.n	800496a <storage_task+0x34a>
 8004920:	f7fc f8cb 	bl	8000aba <rtos_text>
 8004924:	4951      	ldr	r1, [pc, #324]	@ (8004a6c <storage_task+0x44c>)
 8004926:	f7fb fd83 	bl	8000430 <text_start>
 800492a:	f7fc f8c6 	bl	8000aba <rtos_text>
 800492e:	4b50      	ldr	r3, [pc, #320]	@ (8004a70 <storage_task+0x450>)
 8004930:	4950      	ldr	r1, [pc, #320]	@ (8004a74 <storage_task+0x454>)
 8004932:	58e6      	ldr	r6, [r4, r3]
 8004934:	2300      	movs	r3, #0
 8004936:	0032      	movs	r2, r6
 8004938:	f7fb fdbe 	bl	80004b8 <text_key>
 800493c:	f7fc f8bd 	bl	8000aba <rtos_text>
 8004940:	4b4d      	ldr	r3, [pc, #308]	@ (8004a78 <storage_task+0x458>)
 8004942:	494e      	ldr	r1, [pc, #312]	@ (8004a7c <storage_task+0x45c>)
 8004944:	58e5      	ldr	r5, [r4, r3]
 8004946:	2300      	movs	r3, #0
 8004948:	002a      	movs	r2, r5
 800494a:	f7fb fdb5 	bl	80004b8 <text_key>
 800494e:	f7fc f8b4 	bl	8000aba <rtos_text>
 8004952:	494b      	ldr	r1, [pc, #300]	@ (8004a80 <storage_task+0x460>)
 8004954:	2e00      	cmp	r6, #0
 8004956:	d003      	beq.n	8004960 <storage_task+0x340>
 8004958:	494a      	ldr	r1, [pc, #296]	@ (8004a84 <storage_task+0x464>)
 800495a:	2d00      	cmp	r5, #0
 800495c:	d100      	bne.n	8004960 <storage_task+0x340>
 800495e:	4948      	ldr	r1, [pc, #288]	@ (8004a80 <storage_task+0x460>)
 8004960:	f7fb fd54 	bl	800040c <text_append>
 8004964:	0020      	movs	r0, r4
 8004966:	f7fc fee4 	bl	8001732 <send>
 800496a:	9b06      	ldr	r3, [sp, #24]
 800496c:	2b00      	cmp	r3, #0
 800496e:	d030      	beq.n	80049d2 <storage_task+0x3b2>
 8004970:	4b2c      	ldr	r3, [pc, #176]	@ (8004a24 <storage_task+0x404>)
 8004972:	699c      	ldr	r4, [r3, #24]
 8004974:	6823      	ldr	r3, [r4, #0]
 8004976:	6819      	ldr	r1, [r3, #0]
 8004978:	23c3      	movs	r3, #195	@ 0xc3
 800497a:	009b      	lsls	r3, r3, #2
 800497c:	3110      	adds	r1, #16
 800497e:	18e0      	adds	r0, r4, r3
 8004980:	f7fd fc29 	bl	80021d6 <snapshot_scan>
 8004984:	238d      	movs	r3, #141	@ 0x8d
 8004986:	011b      	lsls	r3, r3, #4
 8004988:	54e0      	strb	r0, [r4, r3]
 800498a:	0005      	movs	r5, r0
 800498c:	f7fc f895 	bl	8000aba <rtos_text>
 8004990:	493d      	ldr	r1, [pc, #244]	@ (8004a88 <storage_task+0x468>)
 8004992:	f7fb fd4d 	bl	8000430 <text_start>
 8004996:	f7fc f890 	bl	8000aba <rtos_text>
 800499a:	0006      	movs	r6, r0
 800499c:	0028      	movs	r0, r5
 800499e:	f7fb fdcf 	bl	8000540 <io_status_name>
 80049a2:	0001      	movs	r1, r0
 80049a4:	0030      	movs	r0, r6
 80049a6:	f7fb fd31 	bl	800040c <text_append>
 80049aa:	f7fc f886 	bl	8000aba <rtos_text>
 80049ae:	4b1f      	ldr	r3, [pc, #124]	@ (8004a2c <storage_task+0x40c>)
 80049b0:	492a      	ldr	r1, [pc, #168]	@ (8004a5c <storage_task+0x43c>)
 80049b2:	58e2      	ldr	r2, [r4, r3]
 80049b4:	2300      	movs	r3, #0
 80049b6:	f7fb fd7f 	bl	80004b8 <text_key>
 80049ba:	f7fc f87e 	bl	8000aba <rtos_text>
 80049be:	23c5      	movs	r3, #197	@ 0xc5
 80049c0:	00db      	lsls	r3, r3, #3
 80049c2:	58e2      	ldr	r2, [r4, r3]
 80049c4:	4931      	ldr	r1, [pc, #196]	@ (8004a8c <storage_task+0x46c>)
 80049c6:	2300      	movs	r3, #0
 80049c8:	f7fb fd76 	bl	80004b8 <text_key>
 80049cc:	0020      	movs	r0, r4
 80049ce:	f7fc feb0 	bl	8001732 <send>
 80049d2:	2200      	movs	r2, #0
 80049d4:	4b12      	ldr	r3, [pc, #72]	@ (8004a20 <storage_task+0x400>)
 80049d6:	2101      	movs	r1, #1
 80049d8:	0010      	movs	r0, r2
 80049da:	701a      	strb	r2, [r3, #0]
 80049dc:	f7ff f958 	bl	8003c90 <ulTaskGenericNotifyTake.constprop.0>
 80049e0:	e623      	b.n	800462a <storage_task+0xa>
 80049e2:	23c2      	movs	r3, #194	@ 0xc2
 80049e4:	009b      	lsls	r3, r3, #2
 80049e6:	5ce3      	ldrb	r3, [r4, r3]
 80049e8:	3320      	adds	r3, #32
 80049ea:	1a9b      	subs	r3, r3, r2
 80049ec:	4a28      	ldr	r2, [pc, #160]	@ (8004a90 <storage_task+0x470>)
 80049ee:	4013      	ands	r3, r2
 80049f0:	d504      	bpl.n	80049fc <storage_task+0x3dc>
 80049f2:	2220      	movs	r2, #32
 80049f4:	3b01      	subs	r3, #1
 80049f6:	4252      	negs	r2, r2
 80049f8:	4313      	orrs	r3, r2
 80049fa:	3301      	adds	r3, #1
 80049fc:	1959      	adds	r1, r3, r5
 80049fe:	231f      	movs	r3, #31
 8004a00:	2218      	movs	r2, #24
 8004a02:	4019      	ands	r1, r3
 8004a04:	4351      	muls	r1, r2
 8004a06:	3104      	adds	r1, #4
 8004a08:	0030      	movs	r0, r6
 8004a0a:	1861      	adds	r1, r4, r1
 8004a0c:	f002 fd2c 	bl	8007468 <memcpy>
 8004a10:	3501      	adds	r5, #1
 8004a12:	3618      	adds	r6, #24
 8004a14:	e6c7      	b.n	80047a6 <storage_task+0x186>
 8004a16:	2506      	movs	r5, #6
 8004a18:	e739      	b.n	800488e <storage_task+0x26e>
 8004a1a:	46c0      	nop			@ (mov r8, r8)
 8004a1c:	000008cd 	.word	0x000008cd
 8004a20:	2000031c 	.word	0x2000031c
 8004a24:	200000e0 	.word	0x200000e0
 8004a28:	33474f4c 	.word	0x33474f4c
 8004a2c:	00000624 	.word	0x00000624
 8004a30:	00000309 	.word	0x00000309
 8004a34:	0000061c 	.word	0x0000061c
 8004a38:	0000062c 	.word	0x0000062c
 8004a3c:	000007fd 	.word	0x000007fd
 8004a40:	00007f20 	.word	0x00007f20
 8004a44:	0800798b 	.word	0x0800798b
 8004a48:	a53cc35a 	.word	0xa53cc35a
 8004a4c:	08007e1d 	.word	0x08007e1d
 8004a50:	080077ec 	.word	0x080077ec
 8004a54:	08007e22 	.word	0x08007e22
 8004a58:	08007d87 	.word	0x08007d87
 8004a5c:	08007e30 	.word	0x08007e30
 8004a60:	000008c4 	.word	0x000008c4
 8004a64:	00ff00ff 	.word	0x00ff00ff
 8004a68:	00030003 	.word	0x00030003
 8004a6c:	08007e3d 	.word	0x08007e3d
 8004a70:	00000834 	.word	0x00000834
 8004a74:	08007e4b 	.word	0x08007e4b
 8004a78:	0000083c 	.word	0x0000083c
 8004a7c:	08007e59 	.word	0x08007e59
 8004a80:	08007e01 	.word	0x08007e01
 8004a84:	08007dec 	.word	0x08007dec
 8004a88:	08007e69 	.word	0x08007e69
 8004a8c:	0800780e 	.word	0x0800780e
 8004a90:	8000001f 	.word	0x8000001f

08004a94 <tx_task>:
 8004a94:	b5f0      	push	{r4, r5, r6, r7, lr}
 8004a96:	482b      	ldr	r0, [pc, #172]	@ (8004b44 <tx_task+0xb0>)
 8004a98:	b0b3      	sub	sp, #204	@ 0xcc
 8004a9a:	f7fd ff01 	bl	80028a0 <initialize_task>
 8004a9e:	2701      	movs	r7, #1
 8004aa0:	4d29      	ldr	r5, [pc, #164]	@ (8004b48 <tx_task+0xb4>)
 8004aa2:	a902      	add	r1, sp, #8
 8004aa4:	6b28      	ldr	r0, [r5, #48]	@ 0x30
 8004aa6:	f7ff f8b9 	bl	8003c1c <xQueueReceive.constprop.0>
 8004aaa:	2801      	cmp	r0, #1
 8004aac:	d122      	bne.n	8004af4 <tx_task+0x60>
 8004aae:	4b27      	ldr	r3, [pc, #156]	@ (8004b4c <tx_task+0xb8>)
 8004ab0:	9301      	str	r3, [sp, #4]
 8004ab2:	4b27      	ldr	r3, [pc, #156]	@ (8004b50 <tx_task+0xbc>)
 8004ab4:	701f      	strb	r7, [r3, #0]
 8004ab6:	f7fb fffb 	bl	8000ab0 <now>
 8004aba:	ab02      	add	r3, sp, #8
 8004abc:	4c25      	ldr	r4, [pc, #148]	@ (8004b54 <tx_task+0xc0>)
 8004abe:	0006      	movs	r6, r0
 8004ac0:	0018      	movs	r0, r3
 8004ac2:	6723      	str	r3, [r4, #112]	@ 0x70
 8004ac4:	f000 fa3a 	bl	8004f3c <strlen>
 8004ac8:	346c      	adds	r4, #108	@ 0x6c
 8004aca:	b280      	uxth	r0, r0
 8004acc:	8020      	strh	r0, [r4, #0]
 8004ace:	8823      	ldrh	r3, [r4, #0]
 8004ad0:	2b00      	cmp	r3, #0
 8004ad2:	d01b      	beq.n	8004b0c <tx_task+0x78>
 8004ad4:	2240      	movs	r2, #64	@ 0x40
 8004ad6:	4b20      	ldr	r3, [pc, #128]	@ (8004b58 <tx_task+0xc4>)
 8004ad8:	0038      	movs	r0, r7
 8004ada:	621a      	str	r2, [r3, #32]
 8004adc:	6819      	ldr	r1, [r3, #0]
 8004ade:	1892      	adds	r2, r2, r2
 8004ae0:	430a      	orrs	r2, r1
 8004ae2:	601a      	str	r2, [r3, #0]
 8004ae4:	21c8      	movs	r1, #200	@ 0xc8
 8004ae6:	f7ff f8d3 	bl	8003c90 <ulTaskGenericNotifyTake.constprop.0>
 8004aea:	1e01      	subs	r1, r0, #0
 8004aec:	d10e      	bne.n	8004b0c <tx_task+0x78>
 8004aee:	481b      	ldr	r0, [pc, #108]	@ (8004b5c <tx_task+0xc8>)
 8004af0:	f7fd fe38 	bl	8002764 <fatal>
 8004af4:	6b68      	ldr	r0, [r5, #52]	@ 0x34
 8004af6:	a902      	add	r1, sp, #8
 8004af8:	f7ff f890 	bl	8003c1c <xQueueReceive.constprop.0>
 8004afc:	2801      	cmp	r0, #1
 8004afe:	d0d6      	beq.n	8004aae <tx_task+0x1a>
 8004b00:	2101      	movs	r1, #1
 8004b02:	2000      	movs	r0, #0
 8004b04:	4249      	negs	r1, r1
 8004b06:	f7ff f8c3 	bl	8003c90 <ulTaskGenericNotifyTake.constprop.0>
 8004b0a:	e7c9      	b.n	8004aa0 <tx_task+0xc>
 8004b0c:	4b14      	ldr	r3, [pc, #80]	@ (8004b60 <tx_task+0xcc>)
 8004b0e:	699c      	ldr	r4, [r3, #24]
 8004b10:	4b14      	ldr	r3, [pc, #80]	@ (8004b64 <tx_task+0xd0>)
 8004b12:	5ce3      	ldrb	r3, [r4, r3]
 8004b14:	2b00      	cmp	r3, #0
 8004b16:	d107      	bne.n	8004b28 <tx_task+0x94>
 8004b18:	f7fb ffca 	bl	8000ab0 <now>
 8004b1c:	23d8      	movs	r3, #216	@ 0xd8
 8004b1e:	00db      	lsls	r3, r3, #3
 8004b20:	1b81      	subs	r1, r0, r6
 8004b22:	18e0      	adds	r0, r4, r3
 8004b24:	f7fb fbc1 	bl	80002aa <perf_add>
 8004b28:	f3ef 8210 	mrs	r2, PRIMASK
 8004b2c:	b672      	cpsid	i
 8004b2e:	6aeb      	ldr	r3, [r5, #44]	@ 0x2c
 8004b30:	3b01      	subs	r3, #1
 8004b32:	62eb      	str	r3, [r5, #44]	@ 0x2c
 8004b34:	f382 8810 	msr	PRIMASK, r2
 8004b38:	2200      	movs	r2, #0
 8004b3a:	9b01      	ldr	r3, [sp, #4]
 8004b3c:	3348      	adds	r3, #72	@ 0x48
 8004b3e:	701a      	strb	r2, [r3, #0]
 8004b40:	e7ae      	b.n	8004aa0 <tx_task+0xc>
 8004b42:	46c0      	nop			@ (mov r8, r8)
 8004b44:	20000840 	.word	0x20000840
 8004b48:	200002e0 	.word	0x200002e0
 8004b4c:	200003e0 	.word	0x200003e0
 8004b50:	20000428 	.word	0x20000428
 8004b54:	20000260 	.word	0x20000260
 8004b58:	40004400 	.word	0x40004400
 8004b5c:	08007e77 	.word	0x08007e77
 8004b60:	200000e0 	.word	0x200000e0
 8004b64:	000008cb 	.word	0x000008cb

08004b68 <vTaskSwitchContext>:
 8004b68:	b5f0      	push	{r4, r5, r6, r7, lr}
 8004b6a:	4c5d      	ldr	r4, [pc, #372]	@ (8004ce0 <vTaskSwitchContext+0x178>)
 8004b6c:	4b5d      	ldr	r3, [pc, #372]	@ (8004ce4 <vTaskSwitchContext+0x17c>)
 8004b6e:	6fa5      	ldr	r5, [r4, #120]	@ 0x78
 8004b70:	b085      	sub	sp, #20
 8004b72:	2d00      	cmp	r5, #0
 8004b74:	d003      	beq.n	8004b7e <vTaskSwitchContext+0x16>
 8004b76:	2201      	movs	r2, #1
 8004b78:	669a      	str	r2, [r3, #104]	@ 0x68
 8004b7a:	b005      	add	sp, #20
 8004b7c:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8004b7e:	669d      	str	r5, [r3, #104]	@ 0x68
 8004b80:	6961      	ldr	r1, [r4, #20]
 8004b82:	7c23      	ldrb	r3, [r4, #16]
 8004b84:	2b00      	cmp	r3, #0
 8004b86:	d02c      	beq.n	8004be2 <vTaskSwitchContext+0x7a>
 8004b88:	2204      	movs	r2, #4
 8004b8a:	a803      	add	r0, sp, #12
 8004b8c:	f002 fc6c 	bl	8007468 <memcpy>
 8004b90:	9b03      	ldr	r3, [sp, #12]
 8004b92:	681b      	ldr	r3, [r3, #0]
 8004b94:	3303      	adds	r3, #3
 8004b96:	d003      	beq.n	8004ba0 <vTaskSwitchContext+0x38>
 8004b98:	0029      	movs	r1, r5
 8004b9a:	4853      	ldr	r0, [pc, #332]	@ (8004ce8 <vTaskSwitchContext+0x180>)
 8004b9c:	f7fd fde2 	bl	8002764 <fatal>
 8004ba0:	f7fb ff86 	bl	8000ab0 <now>
 8004ba4:	4f51      	ldr	r7, [pc, #324]	@ (8004cec <vTaskSwitchContext+0x184>)
 8004ba6:	9000      	str	r0, [sp, #0]
 8004ba8:	687e      	ldr	r6, [r7, #4]
 8004baa:	9101      	str	r1, [sp, #4]
 8004bac:	2e00      	cmp	r6, #0
 8004bae:	db10      	blt.n	8004bd2 <vTaskSwitchContext+0x6a>
 8004bb0:	6d23      	ldr	r3, [r4, #80]	@ 0x50
 8004bb2:	2b00      	cmp	r3, #0
 8004bb4:	d10d      	bne.n	8004bd2 <vTaskSwitchContext+0x6a>
 8004bb6:	6da0      	ldr	r0, [r4, #88]	@ 0x58
 8004bb8:	6de1      	ldr	r1, [r4, #92]	@ 0x5c
 8004bba:	00f6      	lsls	r6, r6, #3
 8004bbc:	19a6      	adds	r6, r4, r6
 8004bbe:	6a32      	ldr	r2, [r6, #32]
 8004bc0:	6a73      	ldr	r3, [r6, #36]	@ 0x24
 8004bc2:	1a12      	subs	r2, r2, r0
 8004bc4:	418b      	sbcs	r3, r1
 8004bc6:	9800      	ldr	r0, [sp, #0]
 8004bc8:	9901      	ldr	r1, [sp, #4]
 8004bca:	1812      	adds	r2, r2, r0
 8004bcc:	414b      	adcs	r3, r1
 8004bce:	6232      	str	r2, [r6, #32]
 8004bd0:	6273      	str	r3, [r6, #36]	@ 0x24
 8004bd2:	9900      	ldr	r1, [sp, #0]
 8004bd4:	9a01      	ldr	r2, [sp, #4]
 8004bd6:	2301      	movs	r3, #1
 8004bd8:	425b      	negs	r3, r3
 8004bda:	607b      	str	r3, [r7, #4]
 8004bdc:	4b41      	ldr	r3, [pc, #260]	@ (8004ce4 <vTaskSwitchContext+0x17c>)
 8004bde:	6419      	str	r1, [r3, #64]	@ 0x40
 8004be0:	645a      	str	r2, [r3, #68]	@ 0x44
 8004be2:	2000      	movs	r0, #0
 8004be4:	f7fb fa6c 	bl	80000c0 <metrics_now_us>
 8004be8:	0006      	movs	r6, r0
 8004bea:	000f      	movs	r7, r1
 8004bec:	4b40      	ldr	r3, [pc, #256]	@ (8004cf0 <vTaskSwitchContext+0x188>)
 8004bee:	651e      	str	r6, [r3, #80]	@ 0x50
 8004bf0:	655f      	str	r7, [r3, #84]	@ 0x54
 8004bf2:	6d9e      	ldr	r6, [r3, #88]	@ 0x58
 8004bf4:	6ddf      	ldr	r7, [r3, #92]	@ 0x5c
 8004bf6:	6d18      	ldr	r0, [r3, #80]	@ 0x50
 8004bf8:	6d59      	ldr	r1, [r3, #84]	@ 0x54
 8004bfa:	42b9      	cmp	r1, r7
 8004bfc:	d802      	bhi.n	8004c04 <vTaskSwitchContext+0x9c>
 8004bfe:	d110      	bne.n	8004c22 <vTaskSwitchContext+0xba>
 8004c00:	42b0      	cmp	r0, r6
 8004c02:	d90e      	bls.n	8004c22 <vTaskSwitchContext+0xba>
 8004c04:	6d19      	ldr	r1, [r3, #80]	@ 0x50
 8004c06:	6d5a      	ldr	r2, [r3, #84]	@ 0x54
 8004c08:	9100      	str	r1, [sp, #0]
 8004c0a:	9201      	str	r2, [sp, #4]
 8004c0c:	6962      	ldr	r2, [r4, #20]
 8004c0e:	6d10      	ldr	r0, [r2, #80]	@ 0x50
 8004c10:	6d51      	ldr	r1, [r2, #84]	@ 0x54
 8004c12:	1b80      	subs	r0, r0, r6
 8004c14:	41b9      	sbcs	r1, r7
 8004c16:	9e00      	ldr	r6, [sp, #0]
 8004c18:	9f01      	ldr	r7, [sp, #4]
 8004c1a:	1980      	adds	r0, r0, r6
 8004c1c:	4179      	adcs	r1, r7
 8004c1e:	6510      	str	r0, [r2, #80]	@ 0x50
 8004c20:	6551      	str	r1, [r2, #84]	@ 0x54
 8004c22:	6d18      	ldr	r0, [r3, #80]	@ 0x50
 8004c24:	6d59      	ldr	r1, [r3, #84]	@ 0x54
 8004c26:	6598      	str	r0, [r3, #88]	@ 0x58
 8004c28:	65d9      	str	r1, [r3, #92]	@ 0x5c
 8004c2a:	6963      	ldr	r3, [r4, #20]
 8004c2c:	4931      	ldr	r1, [pc, #196]	@ (8004cf4 <vTaskSwitchContext+0x18c>)
 8004c2e:	6b1b      	ldr	r3, [r3, #48]	@ 0x30
 8004c30:	681a      	ldr	r2, [r3, #0]
 8004c32:	428a      	cmp	r2, r1
 8004c34:	d108      	bne.n	8004c48 <vTaskSwitchContext+0xe0>
 8004c36:	6859      	ldr	r1, [r3, #4]
 8004c38:	4291      	cmp	r1, r2
 8004c3a:	d105      	bne.n	8004c48 <vTaskSwitchContext+0xe0>
 8004c3c:	689a      	ldr	r2, [r3, #8]
 8004c3e:	428a      	cmp	r2, r1
 8004c40:	d102      	bne.n	8004c48 <vTaskSwitchContext+0xe0>
 8004c42:	68db      	ldr	r3, [r3, #12]
 8004c44:	4293      	cmp	r3, r2
 8004c46:	d004      	beq.n	8004c52 <vTaskSwitchContext+0xea>
 8004c48:	6961      	ldr	r1, [r4, #20]
 8004c4a:	482b      	ldr	r0, [pc, #172]	@ (8004cf8 <vTaskSwitchContext+0x190>)
 8004c4c:	6963      	ldr	r3, [r4, #20]
 8004c4e:	3134      	adds	r1, #52	@ 0x34
 8004c50:	e7a4      	b.n	8004b9c <vTaskSwitchContext+0x34>
 8004c52:	4a2a      	ldr	r2, [pc, #168]	@ (8004cfc <vTaskSwitchContext+0x194>)
 8004c54:	68d1      	ldr	r1, [r2, #12]
 8004c56:	f3ef 8010 	mrs	r0, PRIMASK
 8004c5a:	4b29      	ldr	r3, [pc, #164]	@ (8004d00 <vTaskSwitchContext+0x198>)
 8004c5c:	0200      	lsls	r0, r0, #8
 8004c5e:	681b      	ldr	r3, [r3, #0]
 8004c60:	0c1b      	lsrs	r3, r3, #16
 8004c62:	041b      	lsls	r3, r3, #16
 8004c64:	430b      	orrs	r3, r1
 8004c66:	4303      	orrs	r3, r0
 8004c68:	4826      	ldr	r0, [pc, #152]	@ (8004d04 <vTaskSwitchContext+0x19c>)
 8004c6a:	6003      	str	r3, [r0, #0]
 8004c6c:	2900      	cmp	r1, #0
 8004c6e:	d104      	bne.n	8004c7a <vTaskSwitchContext+0x112>
 8004c70:	20ff      	movs	r0, #255	@ 0xff
 8004c72:	0200      	lsls	r0, r0, #8
 8004c74:	f7fd fd98 	bl	80027a8 <rtos_ready_failure>
 8004c78:	3501      	adds	r5, #1
 8004c7a:	0849      	lsrs	r1, r1, #1
 8004c7c:	d1fc      	bne.n	8004c78 <vTaskSwitchContext+0x110>
 8004c7e:	2314      	movs	r3, #20
 8004c80:	436b      	muls	r3, r5
 8004c82:	4921      	ldr	r1, [pc, #132]	@ (8004d08 <vTaskSwitchContext+0x1a0>)
 8004c84:	18c8      	adds	r0, r1, r3
 8004c86:	6886      	ldr	r6, [r0, #8]
 8004c88:	2e00      	cmp	r6, #0
 8004c8a:	d101      	bne.n	8004c90 <vTaskSwitchContext+0x128>
 8004c8c:	f7fd fe00 	bl	8002890 <rtos_assert>
 8004c90:	68c6      	ldr	r6, [r0, #12]
 8004c92:	18cb      	adds	r3, r1, r3
 8004c94:	6876      	ldr	r6, [r6, #4]
 8004c96:	3310      	adds	r3, #16
 8004c98:	60c6      	str	r6, [r0, #12]
 8004c9a:	429e      	cmp	r6, r3
 8004c9c:	d101      	bne.n	8004ca2 <vTaskSwitchContext+0x13a>
 8004c9e:	6943      	ldr	r3, [r0, #20]
 8004ca0:	60c3      	str	r3, [r0, #12]
 8004ca2:	2014      	movs	r0, #20
 8004ca4:	4345      	muls	r5, r0
 8004ca6:	194d      	adds	r5, r1, r5
 8004ca8:	68eb      	ldr	r3, [r5, #12]
 8004caa:	3108      	adds	r1, #8
 8004cac:	68db      	ldr	r3, [r3, #12]
 8004cae:	6163      	str	r3, [r4, #20]
 8004cb0:	6963      	ldr	r3, [r4, #20]
 8004cb2:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8004cb4:	3301      	adds	r3, #1
 8004cb6:	2b04      	cmp	r3, #4
 8004cb8:	d904      	bls.n	8004cc4 <vTaskSwitchContext+0x15c>
 8004cba:	6960      	ldr	r0, [r4, #20]
 8004cbc:	f7fd fe0c 	bl	80028d8 <rtos_trace_in>
 8004cc0:	6963      	ldr	r3, [r4, #20]
 8004cc2:	e75a      	b.n	8004b7a <vTaskSwitchContext+0x12>
 8004cc4:	0005      	movs	r5, r0
 8004cc6:	435d      	muls	r5, r3
 8004cc8:	586d      	ldr	r5, [r5, r1]
 8004cca:	2d00      	cmp	r5, #0
 8004ccc:	d005      	beq.n	8004cda <vTaskSwitchContext+0x172>
 8004cce:	6961      	ldr	r1, [r4, #20]
 8004cd0:	68d3      	ldr	r3, [r2, #12]
 8004cd2:	6ac8      	ldr	r0, [r1, #44]	@ 0x2c
 8004cd4:	0200      	lsls	r0, r0, #8
 8004cd6:	4318      	orrs	r0, r3
 8004cd8:	e7cc      	b.n	8004c74 <vTaskSwitchContext+0x10c>
 8004cda:	3301      	adds	r3, #1
 8004cdc:	e7eb      	b.n	8004cb6 <vTaskSwitchContext+0x14e>
 8004cde:	46c0      	nop			@ (mov r8, r8)
 8004ce0:	200000e0 	.word	0x200000e0
 8004ce4:	20000260 	.word	0x20000260
 8004ce8:	08007e7d 	.word	0x08007e7d
 8004cec:	20000000 	.word	0x20000000
 8004cf0:	200003e0 	.word	0x200003e0
 8004cf4:	a5a5a5a5 	.word	0xa5a5a5a5
 8004cf8:	08007e81 	.word	0x08007e81
 8004cfc:	20000160 	.word	0x20000160
 8004d00:	e000ed20 	.word	0xe000ed20
 8004d04:	20002bc4 	.word	0x20002bc4
 8004d08:	200001e0 	.word	0x200001e0

08004d0c <__aeabi_cfrcmple>:
 8004d0c:	4684      	mov	ip, r0
 8004d0e:	0008      	movs	r0, r1
 8004d10:	4661      	mov	r1, ip
 8004d12:	e7ff      	b.n	8004d14 <__aeabi_cfcmpeq>

08004d14 <__aeabi_cfcmpeq>:
 8004d14:	b51f      	push	{r0, r1, r2, r3, r4, lr}
 8004d16:	f001 fe6b 	bl	80069f0 <__lesf2>
 8004d1a:	2800      	cmp	r0, #0
 8004d1c:	d401      	bmi.n	8004d22 <__aeabi_cfcmpeq+0xe>
 8004d1e:	2100      	movs	r1, #0
 8004d20:	42c8      	cmn	r0, r1
 8004d22:	bd1f      	pop	{r0, r1, r2, r3, r4, pc}

08004d24 <__aeabi_fcmpeq>:
 8004d24:	b510      	push	{r4, lr}
 8004d26:	f001 fdf1 	bl	800690c <__eqsf2>
 8004d2a:	4240      	negs	r0, r0
 8004d2c:	3001      	adds	r0, #1
 8004d2e:	bd10      	pop	{r4, pc}

08004d30 <__aeabi_fcmplt>:
 8004d30:	b510      	push	{r4, lr}
 8004d32:	f001 fe5d 	bl	80069f0 <__lesf2>
 8004d36:	2800      	cmp	r0, #0
 8004d38:	db01      	blt.n	8004d3e <__aeabi_fcmplt+0xe>
 8004d3a:	2000      	movs	r0, #0
 8004d3c:	bd10      	pop	{r4, pc}
 8004d3e:	2001      	movs	r0, #1
 8004d40:	bd10      	pop	{r4, pc}
 8004d42:	46c0      	nop			@ (mov r8, r8)

08004d44 <__aeabi_fcmple>:
 8004d44:	b510      	push	{r4, lr}
 8004d46:	f001 fe53 	bl	80069f0 <__lesf2>
 8004d4a:	2800      	cmp	r0, #0
 8004d4c:	dd01      	ble.n	8004d52 <__aeabi_fcmple+0xe>
 8004d4e:	2000      	movs	r0, #0
 8004d50:	bd10      	pop	{r4, pc}
 8004d52:	2001      	movs	r0, #1
 8004d54:	bd10      	pop	{r4, pc}
 8004d56:	46c0      	nop			@ (mov r8, r8)

08004d58 <__aeabi_fcmpgt>:
 8004d58:	b510      	push	{r4, lr}
 8004d5a:	f001 fdff 	bl	800695c <__gesf2>
 8004d5e:	2800      	cmp	r0, #0
 8004d60:	dc01      	bgt.n	8004d66 <__aeabi_fcmpgt+0xe>
 8004d62:	2000      	movs	r0, #0
 8004d64:	bd10      	pop	{r4, pc}
 8004d66:	2001      	movs	r0, #1
 8004d68:	bd10      	pop	{r4, pc}
 8004d6a:	46c0      	nop			@ (mov r8, r8)

08004d6c <__aeabi_fcmpge>:
 8004d6c:	b510      	push	{r4, lr}
 8004d6e:	f001 fdf5 	bl	800695c <__gesf2>
 8004d72:	2800      	cmp	r0, #0
 8004d74:	da01      	bge.n	8004d7a <__aeabi_fcmpge+0xe>
 8004d76:	2000      	movs	r0, #0
 8004d78:	bd10      	pop	{r4, pc}
 8004d7a:	2001      	movs	r0, #1
 8004d7c:	bd10      	pop	{r4, pc}
 8004d7e:	46c0      	nop			@ (mov r8, r8)

08004d80 <__clzsi2>:
 8004d80:	211c      	movs	r1, #28
 8004d82:	2301      	movs	r3, #1
 8004d84:	041b      	lsls	r3, r3, #16
 8004d86:	4298      	cmp	r0, r3
 8004d88:	d301      	bcc.n	8004d8e <__clzsi2+0xe>
 8004d8a:	0c00      	lsrs	r0, r0, #16
 8004d8c:	3910      	subs	r1, #16
 8004d8e:	0a1b      	lsrs	r3, r3, #8
 8004d90:	4298      	cmp	r0, r3
 8004d92:	d301      	bcc.n	8004d98 <__clzsi2+0x18>
 8004d94:	0a00      	lsrs	r0, r0, #8
 8004d96:	3908      	subs	r1, #8
 8004d98:	091b      	lsrs	r3, r3, #4
 8004d9a:	4298      	cmp	r0, r3
 8004d9c:	d301      	bcc.n	8004da2 <__clzsi2+0x22>
 8004d9e:	0900      	lsrs	r0, r0, #4
 8004da0:	3904      	subs	r1, #4
 8004da2:	a202      	add	r2, pc, #8	@ (adr r2, 8004dac <__clzsi2+0x2c>)
 8004da4:	5c10      	ldrb	r0, [r2, r0]
 8004da6:	1840      	adds	r0, r0, r1
 8004da8:	4770      	bx	lr
 8004daa:	46c0      	nop			@ (mov r8, r8)
 8004dac:	02020304 	.word	0x02020304
 8004db0:	01010101 	.word	0x01010101
	...

08004dbc <__udivsi3>:
 8004dbc:	2200      	movs	r2, #0
 8004dbe:	0843      	lsrs	r3, r0, #1
 8004dc0:	428b      	cmp	r3, r1
 8004dc2:	d374      	bcc.n	8004eae <__udivsi3+0xf2>
 8004dc4:	0903      	lsrs	r3, r0, #4
 8004dc6:	428b      	cmp	r3, r1
 8004dc8:	d35f      	bcc.n	8004e8a <__udivsi3+0xce>
 8004dca:	0a03      	lsrs	r3, r0, #8
 8004dcc:	428b      	cmp	r3, r1
 8004dce:	d344      	bcc.n	8004e5a <__udivsi3+0x9e>
 8004dd0:	0b03      	lsrs	r3, r0, #12
 8004dd2:	428b      	cmp	r3, r1
 8004dd4:	d328      	bcc.n	8004e28 <__udivsi3+0x6c>
 8004dd6:	0c03      	lsrs	r3, r0, #16
 8004dd8:	428b      	cmp	r3, r1
 8004dda:	d30d      	bcc.n	8004df8 <__udivsi3+0x3c>
 8004ddc:	22ff      	movs	r2, #255	@ 0xff
 8004dde:	0209      	lsls	r1, r1, #8
 8004de0:	ba12      	rev	r2, r2
 8004de2:	0c03      	lsrs	r3, r0, #16
 8004de4:	428b      	cmp	r3, r1
 8004de6:	d302      	bcc.n	8004dee <__udivsi3+0x32>
 8004de8:	1212      	asrs	r2, r2, #8
 8004dea:	0209      	lsls	r1, r1, #8
 8004dec:	d065      	beq.n	8004eba <__udivsi3+0xfe>
 8004dee:	0b03      	lsrs	r3, r0, #12
 8004df0:	428b      	cmp	r3, r1
 8004df2:	d319      	bcc.n	8004e28 <__udivsi3+0x6c>
 8004df4:	e000      	b.n	8004df8 <__udivsi3+0x3c>
 8004df6:	0a09      	lsrs	r1, r1, #8
 8004df8:	0bc3      	lsrs	r3, r0, #15
 8004dfa:	428b      	cmp	r3, r1
 8004dfc:	d301      	bcc.n	8004e02 <__udivsi3+0x46>
 8004dfe:	03cb      	lsls	r3, r1, #15
 8004e00:	1ac0      	subs	r0, r0, r3
 8004e02:	4152      	adcs	r2, r2
 8004e04:	0b83      	lsrs	r3, r0, #14
 8004e06:	428b      	cmp	r3, r1
 8004e08:	d301      	bcc.n	8004e0e <__udivsi3+0x52>
 8004e0a:	038b      	lsls	r3, r1, #14
 8004e0c:	1ac0      	subs	r0, r0, r3
 8004e0e:	4152      	adcs	r2, r2
 8004e10:	0b43      	lsrs	r3, r0, #13
 8004e12:	428b      	cmp	r3, r1
 8004e14:	d301      	bcc.n	8004e1a <__udivsi3+0x5e>
 8004e16:	034b      	lsls	r3, r1, #13
 8004e18:	1ac0      	subs	r0, r0, r3
 8004e1a:	4152      	adcs	r2, r2
 8004e1c:	0b03      	lsrs	r3, r0, #12
 8004e1e:	428b      	cmp	r3, r1
 8004e20:	d301      	bcc.n	8004e26 <__udivsi3+0x6a>
 8004e22:	030b      	lsls	r3, r1, #12
 8004e24:	1ac0      	subs	r0, r0, r3
 8004e26:	4152      	adcs	r2, r2
 8004e28:	0ac3      	lsrs	r3, r0, #11
 8004e2a:	428b      	cmp	r3, r1
 8004e2c:	d301      	bcc.n	8004e32 <__udivsi3+0x76>
 8004e2e:	02cb      	lsls	r3, r1, #11
 8004e30:	1ac0      	subs	r0, r0, r3
 8004e32:	4152      	adcs	r2, r2
 8004e34:	0a83      	lsrs	r3, r0, #10
 8004e36:	428b      	cmp	r3, r1
 8004e38:	d301      	bcc.n	8004e3e <__udivsi3+0x82>
 8004e3a:	028b      	lsls	r3, r1, #10
 8004e3c:	1ac0      	subs	r0, r0, r3
 8004e3e:	4152      	adcs	r2, r2
 8004e40:	0a43      	lsrs	r3, r0, #9
 8004e42:	428b      	cmp	r3, r1
 8004e44:	d301      	bcc.n	8004e4a <__udivsi3+0x8e>
 8004e46:	024b      	lsls	r3, r1, #9
 8004e48:	1ac0      	subs	r0, r0, r3
 8004e4a:	4152      	adcs	r2, r2
 8004e4c:	0a03      	lsrs	r3, r0, #8
 8004e4e:	428b      	cmp	r3, r1
 8004e50:	d301      	bcc.n	8004e56 <__udivsi3+0x9a>
 8004e52:	020b      	lsls	r3, r1, #8
 8004e54:	1ac0      	subs	r0, r0, r3
 8004e56:	4152      	adcs	r2, r2
 8004e58:	d2cd      	bcs.n	8004df6 <__udivsi3+0x3a>
 8004e5a:	09c3      	lsrs	r3, r0, #7
 8004e5c:	428b      	cmp	r3, r1
 8004e5e:	d301      	bcc.n	8004e64 <__udivsi3+0xa8>
 8004e60:	01cb      	lsls	r3, r1, #7
 8004e62:	1ac0      	subs	r0, r0, r3
 8004e64:	4152      	adcs	r2, r2
 8004e66:	0983      	lsrs	r3, r0, #6
 8004e68:	428b      	cmp	r3, r1
 8004e6a:	d301      	bcc.n	8004e70 <__udivsi3+0xb4>
 8004e6c:	018b      	lsls	r3, r1, #6
 8004e6e:	1ac0      	subs	r0, r0, r3
 8004e70:	4152      	adcs	r2, r2
 8004e72:	0943      	lsrs	r3, r0, #5
 8004e74:	428b      	cmp	r3, r1
 8004e76:	d301      	bcc.n	8004e7c <__udivsi3+0xc0>
 8004e78:	014b      	lsls	r3, r1, #5
 8004e7a:	1ac0      	subs	r0, r0, r3
 8004e7c:	4152      	adcs	r2, r2
 8004e7e:	0903      	lsrs	r3, r0, #4
 8004e80:	428b      	cmp	r3, r1
 8004e82:	d301      	bcc.n	8004e88 <__udivsi3+0xcc>
 8004e84:	010b      	lsls	r3, r1, #4
 8004e86:	1ac0      	subs	r0, r0, r3
 8004e88:	4152      	adcs	r2, r2
 8004e8a:	08c3      	lsrs	r3, r0, #3
 8004e8c:	428b      	cmp	r3, r1
 8004e8e:	d301      	bcc.n	8004e94 <__udivsi3+0xd8>
 8004e90:	00cb      	lsls	r3, r1, #3
 8004e92:	1ac0      	subs	r0, r0, r3
 8004e94:	4152      	adcs	r2, r2
 8004e96:	0883      	lsrs	r3, r0, #2
 8004e98:	428b      	cmp	r3, r1
 8004e9a:	d301      	bcc.n	8004ea0 <__udivsi3+0xe4>
 8004e9c:	008b      	lsls	r3, r1, #2
 8004e9e:	1ac0      	subs	r0, r0, r3
 8004ea0:	4152      	adcs	r2, r2
 8004ea2:	0843      	lsrs	r3, r0, #1
 8004ea4:	428b      	cmp	r3, r1
 8004ea6:	d301      	bcc.n	8004eac <__udivsi3+0xf0>
 8004ea8:	004b      	lsls	r3, r1, #1
 8004eaa:	1ac0      	subs	r0, r0, r3
 8004eac:	4152      	adcs	r2, r2
 8004eae:	1a41      	subs	r1, r0, r1
 8004eb0:	d200      	bcs.n	8004eb4 <__udivsi3+0xf8>
 8004eb2:	4601      	mov	r1, r0
 8004eb4:	4152      	adcs	r2, r2
 8004eb6:	4610      	mov	r0, r2
 8004eb8:	4770      	bx	lr
 8004eba:	e7ff      	b.n	8004ebc <__udivsi3+0x100>
 8004ebc:	b501      	push	{r0, lr}
 8004ebe:	2000      	movs	r0, #0
 8004ec0:	f7fe f8ae 	bl	8003020 <__aeabi_idiv0>
 8004ec4:	bd02      	pop	{r1, pc}
 8004ec6:	46c0      	nop			@ (mov r8, r8)

08004ec8 <__aeabi_uidivmod>:
 8004ec8:	2900      	cmp	r1, #0
 8004eca:	d0f7      	beq.n	8004ebc <__udivsi3+0x100>
 8004ecc:	e776      	b.n	8004dbc <__udivsi3>
 8004ece:	4770      	bx	lr

08004ed0 <__aeabi_uldivmod>:
 8004ed0:	2b00      	cmp	r3, #0
 8004ed2:	d111      	bne.n	8004ef8 <__aeabi_uldivmod+0x28>
 8004ed4:	2a00      	cmp	r2, #0
 8004ed6:	d10f      	bne.n	8004ef8 <__aeabi_uldivmod+0x28>
 8004ed8:	2900      	cmp	r1, #0
 8004eda:	d100      	bne.n	8004ede <__aeabi_uldivmod+0xe>
 8004edc:	2800      	cmp	r0, #0
 8004ede:	d002      	beq.n	8004ee6 <__aeabi_uldivmod+0x16>
 8004ee0:	2100      	movs	r1, #0
 8004ee2:	43c9      	mvns	r1, r1
 8004ee4:	0008      	movs	r0, r1
 8004ee6:	b407      	push	{r0, r1, r2}
 8004ee8:	4802      	ldr	r0, [pc, #8]	@ (8004ef4 <__aeabi_uldivmod+0x24>)
 8004eea:	a102      	add	r1, pc, #8	@ (adr r1, 8004ef4 <__aeabi_uldivmod+0x24>)
 8004eec:	1840      	adds	r0, r0, r1
 8004eee:	9002      	str	r0, [sp, #8]
 8004ef0:	bd03      	pop	{r0, r1, pc}
 8004ef2:	46c0      	nop			@ (mov r8, r8)
 8004ef4:	ffffe13d 	.word	0xffffe13d
 8004ef8:	b403      	push	{r0, r1}
 8004efa:	4668      	mov	r0, sp
 8004efc:	b501      	push	{r0, lr}
 8004efe:	9802      	ldr	r0, [sp, #8]
 8004f00:	f002 f954 	bl	80071ac <__udivmoddi4>
 8004f04:	9b01      	ldr	r3, [sp, #4]
 8004f06:	469e      	mov	lr, r3
 8004f08:	b002      	add	sp, #8
 8004f0a:	bc0c      	pop	{r2, r3}
 8004f0c:	4770      	bx	lr
 8004f0e:	46c0      	nop			@ (mov r8, r8)

08004f10 <__clzdi2>:
 8004f10:	b510      	push	{r4, lr}
 8004f12:	2900      	cmp	r1, #0
 8004f14:	d103      	bne.n	8004f1e <__clzdi2+0xe>
 8004f16:	f7ff ff33 	bl	8004d80 <__clzsi2>
 8004f1a:	3020      	adds	r0, #32
 8004f1c:	e002      	b.n	8004f24 <__clzdi2+0x14>
 8004f1e:	0008      	movs	r0, r1
 8004f20:	f7ff ff2e 	bl	8004d80 <__clzsi2>
 8004f24:	bd10      	pop	{r4, pc}
 8004f26:	46c0      	nop			@ (mov r8, r8)

08004f28 <strcmp>:
 8004f28:	7802      	ldrb	r2, [r0, #0]
 8004f2a:	780b      	ldrb	r3, [r1, #0]
 8004f2c:	2a00      	cmp	r2, #0
 8004f2e:	d003      	beq.n	8004f38 <strcmp+0x10>
 8004f30:	3001      	adds	r0, #1
 8004f32:	3101      	adds	r1, #1
 8004f34:	429a      	cmp	r2, r3
 8004f36:	d0f7      	beq.n	8004f28 <strcmp>
 8004f38:	1ad0      	subs	r0, r2, r3
 8004f3a:	4770      	bx	lr

08004f3c <strlen>:
 8004f3c:	2300      	movs	r3, #0
 8004f3e:	5cc2      	ldrb	r2, [r0, r3]
 8004f40:	3301      	adds	r3, #1
 8004f42:	2a00      	cmp	r2, #0
 8004f44:	d1fb      	bne.n	8004f3e <strlen+0x2>
 8004f46:	1e58      	subs	r0, r3, #1
 8004f48:	4770      	bx	lr
	...

08004f4c <deregister_tm_clones>:
 8004f4c:	4804      	ldr	r0, [pc, #16]	@ (8004f60 <deregister_tm_clones+0x14>)
 8004f4e:	4b05      	ldr	r3, [pc, #20]	@ (8004f64 <deregister_tm_clones+0x18>)
 8004f50:	b510      	push	{r4, lr}
 8004f52:	4283      	cmp	r3, r0
 8004f54:	d003      	beq.n	8004f5e <deregister_tm_clones+0x12>
 8004f56:	4b04      	ldr	r3, [pc, #16]	@ (8004f68 <deregister_tm_clones+0x1c>)
 8004f58:	2b00      	cmp	r3, #0
 8004f5a:	d000      	beq.n	8004f5e <deregister_tm_clones+0x12>
 8004f5c:	4798      	blx	r3
 8004f5e:	bd10      	pop	{r4, pc}
 8004f60:	20000060 	.word	0x20000060
 8004f64:	20000060 	.word	0x20000060
 8004f68:	00000000 	.word	0x00000000

08004f6c <register_tm_clones>:
 8004f6c:	4806      	ldr	r0, [pc, #24]	@ (8004f88 <register_tm_clones+0x1c>)
 8004f6e:	4907      	ldr	r1, [pc, #28]	@ (8004f8c <register_tm_clones+0x20>)
 8004f70:	1a09      	subs	r1, r1, r0
 8004f72:	108b      	asrs	r3, r1, #2
 8004f74:	0fc9      	lsrs	r1, r1, #31
 8004f76:	18c9      	adds	r1, r1, r3
 8004f78:	b510      	push	{r4, lr}
 8004f7a:	1049      	asrs	r1, r1, #1
 8004f7c:	d003      	beq.n	8004f86 <register_tm_clones+0x1a>
 8004f7e:	4b04      	ldr	r3, [pc, #16]	@ (8004f90 <register_tm_clones+0x24>)
 8004f80:	2b00      	cmp	r3, #0
 8004f82:	d000      	beq.n	8004f86 <register_tm_clones+0x1a>
 8004f84:	4798      	blx	r3
 8004f86:	bd10      	pop	{r4, pc}
 8004f88:	20000060 	.word	0x20000060
 8004f8c:	20000060 	.word	0x20000060
 8004f90:	00000000 	.word	0x00000000

08004f94 <__do_global_dtors_aux>:
 8004f94:	b510      	push	{r4, lr}
 8004f96:	4c07      	ldr	r4, [pc, #28]	@ (8004fb4 <__do_global_dtors_aux+0x20>)
 8004f98:	7823      	ldrb	r3, [r4, #0]
 8004f9a:	2b00      	cmp	r3, #0
 8004f9c:	d109      	bne.n	8004fb2 <__do_global_dtors_aux+0x1e>
 8004f9e:	f7ff ffd5 	bl	8004f4c <deregister_tm_clones>
 8004fa2:	4b05      	ldr	r3, [pc, #20]	@ (8004fb8 <__do_global_dtors_aux+0x24>)
 8004fa4:	2b00      	cmp	r3, #0
 8004fa6:	d002      	beq.n	8004fae <__do_global_dtors_aux+0x1a>
 8004fa8:	4804      	ldr	r0, [pc, #16]	@ (8004fbc <__do_global_dtors_aux+0x28>)
 8004faa:	e000      	b.n	8004fae <__do_global_dtors_aux+0x1a>
 8004fac:	bf00      	nop
 8004fae:	2301      	movs	r3, #1
 8004fb0:	7023      	strb	r3, [r4, #0]
 8004fb2:	bd10      	pop	{r4, pc}
 8004fb4:	20002ba8 	.word	0x20002ba8
 8004fb8:	00000000 	.word	0x00000000
 8004fbc:	080074b8 	.word	0x080074b8

08004fc0 <frame_dummy>:
 8004fc0:	4b05      	ldr	r3, [pc, #20]	@ (8004fd8 <frame_dummy+0x18>)
 8004fc2:	b510      	push	{r4, lr}
 8004fc4:	2b00      	cmp	r3, #0
 8004fc6:	d003      	beq.n	8004fd0 <frame_dummy+0x10>
 8004fc8:	4904      	ldr	r1, [pc, #16]	@ (8004fdc <frame_dummy+0x1c>)
 8004fca:	4805      	ldr	r0, [pc, #20]	@ (8004fe0 <frame_dummy+0x20>)
 8004fcc:	e000      	b.n	8004fd0 <frame_dummy+0x10>
 8004fce:	bf00      	nop
 8004fd0:	f7ff ffcc 	bl	8004f6c <register_tm_clones>
 8004fd4:	bd10      	pop	{r4, pc}
 8004fd6:	46c0      	nop			@ (mov r8, r8)
 8004fd8:	00000000 	.word	0x00000000
 8004fdc:	20002bac 	.word	0x20002bac
 8004fe0:	080074b8 	.word	0x080074b8

08004fe4 <main>:
 8004fe4:	b5f0      	push	{r4, r5, r6, r7, lr}
 8004fe6:	b09f      	sub	sp, #124	@ 0x7c
 8004fe8:	f3ef 8208 	mrs	r2, MSP
 8004fec:	4be0      	ldr	r3, [pc, #896]	@ (8005370 <main+0x38c>)
 8004fee:	48e1      	ldr	r0, [pc, #900]	@ (8005374 <main+0x390>)
 8004ff0:	0019      	movs	r1, r3
 8004ff2:	3140      	adds	r1, #64	@ 0x40
 8004ff4:	4291      	cmp	r1, r2
 8004ff6:	d30d      	bcc.n	8005014 <main+0x30>
 8004ff8:	2680      	movs	r6, #128	@ 0x80
 8004ffa:	4ddf      	ldr	r5, [pc, #892]	@ (8005378 <main+0x394>)
 8004ffc:	0076      	lsls	r6, r6, #1
 8004ffe:	682b      	ldr	r3, [r5, #0]
 8005000:	2003      	movs	r0, #3
 8005002:	4333      	orrs	r3, r6
 8005004:	602b      	str	r3, [r5, #0]
 8005006:	f7fb fe6b 	bl	8000ce0 <HAL_InitTick>
 800500a:	2800      	cmp	r0, #0
 800500c:	d004      	beq.n	8005018 <main+0x34>
 800500e:	b672      	cpsid	i
 8005010:	46c0      	nop			@ (mov r8, r8)
 8005012:	e7fd      	b.n	8005010 <main+0x2c>
 8005014:	c301      	stmia	r3!, {r0}
 8005016:	e7eb      	b.n	8004ff0 <main+0xc>
 8005018:	2338      	movs	r3, #56	@ 0x38
 800501a:	4cd8      	ldr	r4, [pc, #864]	@ (800537c <main+0x398>)
 800501c:	49d8      	ldr	r1, [pc, #864]	@ (8005380 <main+0x39c>)
 800501e:	68a2      	ldr	r2, [r4, #8]
 8005020:	421a      	tst	r2, r3
 8005022:	d100      	bne.n	8005026 <main+0x42>
 8005024:	e12c      	b.n	8005280 <main+0x29c>
 8005026:	6823      	ldr	r3, [r4, #0]
 8005028:	4ad6      	ldr	r2, [pc, #856]	@ (8005384 <main+0x3a0>)
 800502a:	400b      	ands	r3, r1
 800502c:	2180      	movs	r1, #128	@ 0x80
 800502e:	6023      	str	r3, [r4, #0]
 8005030:	6823      	ldr	r3, [r4, #0]
 8005032:	00c9      	lsls	r1, r1, #3
 8005034:	431e      	orrs	r6, r3
 8005036:	6026      	str	r6, [r4, #0]
 8005038:	68d0      	ldr	r0, [r2, #12]
 800503a:	6823      	ldr	r3, [r4, #0]
 800503c:	420b      	tst	r3, r1
 800503e:	d100      	bne.n	8005042 <main+0x5e>
 8005040:	e138      	b.n	80052b4 <main+0x2d0>
 8005042:	6862      	ldr	r2, [r4, #4]
 8005044:	4bd0      	ldr	r3, [pc, #832]	@ (8005388 <main+0x3a4>)
 8005046:	401a      	ands	r2, r3
 8005048:	2380      	movs	r3, #128	@ 0x80
 800504a:	01db      	lsls	r3, r3, #7
 800504c:	4313      	orrs	r3, r2
 800504e:	6063      	str	r3, [r4, #4]
 8005050:	2207      	movs	r2, #7
 8005052:	682b      	ldr	r3, [r5, #0]
 8005054:	4213      	tst	r3, r2
 8005056:	d100      	bne.n	800505a <main+0x76>
 8005058:	e132      	b.n	80052c0 <main+0x2dc>
 800505a:	68a2      	ldr	r2, [r4, #8]
 800505c:	4bcb      	ldr	r3, [pc, #812]	@ (800538c <main+0x3a8>)
 800505e:	401a      	ands	r2, r3
 8005060:	23b0      	movs	r3, #176	@ 0xb0
 8005062:	011b      	lsls	r3, r3, #4
 8005064:	4313      	orrs	r3, r2
 8005066:	60a3      	str	r3, [r4, #8]
 8005068:	68a3      	ldr	r3, [r4, #8]
 800506a:	4ac9      	ldr	r2, [pc, #804]	@ (8005390 <main+0x3ac>)
 800506c:	4013      	ands	r3, r2
 800506e:	60a3      	str	r3, [r4, #8]
 8005070:	6823      	ldr	r3, [r4, #0]
 8005072:	055b      	lsls	r3, r3, #21
 8005074:	d400      	bmi.n	8005078 <main+0x94>
 8005076:	e11a      	b.n	80052ae <main+0x2ca>
 8005078:	2207      	movs	r2, #7
 800507a:	2138      	movs	r1, #56	@ 0x38
 800507c:	68a3      	ldr	r3, [r4, #8]
 800507e:	4ec5      	ldr	r6, [pc, #788]	@ (8005394 <main+0x3b0>)
 8005080:	4393      	bics	r3, r2
 8005082:	60a3      	str	r3, [r4, #8]
 8005084:	4bbf      	ldr	r3, [pc, #764]	@ (8005384 <main+0x3a0>)
 8005086:	68d8      	ldr	r0, [r3, #12]
 8005088:	68a2      	ldr	r2, [r4, #8]
 800508a:	0017      	movs	r7, r2
 800508c:	400f      	ands	r7, r1
 800508e:	9704      	str	r7, [sp, #16]
 8005090:	420a      	tst	r2, r1
 8005092:	d000      	beq.n	8005096 <main+0xb2>
 8005094:	e126      	b.n	80052e4 <main+0x300>
 8005096:	2206      	movs	r2, #6
 8005098:	6829      	ldr	r1, [r5, #0]
 800509a:	4211      	tst	r1, r2
 800509c:	d000      	beq.n	80050a0 <main+0xbc>
 800509e:	e127      	b.n	80052f0 <main+0x30c>
 80050a0:	68a3      	ldr	r3, [r4, #8]
 80050a2:	4abd      	ldr	r2, [pc, #756]	@ (8005398 <main+0x3b4>)
 80050a4:	4013      	ands	r3, r2
 80050a6:	60a3      	str	r3, [r4, #8]
 80050a8:	f7fb ff5e 	bl	8000f68 <HAL_RCC_GetSysClockFreq>
 80050ac:	68a3      	ldr	r3, [r4, #8]
 80050ae:	4abb      	ldr	r2, [pc, #748]	@ (800539c <main+0x3b8>)
 80050b0:	051b      	lsls	r3, r3, #20
 80050b2:	0f1b      	lsrs	r3, r3, #28
 80050b4:	009b      	lsls	r3, r3, #2
 80050b6:	18d2      	adds	r2, r2, r3
 80050b8:	6bd3      	ldr	r3, [r2, #60]	@ 0x3c
 80050ba:	221f      	movs	r2, #31
 80050bc:	4013      	ands	r3, r2
 80050be:	40d8      	lsrs	r0, r3
 80050c0:	49b7      	ldr	r1, [pc, #732]	@ (80053a0 <main+0x3bc>)
 80050c2:	6008      	str	r0, [r1, #0]
 80050c4:	6888      	ldr	r0, [r1, #8]
 80050c6:	f7fb fe0b 	bl	8000ce0 <HAL_InitTick>
 80050ca:	9003      	str	r0, [sp, #12]
 80050cc:	2800      	cmp	r0, #0
 80050ce:	d000      	beq.n	80050d2 <main+0xee>
 80050d0:	e0ed      	b.n	80052ae <main+0x2ca>
 80050d2:	2501      	movs	r5, #1
 80050d4:	2202      	movs	r2, #2
 80050d6:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 80050d8:	2730      	movs	r7, #48	@ 0x30
 80050da:	432b      	orrs	r3, r5
 80050dc:	6363      	str	r3, [r4, #52]	@ 0x34
 80050de:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 80050e0:	4eb0      	ldr	r6, [pc, #704]	@ (80053a4 <main+0x3c0>)
 80050e2:	402b      	ands	r3, r5
 80050e4:	9309      	str	r3, [sp, #36]	@ 0x24
 80050e6:	9b09      	ldr	r3, [sp, #36]	@ 0x24
 80050e8:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 80050ea:	9903      	ldr	r1, [sp, #12]
 80050ec:	4313      	orrs	r3, r2
 80050ee:	6363      	str	r3, [r4, #52]	@ 0x34
 80050f0:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 80050f2:	a81b      	add	r0, sp, #108	@ 0x6c
 80050f4:	4013      	ands	r3, r2
 80050f6:	9308      	str	r3, [sp, #32]
 80050f8:	9b08      	ldr	r3, [sp, #32]
 80050fa:	23a0      	movs	r3, #160	@ 0xa0
 80050fc:	05db      	lsls	r3, r3, #23
 80050fe:	629f      	str	r7, [r3, #40]	@ 0x28
 8005100:	320a      	adds	r2, #10
 8005102:	61b5      	str	r5, [r6, #24]
 8005104:	f002 f9a8 	bl	8007458 <memset>
 8005108:	20a0      	movs	r0, #160	@ 0xa0
 800510a:	a919      	add	r1, sp, #100	@ 0x64
 800510c:	05c0      	lsls	r0, r0, #23
 800510e:	9719      	str	r7, [sp, #100]	@ 0x64
 8005110:	951a      	str	r5, [sp, #104]	@ 0x68
 8005112:	f7fb fe13 	bl	8000d3c <HAL_GPIO_Init>
 8005116:	0030      	movs	r0, r6
 8005118:	a919      	add	r1, sp, #100	@ 0x64
 800511a:	9519      	str	r5, [sp, #100]	@ 0x64
 800511c:	f7fb fe0e 	bl	8000d3c <HAL_GPIO_Init>
 8005120:	20a0      	movs	r0, #160	@ 0xa0
 8005122:	2202      	movs	r2, #2
 8005124:	9b03      	ldr	r3, [sp, #12]
 8005126:	a919      	add	r1, sp, #100	@ 0x64
 8005128:	05c0      	lsls	r0, r0, #23
 800512a:	9219      	str	r2, [sp, #100]	@ 0x64
 800512c:	931a      	str	r3, [sp, #104]	@ 0x68
 800512e:	951b      	str	r5, [sp, #108]	@ 0x6c
 8005130:	f7fb fe04 	bl	8000d3c <HAL_GPIO_Init>
 8005134:	4f9c      	ldr	r7, [pc, #624]	@ (80053a8 <main+0x3c4>)
 8005136:	4a9d      	ldr	r2, [pc, #628]	@ (80053ac <main+0x3c8>)
 8005138:	003b      	movs	r3, r7
 800513a:	c304      	stmia	r3!, {r2}
 800513c:	4a9c      	ldr	r2, [pc, #624]	@ (80053b0 <main+0x3cc>)
 800513e:	ca43      	ldmia	r2!, {r0, r1, r6}
 8005140:	c343      	stmia	r3!, {r0, r1, r6}
 8005142:	ca43      	ldmia	r2!, {r0, r1, r6}
 8005144:	c343      	stmia	r3!, {r0, r1, r6}
 8005146:	ca43      	ldmia	r2!, {r0, r1, r6}
 8005148:	c343      	stmia	r3!, {r0, r1, r6}
 800514a:	9b03      	ldr	r3, [sp, #12]
 800514c:	62bb      	str	r3, [r7, #40]	@ 0x28
 800514e:	003b      	movs	r3, r7
 8005150:	3388      	adds	r3, #136	@ 0x88
 8005152:	681b      	ldr	r3, [r3, #0]
 8005154:	2b00      	cmp	r3, #0
 8005156:	d122      	bne.n	800519e <main+0x1ba>
 8005158:	003b      	movs	r3, r7
 800515a:	9a03      	ldr	r2, [sp, #12]
 800515c:	3384      	adds	r3, #132	@ 0x84
 800515e:	701a      	strb	r2, [r3, #0]
 8005160:	2280      	movs	r2, #128	@ 0x80
 8005162:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 8005164:	0292      	lsls	r2, r2, #10
 8005166:	432b      	orrs	r3, r5
 8005168:	6363      	str	r3, [r4, #52]	@ 0x34
 800516a:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 800516c:	9903      	ldr	r1, [sp, #12]
 800516e:	402b      	ands	r3, r5
 8005170:	930b      	str	r3, [sp, #44]	@ 0x2c
 8005172:	9b0b      	ldr	r3, [sp, #44]	@ 0x2c
 8005174:	6be3      	ldr	r3, [r4, #60]	@ 0x3c
 8005176:	a81b      	add	r0, sp, #108	@ 0x6c
 8005178:	4313      	orrs	r3, r2
 800517a:	63e3      	str	r3, [r4, #60]	@ 0x3c
 800517c:	6be3      	ldr	r3, [r4, #60]	@ 0x3c
 800517e:	4013      	ands	r3, r2
 8005180:	930a      	str	r3, [sp, #40]	@ 0x28
 8005182:	2208      	movs	r2, #8
 8005184:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
 8005186:	f002 f967 	bl	8007458 <memset>
 800518a:	230c      	movs	r3, #12
 800518c:	20a0      	movs	r0, #160	@ 0xa0
 800518e:	9319      	str	r3, [sp, #100]	@ 0x64
 8005190:	a919      	add	r1, sp, #100	@ 0x64
 8005192:	3b0a      	subs	r3, #10
 8005194:	05c0      	lsls	r0, r0, #23
 8005196:	931a      	str	r3, [sp, #104]	@ 0x68
 8005198:	951d      	str	r5, [sp, #116]	@ 0x74
 800519a:	f7fb fdcf 	bl	8000d3c <HAL_GPIO_Init>
 800519e:	003b      	movs	r3, r7
 80051a0:	2224      	movs	r2, #36	@ 0x24
 80051a2:	2501      	movs	r5, #1
 80051a4:	4981      	ldr	r1, [pc, #516]	@ (80053ac <main+0x3c8>)
 80051a6:	3388      	adds	r3, #136	@ 0x88
 80051a8:	601a      	str	r2, [r3, #0]
 80051aa:	680b      	ldr	r3, [r1, #0]
 80051ac:	43ab      	bics	r3, r5
 80051ae:	600b      	str	r3, [r1, #0]
 80051b0:	680a      	ldr	r2, [r1, #0]
 80051b2:	4b80      	ldr	r3, [pc, #512]	@ (80053b4 <main+0x3d0>)
 80051b4:	401a      	ands	r2, r3
 80051b6:	230c      	movs	r3, #12
 80051b8:	4313      	orrs	r3, r2
 80051ba:	600b      	str	r3, [r1, #0]
 80051bc:	684b      	ldr	r3, [r1, #4]
 80051be:	4a7e      	ldr	r2, [pc, #504]	@ (80053b8 <main+0x3d4>)
 80051c0:	4013      	ands	r3, r2
 80051c2:	604b      	str	r3, [r1, #4]
 80051c4:	688b      	ldr	r3, [r1, #8]
 80051c6:	4a7d      	ldr	r2, [pc, #500]	@ (80053bc <main+0x3d8>)
 80051c8:	4013      	ands	r3, r2
 80051ca:	220f      	movs	r2, #15
 80051cc:	608b      	str	r3, [r1, #8]
 80051ce:	6acb      	ldr	r3, [r1, #44]	@ 0x2c
 80051d0:	4393      	bics	r3, r2
 80051d2:	62cb      	str	r3, [r1, #44]	@ 0x2c
 80051d4:	f7fb feee 	bl	8000fb4 <HAL_RCC_GetPCLK1Freq>
 80051d8:	2800      	cmp	r0, #0
 80051da:	d014      	beq.n	8005206 <main+0x222>
 80051dc:	6a7a      	ldr	r2, [r7, #36]	@ 0x24
 80051de:	4b78      	ldr	r3, [pc, #480]	@ (80053c0 <main+0x3dc>)
 80051e0:	40aa      	lsls	r2, r5
 80051e2:	189b      	adds	r3, r3, r2
 80051e4:	8f99      	ldrh	r1, [r3, #60]	@ 0x3c
 80051e6:	f7ff fde9 	bl	8004dbc <__udivsi3>
 80051ea:	687e      	ldr	r6, [r7, #4]
 80051ec:	0873      	lsrs	r3, r6, #1
 80051ee:	18c0      	adds	r0, r0, r3
 80051f0:	0031      	movs	r1, r6
 80051f2:	f7ff fde3 	bl	8004dbc <__udivsi3>
 80051f6:	0002      	movs	r2, r0
 80051f8:	4b72      	ldr	r3, [pc, #456]	@ (80053c4 <main+0x3e0>)
 80051fa:	3a10      	subs	r2, #16
 80051fc:	429a      	cmp	r2, r3
 80051fe:	d900      	bls.n	8005202 <main+0x21e>
 8005200:	e088      	b.n	8005314 <main+0x330>
 8005202:	496a      	ldr	r1, [pc, #424]	@ (80053ac <main+0x3c8>)
 8005204:	60c8      	str	r0, [r1, #12]
 8005206:	2600      	movs	r6, #0
 8005208:	4d67      	ldr	r5, [pc, #412]	@ (80053a8 <main+0x3c4>)
 800520a:	4b6f      	ldr	r3, [pc, #444]	@ (80053c8 <main+0x3e4>)
 800520c:	676e      	str	r6, [r5, #116]	@ 0x74
 800520e:	66ab      	str	r3, [r5, #104]	@ 0x68
 8005210:	9b03      	ldr	r3, [sp, #12]
 8005212:	67ae      	str	r6, [r5, #120]	@ 0x78
 8005214:	2b01      	cmp	r3, #1
 8005216:	d030      	beq.n	800527a <main+0x296>
 8005218:	4964      	ldr	r1, [pc, #400]	@ (80053ac <main+0x3c8>)
 800521a:	4a6c      	ldr	r2, [pc, #432]	@ (80053cc <main+0x3e8>)
 800521c:	684b      	ldr	r3, [r1, #4]
 800521e:	4013      	ands	r3, r2
 8005220:	222a      	movs	r2, #42	@ 0x2a
 8005222:	604b      	str	r3, [r1, #4]
 8005224:	688b      	ldr	r3, [r1, #8]
 8005226:	4393      	bics	r3, r2
 8005228:	608b      	str	r3, [r1, #8]
 800522a:	680b      	ldr	r3, [r1, #0]
 800522c:	000a      	movs	r2, r1
 800522e:	2101      	movs	r1, #1
 8005230:	430b      	orrs	r3, r1
 8005232:	6013      	str	r3, [r2, #0]
 8005234:	002b      	movs	r3, r5
 8005236:	3390      	adds	r3, #144	@ 0x90
 8005238:	601e      	str	r6, [r3, #0]
 800523a:	4b52      	ldr	r3, [pc, #328]	@ (8005384 <main+0x3a0>)
 800523c:	68db      	ldr	r3, [r3, #12]
 800523e:	9305      	str	r3, [sp, #20]
 8005240:	6813      	ldr	r3, [r2, #0]
 8005242:	071b      	lsls	r3, r3, #28
 8005244:	d568      	bpl.n	8005318 <main+0x334>
 8005246:	2080      	movs	r0, #128	@ 0x80
 8005248:	4a61      	ldr	r2, [pc, #388]	@ (80053d0 <main+0x3ec>)
 800524a:	9905      	ldr	r1, [sp, #20]
 800524c:	0380      	lsls	r0, r0, #14
 800524e:	f7fc f9f1 	bl	8001634 <UART_WaitOnFlagUntilTimeout.constprop.0>
 8005252:	42b0      	cmp	r0, r6
 8005254:	d060      	beq.n	8005318 <main+0x334>
 8005256:	f3ef 8110 	mrs	r1, PRIMASK
 800525a:	2301      	movs	r3, #1
 800525c:	f383 8810 	msr	PRIMASK, r3
 8005260:	2080      	movs	r0, #128	@ 0x80
 8005262:	682a      	ldr	r2, [r5, #0]
 8005264:	6813      	ldr	r3, [r2, #0]
 8005266:	4383      	bics	r3, r0
 8005268:	6013      	str	r3, [r2, #0]
 800526a:	f381 8810 	msr	PRIMASK, r1
 800526e:	002b      	movs	r3, r5
 8005270:	2220      	movs	r2, #32
 8005272:	3388      	adds	r3, #136	@ 0x88
 8005274:	3584      	adds	r5, #132	@ 0x84
 8005276:	601a      	str	r2, [r3, #0]
 8005278:	702e      	strb	r6, [r5, #0]
 800527a:	b672      	cpsid	i
 800527c:	46c0      	nop			@ (mov r8, r8)
 800527e:	e7fd      	b.n	800527c <main+0x298>
 8005280:	6862      	ldr	r2, [r4, #4]
 8005282:	4b41      	ldr	r3, [pc, #260]	@ (8005388 <main+0x3a4>)
 8005284:	401a      	ands	r2, r3
 8005286:	2380      	movs	r3, #128	@ 0x80
 8005288:	01db      	lsls	r3, r3, #7
 800528a:	4313      	orrs	r3, r2
 800528c:	6063      	str	r3, [r4, #4]
 800528e:	6823      	ldr	r3, [r4, #0]
 8005290:	4a50      	ldr	r2, [pc, #320]	@ (80053d4 <main+0x3f0>)
 8005292:	400b      	ands	r3, r1
 8005294:	6023      	str	r3, [r4, #0]
 8005296:	6823      	ldr	r3, [r4, #0]
 8005298:	4941      	ldr	r1, [pc, #260]	@ (80053a0 <main+0x3bc>)
 800529a:	049b      	lsls	r3, r3, #18
 800529c:	0f5b      	lsrs	r3, r3, #29
 800529e:	40da      	lsrs	r2, r3
 80052a0:	6888      	ldr	r0, [r1, #8]
 80052a2:	600a      	str	r2, [r1, #0]
 80052a4:	f7fb fd1c 	bl	8000ce0 <HAL_InitTick>
 80052a8:	2800      	cmp	r0, #0
 80052aa:	d100      	bne.n	80052ae <main+0x2ca>
 80052ac:	e6d0      	b.n	8005050 <main+0x6c>
 80052ae:	b672      	cpsid	i
 80052b0:	46c0      	nop			@ (mov r8, r8)
 80052b2:	e7fd      	b.n	80052b0 <main+0x2cc>
 80052b4:	68d3      	ldr	r3, [r2, #12]
 80052b6:	1a1b      	subs	r3, r3, r0
 80052b8:	2b02      	cmp	r3, #2
 80052ba:	d800      	bhi.n	80052be <main+0x2da>
 80052bc:	e6bd      	b.n	800503a <main+0x56>
 80052be:	e7f6      	b.n	80052ae <main+0x2ca>
 80052c0:	2301      	movs	r3, #1
 80052c2:	6829      	ldr	r1, [r5, #0]
 80052c4:	4e33      	ldr	r6, [pc, #204]	@ (8005394 <main+0x3b0>)
 80052c6:	4391      	bics	r1, r2
 80052c8:	430b      	orrs	r3, r1
 80052ca:	492e      	ldr	r1, [pc, #184]	@ (8005384 <main+0x3a0>)
 80052cc:	602b      	str	r3, [r5, #0]
 80052ce:	68c8      	ldr	r0, [r1, #12]
 80052d0:	682b      	ldr	r3, [r5, #0]
 80052d2:	4013      	ands	r3, r2
 80052d4:	2b01      	cmp	r3, #1
 80052d6:	d100      	bne.n	80052da <main+0x2f6>
 80052d8:	e6bf      	b.n	800505a <main+0x76>
 80052da:	68cb      	ldr	r3, [r1, #12]
 80052dc:	1a1b      	subs	r3, r3, r0
 80052de:	42b3      	cmp	r3, r6
 80052e0:	d9f6      	bls.n	80052d0 <main+0x2ec>
 80052e2:	e7e4      	b.n	80052ae <main+0x2ca>
 80052e4:	68da      	ldr	r2, [r3, #12]
 80052e6:	1a12      	subs	r2, r2, r0
 80052e8:	42b2      	cmp	r2, r6
 80052ea:	d800      	bhi.n	80052ee <main+0x30a>
 80052ec:	e6cc      	b.n	8005088 <main+0xa4>
 80052ee:	e7de      	b.n	80052ae <main+0x2ca>
 80052f0:	2107      	movs	r1, #7
 80052f2:	2201      	movs	r2, #1
 80052f4:	6828      	ldr	r0, [r5, #0]
 80052f6:	4e27      	ldr	r6, [pc, #156]	@ (8005394 <main+0x3b0>)
 80052f8:	4388      	bics	r0, r1
 80052fa:	4302      	orrs	r2, r0
 80052fc:	602a      	str	r2, [r5, #0]
 80052fe:	68d8      	ldr	r0, [r3, #12]
 8005300:	682a      	ldr	r2, [r5, #0]
 8005302:	400a      	ands	r2, r1
 8005304:	2a01      	cmp	r2, #1
 8005306:	d100      	bne.n	800530a <main+0x326>
 8005308:	e6ca      	b.n	80050a0 <main+0xbc>
 800530a:	68da      	ldr	r2, [r3, #12]
 800530c:	1a12      	subs	r2, r2, r0
 800530e:	42b2      	cmp	r2, r6
 8005310:	d9f6      	bls.n	8005300 <main+0x31c>
 8005312:	e7cc      	b.n	80052ae <main+0x2ca>
 8005314:	9503      	str	r5, [sp, #12]
 8005316:	e776      	b.n	8005206 <main+0x222>
 8005318:	4d23      	ldr	r5, [pc, #140]	@ (80053a8 <main+0x3c4>)
 800531a:	682b      	ldr	r3, [r5, #0]
 800531c:	681b      	ldr	r3, [r3, #0]
 800531e:	075b      	lsls	r3, r3, #29
 8005320:	d55c      	bpl.n	80053dc <main+0x3f8>
 8005322:	2080      	movs	r0, #128	@ 0x80
 8005324:	4a2a      	ldr	r2, [pc, #168]	@ (80053d0 <main+0x3ec>)
 8005326:	9905      	ldr	r1, [sp, #20]
 8005328:	03c0      	lsls	r0, r0, #15
 800532a:	f7fc f983 	bl	8001634 <UART_WaitOnFlagUntilTimeout.constprop.0>
 800532e:	2800      	cmp	r0, #0
 8005330:	d054      	beq.n	80053dc <main+0x3f8>
 8005332:	f3ef 8010 	mrs	r0, PRIMASK
 8005336:	2201      	movs	r2, #1
 8005338:	f382 8810 	msr	PRIMASK, r2
 800533c:	6829      	ldr	r1, [r5, #0]
 800533e:	4c26      	ldr	r4, [pc, #152]	@ (80053d8 <main+0x3f4>)
 8005340:	680b      	ldr	r3, [r1, #0]
 8005342:	4023      	ands	r3, r4
 8005344:	600b      	str	r3, [r1, #0]
 8005346:	f380 8810 	msr	PRIMASK, r0
 800534a:	f3ef 8010 	mrs	r0, PRIMASK
 800534e:	f382 8810 	msr	PRIMASK, r2
 8005352:	6829      	ldr	r1, [r5, #0]
 8005354:	688b      	ldr	r3, [r1, #8]
 8005356:	4393      	bics	r3, r2
 8005358:	608b      	str	r3, [r1, #8]
 800535a:	f380 8810 	msr	PRIMASK, r0
 800535e:	002b      	movs	r3, r5
 8005360:	321f      	adds	r2, #31
 8005362:	338c      	adds	r3, #140	@ 0x8c
 8005364:	601a      	str	r2, [r3, #0]
 8005366:	2300      	movs	r3, #0
 8005368:	3584      	adds	r5, #132	@ 0x84
 800536a:	702b      	strb	r3, [r5, #0]
 800536c:	e785      	b.n	800527a <main+0x296>
 800536e:	46c0      	nop			@ (mov r8, r8)
 8005370:	20002d00 	.word	0x20002d00
 8005374:	a5a5a5a5 	.word	0xa5a5a5a5
 8005378:	40022000 	.word	0x40022000
 800537c:	40021000 	.word	0x40021000
 8005380:	ffffc7ff 	.word	0xffffc7ff
 8005384:	200000e0 	.word	0x200000e0
 8005388:	ffff80ff 	.word	0xffff80ff
 800538c:	ffff84ff 	.word	0xffff84ff
 8005390:	fffff0ff 	.word	0xfffff0ff
 8005394:	00001388 	.word	0x00001388
 8005398:	ffff8fff 	.word	0xffff8fff
 800539c:	080074d0 	.word	0x080074d0
 80053a0:	20000000 	.word	0x20000000
 80053a4:	50000400 	.word	0x50000400
 80053a8:	20000b48 	.word	0x20000b48
 80053ac:	40004400 	.word	0x40004400
 80053b0:	08007668 	.word	0x08007668
 80053b4:	cfff69f3 	.word	0xcfff69f3
 80053b8:	ffffcfff 	.word	0xffffcfff
 80053bc:	11fff4ff 	.word	0x11fff4ff
 80053c0:	08007650 	.word	0x08007650
 80053c4:	0000ffef 	.word	0x0000ffef
 80053c8:	00010001 	.word	0x00010001
 80053cc:	ffffb7ff 	.word	0xffffb7ff
 80053d0:	01ffffff 	.word	0x01ffffff
 80053d4:	02dc6c00 	.word	0x02dc6c00
 80053d8:	fffffedf 	.word	0xfffffedf
 80053dc:	003a      	movs	r2, r7
 80053de:	2320      	movs	r3, #32
 80053e0:	3288      	adds	r2, #136	@ 0x88
 80053e2:	6013      	str	r3, [r2, #0]
 80053e4:	003a      	movs	r2, r7
 80053e6:	328c      	adds	r2, #140	@ 0x8c
 80053e8:	6013      	str	r3, [r2, #0]
 80053ea:	2200      	movs	r2, #0
 80053ec:	4e5d      	ldr	r6, [pc, #372]	@ (8005564 <main+0x580>)
 80053ee:	003b      	movs	r3, r7
 80053f0:	66fa      	str	r2, [r7, #108]	@ 0x6c
 80053f2:	0030      	movs	r0, r6
 80053f4:	673a      	str	r2, [r7, #112]	@ 0x70
 80053f6:	0017      	movs	r7, r2
 80053f8:	3384      	adds	r3, #132	@ 0x84
 80053fa:	4d5b      	ldr	r5, [pc, #364]	@ (8005568 <main+0x584>)
 80053fc:	701a      	strb	r2, [r3, #0]
 80053fe:	0039      	movs	r1, r7
 8005400:	3030      	adds	r0, #48	@ 0x30
 8005402:	3248      	adds	r2, #72	@ 0x48
 8005404:	62b5      	str	r5, [r6, #40]	@ 0x28
 8005406:	f002 f827 	bl	8007458 <memset>
 800540a:	2380      	movs	r3, #128	@ 0x80
 800540c:	061b      	lsls	r3, r3, #24
 800540e:	62f3      	str	r3, [r6, #44]	@ 0x2c
 8005410:	63b3      	str	r3, [r6, #56]	@ 0x38
 8005412:	2304      	movs	r3, #4
 8005414:	63f3      	str	r3, [r6, #60]	@ 0x3c
 8005416:	3b03      	subs	r3, #3
 8005418:	6473      	str	r3, [r6, #68]	@ 0x44
 800541a:	3304      	adds	r3, #4
 800541c:	65f3      	str	r3, [r6, #92]	@ 0x5c
 800541e:	6633      	str	r3, [r6, #96]	@ 0x60
 8005420:	970c      	str	r7, [sp, #48]	@ 0x30
 8005422:	1d33      	adds	r3, r6, #4
 8005424:	6fdf      	ldr	r7, [r3, #124]	@ 0x7c
 8005426:	2f00      	cmp	r7, #0
 8005428:	d123      	bne.n	8005472 <main+0x48e>
 800542a:	2201      	movs	r2, #1
 800542c:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 800542e:	0039      	movs	r1, r7
 8005430:	4313      	orrs	r3, r2
 8005432:	6363      	str	r3, [r4, #52]	@ 0x34
 8005434:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 8005436:	a81b      	add	r0, sp, #108	@ 0x6c
 8005438:	4013      	ands	r3, r2
 800543a:	2280      	movs	r2, #128	@ 0x80
 800543c:	930e      	str	r3, [sp, #56]	@ 0x38
 800543e:	9b0e      	ldr	r3, [sp, #56]	@ 0x38
 8005440:	6c23      	ldr	r3, [r4, #64]	@ 0x40
 8005442:	0352      	lsls	r2, r2, #13
 8005444:	4313      	orrs	r3, r2
 8005446:	6423      	str	r3, [r4, #64]	@ 0x40
 8005448:	6c23      	ldr	r3, [r4, #64]	@ 0x40
 800544a:	4013      	ands	r3, r2
 800544c:	930d      	str	r3, [sp, #52]	@ 0x34
 800544e:	220c      	movs	r2, #12
 8005450:	9b0d      	ldr	r3, [sp, #52]	@ 0x34
 8005452:	f002 f801 	bl	8007458 <memset>
 8005456:	20a0      	movs	r0, #160	@ 0xa0
 8005458:	2303      	movs	r3, #3
 800545a:	2201      	movs	r2, #1
 800545c:	a919      	add	r1, sp, #100	@ 0x64
 800545e:	05c0      	lsls	r0, r0, #23
 8005460:	931a      	str	r3, [sp, #104]	@ 0x68
 8005462:	9219      	str	r2, [sp, #100]	@ 0x64
 8005464:	f7fb fc6a 	bl	8000d3c <HAL_GPIO_Init>
 8005468:	0033      	movs	r3, r6
 800546a:	367c      	adds	r6, #124	@ 0x7c
 800546c:	3308      	adds	r3, #8
 800546e:	67df      	str	r7, [r3, #124]	@ 0x7c
 8005470:	7037      	strb	r7, [r6, #0]
 8005472:	2380      	movs	r3, #128	@ 0x80
 8005474:	68aa      	ldr	r2, [r5, #8]
 8005476:	055b      	lsls	r3, r3, #21
 8005478:	421a      	tst	r2, r3
 800547a:	d04e      	beq.n	800551a <main+0x536>
 800547c:	68aa      	ldr	r2, [r5, #8]
 800547e:	4b39      	ldr	r3, [pc, #228]	@ (8005564 <main+0x580>)
 8005480:	00d2      	lsls	r2, r2, #3
 8005482:	d40b      	bmi.n	800549c <main+0x4b8>
 8005484:	2210      	movs	r2, #16
 8005486:	1d19      	adds	r1, r3, #4
 8005488:	6fc8      	ldr	r0, [r1, #124]	@ 0x7c
 800548a:	4302      	orrs	r2, r0
 800548c:	0018      	movs	r0, r3
 800548e:	67ca      	str	r2, [r1, #124]	@ 0x7c
 8005490:	2101      	movs	r1, #1
 8005492:	3008      	adds	r0, #8
 8005494:	6fc2      	ldr	r2, [r0, #124]	@ 0x7c
 8005496:	9103      	str	r1, [sp, #12]
 8005498:	430a      	orrs	r2, r1
 800549a:	67c2      	str	r2, [r0, #124]	@ 0x7c
 800549c:	2010      	movs	r0, #16
 800549e:	2704      	movs	r7, #4
 80054a0:	1d1a      	adds	r2, r3, #4
 80054a2:	68ae      	ldr	r6, [r5, #8]
 80054a4:	6fd1      	ldr	r1, [r2, #124]	@ 0x7c
 80054a6:	403e      	ands	r6, r7
 80054a8:	4001      	ands	r1, r0
 80054aa:	4331      	orrs	r1, r6
 80054ac:	d155      	bne.n	800555a <main+0x576>
 80054ae:	6fd0      	ldr	r0, [r2, #124]	@ 0x7c
 80054b0:	492e      	ldr	r1, [pc, #184]	@ (800556c <main+0x588>)
 80054b2:	4008      	ands	r0, r1
 80054b4:	3106      	adds	r1, #6
 80054b6:	31ff      	adds	r1, #255	@ 0xff
 80054b8:	4301      	orrs	r1, r0
 80054ba:	67d1      	str	r1, [r2, #124]	@ 0x7c
 80054bc:	68aa      	ldr	r2, [r5, #8]
 80054be:	07d2      	lsls	r2, r2, #31
 80054c0:	d40a      	bmi.n	80054d8 <main+0x4f4>
 80054c2:	68ea      	ldr	r2, [r5, #12]
 80054c4:	492a      	ldr	r1, [pc, #168]	@ (8005570 <main+0x58c>)
 80054c6:	400a      	ands	r2, r1
 80054c8:	60ea      	str	r2, [r5, #12]
 80054ca:	6929      	ldr	r1, [r5, #16]
 80054cc:	4a29      	ldr	r2, [pc, #164]	@ (8005574 <main+0x590>)
 80054ce:	4011      	ands	r1, r2
 80054d0:	2280      	movs	r2, #128	@ 0x80
 80054d2:	0612      	lsls	r2, r2, #24
 80054d4:	430a      	orrs	r2, r1
 80054d6:	612a      	str	r2, [r5, #16]
 80054d8:	2107      	movs	r1, #7
 80054da:	2205      	movs	r2, #5
 80054dc:	6968      	ldr	r0, [r5, #20]
 80054de:	4388      	bics	r0, r1
 80054e0:	4302      	orrs	r2, r0
 80054e2:	616a      	str	r2, [r5, #20]
 80054e4:	2270      	movs	r2, #112	@ 0x70
 80054e6:	6968      	ldr	r0, [r5, #20]
 80054e8:	4390      	bics	r0, r2
 80054ea:	3a20      	subs	r2, #32
 80054ec:	4302      	orrs	r2, r0
 80054ee:	616a      	str	r2, [r5, #20]
 80054f0:	696a      	ldr	r2, [r5, #20]
 80054f2:	400a      	ands	r2, r1
 80054f4:	2a05      	cmp	r2, #5
 80054f6:	d123      	bne.n	8005540 <main+0x55c>
 80054f8:	001a      	movs	r2, r3
 80054fa:	2100      	movs	r1, #0
 80054fc:	2003      	movs	r0, #3
 80054fe:	3208      	adds	r2, #8
 8005500:	67d1      	str	r1, [r2, #124]	@ 0x7c
 8005502:	1d19      	adds	r1, r3, #4
 8005504:	6fca      	ldr	r2, [r1, #124]	@ 0x7c
 8005506:	4382      	bics	r2, r0
 8005508:	3802      	subs	r0, #2
 800550a:	4302      	orrs	r2, r0
 800550c:	67ca      	str	r2, [r1, #124]	@ 0x7c
 800550e:	9a03      	ldr	r2, [sp, #12]
 8005510:	2a00      	cmp	r2, #0
 8005512:	d037      	beq.n	8005584 <main+0x5a0>
 8005514:	2301      	movs	r3, #1
 8005516:	9303      	str	r3, [sp, #12]
 8005518:	e04b      	b.n	80055b2 <main+0x5ce>
 800551a:	68aa      	ldr	r2, [r5, #8]
 800551c:	4916      	ldr	r1, [pc, #88]	@ (8005578 <main+0x594>)
 800551e:	400a      	ands	r2, r1
 8005520:	4313      	orrs	r3, r2
 8005522:	60ab      	str	r3, [r5, #8]
 8005524:	4b15      	ldr	r3, [pc, #84]	@ (800557c <main+0x598>)
 8005526:	4916      	ldr	r1, [pc, #88]	@ (8005580 <main+0x59c>)
 8005528:	6818      	ldr	r0, [r3, #0]
 800552a:	f7ff fc47 	bl	8004dbc <__udivsi3>
 800552e:	0040      	lsls	r0, r0, #1
 8005530:	900c      	str	r0, [sp, #48]	@ 0x30
 8005532:	9b0c      	ldr	r3, [sp, #48]	@ 0x30
 8005534:	2b00      	cmp	r3, #0
 8005536:	d0a1      	beq.n	800547c <main+0x498>
 8005538:	9b0c      	ldr	r3, [sp, #48]	@ 0x30
 800553a:	3b01      	subs	r3, #1
 800553c:	930c      	str	r3, [sp, #48]	@ 0x30
 800553e:	e7f8      	b.n	8005532 <main+0x54e>
 8005540:	2212      	movs	r2, #18
 8005542:	1d18      	adds	r0, r3, #4
 8005544:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
 8005546:	3308      	adds	r3, #8
 8005548:	4391      	bics	r1, r2
 800554a:	3a02      	subs	r2, #2
 800554c:	430a      	orrs	r2, r1
 800554e:	67c2      	str	r2, [r0, #124]	@ 0x7c
 8005550:	2201      	movs	r2, #1
 8005552:	6fd9      	ldr	r1, [r3, #124]	@ 0x7c
 8005554:	430a      	orrs	r2, r1
 8005556:	67da      	str	r2, [r3, #124]	@ 0x7c
 8005558:	e7dc      	b.n	8005514 <main+0x530>
 800555a:	6fd3      	ldr	r3, [r2, #124]	@ 0x7c
 800555c:	4318      	orrs	r0, r3
 800555e:	67d0      	str	r0, [r2, #124]	@ 0x7c
 8005560:	e7d8      	b.n	8005514 <main+0x530>
 8005562:	46c0      	nop			@ (mov r8, r8)
 8005564:	20000060 	.word	0x20000060
 8005568:	40012400 	.word	0x40012400
 800556c:	fffffefd 	.word	0xfffffefd
 8005570:	ffde0201 	.word	0xffde0201
 8005574:	1ffffc02 	.word	0x1ffffc02
 8005578:	6fffffe8 	.word	0x6fffffe8
 800557c:	20000000 	.word	0x20000000
 8005580:	00030d40 	.word	0x00030d40
 8005584:	9a03      	ldr	r2, [sp, #12]
 8005586:	920f      	str	r2, [sp, #60]	@ 0x3c
 8005588:	001a      	movs	r2, r3
 800558a:	327c      	adds	r2, #124	@ 0x7c
 800558c:	7816      	ldrb	r6, [r2, #0]
 800558e:	2e01      	cmp	r6, #1
 8005590:	d100      	bne.n	8005594 <main+0x5b0>
 8005592:	e274      	b.n	8005a7e <main+0xa9a>
 8005594:	7010      	strb	r0, [r2, #0]
 8005596:	68aa      	ldr	r2, [r5, #8]
 8005598:	0752      	lsls	r2, r2, #29
 800559a:	d500      	bpl.n	800559e <main+0x5ba>
 800559c:	e269      	b.n	8005a72 <main+0xa8e>
 800559e:	6aaa      	ldr	r2, [r5, #40]	@ 0x28
 80055a0:	49f4      	ldr	r1, [pc, #976]	@ (8005974 <main+0x990>)
 80055a2:	4302      	orrs	r2, r0
 80055a4:	62aa      	str	r2, [r5, #40]	@ 0x28
 80055a6:	696a      	ldr	r2, [r5, #20]
 80055a8:	400a      	ands	r2, r1
 80055aa:	616a      	str	r2, [r5, #20]
 80055ac:	2200      	movs	r2, #0
 80055ae:	337c      	adds	r3, #124	@ 0x7c
 80055b0:	701a      	strb	r2, [r3, #0]
 80055b2:	4df1      	ldr	r5, [pc, #964]	@ (8005978 <main+0x994>)
 80055b4:	9b03      	ldr	r3, [sp, #12]
 80055b6:	0028      	movs	r0, r5
 80055b8:	4259      	negs	r1, r3
 80055ba:	414b      	adcs	r3, r1
 80055bc:	4aef      	ldr	r2, [pc, #956]	@ (800597c <main+0x998>)
 80055be:	4ef0      	ldr	r6, [pc, #960]	@ (8005980 <main+0x99c>)
 80055c0:	7093      	strb	r3, [r2, #2]
 80055c2:	49f0      	ldr	r1, [pc, #960]	@ (8005984 <main+0x9a0>)
 80055c4:	2234      	movs	r2, #52	@ 0x34
 80055c6:	3028      	adds	r0, #40	@ 0x28
 80055c8:	4fef      	ldr	r7, [pc, #956]	@ (8005988 <main+0x9a4>)
 80055ca:	626e      	str	r6, [r5, #36]	@ 0x24
 80055cc:	f001 ff4c 	bl	8007468 <memcpy>
 80055d0:	002b      	movs	r3, r5
 80055d2:	3381      	adds	r3, #129	@ 0x81
 80055d4:	781b      	ldrb	r3, [r3, #0]
 80055d6:	b2d9      	uxtb	r1, r3
 80055d8:	2b00      	cmp	r3, #0
 80055da:	d120      	bne.n	800561e <main+0x63a>
 80055dc:	002b      	movs	r3, r5
 80055de:	2202      	movs	r2, #2
 80055e0:	3380      	adds	r3, #128	@ 0x80
 80055e2:	7019      	strb	r1, [r3, #0]
 80055e4:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 80055e6:	a81b      	add	r0, sp, #108	@ 0x6c
 80055e8:	4313      	orrs	r3, r2
 80055ea:	6363      	str	r3, [r4, #52]	@ 0x34
 80055ec:	6b63      	ldr	r3, [r4, #52]	@ 0x34
 80055ee:	4013      	ands	r3, r2
 80055f0:	2280      	movs	r2, #128	@ 0x80
 80055f2:	9311      	str	r3, [sp, #68]	@ 0x44
 80055f4:	9b11      	ldr	r3, [sp, #68]	@ 0x44
 80055f6:	6c23      	ldr	r3, [r4, #64]	@ 0x40
 80055f8:	0152      	lsls	r2, r2, #5
 80055fa:	4313      	orrs	r3, r2
 80055fc:	6423      	str	r3, [r4, #64]	@ 0x40
 80055fe:	6c23      	ldr	r3, [r4, #64]	@ 0x40
 8005600:	4013      	ands	r3, r2
 8005602:	9310      	str	r3, [sp, #64]	@ 0x40
 8005604:	220c      	movs	r2, #12
 8005606:	9b10      	ldr	r3, [sp, #64]	@ 0x40
 8005608:	f001 ff26 	bl	8007458 <memset>
 800560c:	2202      	movs	r2, #2
 800560e:	2338      	movs	r3, #56	@ 0x38
 8005610:	48de      	ldr	r0, [pc, #888]	@ (800598c <main+0x9a8>)
 8005612:	a919      	add	r1, sp, #100	@ 0x64
 8005614:	9319      	str	r3, [sp, #100]	@ 0x64
 8005616:	921a      	str	r2, [sp, #104]	@ 0x68
 8005618:	921c      	str	r2, [sp, #112]	@ 0x70
 800561a:	f7fb fb8f 	bl	8000d3c <HAL_GPIO_Init>
 800561e:	002a      	movs	r2, r5
 8005620:	2302      	movs	r3, #2
 8005622:	2140      	movs	r1, #64	@ 0x40
 8005624:	3281      	adds	r2, #129	@ 0x81
 8005626:	7013      	strb	r3, [r2, #0]
 8005628:	6833      	ldr	r3, [r6, #0]
 800562a:	3508      	adds	r5, #8
 800562c:	438b      	bics	r3, r1
 800562e:	6033      	str	r3, [r6, #0]
 8005630:	23cd      	movs	r3, #205	@ 0xcd
 8005632:	009b      	lsls	r3, r3, #2
 8005634:	6033      	str	r3, [r6, #0]
 8005636:	23b8      	movs	r3, #184	@ 0xb8
 8005638:	015b      	lsls	r3, r3, #5
 800563a:	6073      	str	r3, [r6, #4]
 800563c:	69f3      	ldr	r3, [r6, #28]
 800563e:	49d4      	ldr	r1, [pc, #848]	@ (8005990 <main+0x9ac>)
 8005640:	400b      	ands	r3, r1
 8005642:	61f3      	str	r3, [r6, #28]
 8005644:	2300      	movs	r3, #0
 8005646:	67eb      	str	r3, [r5, #124]	@ 0x7c
 8005648:	3301      	adds	r3, #1
 800564a:	7013      	strb	r3, [r2, #0]
 800564c:	003a      	movs	r2, r7
 800564e:	3244      	adds	r2, #68	@ 0x44
 8005650:	70d3      	strb	r3, [r2, #3]
 8005652:	4ad0      	ldr	r2, [pc, #832]	@ (8005994 <main+0x9b0>)
 8005654:	68d1      	ldr	r1, [r2, #12]
 8005656:	68d3      	ldr	r3, [r2, #12]
 8005658:	1a5b      	subs	r3, r3, r1
 800565a:	2b64      	cmp	r3, #100	@ 0x64
 800565c:	d9fb      	bls.n	8005656 <main+0x672>
 800565e:	2680      	movs	r6, #128	@ 0x80
 8005660:	4bcd      	ldr	r3, [pc, #820]	@ (8005998 <main+0x9b4>)
 8005662:	4ace      	ldr	r2, [pc, #824]	@ (800599c <main+0x9b8>)
 8005664:	9305      	str	r3, [sp, #20]
 8005666:	4bce      	ldr	r3, [pc, #824]	@ (80059a0 <main+0x9bc>)
 8005668:	05f6      	lsls	r6, r6, #23
 800566a:	64bb      	str	r3, [r7, #72]	@ 0x48
 800566c:	4bcd      	ldr	r3, [pc, #820]	@ (80059a4 <main+0x9c0>)
 800566e:	2100      	movs	r1, #0
 8005670:	64fb      	str	r3, [r7, #76]	@ 0x4c
 8005672:	4bcd      	ldr	r3, [pc, #820]	@ (80059a8 <main+0x9c4>)
 8005674:	a81b      	add	r0, sp, #108	@ 0x6c
 8005676:	653b      	str	r3, [r7, #80]	@ 0x50
 8005678:	4bcc      	ldr	r3, [pc, #816]	@ (80059ac <main+0x9c8>)
 800567a:	2502      	movs	r5, #2
 800567c:	657b      	str	r3, [r7, #84]	@ 0x54
 800567e:	4bcc      	ldr	r3, [pc, #816]	@ (80059b0 <main+0x9cc>)
 8005680:	65bb      	str	r3, [r7, #88]	@ 0x58
 8005682:	4bcc      	ldr	r3, [pc, #816]	@ (80059b4 <main+0x9d0>)
 8005684:	65fb      	str	r3, [r7, #92]	@ 0x5c
 8005686:	4bcc      	ldr	r3, [pc, #816]	@ (80059b8 <main+0x9d4>)
 8005688:	663b      	str	r3, [r7, #96]	@ 0x60
 800568a:	4bcc      	ldr	r3, [pc, #816]	@ (80059bc <main+0x9d8>)
 800568c:	667b      	str	r3, [r7, #100]	@ 0x64
 800568e:	4bcc      	ldr	r3, [pc, #816]	@ (80059c0 <main+0x9dc>)
 8005690:	66bb      	str	r3, [r7, #104]	@ 0x68
 8005692:	4bcc      	ldr	r3, [pc, #816]	@ (80059c4 <main+0x9e0>)
 8005694:	66fb      	str	r3, [r7, #108]	@ 0x6c
 8005696:	4bcc      	ldr	r3, [pc, #816]	@ (80059c8 <main+0x9e4>)
 8005698:	673b      	str	r3, [r7, #112]	@ 0x70
 800569a:	4bcc      	ldr	r3, [pc, #816]	@ (80059cc <main+0x9e8>)
 800569c:	677b      	str	r3, [r7, #116]	@ 0x74
 800569e:	6a13      	ldr	r3, [r2, #32]
 80056a0:	021b      	lsls	r3, r3, #8
 80056a2:	0a1b      	lsrs	r3, r3, #8
 80056a4:	4333      	orrs	r3, r6
 80056a6:	6213      	str	r3, [r2, #32]
 80056a8:	220c      	movs	r2, #12
 80056aa:	f001 fed5 	bl	8007458 <memset>
 80056ae:	2301      	movs	r3, #1
 80056b0:	20a0      	movs	r0, #160	@ 0xa0
 80056b2:	931a      	str	r3, [sp, #104]	@ 0x68
 80056b4:	33c0      	adds	r3, #192	@ 0xc0
 80056b6:	33ff      	adds	r3, #255	@ 0xff
 80056b8:	a919      	add	r1, sp, #100	@ 0x64
 80056ba:	05c0      	lsls	r0, r0, #23
 80056bc:	9319      	str	r3, [sp, #100]	@ 0x64
 80056be:	f7fb fb3d 	bl	8000d3c <HAL_GPIO_Init>
 80056c2:	a919      	add	r1, sp, #100	@ 0x64
 80056c4:	48b1      	ldr	r0, [pc, #708]	@ (800598c <main+0x9a8>)
 80056c6:	9519      	str	r5, [sp, #100]	@ 0x64
 80056c8:	f7fb fb38 	bl	8000d3c <HAL_GPIO_Init>
 80056cc:	2380      	movs	r3, #128	@ 0x80
 80056ce:	20a0      	movs	r0, #160	@ 0xa0
 80056d0:	009b      	lsls	r3, r3, #2
 80056d2:	9319      	str	r3, [sp, #100]	@ 0x64
 80056d4:	4bbe      	ldr	r3, [pc, #760]	@ (80059d0 <main+0x9ec>)
 80056d6:	a919      	add	r1, sp, #100	@ 0x64
 80056d8:	05c0      	lsls	r0, r0, #23
 80056da:	931a      	str	r3, [sp, #104]	@ 0x68
 80056dc:	951b      	str	r5, [sp, #108]	@ 0x6c
 80056de:	f7fb fb2d 	bl	8000d3c <HAL_GPIO_Init>
 80056e2:	22c1      	movs	r2, #193	@ 0xc1
 80056e4:	4dbb      	ldr	r5, [pc, #748]	@ (80059d4 <main+0x9f0>)
 80056e6:	0092      	lsls	r2, r2, #2
 80056e8:	58ab      	ldr	r3, [r5, r2]
 80056ea:	021b      	lsls	r3, r3, #8
 80056ec:	0a1b      	lsrs	r3, r3, #8
 80056ee:	431e      	orrs	r6, r3
 80056f0:	50ae      	str	r6, [r5, r2]
 80056f2:	2380      	movs	r3, #128	@ 0x80
 80056f4:	602b      	str	r3, [r5, #0]
 80056f6:	2280      	movs	r2, #128	@ 0x80
 80056f8:	6c23      	ldr	r3, [r4, #64]	@ 0x40
 80056fa:	01d2      	lsls	r2, r2, #7
 80056fc:	4313      	orrs	r3, r2
 80056fe:	6423      	str	r3, [r4, #64]	@ 0x40
 8005700:	6c23      	ldr	r3, [r4, #64]	@ 0x40
 8005702:	20a0      	movs	r0, #160	@ 0xa0
 8005704:	4013      	ands	r3, r2
 8005706:	9307      	str	r3, [sp, #28]
 8005708:	9b07      	ldr	r3, [sp, #28]
 800570a:	2380      	movs	r3, #128	@ 0x80
 800570c:	00db      	lsls	r3, r3, #3
 800570e:	2400      	movs	r4, #0
 8005710:	2202      	movs	r2, #2
 8005712:	9319      	str	r3, [sp, #100]	@ 0x64
 8005714:	2301      	movs	r3, #1
 8005716:	a919      	add	r1, sp, #100	@ 0x64
 8005718:	05c0      	lsls	r0, r0, #23
 800571a:	001e      	movs	r6, r3
 800571c:	921a      	str	r2, [sp, #104]	@ 0x68
 800571e:	931b      	str	r3, [sp, #108]	@ 0x6c
 8005720:	931d      	str	r3, [sp, #116]	@ 0x74
 8005722:	941c      	str	r4, [sp, #112]	@ 0x70
 8005724:	f7fb fb0a 	bl	8000d3c <HAL_GPIO_Init>
 8005728:	22a2      	movs	r2, #162	@ 0xa2
 800572a:	4bab      	ldr	r3, [pc, #684]	@ (80059d8 <main+0x9f4>)
 800572c:	32ff      	adds	r2, #255	@ 0xff
 800572e:	601c      	str	r4, [r3, #0]
 8005730:	60da      	str	r2, [r3, #12]
 8005732:	3a7d      	subs	r2, #125	@ 0x7d
 8005734:	3aff      	subs	r2, #255	@ 0xff
 8005736:	601a      	str	r2, [r3, #0]
 8005738:	2320      	movs	r3, #32
 800573a:	49a8      	ldr	r1, [pc, #672]	@ (80059dc <main+0x9f8>)
 800573c:	680a      	ldr	r2, [r1, #0]
 800573e:	4313      	orrs	r3, r2
 8005740:	22c6      	movs	r2, #198	@ 0xc6
 8005742:	600b      	str	r3, [r1, #0]
 8005744:	21ff      	movs	r1, #255	@ 0xff
 8005746:	0092      	lsls	r2, r2, #2
 8005748:	58ab      	ldr	r3, [r5, r2]
 800574a:	021b      	lsls	r3, r3, #8
 800574c:	0a1b      	lsrs	r3, r3, #8
 800574e:	50ab      	str	r3, [r5, r2]
 8005750:	3204      	adds	r2, #4
 8005752:	58ab      	ldr	r3, [r5, r2]
 8005754:	438b      	bics	r3, r1
 8005756:	50ab      	str	r3, [r5, r2]
 8005758:	2380      	movs	r3, #128	@ 0x80
 800575a:	051b      	lsls	r3, r3, #20
 800575c:	602b      	str	r3, [r5, #0]
 800575e:	2380      	movs	r3, #128	@ 0x80
 8005760:	055b      	lsls	r3, r3, #21
 8005762:	602b      	str	r3, [r5, #0]
 8005764:	4c9e      	ldr	r4, [pc, #632]	@ (80059e0 <main+0x9fc>)
 8005766:	2100      	movs	r1, #0
 8005768:	4a9e      	ldr	r2, [pc, #632]	@ (80059e4 <main+0xa00>)
 800576a:	0020      	movs	r0, r4
 800576c:	f001 fe74 	bl	8007458 <memset>
 8005770:	2382      	movs	r3, #130	@ 0x82
 8005772:	0038      	movs	r0, r7
 8005774:	4a9c      	ldr	r2, [pc, #624]	@ (80059e8 <main+0xa04>)
 8005776:	011b      	lsls	r3, r3, #4
 8005778:	50e2      	str	r2, [r4, r3]
 800577a:	4b9c      	ldr	r3, [pc, #624]	@ (80059ec <main+0xa08>)
 800577c:	3048      	adds	r0, #72	@ 0x48
 800577e:	54e6      	strb	r6, [r4, r3]
 8005780:	4b9b      	ldr	r3, [pc, #620]	@ (80059f0 <main+0xa0c>)
 8005782:	6020      	str	r0, [r4, #0]
 8005784:	54e6      	strb	r6, [r4, r3]
 8005786:	f7fb ffcf 	bl	8001728 <clock_us.isra.0>
 800578a:	23fa      	movs	r3, #250	@ 0xfa
 800578c:	22c2      	movs	r2, #194	@ 0xc2
 800578e:	00db      	lsls	r3, r3, #3
 8005790:	18e3      	adds	r3, r4, r3
 8005792:	6018      	str	r0, [r3, #0]
 8005794:	6059      	str	r1, [r3, #4]
 8005796:	0092      	lsls	r2, r2, #2
 8005798:	2100      	movs	r1, #0
 800579a:	1d20      	adds	r0, r4, #4
 800579c:	f001 fe5c 	bl	8007458 <memset>
 80057a0:	6823      	ldr	r3, [r4, #0]
 80057a2:	681a      	ldr	r2, [r3, #0]
 80057a4:	6cbb      	ldr	r3, [r7, #72]	@ 0x48
 80057a6:	6810      	ldr	r0, [r2, #0]
 80057a8:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 80057aa:	4798      	blx	r3
 80057ac:	0005      	movs	r5, r0
 80057ae:	6820      	ldr	r0, [r4, #0]
 80057b0:	f7fb ffba 	bl	8001728 <clock_us.isra.0>
 80057b4:	23f7      	movs	r3, #247	@ 0xf7
 80057b6:	22fa      	movs	r2, #250	@ 0xfa
 80057b8:	00db      	lsls	r3, r3, #3
 80057ba:	54e5      	strb	r5, [r4, r3]
 80057bc:	4b8d      	ldr	r3, [pc, #564]	@ (80059f4 <main+0xa10>)
 80057be:	0092      	lsls	r2, r2, #2
 80057c0:	54e5      	strb	r5, [r4, r3]
 80057c2:	2300      	movs	r3, #0
 80057c4:	f7ff fb84 	bl	8004ed0 <__aeabi_uldivmod>
 80057c8:	4b8b      	ldr	r3, [pc, #556]	@ (80059f8 <main+0xa14>)
 80057ca:	0029      	movs	r1, r5
 80057cc:	50e0      	str	r0, [r4, r3]
 80057ce:	6823      	ldr	r3, [r4, #0]
 80057d0:	681a      	ldr	r2, [r3, #0]
 80057d2:	6cbb      	ldr	r3, [r7, #72]	@ 0x48
 80057d4:	6810      	ldr	r0, [r2, #0]
 80057d6:	6b1b      	ldr	r3, [r3, #48]	@ 0x30
 80057d8:	4798      	blx	r3
 80057da:	f7fb f96e 	bl	8000aba <rtos_text>
 80057de:	4987      	ldr	r1, [pc, #540]	@ (80059fc <main+0xa18>)
 80057e0:	f7fa fe26 	bl	8000430 <text_start>
 80057e4:	f7fb f969 	bl	8000aba <rtos_text>
 80057e8:	6f39      	ldr	r1, [r7, #112]	@ 0x70
 80057ea:	f7fa fe0f 	bl	800040c <text_append>
 80057ee:	f7fb f964 	bl	8000aba <rtos_text>
 80057f2:	4983      	ldr	r1, [pc, #524]	@ (8005a00 <main+0xa1c>)
 80057f4:	f7fa fe0a 	bl	800040c <text_append>
 80057f8:	f7fb f95f 	bl	8000aba <rtos_text>
 80057fc:	6f79      	ldr	r1, [r7, #116]	@ 0x74
 80057fe:	f7fa fe05 	bl	800040c <text_append>
 8005802:	f7fb f95a 	bl	8000aba <rtos_text>
 8005806:	497f      	ldr	r1, [pc, #508]	@ (8005a04 <main+0xa20>)
 8005808:	f7fa fe00 	bl	800040c <text_append>
 800580c:	0020      	movs	r0, r4
 800580e:	f7fb ff90 	bl	8001732 <send>
 8005812:	6820      	ldr	r0, [r4, #0]
 8005814:	f7fb ff50 	bl	80016b8 <initialize_mpu.isra.0>
 8005818:	4b7b      	ldr	r3, [pc, #492]	@ (8005a08 <main+0xa24>)
 800581a:	2132      	movs	r1, #50	@ 0x32
 800581c:	54e0      	strb	r0, [r4, r3]
 800581e:	4243      	negs	r3, r0
 8005820:	4158      	adcs	r0, r3
 8005822:	4b7a      	ldr	r3, [pc, #488]	@ (8005a0c <main+0xa28>)
 8005824:	54e0      	strb	r0, [r4, r3]
 8005826:	6823      	ldr	r3, [r4, #0]
 8005828:	681a      	ldr	r2, [r3, #0]
 800582a:	6cbb      	ldr	r3, [r7, #72]	@ 0x48
 800582c:	6810      	ldr	r0, [r2, #0]
 800582e:	6a5b      	ldr	r3, [r3, #36]	@ 0x24
 8005830:	4798      	blx	r3
 8005832:	6820      	ldr	r0, [r4, #0]
 8005834:	f7fb ff78 	bl	8001728 <clock_us.isra.0>
 8005838:	23fe      	movs	r3, #254	@ 0xfe
 800583a:	00db      	lsls	r3, r3, #3
 800583c:	18e3      	adds	r3, r4, r3
 800583e:	c303      	stmia	r3!, {r0, r1}
 8005840:	23fd      	movs	r3, #253	@ 0xfd
 8005842:	00db      	lsls	r3, r3, #3
 8005844:	18e3      	adds	r3, r4, r3
 8005846:	c303      	stmia	r3!, {r0, r1}
 8005848:	0020      	movs	r0, r4
 800584a:	f7fc fcff 	bl	800224c <recorder_poll_imu>
 800584e:	0020      	movs	r0, r4
 8005850:	f7fc fe08 	bl	8002464 <recorder_poll_ntc>
 8005854:	2208      	movs	r2, #8
 8005856:	2100      	movs	r1, #0
 8005858:	a814      	add	r0, sp, #80	@ 0x50
 800585a:	6cbe      	ldr	r6, [r7, #72]	@ 0x48
 800585c:	f001 fdfc 	bl	8007458 <memset>
 8005860:	239f      	movs	r3, #159	@ 0x9f
 8005862:	6975      	ldr	r5, [r6, #20]
 8005864:	9312      	str	r3, [sp, #72]	@ 0x48
 8005866:	6930      	ldr	r0, [r6, #16]
 8005868:	3b9b      	subs	r3, #155	@ 0x9b
 800586a:	aa13      	add	r2, sp, #76	@ 0x4c
 800586c:	a912      	add	r1, sp, #72	@ 0x48
 800586e:	47a8      	blx	r5
 8005870:	1e05      	subs	r5, r0, #0
 8005872:	d134      	bne.n	80058de <main+0x8fa>
 8005874:	213d      	movs	r1, #61	@ 0x3d
 8005876:	ab04      	add	r3, sp, #16
 8005878:	18c9      	adds	r1, r1, r3
 800587a:	2203      	movs	r2, #3
 800587c:	a814      	add	r0, sp, #80	@ 0x50
 800587e:	f001 fdf3 	bl	8007468 <memcpy>
 8005882:	9905      	ldr	r1, [sp, #20]
 8005884:	2203      	movs	r2, #3
 8005886:	314c      	adds	r1, #76	@ 0x4c
 8005888:	a814      	add	r0, sp, #80	@ 0x50
 800588a:	f001 fe07 	bl	800749c <memcmp>
 800588e:	3504      	adds	r5, #4
 8005890:	2800      	cmp	r0, #0
 8005892:	d124      	bne.n	80058de <main+0x8fa>
 8005894:	0033      	movs	r3, r6
 8005896:	3310      	adds	r3, #16
 8005898:	9303      	str	r3, [sp, #12]
 800589a:	2343      	movs	r3, #67	@ 0x43
 800589c:	aa04      	add	r2, sp, #16
 800589e:	189b      	adds	r3, r3, r2
 80058a0:	0019      	movs	r1, r3
 80058a2:	9803      	ldr	r0, [sp, #12]
 80058a4:	f7fc fc4c 	bl	8002140 <read_scratch>
 80058a8:	1e05      	subs	r5, r0, #0
 80058aa:	d118      	bne.n	80058de <main+0x8fa>
 80058ac:	2343      	movs	r3, #67	@ 0x43
 80058ae:	a804      	add	r0, sp, #16
 80058b0:	9905      	ldr	r1, [sp, #20]
 80058b2:	181b      	adds	r3, r3, r0
 80058b4:	2204      	movs	r2, #4
 80058b6:	0018      	movs	r0, r3
 80058b8:	314f      	adds	r1, #79	@ 0x4f
 80058ba:	f001 fdef 	bl	800749c <memcmp>
 80058be:	2800      	cmp	r0, #0
 80058c0:	d100      	bne.n	80058c4 <main+0x8e0>
 80058c2:	e130      	b.n	8005b26 <main+0xb42>
 80058c4:	2343      	movs	r3, #67	@ 0x43
 80058c6:	a804      	add	r0, sp, #16
 80058c8:	9905      	ldr	r1, [sp, #20]
 80058ca:	181b      	adds	r3, r3, r0
 80058cc:	2204      	movs	r2, #4
 80058ce:	0018      	movs	r0, r3
 80058d0:	3153      	adds	r1, #83	@ 0x53
 80058d2:	f001 fde3 	bl	800749c <memcmp>
 80058d6:	2800      	cmp	r0, #0
 80058d8:	d100      	bne.n	80058dc <main+0x8f8>
 80058da:	e0d2      	b.n	8005a82 <main+0xa9e>
 80058dc:	2506      	movs	r5, #6
 80058de:	238d      	movs	r3, #141	@ 0x8d
 80058e0:	011b      	lsls	r3, r3, #4
 80058e2:	54e5      	strb	r5, [r4, r3]
 80058e4:	f7fb f8e9 	bl	8000aba <rtos_text>
 80058e8:	4949      	ldr	r1, [pc, #292]	@ (8005a10 <main+0xa2c>)
 80058ea:	f7fa fda1 	bl	8000430 <text_start>
 80058ee:	f7fb f8e4 	bl	8000aba <rtos_text>
 80058f2:	4b45      	ldr	r3, [pc, #276]	@ (8005a08 <main+0xa24>)
 80058f4:	0006      	movs	r6, r0
 80058f6:	5ce0      	ldrb	r0, [r4, r3]
 80058f8:	f7fa fe22 	bl	8000540 <io_status_name>
 80058fc:	0001      	movs	r1, r0
 80058fe:	0030      	movs	r0, r6
 8005900:	f7fa fd84 	bl	800040c <text_append>
 8005904:	f7fb f8d9 	bl	8000aba <rtos_text>
 8005908:	4942      	ldr	r1, [pc, #264]	@ (8005a14 <main+0xa30>)
 800590a:	f7fa fd7f 	bl	800040c <text_append>
 800590e:	f7fb f8d4 	bl	8000aba <rtos_text>
 8005912:	4b41      	ldr	r3, [pc, #260]	@ (8005a18 <main+0xa34>)
 8005914:	0006      	movs	r6, r0
 8005916:	5ce0      	ldrb	r0, [r4, r3]
 8005918:	f7fa fe12 	bl	8000540 <io_status_name>
 800591c:	0001      	movs	r1, r0
 800591e:	0030      	movs	r0, r6
 8005920:	f7fa fd74 	bl	800040c <text_append>
 8005924:	f7fb f8c9 	bl	8000aba <rtos_text>
 8005928:	4b32      	ldr	r3, [pc, #200]	@ (80059f4 <main+0xa10>)
 800592a:	493c      	ldr	r1, [pc, #240]	@ (8005a1c <main+0xa38>)
 800592c:	5ce3      	ldrb	r3, [r4, r3]
 800592e:	2b00      	cmp	r3, #0
 8005930:	d000      	beq.n	8005934 <main+0x950>
 8005932:	493b      	ldr	r1, [pc, #236]	@ (8005a20 <main+0xa3c>)
 8005934:	f7fa fd6a 	bl	800040c <text_append>
 8005938:	f7fb f8bf 	bl	8000aba <rtos_text>
 800593c:	0006      	movs	r6, r0
 800593e:	0028      	movs	r0, r5
 8005940:	f7fa fdfe 	bl	8000540 <io_status_name>
 8005944:	0001      	movs	r1, r0
 8005946:	0030      	movs	r0, r6
 8005948:	f7fa fd60 	bl	800040c <text_append>
 800594c:	f7fb f8b5 	bl	8000aba <rtos_text>
 8005950:	4934      	ldr	r1, [pc, #208]	@ (8005a24 <main+0xa40>)
 8005952:	f7fa fd5b 	bl	800040c <text_append>
 8005956:	0020      	movs	r0, r4
 8005958:	f7fb feeb 	bl	8001732 <send>
 800595c:	2200      	movs	r2, #0
 800595e:	4b24      	ldr	r3, [pc, #144]	@ (80059f0 <main+0xa0c>)
 8005960:	2101      	movs	r1, #1
 8005962:	0020      	movs	r0, r4
 8005964:	54e2      	strb	r2, [r4, r3]
 8005966:	f7fd fe03 	bl	8003570 <recorder_scenario>
 800596a:	492f      	ldr	r1, [pc, #188]	@ (8005a28 <main+0xa44>)
 800596c:	6820      	ldr	r0, [r4, #0]
 800596e:	f7fb fed5 	bl	800171c <console_echo.isra.0>
 8005972:	e05b      	b.n	8005a2c <main+0xa48>
 8005974:	fffffeff 	.word	0xfffffeff
 8005978:	20000160 	.word	0x20000160
 800597c:	20000324 	.word	0x20000324
 8005980:	40013000 	.word	0x40013000
 8005984:	080076a4 	.word	0x080076a4
 8005988:	200002e0 	.word	0x200002e0
 800598c:	50000400 	.word	0x50000400
 8005990:	fffff7ff 	.word	0xfffff7ff
 8005994:	200000e0 	.word	0x200000e0
 8005998:	080076d0 	.word	0x080076d0
 800599c:	e000ed00 	.word	0xe000ed00
 80059a0:	080076d8 	.word	0x080076d8
 80059a4:	080000c1 	.word	0x080000c1
 80059a8:	08000115 	.word	0x08000115
 80059ac:	08000155 	.word	0x08000155
 80059b0:	0800017d 	.word	0x0800017d
 80059b4:	08000199 	.word	0x08000199
 80059b8:	080001a5 	.word	0x080001a5
 80059bc:	080001b1 	.word	0x080001b1
 80059c0:	080001bd 	.word	0x080001bd
 80059c4:	080001e1 	.word	0x080001e1
 80059c8:	080079fb 	.word	0x080079fb
 80059cc:	08007a0c 	.word	0x08007a0c
 80059d0:	10110000 	.word	0x10110000
 80059d4:	e000e100 	.word	0xe000e100
 80059d8:	40013800 	.word	0x40013800
 80059dc:	40004400 	.word	0x40004400
 80059e0:	200022d0 	.word	0x200022d0
 80059e4:	000008d8 	.word	0x000008d8
 80059e8:	00004e20 	.word	0x00004e20
 80059ec:	000008c7 	.word	0x000008c7
 80059f0:	000008ca 	.word	0x000008ca
 80059f4:	000007b9 	.word	0x000007b9
 80059f8:	000007bc 	.word	0x000007bc
 80059fc:	08007a12 	.word	0x08007a12
 8005a00:	08007a24 	.word	0x08007a24
 8005a04:	08007a46 	.word	0x08007a46
 8005a08:	000008ce 	.word	0x000008ce
 8005a0c:	000008c9 	.word	0x000008c9
 8005a10:	08007a6e 	.word	0x08007a6e
 8005a14:	080077fd 	.word	0x080077fd
 8005a18:	000008cf 	.word	0x000008cf
 8005a1c:	080079e8 	.word	0x080079e8
 8005a20:	080079d7 	.word	0x080079d7
 8005a24:	08007a7c 	.word	0x08007a7c
 8005a28:	08007a8b 	.word	0x08007a8b
 8005a2c:	4da4      	ldr	r5, [pc, #656]	@ (8005cc0 <main+0xcdc>)
 8005a2e:	61ac      	str	r4, [r5, #24]
 8005a30:	f7fb f83e 	bl	8000ab0 <now>
 8005a34:	4fa3      	ldr	r7, [pc, #652]	@ (8005cc4 <main+0xce0>)
 8005a36:	220c      	movs	r2, #12
 8005a38:	67b8      	str	r0, [r7, #120]	@ 0x78
 8005a3a:	67f9      	str	r1, [r7, #124]	@ 0x7c
 8005a3c:	2100      	movs	r1, #0
 8005a3e:	a81b      	add	r0, sp, #108	@ 0x6c
 8005a40:	f001 fd0a 	bl	8007458 <memset>
 8005a44:	2398      	movs	r3, #152	@ 0x98
 8005a46:	20a0      	movs	r0, #160	@ 0xa0
 8005a48:	021b      	lsls	r3, r3, #8
 8005a4a:	9319      	str	r3, [sp, #100]	@ 0x64
 8005a4c:	2301      	movs	r3, #1
 8005a4e:	a919      	add	r1, sp, #100	@ 0x64
 8005a50:	05c0      	lsls	r0, r0, #23
 8005a52:	931a      	str	r3, [sp, #104]	@ 0x68
 8005a54:	f7fb f972 	bl	8000d3c <HAL_GPIO_Init>
 8005a58:	2340      	movs	r3, #64	@ 0x40
 8005a5a:	489b      	ldr	r0, [pc, #620]	@ (8005cc8 <main+0xce4>)
 8005a5c:	a919      	add	r1, sp, #100	@ 0x64
 8005a5e:	9319      	str	r3, [sp, #100]	@ 0x64
 8005a60:	f7fb f96c 	bl	8000d3c <HAL_GPIO_Init>
 8005a64:	2350      	movs	r3, #80	@ 0x50
 8005a66:	9314      	str	r3, [sp, #80]	@ 0x50
 8005a68:	9e14      	ldr	r6, [sp, #80]	@ 0x50
 8005a6a:	429e      	cmp	r6, r3
 8005a6c:	d075      	beq.n	8005b5a <main+0xb76>
 8005a6e:	f7fc ff0f 	bl	8002890 <rtos_assert>
 8005a72:	2220      	movs	r2, #32
 8005a74:	6fcd      	ldr	r5, [r1, #124]	@ 0x7c
 8005a76:	9003      	str	r0, [sp, #12]
 8005a78:	432a      	orrs	r2, r5
 8005a7a:	67ca      	str	r2, [r1, #124]	@ 0x7c
 8005a7c:	e596      	b.n	80055ac <main+0x5c8>
 8005a7e:	2302      	movs	r3, #2
 8005a80:	e549      	b.n	8005516 <main+0x532>
 8005a82:	4b92      	ldr	r3, [pc, #584]	@ (8005ccc <main+0xce8>)
 8005a84:	a906      	add	r1, sp, #24
 8005a86:	781b      	ldrb	r3, [r3, #0]
 8005a88:	6975      	ldr	r5, [r6, #20]
 8005a8a:	700b      	strb	r3, [r1, #0]
 8005a8c:	6930      	ldr	r0, [r6, #16]
 8005a8e:	2301      	movs	r3, #1
 8005a90:	aa16      	add	r2, sp, #88	@ 0x58
 8005a92:	47a8      	blx	r5
 8005a94:	1e05      	subs	r5, r0, #0
 8005a96:	d000      	beq.n	8005a9a <main+0xab6>
 8005a98:	e721      	b.n	80058de <main+0x8fa>
 8005a9a:	270a      	movs	r7, #10
 8005a9c:	ab04      	add	r3, sp, #16
 8005a9e:	18ff      	adds	r7, r7, r3
 8005aa0:	0039      	movs	r1, r7
 8005aa2:	9803      	ldr	r0, [sp, #12]
 8005aa4:	f7fa fd3c 	bl	8000520 <read_status>
 8005aa8:	1e05      	subs	r5, r0, #0
 8005aaa:	d000      	beq.n	8005aae <main+0xaca>
 8005aac:	e717      	b.n	80058de <main+0x8fa>
 8005aae:	2202      	movs	r2, #2
 8005ab0:	783b      	ldrb	r3, [r7, #0]
 8005ab2:	4213      	tst	r3, r2
 8005ab4:	d100      	bne.n	8005ab8 <main+0xad4>
 8005ab6:	e711      	b.n	80058dc <main+0x8f8>
 8005ab8:	4b85      	ldr	r3, [pc, #532]	@ (8005cd0 <main+0xcec>)
 8005aba:	aa16      	add	r2, sp, #88	@ 0x58
 8005abc:	9319      	str	r3, [sp, #100]	@ 0x64
 8005abe:	4b85      	ldr	r3, [pc, #532]	@ (8005cd4 <main+0xcf0>)
 8005ac0:	a919      	add	r1, sp, #100	@ 0x64
 8005ac2:	931a      	str	r3, [sp, #104]	@ 0x68
 8005ac4:	6975      	ldr	r5, [r6, #20]
 8005ac6:	2308      	movs	r3, #8
 8005ac8:	6930      	ldr	r0, [r6, #16]
 8005aca:	47a8      	blx	r5
 8005acc:	1e05      	subs	r5, r0, #0
 8005ace:	d000      	beq.n	8005ad2 <main+0xaee>
 8005ad0:	e705      	b.n	80058de <main+0x8fa>
 8005ad2:	2701      	movs	r7, #1
 8005ad4:	ab14      	add	r3, sp, #80	@ 0x50
 8005ad6:	71df      	strb	r7, [r3, #7]
 8005ad8:	6930      	ldr	r0, [r6, #16]
 8005ada:	69b3      	ldr	r3, [r6, #24]
 8005adc:	4798      	blx	r3
 8005ade:	9005      	str	r0, [sp, #20]
 8005ae0:	230b      	movs	r3, #11
 8005ae2:	aa04      	add	r2, sp, #16
 8005ae4:	189b      	adds	r3, r3, r2
 8005ae6:	0019      	movs	r1, r3
 8005ae8:	9803      	ldr	r0, [sp, #12]
 8005aea:	f7fa fd19 	bl	8000520 <read_status>
 8005aee:	1e05      	subs	r5, r0, #0
 8005af0:	d000      	beq.n	8005af4 <main+0xb10>
 8005af2:	e6f4      	b.n	80058de <main+0x8fa>
 8005af4:	ab04      	add	r3, sp, #16
 8005af6:	7adb      	ldrb	r3, [r3, #11]
 8005af8:	423b      	tst	r3, r7
 8005afa:	d121      	bne.n	8005b40 <main+0xb5c>
 8005afc:	2343      	movs	r3, #67	@ 0x43
 8005afe:	aa04      	add	r2, sp, #16
 8005b00:	189b      	adds	r3, r3, r2
 8005b02:	0019      	movs	r1, r3
 8005b04:	9803      	ldr	r0, [sp, #12]
 8005b06:	f7fc fb1b 	bl	8002140 <read_scratch>
 8005b0a:	1e05      	subs	r5, r0, #0
 8005b0c:	d000      	beq.n	8005b10 <main+0xb2c>
 8005b0e:	e6e6      	b.n	80058de <main+0x8fa>
 8005b10:	2343      	movs	r3, #67	@ 0x43
 8005b12:	a804      	add	r0, sp, #16
 8005b14:	181b      	adds	r3, r3, r0
 8005b16:	2204      	movs	r2, #4
 8005b18:	0018      	movs	r0, r3
 8005b1a:	496f      	ldr	r1, [pc, #444]	@ (8005cd8 <main+0xcf4>)
 8005b1c:	f001 fcbe 	bl	800749c <memcmp>
 8005b20:	2800      	cmp	r0, #0
 8005b22:	d000      	beq.n	8005b26 <main+0xb42>
 8005b24:	e6da      	b.n	80058dc <main+0x8f8>
 8005b26:	228d      	movs	r2, #141	@ 0x8d
 8005b28:	2100      	movs	r1, #0
 8005b2a:	4b6c      	ldr	r3, [pc, #432]	@ (8005cdc <main+0xcf8>)
 8005b2c:	0112      	lsls	r2, r2, #4
 8005b2e:	5499      	strb	r1, [r3, r2]
 8005b30:	4b64      	ldr	r3, [pc, #400]	@ (8005cc4 <main+0xce0>)
 8005b32:	486b      	ldr	r0, [pc, #428]	@ (8005ce0 <main+0xcfc>)
 8005b34:	6c99      	ldr	r1, [r3, #72]	@ 0x48
 8005b36:	3110      	adds	r1, #16
 8005b38:	f7fc fb4d 	bl	80021d6 <snapshot_scan>
 8005b3c:	0005      	movs	r5, r0
 8005b3e:	e6ce      	b.n	80058de <main+0x8fa>
 8005b40:	0039      	movs	r1, r7
 8005b42:	69f3      	ldr	r3, [r6, #28]
 8005b44:	6930      	ldr	r0, [r6, #16]
 8005b46:	4798      	blx	r3
 8005b48:	69b3      	ldr	r3, [r6, #24]
 8005b4a:	6930      	ldr	r0, [r6, #16]
 8005b4c:	4798      	blx	r3
 8005b4e:	9b05      	ldr	r3, [sp, #20]
 8005b50:	1ac0      	subs	r0, r0, r3
 8005b52:	2813      	cmp	r0, #19
 8005b54:	d9c4      	bls.n	8005ae0 <main+0xafc>
 8005b56:	2502      	movs	r5, #2
 8005b58:	e6c1      	b.n	80058de <main+0x8fa>
 8005b5a:	4c62      	ldr	r4, [pc, #392]	@ (8005ce4 <main+0xd00>)
 8005b5c:	9b14      	ldr	r3, [sp, #80]	@ 0x50
 8005b5e:	4b62      	ldr	r3, [pc, #392]	@ (8005ce8 <main+0xd04>)
 8005b60:	0020      	movs	r0, r4
 8005b62:	6023      	str	r3, [r4, #0]
 8005b64:	2302      	movs	r3, #2
 8005b66:	63e3      	str	r3, [r4, #60]	@ 0x3c
 8005b68:	33be      	adds	r3, #190	@ 0xbe
 8005b6a:	6423      	str	r3, [r4, #64]	@ 0x40
 8005b6c:	f7fd f932 	bl	8002dd4 <xQueueGenericReset.constprop.0.isra.0>
 8005b70:	0023      	movs	r3, r4
 8005b72:	2100      	movs	r1, #0
 8005b74:	334c      	adds	r3, #76	@ 0x4c
 8005b76:	9613      	str	r6, [sp, #76]	@ 0x4c
 8005b78:	7019      	strb	r1, [r3, #0]
 8005b7a:	9b13      	ldr	r3, [sp, #76]	@ 0x4c
 8005b7c:	637c      	str	r4, [r7, #52]	@ 0x34
 8005b7e:	2b50      	cmp	r3, #80	@ 0x50
 8005b80:	d000      	beq.n	8005b84 <main+0xba0>
 8005b82:	e774      	b.n	8005a6e <main+0xa8a>
 8005b84:	0026      	movs	r6, r4
 8005b86:	9b13      	ldr	r3, [sp, #76]	@ 0x4c
 8005b88:	4b58      	ldr	r3, [pc, #352]	@ (8005cec <main+0xd08>)
 8005b8a:	2001      	movs	r0, #1
 8005b8c:	6523      	str	r3, [r4, #80]	@ 0x50
 8005b8e:	0023      	movs	r3, r4
 8005b90:	22c0      	movs	r2, #192	@ 0xc0
 8005b92:	368c      	adds	r6, #140	@ 0x8c
 8005b94:	6030      	str	r0, [r6, #0]
 8005b96:	3e3c      	subs	r6, #60	@ 0x3c
 8005b98:	3390      	adds	r3, #144	@ 0x90
 8005b9a:	0030      	movs	r0, r6
 8005b9c:	601a      	str	r2, [r3, #0]
 8005b9e:	f7fd f919 	bl	8002dd4 <xQueueGenericReset.constprop.0.isra.0>
 8005ba2:	2100      	movs	r1, #0
 8005ba4:	6b7b      	ldr	r3, [r7, #52]	@ 0x34
 8005ba6:	349c      	adds	r4, #156	@ 0x9c
 8005ba8:	7021      	strb	r1, [r4, #0]
 8005baa:	633e      	str	r6, [r7, #48]	@ 0x30
 8005bac:	428b      	cmp	r3, r1
 8005bae:	d100      	bne.n	8005bb2 <main+0xbce>
 8005bb0:	e75d      	b.n	8005a6e <main+0xa8a>
 8005bb2:	4b4f      	ldr	r3, [pc, #316]	@ (8005cf0 <main+0xd0c>)
 8005bb4:	22b0      	movs	r2, #176	@ 0xb0
 8005bb6:	9301      	str	r3, [sp, #4]
 8005bb8:	4b4e      	ldr	r3, [pc, #312]	@ (8005cf4 <main+0xd10>)
 8005bba:	494f      	ldr	r1, [pc, #316]	@ (8005cf8 <main+0xd14>)
 8005bbc:	9300      	str	r3, [sp, #0]
 8005bbe:	484f      	ldr	r0, [pc, #316]	@ (8005cfc <main+0xd18>)
 8005bc0:	2304      	movs	r3, #4
 8005bc2:	f7fd f83b 	bl	8002c3c <xTaskCreateStatic.constprop.0>
 8005bc6:	4c4e      	ldr	r4, [pc, #312]	@ (8005d00 <main+0xd1c>)
 8005bc8:	4b4e      	ldr	r3, [pc, #312]	@ (8005d04 <main+0xd20>)
 8005bca:	6260      	str	r0, [r4, #36]	@ 0x24
 8005bcc:	9301      	str	r3, [sp, #4]
 8005bce:	4b4e      	ldr	r3, [pc, #312]	@ (8005d08 <main+0xd24>)
 8005bd0:	22e0      	movs	r2, #224	@ 0xe0
 8005bd2:	494e      	ldr	r1, [pc, #312]	@ (8005d0c <main+0xd28>)
 8005bd4:	9300      	str	r3, [sp, #0]
 8005bd6:	484e      	ldr	r0, [pc, #312]	@ (8005d10 <main+0xd2c>)
 8005bd8:	2303      	movs	r3, #3
 8005bda:	f7fd f82f 	bl	8002c3c <xTaskCreateStatic.constprop.0>
 8005bde:	22a0      	movs	r2, #160	@ 0xa0
 8005be0:	4b4c      	ldr	r3, [pc, #304]	@ (8005d14 <main+0xd30>)
 8005be2:	62a0      	str	r0, [r4, #40]	@ 0x28
 8005be4:	9301      	str	r3, [sp, #4]
 8005be6:	4b4c      	ldr	r3, [pc, #304]	@ (8005d18 <main+0xd34>)
 8005be8:	494c      	ldr	r1, [pc, #304]	@ (8005d1c <main+0xd38>)
 8005bea:	9300      	str	r3, [sp, #0]
 8005bec:	0052      	lsls	r2, r2, #1
 8005bee:	2302      	movs	r3, #2
 8005bf0:	484b      	ldr	r0, [pc, #300]	@ (8005d20 <main+0xd3c>)
 8005bf2:	f7fd f823 	bl	8002c3c <xTaskCreateStatic.constprop.0>
 8005bf6:	4b4b      	ldr	r3, [pc, #300]	@ (8005d24 <main+0xd40>)
 8005bf8:	62e0      	str	r0, [r4, #44]	@ 0x2c
 8005bfa:	9301      	str	r3, [sp, #4]
 8005bfc:	4b4a      	ldr	r3, [pc, #296]	@ (8005d28 <main+0xd44>)
 8005bfe:	22e0      	movs	r2, #224	@ 0xe0
 8005c00:	494a      	ldr	r1, [pc, #296]	@ (8005d2c <main+0xd48>)
 8005c02:	9300      	str	r3, [sp, #0]
 8005c04:	484a      	ldr	r0, [pc, #296]	@ (8005d30 <main+0xd4c>)
 8005c06:	2301      	movs	r3, #1
 8005c08:	f7fd f818 	bl	8002c3c <xTaskCreateStatic.constprop.0>
 8005c0c:	4b49      	ldr	r3, [pc, #292]	@ (8005d34 <main+0xd50>)
 8005c0e:	6320      	str	r0, [r4, #48]	@ 0x30
 8005c10:	9301      	str	r3, [sp, #4]
 8005c12:	4b49      	ldr	r3, [pc, #292]	@ (8005d38 <main+0xd54>)
 8005c14:	2280      	movs	r2, #128	@ 0x80
 8005c16:	9300      	str	r3, [sp, #0]
 8005c18:	4948      	ldr	r1, [pc, #288]	@ (8005d3c <main+0xd58>)
 8005c1a:	2301      	movs	r3, #1
 8005c1c:	4848      	ldr	r0, [pc, #288]	@ (8005d40 <main+0xd5c>)
 8005c1e:	f7fd f80d 	bl	8002c3c <xTaskCreateStatic.constprop.0>
 8005c22:	0023      	movs	r3, r4
 8005c24:	6360      	str	r0, [r4, #52]	@ 0x34
 8005c26:	3324      	adds	r3, #36	@ 0x24
 8005c28:	9a04      	ldr	r2, [sp, #16]
 8005c2a:	0092      	lsls	r2, r2, #2
 8005c2c:	58d2      	ldr	r2, [r2, r3]
 8005c2e:	2a00      	cmp	r2, #0
 8005c30:	d100      	bne.n	8005c34 <main+0xc50>
 8005c32:	e71c      	b.n	8005a6e <main+0xa8a>
 8005c34:	9a04      	ldr	r2, [sp, #16]
 8005c36:	3201      	adds	r2, #1
 8005c38:	9204      	str	r2, [sp, #16]
 8005c3a:	2a05      	cmp	r2, #5
 8005c3c:	d1f4      	bne.n	8005c28 <main+0xc44>
 8005c3e:	2301      	movs	r3, #1
 8005c40:	742b      	strb	r3, [r5, #16]
 8005c42:	ab16      	add	r3, sp, #88	@ 0x58
 8005c44:	0019      	movs	r1, r3
 8005c46:	4a3f      	ldr	r2, [pc, #252]	@ (8005d44 <main+0xd60>)
 8005c48:	7816      	ldrb	r6, [r2, #0]
 8005c4a:	3201      	adds	r2, #1
 8005c4c:	701e      	strb	r6, [r3, #0]
 8005c4e:	3301      	adds	r3, #1
 8005c50:	2e00      	cmp	r6, #0
 8005c52:	d1f9      	bne.n	8005c48 <main+0xc64>
 8005c54:	4b3c      	ldr	r3, [pc, #240]	@ (8005d48 <main+0xd64>)
 8005c56:	2260      	movs	r2, #96	@ 0x60
 8005c58:	63a3      	str	r3, [r4, #56]	@ 0x38
 8005c5a:	9301      	str	r3, [sp, #4]
 8005c5c:	4b3b      	ldr	r3, [pc, #236]	@ (8005d4c <main+0xd68>)
 8005c5e:	483c      	ldr	r0, [pc, #240]	@ (8005d50 <main+0xd6c>)
 8005c60:	9300      	str	r3, [sp, #0]
 8005c62:	0033      	movs	r3, r6
 8005c64:	f7fc ffea 	bl	8002c3c <xTaskCreateStatic.constprop.0>
 8005c68:	6220      	str	r0, [r4, #32]
 8005c6a:	2800      	cmp	r0, #0
 8005c6c:	d014      	beq.n	8005c98 <main+0xcb4>
 8005c6e:	b672      	cpsid	i
 8005c70:	2301      	movs	r3, #1
 8005c72:	2101      	movs	r1, #1
 8005c74:	2014      	movs	r0, #20
 8005c76:	4a37      	ldr	r2, [pc, #220]	@ (8005d54 <main+0xd70>)
 8005c78:	425b      	negs	r3, r3
 8005c7a:	6013      	str	r3, [r2, #0]
 8005c7c:	4b11      	ldr	r3, [pc, #68]	@ (8005cc4 <main+0xce0>)
 8005c7e:	6219      	str	r1, [r3, #32]
 8005c80:	6056      	str	r6, [r2, #4]
 8005c82:	696b      	ldr	r3, [r5, #20]
 8005c84:	6adb      	ldr	r3, [r3, #44]	@ 0x2c
 8005c86:	185b      	adds	r3, r3, r1
 8005c88:	4933      	ldr	r1, [pc, #204]	@ (8005d58 <main+0xd74>)
 8005c8a:	2b04      	cmp	r3, #4
 8005c8c:	d90a      	bls.n	8005ca4 <main+0xcc0>
 8005c8e:	6968      	ldr	r0, [r5, #20]
 8005c90:	f7fc fe22 	bl	80028d8 <rtos_trace_in>
 8005c94:	f000 f90e 	bl	8005eb4 <xPortStartScheduler>
 8005c98:	4b30      	ldr	r3, [pc, #192]	@ (8005d5c <main+0xd78>)
 8005c9a:	2100      	movs	r1, #0
 8005c9c:	4830      	ldr	r0, [pc, #192]	@ (8005d60 <main+0xd7c>)
 8005c9e:	6d9b      	ldr	r3, [r3, #88]	@ 0x58
 8005ca0:	f7fc fd60 	bl	8002764 <fatal>
 8005ca4:	0004      	movs	r4, r0
 8005ca6:	435c      	muls	r4, r3
 8005ca8:	5864      	ldr	r4, [r4, r1]
 8005caa:	2c00      	cmp	r4, #0
 8005cac:	d006      	beq.n	8005cbc <main+0xcd8>
 8005cae:	6969      	ldr	r1, [r5, #20]
 8005cb0:	68d3      	ldr	r3, [r2, #12]
 8005cb2:	6ac8      	ldr	r0, [r1, #44]	@ 0x2c
 8005cb4:	0200      	lsls	r0, r0, #8
 8005cb6:	4318      	orrs	r0, r3
 8005cb8:	f7fc fd76 	bl	80027a8 <rtos_ready_failure>
 8005cbc:	3301      	adds	r3, #1
 8005cbe:	e7e4      	b.n	8005c8a <main+0xca6>
 8005cc0:	200000e0 	.word	0x200000e0
 8005cc4:	200002e0 	.word	0x200002e0
 8005cc8:	50000400 	.word	0x50000400
 8005ccc:	0800798b 	.word	0x0800798b
 8005cd0:	00f07f02 	.word	0x00f07f02
 8005cd4:	a532524c 	.word	0xa532524c
 8005cd8:	0800771f 	.word	0x0800771f
 8005cdc:	200022d0 	.word	0x200022d0
 8005ce0:	200025dc 	.word	0x200025dc
 8005ce4:	20000360 	.word	0x20000360
 8005ce8:	20002150 	.word	0x20002150
 8005cec:	20002090 	.word	0x20002090
 8005cf0:	20001b60 	.word	0x20001b60
 8005cf4:	20001dd0 	.word	0x20001dd0
 8005cf8:	08007a9d 	.word	0x08007a9d
 8005cfc:	08003d09 	.word	0x08003d09
 8005d00:	20000260 	.word	0x20000260
 8005d04:	20001bc8 	.word	0x20001bc8
 8005d08:	200017dc 	.word	0x200017dc
 8005d0c:	08007aa3 	.word	0x08007aa3
 8005d10:	08003499 	.word	0x08003499
 8005d14:	20001c30 	.word	0x20001c30
 8005d18:	200012dc 	.word	0x200012dc
 8005d1c:	08007aaa 	.word	0x08007aaa
 8005d20:	08003e8d 	.word	0x08003e8d
 8005d24:	20001c98 	.word	0x20001c98
 8005d28:	20000f5c 	.word	0x20000f5c
 8005d2c:	08007aae 	.word	0x08007aae
 8005d30:	08004621 	.word	0x08004621
 8005d34:	20001d00 	.word	0x20001d00
 8005d38:	20000d5c 	.word	0x20000d5c
 8005d3c:	08007ab6 	.word	0x08007ab6
 8005d40:	08004a95 	.word	0x08004a95
 8005d44:	08007abe 	.word	0x08007abe
 8005d48:	20001d68 	.word	0x20001d68
 8005d4c:	20000bdc 	.word	0x20000bdc
 8005d50:	08001b65 	.word	0x08001b65
 8005d54:	20000160 	.word	0x20000160
 8005d58:	200001e8 	.word	0x200001e8
 8005d5c:	080076d0 	.word	0x080076d0
 8005d60:	08007ac3 	.word	0x08007ac3

08005d64 <prvTaskExitError>:
 8005d64:	2300      	movs	r3, #0
 8005d66:	b507      	push	{r0, r1, r2, lr}
 8005d68:	9301      	str	r3, [sp, #4]
 8005d6a:	4b05      	ldr	r3, [pc, #20]	@ (8005d80 <prvTaskExitError+0x1c>)
 8005d6c:	681b      	ldr	r3, [r3, #0]
 8005d6e:	3301      	adds	r3, #1
 8005d70:	d001      	beq.n	8005d76 <prvTaskExitError+0x12>
 8005d72:	f7fc fd8d 	bl	8002890 <rtos_assert>
 8005d76:	b672      	cpsid	i
 8005d78:	9b01      	ldr	r3, [sp, #4]
 8005d7a:	2b00      	cmp	r3, #0
 8005d7c:	d0fc      	beq.n	8005d78 <prvTaskExitError+0x14>
 8005d7e:	bd07      	pop	{r0, r1, r2, pc}
 8005d80:	2000000c 	.word	0x2000000c

08005d84 <vPortYield>:
 8005d84:	2280      	movs	r2, #128	@ 0x80
 8005d86:	4b04      	ldr	r3, [pc, #16]	@ (8005d98 <vPortYield+0x14>)
 8005d88:	0552      	lsls	r2, r2, #21
 8005d8a:	601a      	str	r2, [r3, #0]
 8005d8c:	f3bf 8f4f 	dsb	sy
 8005d90:	f3bf 8f6f 	isb	sy
 8005d94:	4770      	bx	lr
 8005d96:	46c0      	nop			@ (mov r8, r8)
 8005d98:	e000ed04 	.word	0xe000ed04

08005d9c <vPortEnterCritical>:
 8005d9c:	b672      	cpsid	i
 8005d9e:	4a04      	ldr	r2, [pc, #16]	@ (8005db0 <vPortEnterCritical+0x14>)
 8005da0:	6813      	ldr	r3, [r2, #0]
 8005da2:	3301      	adds	r3, #1
 8005da4:	6013      	str	r3, [r2, #0]
 8005da6:	f3bf 8f4f 	dsb	sy
 8005daa:	f3bf 8f6f 	isb	sy
 8005dae:	4770      	bx	lr
 8005db0:	2000000c 	.word	0x2000000c

08005db4 <vPortExitCritical>:
 8005db4:	4b07      	ldr	r3, [pc, #28]	@ (8005dd4 <vPortExitCritical+0x20>)
 8005db6:	b510      	push	{r4, lr}
 8005db8:	681a      	ldr	r2, [r3, #0]
 8005dba:	2a00      	cmp	r2, #0
 8005dbc:	d101      	bne.n	8005dc2 <vPortExitCritical+0xe>
 8005dbe:	f7fc fd67 	bl	8002890 <rtos_assert>
 8005dc2:	681a      	ldr	r2, [r3, #0]
 8005dc4:	3a01      	subs	r2, #1
 8005dc6:	601a      	str	r2, [r3, #0]
 8005dc8:	681b      	ldr	r3, [r3, #0]
 8005dca:	2b00      	cmp	r3, #0
 8005dcc:	d100      	bne.n	8005dd0 <vPortExitCritical+0x1c>
 8005dce:	b662      	cpsie	i
 8005dd0:	bd10      	pop	{r4, pc}
 8005dd2:	46c0      	nop			@ (mov r8, r8)
 8005dd4:	2000000c 	.word	0x2000000c

08005dd8 <FreeRTOS_SysTick_Handler>:
 8005dd8:	b510      	push	{r4, lr}
 8005dda:	f000 f8c1 	bl	8005f60 <ulSetInterruptMask>
 8005dde:	0004      	movs	r4, r0
 8005de0:	f7fd f94e 	bl	8003080 <xTaskIncrementTick>
 8005de4:	2800      	cmp	r0, #0
 8005de6:	d003      	beq.n	8005df0 <FreeRTOS_SysTick_Handler+0x18>
 8005de8:	2280      	movs	r2, #128	@ 0x80
 8005dea:	4b03      	ldr	r3, [pc, #12]	@ (8005df8 <FreeRTOS_SysTick_Handler+0x20>)
 8005dec:	0552      	lsls	r2, r2, #21
 8005dee:	601a      	str	r2, [r3, #0]
 8005df0:	0020      	movs	r0, r4
 8005df2:	f000 f8b9 	bl	8005f68 <vClearInterruptMask>
 8005df6:	bd10      	pop	{r4, pc}
 8005df8:	e000ed04 	.word	0xe000ed04

08005dfc <vPortSVCHandler_C>:
 8005dfc:	b510      	push	{r4, lr}
 8005dfe:	6983      	ldr	r3, [r0, #24]
 8005e00:	3b02      	subs	r3, #2
 8005e02:	781b      	ldrb	r3, [r3, #0]
 8005e04:	2b64      	cmp	r3, #100	@ 0x64
 8005e06:	d102      	bne.n	8005e0e <vPortSVCHandler_C+0x12>
 8005e08:	f000 f88a 	bl	8005f20 <vRestoreContextOfFirstTask>
 8005e0c:	bd10      	pop	{r4, pc}
 8005e0e:	f7fc fd3f 	bl	8002890 <rtos_assert>
	...

08005e14 <pxPortInitialiseStack>:
 8005e14:	b510      	push	{r4, lr}
 8005e16:	2480      	movs	r4, #128	@ 0x80
 8005e18:	1f03      	subs	r3, r0, #4
 8005e1a:	0464      	lsls	r4, r4, #17
 8005e1c:	601c      	str	r4, [r3, #0]
 8005e1e:	3b04      	subs	r3, #4
 8005e20:	6019      	str	r1, [r3, #0]
 8005e22:	4917      	ldr	r1, [pc, #92]	@ (8005e80 <pxPortInitialiseStack+0x6c>)
 8005e24:	3b04      	subs	r3, #4
 8005e26:	6019      	str	r1, [r3, #0]
 8005e28:	4916      	ldr	r1, [pc, #88]	@ (8005e84 <pxPortInitialiseStack+0x70>)
 8005e2a:	3b04      	subs	r3, #4
 8005e2c:	6019      	str	r1, [r3, #0]
 8005e2e:	4916      	ldr	r1, [pc, #88]	@ (8005e88 <pxPortInitialiseStack+0x74>)
 8005e30:	3b04      	subs	r3, #4
 8005e32:	6019      	str	r1, [r3, #0]
 8005e34:	4915      	ldr	r1, [pc, #84]	@ (8005e8c <pxPortInitialiseStack+0x78>)
 8005e36:	3b04      	subs	r3, #4
 8005e38:	6019      	str	r1, [r3, #0]
 8005e3a:	4915      	ldr	r1, [pc, #84]	@ (8005e90 <pxPortInitialiseStack+0x7c>)
 8005e3c:	3b04      	subs	r3, #4
 8005e3e:	6019      	str	r1, [r3, #0]
 8005e40:	3b04      	subs	r3, #4
 8005e42:	601a      	str	r2, [r3, #0]
 8005e44:	4a13      	ldr	r2, [pc, #76]	@ (8005e94 <pxPortInitialiseStack+0x80>)
 8005e46:	3b04      	subs	r3, #4
 8005e48:	601a      	str	r2, [r3, #0]
 8005e4a:	4a13      	ldr	r2, [pc, #76]	@ (8005e98 <pxPortInitialiseStack+0x84>)
 8005e4c:	3b04      	subs	r3, #4
 8005e4e:	601a      	str	r2, [r3, #0]
 8005e50:	4a12      	ldr	r2, [pc, #72]	@ (8005e9c <pxPortInitialiseStack+0x88>)
 8005e52:	3b04      	subs	r3, #4
 8005e54:	601a      	str	r2, [r3, #0]
 8005e56:	4a12      	ldr	r2, [pc, #72]	@ (8005ea0 <pxPortInitialiseStack+0x8c>)
 8005e58:	3b04      	subs	r3, #4
 8005e5a:	601a      	str	r2, [r3, #0]
 8005e5c:	4a11      	ldr	r2, [pc, #68]	@ (8005ea4 <pxPortInitialiseStack+0x90>)
 8005e5e:	3b04      	subs	r3, #4
 8005e60:	601a      	str	r2, [r3, #0]
 8005e62:	4a11      	ldr	r2, [pc, #68]	@ (8005ea8 <pxPortInitialiseStack+0x94>)
 8005e64:	3b04      	subs	r3, #4
 8005e66:	601a      	str	r2, [r3, #0]
 8005e68:	4a10      	ldr	r2, [pc, #64]	@ (8005eac <pxPortInitialiseStack+0x98>)
 8005e6a:	3b04      	subs	r3, #4
 8005e6c:	601a      	str	r2, [r3, #0]
 8005e6e:	4a10      	ldr	r2, [pc, #64]	@ (8005eb0 <pxPortInitialiseStack+0x9c>)
 8005e70:	3b04      	subs	r3, #4
 8005e72:	601a      	str	r2, [r3, #0]
 8005e74:	2303      	movs	r3, #3
 8005e76:	3844      	subs	r0, #68	@ 0x44
 8005e78:	425b      	negs	r3, r3
 8005e7a:	6003      	str	r3, [r0, #0]
 8005e7c:	bd10      	pop	{r4, pc}
 8005e7e:	46c0      	nop			@ (mov r8, r8)
 8005e80:	08005d65 	.word	0x08005d65
 8005e84:	12121212 	.word	0x12121212
 8005e88:	03030303 	.word	0x03030303
 8005e8c:	02020202 	.word	0x02020202
 8005e90:	01010101 	.word	0x01010101
 8005e94:	11111111 	.word	0x11111111
 8005e98:	10101010 	.word	0x10101010
 8005e9c:	09090909 	.word	0x09090909
 8005ea0:	08080808 	.word	0x08080808
 8005ea4:	07070707 	.word	0x07070707
 8005ea8:	06060606 	.word	0x06060606
 8005eac:	05050505 	.word	0x05050505
 8005eb0:	04040404 	.word	0x04040404

08005eb4 <xPortStartScheduler>:
 8005eb4:	4b13      	ldr	r3, [pc, #76]	@ (8005f04 <xPortStartScheduler+0x50>)
 8005eb6:	b510      	push	{r4, lr}
 8005eb8:	681a      	ldr	r2, [r3, #0]
 8005eba:	4b13      	ldr	r3, [pc, #76]	@ (8005f08 <xPortStartScheduler+0x54>)
 8005ebc:	6ad1      	ldr	r1, [r2, #44]	@ 0x2c
 8005ebe:	4299      	cmp	r1, r3
 8005ec0:	d001      	beq.n	8005ec6 <xPortStartScheduler+0x12>
 8005ec2:	f7fc fce5 	bl	8002890 <rtos_assert>
 8005ec6:	4b11      	ldr	r3, [pc, #68]	@ (8005f0c <xPortStartScheduler+0x58>)
 8005ec8:	6b92      	ldr	r2, [r2, #56]	@ 0x38
 8005eca:	429a      	cmp	r2, r3
 8005ecc:	d1f9      	bne.n	8005ec2 <xPortStartScheduler+0xe>
 8005ece:	22ff      	movs	r2, #255	@ 0xff
 8005ed0:	4b0f      	ldr	r3, [pc, #60]	@ (8005f10 <xPortStartScheduler+0x5c>)
 8005ed2:	0412      	lsls	r2, r2, #16
 8005ed4:	6819      	ldr	r1, [r3, #0]
 8005ed6:	2400      	movs	r4, #0
 8005ed8:	430a      	orrs	r2, r1
 8005eda:	601a      	str	r2, [r3, #0]
 8005edc:	22ff      	movs	r2, #255	@ 0xff
 8005ede:	6819      	ldr	r1, [r3, #0]
 8005ee0:	0612      	lsls	r2, r2, #24
 8005ee2:	430a      	orrs	r2, r1
 8005ee4:	601a      	str	r2, [r3, #0]
 8005ee6:	4b0b      	ldr	r3, [pc, #44]	@ (8005f14 <xPortStartScheduler+0x60>)
 8005ee8:	601c      	str	r4, [r3, #0]
 8005eea:	f7fc fcbf 	bl	800286c <vPortSetupTimerInterrupt>
 8005eee:	4b0a      	ldr	r3, [pc, #40]	@ (8005f18 <xPortStartScheduler+0x64>)
 8005ef0:	601c      	str	r4, [r3, #0]
 8005ef2:	f000 f82d 	bl	8005f50 <vStartFirstTask>
 8005ef6:	f7fe fe37 	bl	8004b68 <vTaskSwitchContext>
 8005efa:	f7ff ff33 	bl	8005d64 <prvTaskExitError>
 8005efe:	0020      	movs	r0, r4
 8005f00:	bd10      	pop	{r4, pc}
 8005f02:	46c0      	nop			@ (mov r8, r8)
 8005f04:	e000ed08 	.word	0xe000ed08
 8005f08:	08005fc1 	.word	0x08005fc1
 8005f0c:	08005f71 	.word	0x08005f71
 8005f10:	e000ed20 	.word	0xe000ed20
 8005f14:	e000ed1c 	.word	0xe000ed1c
 8005f18:	2000000c 	.word	0x2000000c
 8005f1c:	00000000 	.word	0x00000000

08005f20 <vRestoreContextOfFirstTask>:
 8005f20:	4a07      	ldr	r2, [pc, #28]	@ (8005f40 <vRestoreContextOfFirstTask+0x20>)
 8005f22:	6811      	ldr	r1, [r2, #0]
 8005f24:	6808      	ldr	r0, [r1, #0]
 8005f26:	c804      	ldmia	r0!, {r2}
 8005f28:	2102      	movs	r1, #2
 8005f2a:	f381 8814 	msr	CONTROL, r1
 8005f2e:	3020      	adds	r0, #32
 8005f30:	f380 8809 	msr	PSP, r0
 8005f34:	f3bf 8f6f 	isb	sy
 8005f38:	4710      	bx	r2
 8005f3a:	46c0      	nop			@ (mov r8, r8)
 8005f3c:	46c0      	nop			@ (mov r8, r8)
 8005f3e:	46c0      	nop			@ (mov r8, r8)
 8005f40:	200000f4 	.word	0x200000f4
	...

08005f50 <vStartFirstTask>:
 8005f50:	b662      	cpsie	i
 8005f52:	f3bf 8f4f 	dsb	sy
 8005f56:	f3bf 8f6f 	isb	sy
 8005f5a:	df64      	svc	100	@ 0x64
 8005f5c:	46c0      	nop			@ (mov r8, r8)
 8005f5e:	46c0      	nop			@ (mov r8, r8)

08005f60 <ulSetInterruptMask>:
 8005f60:	f3ef 8010 	mrs	r0, PRIMASK
 8005f64:	b672      	cpsid	i
 8005f66:	4770      	bx	lr

08005f68 <vClearInterruptMask>:
 8005f68:	f380 8810 	msr	PRIMASK, r0
 8005f6c:	4770      	bx	lr
	...

08005f70 <PendSV_Handler>:
 8005f70:	f3ef 8009 	mrs	r0, PSP
 8005f74:	4a0e      	ldr	r2, [pc, #56]	@ (8005fb0 <PendSV_Handler+0x40>)
 8005f76:	6811      	ldr	r1, [r2, #0]
 8005f78:	3824      	subs	r0, #36	@ 0x24
 8005f7a:	6008      	str	r0, [r1, #0]
 8005f7c:	4673      	mov	r3, lr
 8005f7e:	c0f8      	stmia	r0!, {r3, r4, r5, r6, r7}
 8005f80:	4644      	mov	r4, r8
 8005f82:	464d      	mov	r5, r9
 8005f84:	4656      	mov	r6, sl
 8005f86:	465f      	mov	r7, fp
 8005f88:	c0f0      	stmia	r0!, {r4, r5, r6, r7}
 8005f8a:	b672      	cpsid	i
 8005f8c:	f7fe fdec 	bl	8004b68 <vTaskSwitchContext>
 8005f90:	b662      	cpsie	i
 8005f92:	4a07      	ldr	r2, [pc, #28]	@ (8005fb0 <PendSV_Handler+0x40>)
 8005f94:	6811      	ldr	r1, [r2, #0]
 8005f96:	6808      	ldr	r0, [r1, #0]
 8005f98:	3014      	adds	r0, #20
 8005f9a:	c8f0      	ldmia	r0!, {r4, r5, r6, r7}
 8005f9c:	46a0      	mov	r8, r4
 8005f9e:	46a9      	mov	r9, r5
 8005fa0:	46b2      	mov	sl, r6
 8005fa2:	46bb      	mov	fp, r7
 8005fa4:	f380 8809 	msr	PSP, r0
 8005fa8:	3824      	subs	r0, #36	@ 0x24
 8005faa:	c8f8      	ldmia	r0!, {r3, r4, r5, r6, r7}
 8005fac:	4718      	bx	r3
 8005fae:	46c0      	nop			@ (mov r8, r8)
 8005fb0:	200000f4 	.word	0x200000f4
	...

08005fc0 <SVC_Handler>:
 8005fc0:	2004      	movs	r0, #4
 8005fc2:	4671      	mov	r1, lr
 8005fc4:	4208      	tst	r0, r1
 8005fc6:	d002      	beq.n	8005fce <stacking_used_msp>

08005fc8 <stacking_used_psp>:
 8005fc8:	f3ef 8009 	mrs	r0, PSP
 8005fcc:	e716      	b.n	8005dfc <vPortSVCHandler_C>

08005fce <stacking_used_msp>:
 8005fce:	f3ef 8008 	mrs	r0, MSP
 8005fd2:	e713      	b.n	8005dfc <vPortSVCHandler_C>
 8005fd4:	46c0      	nop			@ (mov r8, r8)
 8005fd6:	46c0      	nop			@ (mov r8, r8)
 8005fd8:	46c0      	nop			@ (mov r8, r8)
 8005fda:	46c0      	nop			@ (mov r8, r8)
 8005fdc:	46c0      	nop			@ (mov r8, r8)
 8005fde:	46c0      	nop			@ (mov r8, r8)

08005fe0 <Reset_Handler>:
 8005fe0:	480d      	ldr	r0, [pc, #52]	@ (8006018 <LoopForever+0x2>)
 8005fe2:	4685      	mov	sp, r0
 8005fe4:	f7fd f844 	bl	8003070 <SystemInit>
 8005fe8:	2100      	movs	r1, #0
 8005fea:	e003      	b.n	8005ff4 <LoopCopyDataInit>

08005fec <CopyDataInit>:
 8005fec:	4b0b      	ldr	r3, [pc, #44]	@ (800601c <LoopForever+0x6>)
 8005fee:	585b      	ldr	r3, [r3, r1]
 8005ff0:	5043      	str	r3, [r0, r1]
 8005ff2:	3104      	adds	r1, #4

08005ff4 <LoopCopyDataInit>:
 8005ff4:	480a      	ldr	r0, [pc, #40]	@ (8006020 <LoopForever+0xa>)
 8005ff6:	4b0b      	ldr	r3, [pc, #44]	@ (8006024 <LoopForever+0xe>)
 8005ff8:	1842      	adds	r2, r0, r1
 8005ffa:	429a      	cmp	r2, r3
 8005ffc:	d3f6      	bcc.n	8005fec <CopyDataInit>
 8005ffe:	4a0a      	ldr	r2, [pc, #40]	@ (8006028 <LoopForever+0x12>)
 8006000:	e002      	b.n	8006008 <LoopFillZerobss>

08006002 <FillZerobss>:
 8006002:	2300      	movs	r3, #0
 8006004:	6013      	str	r3, [r2, #0]
 8006006:	3204      	adds	r2, #4

08006008 <LoopFillZerobss>:
 8006008:	4b08      	ldr	r3, [pc, #32]	@ (800602c <LoopForever+0x16>)
 800600a:	429a      	cmp	r2, r3
 800600c:	d3f9      	bcc.n	8006002 <FillZerobss>
 800600e:	f001 f9ff 	bl	8007410 <__libc_init_array>
 8006012:	f7fe ffe7 	bl	8004fe4 <main>

08006016 <LoopForever>:
 8006016:	e7fe      	b.n	8006016 <LoopForever>
 8006018:	20003000 	.word	0x20003000
 800601c:	08007fa0 	.word	0x08007fa0
 8006020:	20000000 	.word	0x20000000
 8006024:	20000060 	.word	0x20000060
 8006028:	20000060 	.word	0x20000060
 800602c:	20002d00 	.word	0x20002d00

08006030 <ADC1_IRQHandler>:
 8006030:	e7fe      	b.n	8006030 <ADC1_IRQHandler>
	...

08006034 <__ieee754_sqrtf>:
 8006034:	b5f0      	push	{r4, r5, r6, r7, lr}
 8006036:	21ff      	movs	r1, #255	@ 0xff
 8006038:	46c6      	mov	lr, r8
 800603a:	0043      	lsls	r3, r0, #1
 800603c:	0002      	movs	r2, r0
 800603e:	b500      	push	{lr}
 8006040:	1c04      	adds	r4, r0, #0
 8006042:	085b      	lsrs	r3, r3, #1
 8006044:	05c9      	lsls	r1, r1, #23
 8006046:	428b      	cmp	r3, r1
 8006048:	d252      	bcs.n	80060f0 <__ieee754_sqrtf+0xbc>
 800604a:	2b00      	cmp	r3, #0
 800604c:	d04d      	beq.n	80060ea <__ieee754_sqrtf+0xb6>
 800604e:	2800      	cmp	r0, #0
 8006050:	db55      	blt.n	80060fe <__ieee754_sqrtf+0xca>
 8006052:	15c3      	asrs	r3, r0, #23
 8006054:	4201      	tst	r1, r0
 8006056:	d108      	bne.n	800606a <__ieee754_sqrtf+0x36>
 8006058:	2180      	movs	r1, #128	@ 0x80
 800605a:	2300      	movs	r3, #0
 800605c:	0409      	lsls	r1, r1, #16
 800605e:	0052      	lsls	r2, r2, #1
 8006060:	001c      	movs	r4, r3
 8006062:	3301      	adds	r3, #1
 8006064:	420a      	tst	r2, r1
 8006066:	d0fa      	beq.n	800605e <__ieee754_sqrtf+0x2a>
 8006068:	4263      	negs	r3, r4
 800606a:	2480      	movs	r4, #128	@ 0x80
 800606c:	001e      	movs	r6, r3
 800606e:	0252      	lsls	r2, r2, #9
 8006070:	0a52      	lsrs	r2, r2, #9
 8006072:	0424      	lsls	r4, r4, #16
 8006074:	3e7f      	subs	r6, #127	@ 0x7f
 8006076:	4314      	orrs	r4, r2
 8006078:	07db      	lsls	r3, r3, #31
 800607a:	d400      	bmi.n	800607e <__ieee754_sqrtf+0x4a>
 800607c:	0064      	lsls	r4, r4, #1
 800607e:	2280      	movs	r2, #128	@ 0x80
 8006080:	2119      	movs	r1, #25
 8006082:	2700      	movs	r7, #0
 8006084:	2500      	movs	r5, #0
 8006086:	1076      	asrs	r6, r6, #1
 8006088:	0064      	lsls	r4, r4, #1
 800608a:	0452      	lsls	r2, r2, #17
 800608c:	18a8      	adds	r0, r5, r2
 800608e:	0023      	movs	r3, r4
 8006090:	42a0      	cmp	r0, r4
 8006092:	dc02      	bgt.n	800609a <__ieee754_sqrtf+0x66>
 8006094:	1885      	adds	r5, r0, r2
 8006096:	1a23      	subs	r3, r4, r0
 8006098:	18bf      	adds	r7, r7, r2
 800609a:	3901      	subs	r1, #1
 800609c:	005c      	lsls	r4, r3, #1
 800609e:	0852      	lsrs	r2, r2, #1
 80060a0:	2900      	cmp	r1, #0
 80060a2:	d1f3      	bne.n	800608c <__ieee754_sqrtf+0x58>
 80060a4:	2b00      	cmp	r3, #0
 80060a6:	d019      	beq.n	80060dc <__ieee754_sqrtf+0xa8>
 80060a8:	4c1a      	ldr	r4, [pc, #104]	@ (8006114 <__ieee754_sqrtf+0xe0>)
 80060aa:	4d1b      	ldr	r5, [pc, #108]	@ (8006118 <__ieee754_sqrtf+0xe4>)
 80060ac:	6820      	ldr	r0, [r4, #0]
 80060ae:	6829      	ldr	r1, [r5, #0]
 80060b0:	6823      	ldr	r3, [r4, #0]
 80060b2:	4698      	mov	r8, r3
 80060b4:	f000 fe24 	bl	8006d00 <__aeabi_fsub>
 80060b8:	1c01      	adds	r1, r0, #0
 80060ba:	4640      	mov	r0, r8
 80060bc:	f7fe fe42 	bl	8004d44 <__aeabi_fcmple>
 80060c0:	2800      	cmp	r0, #0
 80060c2:	d00b      	beq.n	80060dc <__ieee754_sqrtf+0xa8>
 80060c4:	6820      	ldr	r0, [r4, #0]
 80060c6:	6829      	ldr	r1, [r5, #0]
 80060c8:	f000 f96e 	bl	80063a8 <__aeabi_fadd>
 80060cc:	6824      	ldr	r4, [r4, #0]
 80060ce:	1c01      	adds	r1, r0, #0
 80060d0:	1c20      	adds	r0, r4, #0
 80060d2:	f7fe fe2d 	bl	8004d30 <__aeabi_fcmplt>
 80060d6:	2800      	cmp	r0, #0
 80060d8:	d018      	beq.n	800610c <__ieee754_sqrtf+0xd8>
 80060da:	3702      	adds	r7, #2
 80060dc:	23fc      	movs	r3, #252	@ 0xfc
 80060de:	059b      	lsls	r3, r3, #22
 80060e0:	469c      	mov	ip, r3
 80060e2:	107f      	asrs	r7, r7, #1
 80060e4:	4467      	add	r7, ip
 80060e6:	05f0      	lsls	r0, r6, #23
 80060e8:	19c0      	adds	r0, r0, r7
 80060ea:	bc80      	pop	{r7}
 80060ec:	46b8      	mov	r8, r7
 80060ee:	bdf0      	pop	{r4, r5, r6, r7, pc}
 80060f0:	1c01      	adds	r1, r0, #0
 80060f2:	f000 fcc5 	bl	8006a80 <__aeabi_fmul>
 80060f6:	1c21      	adds	r1, r4, #0
 80060f8:	f000 f956 	bl	80063a8 <__aeabi_fadd>
 80060fc:	e7f5      	b.n	80060ea <__ieee754_sqrtf+0xb6>
 80060fe:	1c01      	adds	r1, r0, #0
 8006100:	f000 fdfe 	bl	8006d00 <__aeabi_fsub>
 8006104:	1c01      	adds	r1, r0, #0
 8006106:	f000 faef 	bl	80066e8 <__aeabi_fdiv>
 800610a:	e7ee      	b.n	80060ea <__ieee754_sqrtf+0xb6>
 800610c:	2301      	movs	r3, #1
 800610e:	3701      	adds	r7, #1
 8006110:	439f      	bics	r7, r3
 8006112:	e7e3      	b.n	80060dc <__ieee754_sqrtf+0xa8>
 8006114:	08007f10 	.word	0x08007f10
 8006118:	08007f0c 	.word	0x08007f0c

0800611c <__ieee754_logf>:
 800611c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 800611e:	46de      	mov	lr, fp
 8006120:	4657      	mov	r7, sl
 8006122:	464e      	mov	r6, r9
 8006124:	4645      	mov	r5, r8
 8006126:	0042      	lsls	r2, r0, #1
 8006128:	b5e0      	push	{r5, r6, r7, lr}
 800612a:	2a00      	cmp	r2, #0
 800612c:	d046      	beq.n	80061bc <__ieee754_logf+0xa0>
 800612e:	1e02      	subs	r2, r0, #0
 8006130:	db4f      	blt.n	80061d2 <__ieee754_logf+0xb6>
 8006132:	21ff      	movs	r1, #255	@ 0xff
 8006134:	05c9      	lsls	r1, r1, #23
 8006136:	4288      	cmp	r0, r1
 8006138:	db00      	blt.n	800613c <__ieee754_logf+0x20>
 800613a:	e0c6      	b.n	80062ca <__ieee754_logf+0x1ae>
 800613c:	2380      	movs	r3, #128	@ 0x80
 800613e:	2100      	movs	r1, #0
 8006140:	041b      	lsls	r3, r3, #16
 8006142:	4298      	cmp	r0, r3
 8006144:	da06      	bge.n	8006154 <__ieee754_logf+0x38>
 8006146:	2198      	movs	r1, #152	@ 0x98
 8006148:	05c9      	lsls	r1, r1, #23
 800614a:	f000 fc99 	bl	8006a80 <__aeabi_fmul>
 800614e:	2119      	movs	r1, #25
 8006150:	0002      	movs	r2, r0
 8006152:	4249      	negs	r1, r1
 8006154:	15d3      	asrs	r3, r2, #23
 8006156:	3b7f      	subs	r3, #127	@ 0x7f
 8006158:	185b      	adds	r3, r3, r1
 800615a:	2180      	movs	r1, #128	@ 0x80
 800615c:	0252      	lsls	r2, r2, #9
 800615e:	0a54      	lsrs	r4, r2, #9
 8006160:	4a83      	ldr	r2, [pc, #524]	@ (8006370 <__ieee754_logf+0x254>)
 8006162:	20fe      	movs	r0, #254	@ 0xfe
 8006164:	0409      	lsls	r1, r1, #16
 8006166:	18a2      	adds	r2, r4, r2
 8006168:	400a      	ands	r2, r1
 800616a:	21fe      	movs	r1, #254	@ 0xfe
 800616c:	0580      	lsls	r0, r0, #22
 800616e:	4050      	eors	r0, r2
 8006170:	15d6      	asrs	r6, r2, #23
 8006172:	4320      	orrs	r0, r4
 8006174:	0589      	lsls	r1, r1, #22
 8006176:	18f6      	adds	r6, r6, r3
 8006178:	f000 fdc2 	bl	8006d00 <__aeabi_fsub>
 800617c:	0022      	movs	r2, r4
 800617e:	4b7d      	ldr	r3, [pc, #500]	@ (8006374 <__ieee754_logf+0x258>)
 8006180:	320f      	adds	r2, #15
 8006182:	1c05      	adds	r5, r0, #0
 8006184:	421a      	tst	r2, r3
 8006186:	d12b      	bne.n	80061e0 <__ieee754_logf+0xc4>
 8006188:	2100      	movs	r1, #0
 800618a:	f7fe fdcb 	bl	8004d24 <__aeabi_fcmpeq>
 800618e:	2800      	cmp	r0, #0
 8006190:	d100      	bne.n	8006194 <__ieee754_logf+0x78>
 8006192:	e09e      	b.n	80062d2 <__ieee754_logf+0x1b6>
 8006194:	2000      	movs	r0, #0
 8006196:	2e00      	cmp	r6, #0
 8006198:	d015      	beq.n	80061c6 <__ieee754_logf+0xaa>
 800619a:	0030      	movs	r0, r6
 800619c:	f000 ff76 	bl	800708c <__aeabi_i2f>
 80061a0:	4975      	ldr	r1, [pc, #468]	@ (8006378 <__ieee754_logf+0x25c>)
 80061a2:	1c04      	adds	r4, r0, #0
 80061a4:	f000 fc6c 	bl	8006a80 <__aeabi_fmul>
 80061a8:	4974      	ldr	r1, [pc, #464]	@ (800637c <__ieee754_logf+0x260>)
 80061aa:	1c05      	adds	r5, r0, #0
 80061ac:	1c20      	adds	r0, r4, #0
 80061ae:	f000 fc67 	bl	8006a80 <__aeabi_fmul>
 80061b2:	1c01      	adds	r1, r0, #0
 80061b4:	1c28      	adds	r0, r5, #0
 80061b6:	f000 f8f7 	bl	80063a8 <__aeabi_fadd>
 80061ba:	e004      	b.n	80061c6 <__ieee754_logf+0xaa>
 80061bc:	20cc      	movs	r0, #204	@ 0xcc
 80061be:	2100      	movs	r1, #0
 80061c0:	0600      	lsls	r0, r0, #24
 80061c2:	f000 fa91 	bl	80066e8 <__aeabi_fdiv>
 80061c6:	bcf0      	pop	{r4, r5, r6, r7}
 80061c8:	46bb      	mov	fp, r7
 80061ca:	46b2      	mov	sl, r6
 80061cc:	46a9      	mov	r9, r5
 80061ce:	46a0      	mov	r8, r4
 80061d0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
 80061d2:	1c01      	adds	r1, r0, #0
 80061d4:	f000 fd94 	bl	8006d00 <__aeabi_fsub>
 80061d8:	2100      	movs	r1, #0
 80061da:	f000 fa85 	bl	80066e8 <__aeabi_fdiv>
 80061de:	e7f2      	b.n	80061c6 <__ieee754_logf+0xaa>
 80061e0:	2180      	movs	r1, #128	@ 0x80
 80061e2:	05c9      	lsls	r1, r1, #23
 80061e4:	f000 f8e0 	bl	80063a8 <__aeabi_fadd>
 80061e8:	1c01      	adds	r1, r0, #0
 80061ea:	1c28      	adds	r0, r5, #0
 80061ec:	f000 fa7c 	bl	80066e8 <__aeabi_fdiv>
 80061f0:	4680      	mov	r8, r0
 80061f2:	0030      	movs	r0, r6
 80061f4:	f000 ff4a 	bl	800708c <__aeabi_i2f>
 80061f8:	4641      	mov	r1, r8
 80061fa:	4681      	mov	r9, r0
 80061fc:	4640      	mov	r0, r8
 80061fe:	f000 fc3f 	bl	8006a80 <__aeabi_fmul>
 8006202:	4b5f      	ldr	r3, [pc, #380]	@ (8006380 <__ieee754_logf+0x264>)
 8006204:	1c01      	adds	r1, r0, #0
 8006206:	469a      	mov	sl, r3
 8006208:	4683      	mov	fp, r0
 800620a:	f000 fc39 	bl	8006a80 <__aeabi_fmul>
 800620e:	495d      	ldr	r1, [pc, #372]	@ (8006384 <__ieee754_logf+0x268>)
 8006210:	1c07      	adds	r7, r0, #0
 8006212:	f000 fc35 	bl	8006a80 <__aeabi_fmul>
 8006216:	495c      	ldr	r1, [pc, #368]	@ (8006388 <__ieee754_logf+0x26c>)
 8006218:	f000 f8c6 	bl	80063a8 <__aeabi_fadd>
 800621c:	1c39      	adds	r1, r7, #0
 800621e:	f000 fc2f 	bl	8006a80 <__aeabi_fmul>
 8006222:	495a      	ldr	r1, [pc, #360]	@ (800638c <__ieee754_logf+0x270>)
 8006224:	f000 f8c0 	bl	80063a8 <__aeabi_fadd>
 8006228:	1c39      	adds	r1, r7, #0
 800622a:	f000 fc29 	bl	8006a80 <__aeabi_fmul>
 800622e:	4958      	ldr	r1, [pc, #352]	@ (8006390 <__ieee754_logf+0x274>)
 8006230:	f000 f8ba 	bl	80063a8 <__aeabi_fadd>
 8006234:	4659      	mov	r1, fp
 8006236:	f000 fc23 	bl	8006a80 <__aeabi_fmul>
 800623a:	4956      	ldr	r1, [pc, #344]	@ (8006394 <__ieee754_logf+0x278>)
 800623c:	4683      	mov	fp, r0
 800623e:	1c38      	adds	r0, r7, #0
 8006240:	f000 fc1e 	bl	8006a80 <__aeabi_fmul>
 8006244:	4954      	ldr	r1, [pc, #336]	@ (8006398 <__ieee754_logf+0x27c>)
 8006246:	f000 f8af 	bl	80063a8 <__aeabi_fadd>
 800624a:	1c39      	adds	r1, r7, #0
 800624c:	f000 fc18 	bl	8006a80 <__aeabi_fmul>
 8006250:	4952      	ldr	r1, [pc, #328]	@ (800639c <__ieee754_logf+0x280>)
 8006252:	f000 f8a9 	bl	80063a8 <__aeabi_fadd>
 8006256:	1c39      	adds	r1, r7, #0
 8006258:	f000 fc12 	bl	8006a80 <__aeabi_fmul>
 800625c:	44a2      	add	sl, r4
 800625e:	1c01      	adds	r1, r0, #0
 8006260:	4658      	mov	r0, fp
 8006262:	f000 f8a1 	bl	80063a8 <__aeabi_fadd>
 8006266:	4652      	mov	r2, sl
 8006268:	4b4d      	ldr	r3, [pc, #308]	@ (80063a0 <__ieee754_logf+0x284>)
 800626a:	1c07      	adds	r7, r0, #0
 800626c:	1b1b      	subs	r3, r3, r4
 800626e:	4313      	orrs	r3, r2
 8006270:	2b00      	cmp	r3, #0
 8006272:	dd48      	ble.n	8006306 <__ieee754_logf+0x1ea>
 8006274:	21fc      	movs	r1, #252	@ 0xfc
 8006276:	1c28      	adds	r0, r5, #0
 8006278:	0589      	lsls	r1, r1, #22
 800627a:	f000 fc01 	bl	8006a80 <__aeabi_fmul>
 800627e:	1c29      	adds	r1, r5, #0
 8006280:	f000 fbfe 	bl	8006a80 <__aeabi_fmul>
 8006284:	1c01      	adds	r1, r0, #0
 8006286:	1c04      	adds	r4, r0, #0
 8006288:	1c38      	adds	r0, r7, #0
 800628a:	f000 f88d 	bl	80063a8 <__aeabi_fadd>
 800628e:	4641      	mov	r1, r8
 8006290:	f000 fbf6 	bl	8006a80 <__aeabi_fmul>
 8006294:	1c07      	adds	r7, r0, #0
 8006296:	2e00      	cmp	r6, #0
 8006298:	d049      	beq.n	800632e <__ieee754_logf+0x212>
 800629a:	4937      	ldr	r1, [pc, #220]	@ (8006378 <__ieee754_logf+0x25c>)
 800629c:	4648      	mov	r0, r9
 800629e:	f000 fbef 	bl	8006a80 <__aeabi_fmul>
 80062a2:	4936      	ldr	r1, [pc, #216]	@ (800637c <__ieee754_logf+0x260>)
 80062a4:	1c06      	adds	r6, r0, #0
 80062a6:	4648      	mov	r0, r9
 80062a8:	f000 fbea 	bl	8006a80 <__aeabi_fmul>
 80062ac:	1c39      	adds	r1, r7, #0
 80062ae:	f000 f87b 	bl	80063a8 <__aeabi_fadd>
 80062b2:	1c01      	adds	r1, r0, #0
 80062b4:	1c20      	adds	r0, r4, #0
 80062b6:	f000 fd23 	bl	8006d00 <__aeabi_fsub>
 80062ba:	1c29      	adds	r1, r5, #0
 80062bc:	f000 fd20 	bl	8006d00 <__aeabi_fsub>
 80062c0:	1c01      	adds	r1, r0, #0
 80062c2:	1c30      	adds	r0, r6, #0
 80062c4:	f000 fd1c 	bl	8006d00 <__aeabi_fsub>
 80062c8:	e77d      	b.n	80061c6 <__ieee754_logf+0xaa>
 80062ca:	1c01      	adds	r1, r0, #0
 80062cc:	f000 f86c 	bl	80063a8 <__aeabi_fadd>
 80062d0:	e779      	b.n	80061c6 <__ieee754_logf+0xaa>
 80062d2:	4934      	ldr	r1, [pc, #208]	@ (80063a4 <__ieee754_logf+0x288>)
 80062d4:	1c28      	adds	r0, r5, #0
 80062d6:	f000 fbd3 	bl	8006a80 <__aeabi_fmul>
 80062da:	1c01      	adds	r1, r0, #0
 80062dc:	20fc      	movs	r0, #252	@ 0xfc
 80062de:	0580      	lsls	r0, r0, #22
 80062e0:	f000 fd0e 	bl	8006d00 <__aeabi_fsub>
 80062e4:	1c29      	adds	r1, r5, #0
 80062e6:	1c04      	adds	r4, r0, #0
 80062e8:	1c28      	adds	r0, r5, #0
 80062ea:	f000 fbc9 	bl	8006a80 <__aeabi_fmul>
 80062ee:	1c01      	adds	r1, r0, #0
 80062f0:	1c20      	adds	r0, r4, #0
 80062f2:	f000 fbc5 	bl	8006a80 <__aeabi_fmul>
 80062f6:	1c04      	adds	r4, r0, #0
 80062f8:	2e00      	cmp	r6, #0
 80062fa:	d121      	bne.n	8006340 <__ieee754_logf+0x224>
 80062fc:	1c21      	adds	r1, r4, #0
 80062fe:	1c28      	adds	r0, r5, #0
 8006300:	f000 fcfe 	bl	8006d00 <__aeabi_fsub>
 8006304:	e75f      	b.n	80061c6 <__ieee754_logf+0xaa>
 8006306:	1c01      	adds	r1, r0, #0
 8006308:	1c28      	adds	r0, r5, #0
 800630a:	f000 fcf9 	bl	8006d00 <__aeabi_fsub>
 800630e:	4641      	mov	r1, r8
 8006310:	f000 fbb6 	bl	8006a80 <__aeabi_fmul>
 8006314:	1c04      	adds	r4, r0, #0
 8006316:	2e00      	cmp	r6, #0
 8006318:	d0f0      	beq.n	80062fc <__ieee754_logf+0x1e0>
 800631a:	4648      	mov	r0, r9
 800631c:	4916      	ldr	r1, [pc, #88]	@ (8006378 <__ieee754_logf+0x25c>)
 800631e:	f000 fbaf 	bl	8006a80 <__aeabi_fmul>
 8006322:	4916      	ldr	r1, [pc, #88]	@ (800637c <__ieee754_logf+0x260>)
 8006324:	1c06      	adds	r6, r0, #0
 8006326:	4648      	mov	r0, r9
 8006328:	f000 fbaa 	bl	8006a80 <__aeabi_fmul>
 800632c:	e7c1      	b.n	80062b2 <__ieee754_logf+0x196>
 800632e:	1c01      	adds	r1, r0, #0
 8006330:	1c20      	adds	r0, r4, #0
 8006332:	f000 fce5 	bl	8006d00 <__aeabi_fsub>
 8006336:	1c01      	adds	r1, r0, #0
 8006338:	1c28      	adds	r0, r5, #0
 800633a:	f000 fce1 	bl	8006d00 <__aeabi_fsub>
 800633e:	e742      	b.n	80061c6 <__ieee754_logf+0xaa>
 8006340:	0030      	movs	r0, r6
 8006342:	f000 fea3 	bl	800708c <__aeabi_i2f>
 8006346:	490c      	ldr	r1, [pc, #48]	@ (8006378 <__ieee754_logf+0x25c>)
 8006348:	1c06      	adds	r6, r0, #0
 800634a:	f000 fb99 	bl	8006a80 <__aeabi_fmul>
 800634e:	490b      	ldr	r1, [pc, #44]	@ (800637c <__ieee754_logf+0x260>)
 8006350:	1c07      	adds	r7, r0, #0
 8006352:	1c30      	adds	r0, r6, #0
 8006354:	f000 fb94 	bl	8006a80 <__aeabi_fmul>
 8006358:	1c01      	adds	r1, r0, #0
 800635a:	1c20      	adds	r0, r4, #0
 800635c:	f000 fcd0 	bl	8006d00 <__aeabi_fsub>
 8006360:	1c29      	adds	r1, r5, #0
 8006362:	f000 fccd 	bl	8006d00 <__aeabi_fsub>
 8006366:	1c01      	adds	r1, r0, #0
 8006368:	1c38      	adds	r0, r7, #0
 800636a:	f000 fcc9 	bl	8006d00 <__aeabi_fsub>
 800636e:	e72a      	b.n	80061c6 <__ieee754_logf+0xaa>
 8006370:	004afb20 	.word	0x004afb20
 8006374:	007ffff0 	.word	0x007ffff0
 8006378:	3f317180 	.word	0x3f317180
 800637c:	3717f7d1 	.word	0x3717f7d1
 8006380:	ffcf5c30 	.word	0xffcf5c30
 8006384:	3e178897 	.word	0x3e178897
 8006388:	3e3a3325 	.word	0x3e3a3325
 800638c:	3e924925 	.word	0x3e924925
 8006390:	3f2aaaab 	.word	0x3f2aaaab
 8006394:	3e1cd04f 	.word	0x3e1cd04f
 8006398:	3e638e29 	.word	0x3e638e29
 800639c:	3ecccccd 	.word	0x3ecccccd
 80063a0:	0035c288 	.word	0x0035c288
 80063a4:	3eaaaaab 	.word	0x3eaaaaab

080063a8 <__aeabi_fadd>:
 80063a8:	b5f0      	push	{r4, r5, r6, r7, lr}
 80063aa:	46c6      	mov	lr, r8
 80063ac:	0243      	lsls	r3, r0, #9
 80063ae:	0a5b      	lsrs	r3, r3, #9
 80063b0:	469c      	mov	ip, r3
 80063b2:	001f      	movs	r7, r3
 80063b4:	00de      	lsls	r6, r3, #3
 80063b6:	024b      	lsls	r3, r1, #9
 80063b8:	0a5a      	lsrs	r2, r3, #9
 80063ba:	0045      	lsls	r5, r0, #1
 80063bc:	4690      	mov	r8, r2
 80063be:	004a      	lsls	r2, r1, #1
 80063c0:	0e2d      	lsrs	r5, r5, #24
 80063c2:	0e12      	lsrs	r2, r2, #24
 80063c4:	0fc4      	lsrs	r4, r0, #31
 80063c6:	b500      	push	{lr}
 80063c8:	0fc9      	lsrs	r1, r1, #31
 80063ca:	099b      	lsrs	r3, r3, #6
 80063cc:	1aa8      	subs	r0, r5, r2
 80063ce:	428c      	cmp	r4, r1
 80063d0:	d021      	beq.n	8006416 <__aeabi_fadd+0x6e>
 80063d2:	2800      	cmp	r0, #0
 80063d4:	dd0d      	ble.n	80063f2 <__aeabi_fadd+0x4a>
 80063d6:	2a00      	cmp	r2, #0
 80063d8:	d12d      	bne.n	8006436 <__aeabi_fadd+0x8e>
 80063da:	2b00      	cmp	r3, #0
 80063dc:	d100      	bne.n	80063e0 <__aeabi_fadd+0x38>
 80063de:	e095      	b.n	800650c <__aeabi_fadd+0x164>
 80063e0:	1e42      	subs	r2, r0, #1
 80063e2:	2801      	cmp	r0, #1
 80063e4:	d100      	bne.n	80063e8 <__aeabi_fadd+0x40>
 80063e6:	e131      	b.n	800664c <__aeabi_fadd+0x2a4>
 80063e8:	28ff      	cmp	r0, #255	@ 0xff
 80063ea:	d100      	bne.n	80063ee <__aeabi_fadd+0x46>
 80063ec:	e094      	b.n	8006518 <__aeabi_fadd+0x170>
 80063ee:	0010      	movs	r0, r2
 80063f0:	e027      	b.n	8006442 <__aeabi_fadd+0x9a>
 80063f2:	2800      	cmp	r0, #0
 80063f4:	d062      	beq.n	80064bc <__aeabi_fadd+0x114>
 80063f6:	1b50      	subs	r0, r2, r5
 80063f8:	2d00      	cmp	r5, #0
 80063fa:	d000      	beq.n	80063fe <__aeabi_fadd+0x56>
 80063fc:	e0e1      	b.n	80065c2 <__aeabi_fadd+0x21a>
 80063fe:	2e00      	cmp	r6, #0
 8006400:	d100      	bne.n	8006404 <__aeabi_fadd+0x5c>
 8006402:	e081      	b.n	8006508 <__aeabi_fadd+0x160>
 8006404:	1e44      	subs	r4, r0, #1
 8006406:	2801      	cmp	r0, #1
 8006408:	d100      	bne.n	800640c <__aeabi_fadd+0x64>
 800640a:	e142      	b.n	8006692 <__aeabi_fadd+0x2ea>
 800640c:	28ff      	cmp	r0, #255	@ 0xff
 800640e:	d100      	bne.n	8006412 <__aeabi_fadd+0x6a>
 8006410:	e119      	b.n	8006646 <__aeabi_fadd+0x29e>
 8006412:	0020      	movs	r0, r4
 8006414:	e0da      	b.n	80065cc <__aeabi_fadd+0x224>
 8006416:	2800      	cmp	r0, #0
 8006418:	dc00      	bgt.n	800641c <__aeabi_fadd+0x74>
 800641a:	e09c      	b.n	8006556 <__aeabi_fadd+0x1ae>
 800641c:	2a00      	cmp	r2, #0
 800641e:	d069      	beq.n	80064f4 <__aeabi_fadd+0x14c>
 8006420:	2dff      	cmp	r5, #255	@ 0xff
 8006422:	d100      	bne.n	8006426 <__aeabi_fadd+0x7e>
 8006424:	e078      	b.n	8006518 <__aeabi_fadd+0x170>
 8006426:	2280      	movs	r2, #128	@ 0x80
 8006428:	04d2      	lsls	r2, r2, #19
 800642a:	4313      	orrs	r3, r2
 800642c:	281b      	cmp	r0, #27
 800642e:	dc00      	bgt.n	8006432 <__aeabi_fadd+0x8a>
 8006430:	e07d      	b.n	800652e <__aeabi_fadd+0x186>
 8006432:	3601      	adds	r6, #1
 8006434:	e02a      	b.n	800648c <__aeabi_fadd+0xe4>
 8006436:	2dff      	cmp	r5, #255	@ 0xff
 8006438:	d100      	bne.n	800643c <__aeabi_fadd+0x94>
 800643a:	e06d      	b.n	8006518 <__aeabi_fadd+0x170>
 800643c:	2280      	movs	r2, #128	@ 0x80
 800643e:	04d2      	lsls	r2, r2, #19
 8006440:	4313      	orrs	r3, r2
 8006442:	2201      	movs	r2, #1
 8006444:	281b      	cmp	r0, #27
 8006446:	dc07      	bgt.n	8006458 <__aeabi_fadd+0xb0>
 8006448:	2120      	movs	r1, #32
 800644a:	1a09      	subs	r1, r1, r0
 800644c:	001a      	movs	r2, r3
 800644e:	408b      	lsls	r3, r1
 8006450:	40c2      	lsrs	r2, r0
 8006452:	1e59      	subs	r1, r3, #1
 8006454:	418b      	sbcs	r3, r1
 8006456:	431a      	orrs	r2, r3
 8006458:	1ab6      	subs	r6, r6, r2
 800645a:	0173      	lsls	r3, r6, #5
 800645c:	d400      	bmi.n	8006460 <__aeabi_fadd+0xb8>
 800645e:	e077      	b.n	8006550 <__aeabi_fadd+0x1a8>
 8006460:	01b6      	lsls	r6, r6, #6
 8006462:	09b7      	lsrs	r7, r6, #6
 8006464:	0038      	movs	r0, r7
 8006466:	f7fe fc8b 	bl	8004d80 <__clzsi2>
 800646a:	3805      	subs	r0, #5
 800646c:	4087      	lsls	r7, r0
 800646e:	4285      	cmp	r5, r0
 8006470:	dd00      	ble.n	8006474 <__aeabi_fadd+0xcc>
 8006472:	e082      	b.n	800657a <__aeabi_fadd+0x1d2>
 8006474:	2220      	movs	r2, #32
 8006476:	003b      	movs	r3, r7
 8006478:	1b40      	subs	r0, r0, r5
 800647a:	3001      	adds	r0, #1
 800647c:	1a12      	subs	r2, r2, r0
 800647e:	003e      	movs	r6, r7
 8006480:	4093      	lsls	r3, r2
 8006482:	40c6      	lsrs	r6, r0
 8006484:	1e5a      	subs	r2, r3, #1
 8006486:	4193      	sbcs	r3, r2
 8006488:	2500      	movs	r5, #0
 800648a:	431e      	orrs	r6, r3
 800648c:	0773      	lsls	r3, r6, #29
 800648e:	d004      	beq.n	800649a <__aeabi_fadd+0xf2>
 8006490:	230f      	movs	r3, #15
 8006492:	4033      	ands	r3, r6
 8006494:	2b04      	cmp	r3, #4
 8006496:	d000      	beq.n	800649a <__aeabi_fadd+0xf2>
 8006498:	3604      	adds	r6, #4
 800649a:	0173      	lsls	r3, r6, #5
 800649c:	d537      	bpl.n	800650e <__aeabi_fadd+0x166>
 800649e:	1c68      	adds	r0, r5, #1
 80064a0:	2dfe      	cmp	r5, #254	@ 0xfe
 80064a2:	d052      	beq.n	800654a <__aeabi_fadd+0x1a2>
 80064a4:	4b8e      	ldr	r3, [pc, #568]	@ (80066e0 <__aeabi_fadd+0x338>)
 80064a6:	b2c0      	uxtb	r0, r0
 80064a8:	4033      	ands	r3, r6
 80064aa:	019b      	lsls	r3, r3, #6
 80064ac:	0a5f      	lsrs	r7, r3, #9
 80064ae:	05c0      	lsls	r0, r0, #23
 80064b0:	4338      	orrs	r0, r7
 80064b2:	07e4      	lsls	r4, r4, #31
 80064b4:	4320      	orrs	r0, r4
 80064b6:	bc80      	pop	{r7}
 80064b8:	46b8      	mov	r8, r7
 80064ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
 80064bc:	20fe      	movs	r0, #254	@ 0xfe
 80064be:	1c6a      	adds	r2, r5, #1
 80064c0:	4210      	tst	r0, r2
 80064c2:	d174      	bne.n	80065ae <__aeabi_fadd+0x206>
 80064c4:	2d00      	cmp	r5, #0
 80064c6:	d000      	beq.n	80064ca <__aeabi_fadd+0x122>
 80064c8:	e0aa      	b.n	8006620 <__aeabi_fadd+0x278>
 80064ca:	2e00      	cmp	r6, #0
 80064cc:	d100      	bne.n	80064d0 <__aeabi_fadd+0x128>
 80064ce:	e0da      	b.n	8006686 <__aeabi_fadd+0x2de>
 80064d0:	2000      	movs	r0, #0
 80064d2:	2b00      	cmp	r3, #0
 80064d4:	d0eb      	beq.n	80064ae <__aeabi_fadd+0x106>
 80064d6:	2280      	movs	r2, #128	@ 0x80
 80064d8:	1af7      	subs	r7, r6, r3
 80064da:	04d2      	lsls	r2, r2, #19
 80064dc:	4217      	tst	r7, r2
 80064de:	d100      	bne.n	80064e2 <__aeabi_fadd+0x13a>
 80064e0:	e0ec      	b.n	80066bc <__aeabi_fadd+0x314>
 80064e2:	1b9b      	subs	r3, r3, r6
 80064e4:	4213      	tst	r3, r2
 80064e6:	d100      	bne.n	80064ea <__aeabi_fadd+0x142>
 80064e8:	e0f2      	b.n	80066d0 <__aeabi_fadd+0x328>
 80064ea:	4a7d      	ldr	r2, [pc, #500]	@ (80066e0 <__aeabi_fadd+0x338>)
 80064ec:	000c      	movs	r4, r1
 80064ee:	4013      	ands	r3, r2
 80064f0:	3001      	adds	r0, #1
 80064f2:	e7da      	b.n	80064aa <__aeabi_fadd+0x102>
 80064f4:	2b00      	cmp	r3, #0
 80064f6:	d009      	beq.n	800650c <__aeabi_fadd+0x164>
 80064f8:	1e42      	subs	r2, r0, #1
 80064fa:	2801      	cmp	r0, #1
 80064fc:	d100      	bne.n	8006500 <__aeabi_fadd+0x158>
 80064fe:	e096      	b.n	800662e <__aeabi_fadd+0x286>
 8006500:	28ff      	cmp	r0, #255	@ 0xff
 8006502:	d009      	beq.n	8006518 <__aeabi_fadd+0x170>
 8006504:	0010      	movs	r0, r2
 8006506:	e791      	b.n	800642c <__aeabi_fadd+0x84>
 8006508:	000c      	movs	r4, r1
 800650a:	001e      	movs	r6, r3
 800650c:	0005      	movs	r5, r0
 800650e:	08f3      	lsrs	r3, r6, #3
 8006510:	469c      	mov	ip, r3
 8006512:	2dff      	cmp	r5, #255	@ 0xff
 8006514:	d000      	beq.n	8006518 <__aeabi_fadd+0x170>
 8006516:	e091      	b.n	800663c <__aeabi_fadd+0x294>
 8006518:	4663      	mov	r3, ip
 800651a:	2b00      	cmp	r3, #0
 800651c:	d015      	beq.n	800654a <__aeabi_fadd+0x1a2>
 800651e:	2780      	movs	r7, #128	@ 0x80
 8006520:	4663      	mov	r3, ip
 8006522:	03ff      	lsls	r7, r7, #15
 8006524:	431f      	orrs	r7, r3
 8006526:	027f      	lsls	r7, r7, #9
 8006528:	20ff      	movs	r0, #255	@ 0xff
 800652a:	0a7f      	lsrs	r7, r7, #9
 800652c:	e7bf      	b.n	80064ae <__aeabi_fadd+0x106>
 800652e:	2120      	movs	r1, #32
 8006530:	1a09      	subs	r1, r1, r0
 8006532:	001a      	movs	r2, r3
 8006534:	408b      	lsls	r3, r1
 8006536:	40c2      	lsrs	r2, r0
 8006538:	1e59      	subs	r1, r3, #1
 800653a:	418b      	sbcs	r3, r1
 800653c:	4313      	orrs	r3, r2
 800653e:	18f6      	adds	r6, r6, r3
 8006540:	0173      	lsls	r3, r6, #5
 8006542:	d505      	bpl.n	8006550 <__aeabi_fadd+0x1a8>
 8006544:	3501      	adds	r5, #1
 8006546:	2dff      	cmp	r5, #255	@ 0xff
 8006548:	d154      	bne.n	80065f4 <__aeabi_fadd+0x24c>
 800654a:	20ff      	movs	r0, #255	@ 0xff
 800654c:	2700      	movs	r7, #0
 800654e:	e7ae      	b.n	80064ae <__aeabi_fadd+0x106>
 8006550:	0773      	lsls	r3, r6, #29
 8006552:	d19d      	bne.n	8006490 <__aeabi_fadd+0xe8>
 8006554:	e7db      	b.n	800650e <__aeabi_fadd+0x166>
 8006556:	2800      	cmp	r0, #0
 8006558:	d013      	beq.n	8006582 <__aeabi_fadd+0x1da>
 800655a:	1b50      	subs	r0, r2, r5
 800655c:	2d00      	cmp	r5, #0
 800655e:	d150      	bne.n	8006602 <__aeabi_fadd+0x25a>
 8006560:	2e00      	cmp	r6, #0
 8006562:	d0d2      	beq.n	800650a <__aeabi_fadd+0x162>
 8006564:	1e41      	subs	r1, r0, #1
 8006566:	2801      	cmp	r0, #1
 8006568:	d040      	beq.n	80065ec <__aeabi_fadd+0x244>
 800656a:	28ff      	cmp	r0, #255	@ 0xff
 800656c:	d06c      	beq.n	8006648 <__aeabi_fadd+0x2a0>
 800656e:	0008      	movs	r0, r1
 8006570:	281b      	cmp	r0, #27
 8006572:	dd6e      	ble.n	8006652 <__aeabi_fadd+0x2aa>
 8006574:	0015      	movs	r5, r2
 8006576:	1c5e      	adds	r6, r3, #1
 8006578:	e788      	b.n	800648c <__aeabi_fadd+0xe4>
 800657a:	4e59      	ldr	r6, [pc, #356]	@ (80066e0 <__aeabi_fadd+0x338>)
 800657c:	1a2d      	subs	r5, r5, r0
 800657e:	403e      	ands	r6, r7
 8006580:	e784      	b.n	800648c <__aeabi_fadd+0xe4>
 8006582:	21fe      	movs	r1, #254	@ 0xfe
 8006584:	1c6a      	adds	r2, r5, #1
 8006586:	4211      	tst	r1, r2
 8006588:	d141      	bne.n	800660e <__aeabi_fadd+0x266>
 800658a:	2d00      	cmp	r5, #0
 800658c:	d16c      	bne.n	8006668 <__aeabi_fadd+0x2c0>
 800658e:	2e00      	cmp	r6, #0
 8006590:	d100      	bne.n	8006594 <__aeabi_fadd+0x1ec>
 8006592:	e090      	b.n	80066b6 <__aeabi_fadd+0x30e>
 8006594:	2000      	movs	r0, #0
 8006596:	2b00      	cmp	r3, #0
 8006598:	d100      	bne.n	800659c <__aeabi_fadd+0x1f4>
 800659a:	e788      	b.n	80064ae <__aeabi_fadd+0x106>
 800659c:	18f3      	adds	r3, r6, r3
 800659e:	08df      	lsrs	r7, r3, #3
 80065a0:	027f      	lsls	r7, r7, #9
 80065a2:	0a7f      	lsrs	r7, r7, #9
 80065a4:	015b      	lsls	r3, r3, #5
 80065a6:	d400      	bmi.n	80065aa <__aeabi_fadd+0x202>
 80065a8:	e781      	b.n	80064ae <__aeabi_fadd+0x106>
 80065aa:	2001      	movs	r0, #1
 80065ac:	e77f      	b.n	80064ae <__aeabi_fadd+0x106>
 80065ae:	1af7      	subs	r7, r6, r3
 80065b0:	017a      	lsls	r2, r7, #5
 80065b2:	d432      	bmi.n	800661a <__aeabi_fadd+0x272>
 80065b4:	2f00      	cmp	r7, #0
 80065b6:	d000      	beq.n	80065ba <__aeabi_fadd+0x212>
 80065b8:	e754      	b.n	8006464 <__aeabi_fadd+0xbc>
 80065ba:	2400      	movs	r4, #0
 80065bc:	2000      	movs	r0, #0
 80065be:	2700      	movs	r7, #0
 80065c0:	e775      	b.n	80064ae <__aeabi_fadd+0x106>
 80065c2:	2aff      	cmp	r2, #255	@ 0xff
 80065c4:	d03f      	beq.n	8006646 <__aeabi_fadd+0x29e>
 80065c6:	2480      	movs	r4, #128	@ 0x80
 80065c8:	04e4      	lsls	r4, r4, #19
 80065ca:	4326      	orrs	r6, r4
 80065cc:	2401      	movs	r4, #1
 80065ce:	281b      	cmp	r0, #27
 80065d0:	dc08      	bgt.n	80065e4 <__aeabi_fadd+0x23c>
 80065d2:	0035      	movs	r5, r6
 80065d4:	341f      	adds	r4, #31
 80065d6:	1a24      	subs	r4, r4, r0
 80065d8:	40a6      	lsls	r6, r4
 80065da:	40c5      	lsrs	r5, r0
 80065dc:	1e74      	subs	r4, r6, #1
 80065de:	41a6      	sbcs	r6, r4
 80065e0:	002c      	movs	r4, r5
 80065e2:	4334      	orrs	r4, r6
 80065e4:	1b1e      	subs	r6, r3, r4
 80065e6:	0015      	movs	r5, r2
 80065e8:	000c      	movs	r4, r1
 80065ea:	e736      	b.n	800645a <__aeabi_fadd+0xb2>
 80065ec:	18f6      	adds	r6, r6, r3
 80065ee:	3502      	adds	r5, #2
 80065f0:	0173      	lsls	r3, r6, #5
 80065f2:	d520      	bpl.n	8006636 <__aeabi_fadd+0x28e>
 80065f4:	2301      	movs	r3, #1
 80065f6:	4a3b      	ldr	r2, [pc, #236]	@ (80066e4 <__aeabi_fadd+0x33c>)
 80065f8:	4033      	ands	r3, r6
 80065fa:	0876      	lsrs	r6, r6, #1
 80065fc:	4016      	ands	r6, r2
 80065fe:	431e      	orrs	r6, r3
 8006600:	e744      	b.n	800648c <__aeabi_fadd+0xe4>
 8006602:	2aff      	cmp	r2, #255	@ 0xff
 8006604:	d020      	beq.n	8006648 <__aeabi_fadd+0x2a0>
 8006606:	2180      	movs	r1, #128	@ 0x80
 8006608:	04c9      	lsls	r1, r1, #19
 800660a:	430e      	orrs	r6, r1
 800660c:	e7b0      	b.n	8006570 <__aeabi_fadd+0x1c8>
 800660e:	2aff      	cmp	r2, #255	@ 0xff
 8006610:	d09b      	beq.n	800654a <__aeabi_fadd+0x1a2>
 8006612:	18f6      	adds	r6, r6, r3
 8006614:	0015      	movs	r5, r2
 8006616:	0876      	lsrs	r6, r6, #1
 8006618:	e738      	b.n	800648c <__aeabi_fadd+0xe4>
 800661a:	000c      	movs	r4, r1
 800661c:	1b9f      	subs	r7, r3, r6
 800661e:	e721      	b.n	8006464 <__aeabi_fadd+0xbc>
 8006620:	2e00      	cmp	r6, #0
 8006622:	d13a      	bne.n	800669a <__aeabi_fadd+0x2f2>
 8006624:	2b00      	cmp	r3, #0
 8006626:	d04e      	beq.n	80066c6 <__aeabi_fadd+0x31e>
 8006628:	46c4      	mov	ip, r8
 800662a:	000c      	movs	r4, r1
 800662c:	e777      	b.n	800651e <__aeabi_fadd+0x176>
 800662e:	18f6      	adds	r6, r6, r3
 8006630:	2502      	movs	r5, #2
 8006632:	0173      	lsls	r3, r6, #5
 8006634:	d4de      	bmi.n	80065f4 <__aeabi_fadd+0x24c>
 8006636:	08f3      	lsrs	r3, r6, #3
 8006638:	469c      	mov	ip, r3
 800663a:	2501      	movs	r5, #1
 800663c:	4663      	mov	r3, ip
 800663e:	025f      	lsls	r7, r3, #9
 8006640:	0a7f      	lsrs	r7, r7, #9
 8006642:	b2e8      	uxtb	r0, r5
 8006644:	e733      	b.n	80064ae <__aeabi_fadd+0x106>
 8006646:	000c      	movs	r4, r1
 8006648:	46c4      	mov	ip, r8
 800664a:	e765      	b.n	8006518 <__aeabi_fadd+0x170>
 800664c:	2501      	movs	r5, #1
 800664e:	1af6      	subs	r6, r6, r3
 8006650:	e703      	b.n	800645a <__aeabi_fadd+0xb2>
 8006652:	0031      	movs	r1, r6
 8006654:	2520      	movs	r5, #32
 8006656:	40c1      	lsrs	r1, r0
 8006658:	1a28      	subs	r0, r5, r0
 800665a:	4086      	lsls	r6, r0
 800665c:	1e70      	subs	r0, r6, #1
 800665e:	4186      	sbcs	r6, r0
 8006660:	430e      	orrs	r6, r1
 8006662:	0015      	movs	r5, r2
 8006664:	18f6      	adds	r6, r6, r3
 8006666:	e76b      	b.n	8006540 <__aeabi_fadd+0x198>
 8006668:	2e00      	cmp	r6, #0
 800666a:	d0ed      	beq.n	8006648 <__aeabi_fadd+0x2a0>
 800666c:	2b00      	cmp	r3, #0
 800666e:	d100      	bne.n	8006672 <__aeabi_fadd+0x2ca>
 8006670:	e755      	b.n	800651e <__aeabi_fadd+0x176>
 8006672:	2380      	movs	r3, #128	@ 0x80
 8006674:	03db      	lsls	r3, r3, #15
 8006676:	459c      	cmp	ip, r3
 8006678:	d200      	bcs.n	800667c <__aeabi_fadd+0x2d4>
 800667a:	e750      	b.n	800651e <__aeabi_fadd+0x176>
 800667c:	4598      	cmp	r8, r3
 800667e:	d300      	bcc.n	8006682 <__aeabi_fadd+0x2da>
 8006680:	e74d      	b.n	800651e <__aeabi_fadd+0x176>
 8006682:	46c4      	mov	ip, r8
 8006684:	e74b      	b.n	800651e <__aeabi_fadd+0x176>
 8006686:	2b00      	cmp	r3, #0
 8006688:	d097      	beq.n	80065ba <__aeabi_fadd+0x212>
 800668a:	000c      	movs	r4, r1
 800668c:	4647      	mov	r7, r8
 800668e:	2000      	movs	r0, #0
 8006690:	e70d      	b.n	80064ae <__aeabi_fadd+0x106>
 8006692:	000c      	movs	r4, r1
 8006694:	1b9e      	subs	r6, r3, r6
 8006696:	3501      	adds	r5, #1
 8006698:	e6df      	b.n	800645a <__aeabi_fadd+0xb2>
 800669a:	2b00      	cmp	r3, #0
 800669c:	d100      	bne.n	80066a0 <__aeabi_fadd+0x2f8>
 800669e:	e73e      	b.n	800651e <__aeabi_fadd+0x176>
 80066a0:	2380      	movs	r3, #128	@ 0x80
 80066a2:	03db      	lsls	r3, r3, #15
 80066a4:	459c      	cmp	ip, r3
 80066a6:	d200      	bcs.n	80066aa <__aeabi_fadd+0x302>
 80066a8:	e739      	b.n	800651e <__aeabi_fadd+0x176>
 80066aa:	4598      	cmp	r8, r3
 80066ac:	d300      	bcc.n	80066b0 <__aeabi_fadd+0x308>
 80066ae:	e736      	b.n	800651e <__aeabi_fadd+0x176>
 80066b0:	000c      	movs	r4, r1
 80066b2:	46c4      	mov	ip, r8
 80066b4:	e733      	b.n	800651e <__aeabi_fadd+0x176>
 80066b6:	4647      	mov	r7, r8
 80066b8:	2000      	movs	r0, #0
 80066ba:	e6f8      	b.n	80064ae <__aeabi_fadd+0x106>
 80066bc:	2f00      	cmp	r7, #0
 80066be:	d00b      	beq.n	80066d8 <__aeabi_fadd+0x330>
 80066c0:	01bf      	lsls	r7, r7, #6
 80066c2:	0a7f      	lsrs	r7, r7, #9
 80066c4:	e6f3      	b.n	80064ae <__aeabi_fadd+0x106>
 80066c6:	2780      	movs	r7, #128	@ 0x80
 80066c8:	2400      	movs	r4, #0
 80066ca:	20ff      	movs	r0, #255	@ 0xff
 80066cc:	03ff      	lsls	r7, r7, #15
 80066ce:	e6ee      	b.n	80064ae <__aeabi_fadd+0x106>
 80066d0:	019b      	lsls	r3, r3, #6
 80066d2:	000c      	movs	r4, r1
 80066d4:	0a5f      	lsrs	r7, r3, #9
 80066d6:	e6ea      	b.n	80064ae <__aeabi_fadd+0x106>
 80066d8:	2400      	movs	r4, #0
 80066da:	2700      	movs	r7, #0
 80066dc:	e6e7      	b.n	80064ae <__aeabi_fadd+0x106>
 80066de:	46c0      	nop			@ (mov r8, r8)
 80066e0:	fbffffff 	.word	0xfbffffff
 80066e4:	7dffffff 	.word	0x7dffffff

080066e8 <__aeabi_fdiv>:
 80066e8:	b5f0      	push	{r4, r5, r6, r7, lr}
 80066ea:	4646      	mov	r6, r8
 80066ec:	464f      	mov	r7, r9
 80066ee:	46d6      	mov	lr, sl
 80066f0:	0245      	lsls	r5, r0, #9
 80066f2:	b5c0      	push	{r6, r7, lr}
 80066f4:	0fc3      	lsrs	r3, r0, #31
 80066f6:	0047      	lsls	r7, r0, #1
 80066f8:	4698      	mov	r8, r3
 80066fa:	1c0e      	adds	r6, r1, #0
 80066fc:	0a6d      	lsrs	r5, r5, #9
 80066fe:	0e3f      	lsrs	r7, r7, #24
 8006700:	d057      	beq.n	80067b2 <__aeabi_fdiv+0xca>
 8006702:	2fff      	cmp	r7, #255	@ 0xff
 8006704:	d021      	beq.n	800674a <__aeabi_fdiv+0x62>
 8006706:	2380      	movs	r3, #128	@ 0x80
 8006708:	00ed      	lsls	r5, r5, #3
 800670a:	04db      	lsls	r3, r3, #19
 800670c:	431d      	orrs	r5, r3
 800670e:	2300      	movs	r3, #0
 8006710:	4699      	mov	r9, r3
 8006712:	469a      	mov	sl, r3
 8006714:	3f7f      	subs	r7, #127	@ 0x7f
 8006716:	0274      	lsls	r4, r6, #9
 8006718:	0073      	lsls	r3, r6, #1
 800671a:	0a64      	lsrs	r4, r4, #9
 800671c:	0e1b      	lsrs	r3, r3, #24
 800671e:	0ff6      	lsrs	r6, r6, #31
 8006720:	2b00      	cmp	r3, #0
 8006722:	d020      	beq.n	8006766 <__aeabi_fdiv+0x7e>
 8006724:	2bff      	cmp	r3, #255	@ 0xff
 8006726:	d04c      	beq.n	80067c2 <__aeabi_fdiv+0xda>
 8006728:	2280      	movs	r2, #128	@ 0x80
 800672a:	2000      	movs	r0, #0
 800672c:	00e4      	lsls	r4, r4, #3
 800672e:	04d2      	lsls	r2, r2, #19
 8006730:	4314      	orrs	r4, r2
 8006732:	3b7f      	subs	r3, #127	@ 0x7f
 8006734:	4642      	mov	r2, r8
 8006736:	1aff      	subs	r7, r7, r3
 8006738:	464b      	mov	r3, r9
 800673a:	4072      	eors	r2, r6
 800673c:	2b0f      	cmp	r3, #15
 800673e:	d900      	bls.n	8006742 <__aeabi_fdiv+0x5a>
 8006740:	e0ac      	b.n	800689c <__aeabi_fdiv+0x1b4>
 8006742:	496f      	ldr	r1, [pc, #444]	@ (8006900 <__aeabi_fdiv+0x218>)
 8006744:	009b      	lsls	r3, r3, #2
 8006746:	58cb      	ldr	r3, [r1, r3]
 8006748:	469f      	mov	pc, r3
 800674a:	2d00      	cmp	r5, #0
 800674c:	d15b      	bne.n	8006806 <__aeabi_fdiv+0x11e>
 800674e:	2308      	movs	r3, #8
 8006750:	4699      	mov	r9, r3
 8006752:	3b06      	subs	r3, #6
 8006754:	0274      	lsls	r4, r6, #9
 8006756:	469a      	mov	sl, r3
 8006758:	0073      	lsls	r3, r6, #1
 800675a:	27ff      	movs	r7, #255	@ 0xff
 800675c:	0a64      	lsrs	r4, r4, #9
 800675e:	0e1b      	lsrs	r3, r3, #24
 8006760:	0ff6      	lsrs	r6, r6, #31
 8006762:	2b00      	cmp	r3, #0
 8006764:	d1de      	bne.n	8006724 <__aeabi_fdiv+0x3c>
 8006766:	2c00      	cmp	r4, #0
 8006768:	d130      	bne.n	80067cc <__aeabi_fdiv+0xe4>
 800676a:	2301      	movs	r3, #1
 800676c:	4642      	mov	r2, r8
 800676e:	4649      	mov	r1, r9
 8006770:	4072      	eors	r2, r6
 8006772:	4319      	orrs	r1, r3
 8006774:	290e      	cmp	r1, #14
 8006776:	d804      	bhi.n	8006782 <__aeabi_fdiv+0x9a>
 8006778:	4862      	ldr	r0, [pc, #392]	@ (8006904 <__aeabi_fdiv+0x21c>)
 800677a:	0089      	lsls	r1, r1, #2
 800677c:	5841      	ldr	r1, [r0, r1]
 800677e:	468f      	mov	pc, r1
 8006780:	4642      	mov	r2, r8
 8006782:	20ff      	movs	r0, #255	@ 0xff
 8006784:	2400      	movs	r4, #0
 8006786:	05c0      	lsls	r0, r0, #23
 8006788:	4320      	orrs	r0, r4
 800678a:	07d2      	lsls	r2, r2, #31
 800678c:	4310      	orrs	r0, r2
 800678e:	bce0      	pop	{r5, r6, r7}
 8006790:	46ba      	mov	sl, r7
 8006792:	46b1      	mov	r9, r6
 8006794:	46a8      	mov	r8, r5
 8006796:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8006798:	4653      	mov	r3, sl
 800679a:	2b02      	cmp	r3, #2
 800679c:	d0f0      	beq.n	8006780 <__aeabi_fdiv+0x98>
 800679e:	2b03      	cmp	r3, #3
 80067a0:	d100      	bne.n	80067a4 <__aeabi_fdiv+0xbc>
 80067a2:	e0a3      	b.n	80068ec <__aeabi_fdiv+0x204>
 80067a4:	4642      	mov	r2, r8
 80067a6:	002c      	movs	r4, r5
 80067a8:	2b01      	cmp	r3, #1
 80067aa:	d135      	bne.n	8006818 <__aeabi_fdiv+0x130>
 80067ac:	2000      	movs	r0, #0
 80067ae:	2400      	movs	r4, #0
 80067b0:	e7e9      	b.n	8006786 <__aeabi_fdiv+0x9e>
 80067b2:	2d00      	cmp	r5, #0
 80067b4:	d11b      	bne.n	80067ee <__aeabi_fdiv+0x106>
 80067b6:	2304      	movs	r3, #4
 80067b8:	4699      	mov	r9, r3
 80067ba:	3b03      	subs	r3, #3
 80067bc:	2700      	movs	r7, #0
 80067be:	469a      	mov	sl, r3
 80067c0:	e7a9      	b.n	8006716 <__aeabi_fdiv+0x2e>
 80067c2:	2c00      	cmp	r4, #0
 80067c4:	d10c      	bne.n	80067e0 <__aeabi_fdiv+0xf8>
 80067c6:	2302      	movs	r3, #2
 80067c8:	3fff      	subs	r7, #255	@ 0xff
 80067ca:	e7cf      	b.n	800676c <__aeabi_fdiv+0x84>
 80067cc:	0020      	movs	r0, r4
 80067ce:	f7fe fad7 	bl	8004d80 <__clzsi2>
 80067d2:	1f43      	subs	r3, r0, #5
 80067d4:	409c      	lsls	r4, r3
 80067d6:	2376      	movs	r3, #118	@ 0x76
 80067d8:	425b      	negs	r3, r3
 80067da:	1a1b      	subs	r3, r3, r0
 80067dc:	2000      	movs	r0, #0
 80067de:	e7a9      	b.n	8006734 <__aeabi_fdiv+0x4c>
 80067e0:	2303      	movs	r3, #3
 80067e2:	464a      	mov	r2, r9
 80067e4:	431a      	orrs	r2, r3
 80067e6:	4691      	mov	r9, r2
 80067e8:	2003      	movs	r0, #3
 80067ea:	33fc      	adds	r3, #252	@ 0xfc
 80067ec:	e7a2      	b.n	8006734 <__aeabi_fdiv+0x4c>
 80067ee:	0028      	movs	r0, r5
 80067f0:	f7fe fac6 	bl	8004d80 <__clzsi2>
 80067f4:	2776      	movs	r7, #118	@ 0x76
 80067f6:	1f43      	subs	r3, r0, #5
 80067f8:	409d      	lsls	r5, r3
 80067fa:	2300      	movs	r3, #0
 80067fc:	427f      	negs	r7, r7
 80067fe:	4699      	mov	r9, r3
 8006800:	469a      	mov	sl, r3
 8006802:	1a3f      	subs	r7, r7, r0
 8006804:	e787      	b.n	8006716 <__aeabi_fdiv+0x2e>
 8006806:	230c      	movs	r3, #12
 8006808:	4699      	mov	r9, r3
 800680a:	3b09      	subs	r3, #9
 800680c:	27ff      	movs	r7, #255	@ 0xff
 800680e:	469a      	mov	sl, r3
 8006810:	e781      	b.n	8006716 <__aeabi_fdiv+0x2e>
 8006812:	2803      	cmp	r0, #3
 8006814:	d06c      	beq.n	80068f0 <__aeabi_fdiv+0x208>
 8006816:	0032      	movs	r2, r6
 8006818:	0038      	movs	r0, r7
 800681a:	307f      	adds	r0, #127	@ 0x7f
 800681c:	2800      	cmp	r0, #0
 800681e:	dd25      	ble.n	800686c <__aeabi_fdiv+0x184>
 8006820:	0763      	lsls	r3, r4, #29
 8006822:	d004      	beq.n	800682e <__aeabi_fdiv+0x146>
 8006824:	230f      	movs	r3, #15
 8006826:	4023      	ands	r3, r4
 8006828:	2b04      	cmp	r3, #4
 800682a:	d000      	beq.n	800682e <__aeabi_fdiv+0x146>
 800682c:	3404      	adds	r4, #4
 800682e:	0123      	lsls	r3, r4, #4
 8006830:	d503      	bpl.n	800683a <__aeabi_fdiv+0x152>
 8006832:	0038      	movs	r0, r7
 8006834:	4b34      	ldr	r3, [pc, #208]	@ (8006908 <__aeabi_fdiv+0x220>)
 8006836:	3080      	adds	r0, #128	@ 0x80
 8006838:	401c      	ands	r4, r3
 800683a:	28fe      	cmp	r0, #254	@ 0xfe
 800683c:	dca1      	bgt.n	8006782 <__aeabi_fdiv+0x9a>
 800683e:	01a4      	lsls	r4, r4, #6
 8006840:	0a64      	lsrs	r4, r4, #9
 8006842:	b2c0      	uxtb	r0, r0
 8006844:	e79f      	b.n	8006786 <__aeabi_fdiv+0x9e>
 8006846:	2480      	movs	r4, #128	@ 0x80
 8006848:	2200      	movs	r2, #0
 800684a:	20ff      	movs	r0, #255	@ 0xff
 800684c:	03e4      	lsls	r4, r4, #15
 800684e:	e79a      	b.n	8006786 <__aeabi_fdiv+0x9e>
 8006850:	2380      	movs	r3, #128	@ 0x80
 8006852:	03db      	lsls	r3, r3, #15
 8006854:	421d      	tst	r5, r3
 8006856:	d001      	beq.n	800685c <__aeabi_fdiv+0x174>
 8006858:	421c      	tst	r4, r3
 800685a:	d04b      	beq.n	80068f4 <__aeabi_fdiv+0x20c>
 800685c:	2480      	movs	r4, #128	@ 0x80
 800685e:	03e4      	lsls	r4, r4, #15
 8006860:	432c      	orrs	r4, r5
 8006862:	0264      	lsls	r4, r4, #9
 8006864:	4642      	mov	r2, r8
 8006866:	20ff      	movs	r0, #255	@ 0xff
 8006868:	0a64      	lsrs	r4, r4, #9
 800686a:	e78c      	b.n	8006786 <__aeabi_fdiv+0x9e>
 800686c:	2301      	movs	r3, #1
 800686e:	1a1b      	subs	r3, r3, r0
 8006870:	2b1b      	cmp	r3, #27
 8006872:	dc9b      	bgt.n	80067ac <__aeabi_fdiv+0xc4>
 8006874:	0021      	movs	r1, r4
 8006876:	379e      	adds	r7, #158	@ 0x9e
 8006878:	40d9      	lsrs	r1, r3
 800687a:	40bc      	lsls	r4, r7
 800687c:	000b      	movs	r3, r1
 800687e:	1e61      	subs	r1, r4, #1
 8006880:	418c      	sbcs	r4, r1
 8006882:	4323      	orrs	r3, r4
 8006884:	0759      	lsls	r1, r3, #29
 8006886:	d004      	beq.n	8006892 <__aeabi_fdiv+0x1aa>
 8006888:	210f      	movs	r1, #15
 800688a:	4019      	ands	r1, r3
 800688c:	2904      	cmp	r1, #4
 800688e:	d000      	beq.n	8006892 <__aeabi_fdiv+0x1aa>
 8006890:	3304      	adds	r3, #4
 8006892:	0159      	lsls	r1, r3, #5
 8006894:	d526      	bpl.n	80068e4 <__aeabi_fdiv+0x1fc>
 8006896:	2001      	movs	r0, #1
 8006898:	2400      	movs	r4, #0
 800689a:	e774      	b.n	8006786 <__aeabi_fdiv+0x9e>
 800689c:	016d      	lsls	r5, r5, #5
 800689e:	0160      	lsls	r0, r4, #5
 80068a0:	4285      	cmp	r5, r0
 80068a2:	d213      	bcs.n	80068cc <__aeabi_fdiv+0x1e4>
 80068a4:	231b      	movs	r3, #27
 80068a6:	2400      	movs	r4, #0
 80068a8:	3f01      	subs	r7, #1
 80068aa:	2601      	movs	r6, #1
 80068ac:	0029      	movs	r1, r5
 80068ae:	0064      	lsls	r4, r4, #1
 80068b0:	006d      	lsls	r5, r5, #1
 80068b2:	2900      	cmp	r1, #0
 80068b4:	db01      	blt.n	80068ba <__aeabi_fdiv+0x1d2>
 80068b6:	42a8      	cmp	r0, r5
 80068b8:	d801      	bhi.n	80068be <__aeabi_fdiv+0x1d6>
 80068ba:	1a2d      	subs	r5, r5, r0
 80068bc:	4334      	orrs	r4, r6
 80068be:	3b01      	subs	r3, #1
 80068c0:	2b00      	cmp	r3, #0
 80068c2:	d1f3      	bne.n	80068ac <__aeabi_fdiv+0x1c4>
 80068c4:	1e6b      	subs	r3, r5, #1
 80068c6:	419d      	sbcs	r5, r3
 80068c8:	432c      	orrs	r4, r5
 80068ca:	e7a5      	b.n	8006818 <__aeabi_fdiv+0x130>
 80068cc:	231a      	movs	r3, #26
 80068ce:	2401      	movs	r4, #1
 80068d0:	1a2d      	subs	r5, r5, r0
 80068d2:	e7ea      	b.n	80068aa <__aeabi_fdiv+0x1c2>
 80068d4:	1e98      	subs	r0, r3, #2
 80068d6:	4243      	negs	r3, r0
 80068d8:	4158      	adcs	r0, r3
 80068da:	4240      	negs	r0, r0
 80068dc:	0032      	movs	r2, r6
 80068de:	2400      	movs	r4, #0
 80068e0:	b2c0      	uxtb	r0, r0
 80068e2:	e750      	b.n	8006786 <__aeabi_fdiv+0x9e>
 80068e4:	019b      	lsls	r3, r3, #6
 80068e6:	2000      	movs	r0, #0
 80068e8:	0a5c      	lsrs	r4, r3, #9
 80068ea:	e74c      	b.n	8006786 <__aeabi_fdiv+0x9e>
 80068ec:	4646      	mov	r6, r8
 80068ee:	002c      	movs	r4, r5
 80068f0:	2380      	movs	r3, #128	@ 0x80
 80068f2:	03db      	lsls	r3, r3, #15
 80068f4:	431c      	orrs	r4, r3
 80068f6:	0264      	lsls	r4, r4, #9
 80068f8:	0032      	movs	r2, r6
 80068fa:	20ff      	movs	r0, #255	@ 0xff
 80068fc:	0a64      	lsrs	r4, r4, #9
 80068fe:	e742      	b.n	8006786 <__aeabi_fdiv+0x9e>
 8006900:	08007f14 	.word	0x08007f14
 8006904:	08007f54 	.word	0x08007f54
 8006908:	f7ffffff 	.word	0xf7ffffff

0800690c <__eqsf2>:
 800690c:	b570      	push	{r4, r5, r6, lr}
 800690e:	0042      	lsls	r2, r0, #1
 8006910:	024e      	lsls	r6, r1, #9
 8006912:	004c      	lsls	r4, r1, #1
 8006914:	0245      	lsls	r5, r0, #9
 8006916:	0a6d      	lsrs	r5, r5, #9
 8006918:	0e12      	lsrs	r2, r2, #24
 800691a:	0fc3      	lsrs	r3, r0, #31
 800691c:	0a76      	lsrs	r6, r6, #9
 800691e:	0e24      	lsrs	r4, r4, #24
 8006920:	0fc9      	lsrs	r1, r1, #31
 8006922:	2aff      	cmp	r2, #255	@ 0xff
 8006924:	d010      	beq.n	8006948 <__eqsf2+0x3c>
 8006926:	2cff      	cmp	r4, #255	@ 0xff
 8006928:	d00c      	beq.n	8006944 <__eqsf2+0x38>
 800692a:	2001      	movs	r0, #1
 800692c:	42a2      	cmp	r2, r4
 800692e:	d10a      	bne.n	8006946 <__eqsf2+0x3a>
 8006930:	42b5      	cmp	r5, r6
 8006932:	d108      	bne.n	8006946 <__eqsf2+0x3a>
 8006934:	428b      	cmp	r3, r1
 8006936:	d00f      	beq.n	8006958 <__eqsf2+0x4c>
 8006938:	2a00      	cmp	r2, #0
 800693a:	d104      	bne.n	8006946 <__eqsf2+0x3a>
 800693c:	0028      	movs	r0, r5
 800693e:	1e43      	subs	r3, r0, #1
 8006940:	4198      	sbcs	r0, r3
 8006942:	e000      	b.n	8006946 <__eqsf2+0x3a>
 8006944:	2001      	movs	r0, #1
 8006946:	bd70      	pop	{r4, r5, r6, pc}
 8006948:	2001      	movs	r0, #1
 800694a:	2cff      	cmp	r4, #255	@ 0xff
 800694c:	d1fb      	bne.n	8006946 <__eqsf2+0x3a>
 800694e:	4335      	orrs	r5, r6
 8006950:	d1f9      	bne.n	8006946 <__eqsf2+0x3a>
 8006952:	404b      	eors	r3, r1
 8006954:	0018      	movs	r0, r3
 8006956:	e7f6      	b.n	8006946 <__eqsf2+0x3a>
 8006958:	2000      	movs	r0, #0
 800695a:	e7f4      	b.n	8006946 <__eqsf2+0x3a>

0800695c <__gesf2>:
 800695c:	b530      	push	{r4, r5, lr}
 800695e:	0042      	lsls	r2, r0, #1
 8006960:	0244      	lsls	r4, r0, #9
 8006962:	024d      	lsls	r5, r1, #9
 8006964:	0fc3      	lsrs	r3, r0, #31
 8006966:	0048      	lsls	r0, r1, #1
 8006968:	0a64      	lsrs	r4, r4, #9
 800696a:	0e12      	lsrs	r2, r2, #24
 800696c:	0a6d      	lsrs	r5, r5, #9
 800696e:	0e00      	lsrs	r0, r0, #24
 8006970:	0fc9      	lsrs	r1, r1, #31
 8006972:	2aff      	cmp	r2, #255	@ 0xff
 8006974:	d017      	beq.n	80069a6 <__gesf2+0x4a>
 8006976:	28ff      	cmp	r0, #255	@ 0xff
 8006978:	d00a      	beq.n	8006990 <__gesf2+0x34>
 800697a:	2a00      	cmp	r2, #0
 800697c:	d11b      	bne.n	80069b6 <__gesf2+0x5a>
 800697e:	2800      	cmp	r0, #0
 8006980:	d10a      	bne.n	8006998 <__gesf2+0x3c>
 8006982:	2d00      	cmp	r5, #0
 8006984:	d024      	beq.n	80069d0 <__gesf2+0x74>
 8006986:	2c00      	cmp	r4, #0
 8006988:	d12e      	bne.n	80069e8 <__gesf2+0x8c>
 800698a:	0048      	lsls	r0, r1, #1
 800698c:	3801      	subs	r0, #1
 800698e:	bd30      	pop	{r4, r5, pc}
 8006990:	2d00      	cmp	r5, #0
 8006992:	d126      	bne.n	80069e2 <__gesf2+0x86>
 8006994:	2a00      	cmp	r2, #0
 8006996:	d101      	bne.n	800699c <__gesf2+0x40>
 8006998:	2c00      	cmp	r4, #0
 800699a:	d0f6      	beq.n	800698a <__gesf2+0x2e>
 800699c:	428b      	cmp	r3, r1
 800699e:	d106      	bne.n	80069ae <__gesf2+0x52>
 80069a0:	0058      	lsls	r0, r3, #1
 80069a2:	3801      	subs	r0, #1
 80069a4:	e7f3      	b.n	800698e <__gesf2+0x32>
 80069a6:	2c00      	cmp	r4, #0
 80069a8:	d11b      	bne.n	80069e2 <__gesf2+0x86>
 80069aa:	28ff      	cmp	r0, #255	@ 0xff
 80069ac:	d013      	beq.n	80069d6 <__gesf2+0x7a>
 80069ae:	2001      	movs	r0, #1
 80069b0:	425b      	negs	r3, r3
 80069b2:	4318      	orrs	r0, r3
 80069b4:	e7eb      	b.n	800698e <__gesf2+0x32>
 80069b6:	2800      	cmp	r0, #0
 80069b8:	d0f9      	beq.n	80069ae <__gesf2+0x52>
 80069ba:	428b      	cmp	r3, r1
 80069bc:	d1f7      	bne.n	80069ae <__gesf2+0x52>
 80069be:	4282      	cmp	r2, r0
 80069c0:	dcf5      	bgt.n	80069ae <__gesf2+0x52>
 80069c2:	dbed      	blt.n	80069a0 <__gesf2+0x44>
 80069c4:	42ac      	cmp	r4, r5
 80069c6:	d8f2      	bhi.n	80069ae <__gesf2+0x52>
 80069c8:	2000      	movs	r0, #0
 80069ca:	42ac      	cmp	r4, r5
 80069cc:	d2df      	bcs.n	800698e <__gesf2+0x32>
 80069ce:	e7e7      	b.n	80069a0 <__gesf2+0x44>
 80069d0:	2c00      	cmp	r4, #0
 80069d2:	d0dc      	beq.n	800698e <__gesf2+0x32>
 80069d4:	e7eb      	b.n	80069ae <__gesf2+0x52>
 80069d6:	2d00      	cmp	r5, #0
 80069d8:	d103      	bne.n	80069e2 <__gesf2+0x86>
 80069da:	428b      	cmp	r3, r1
 80069dc:	d1e7      	bne.n	80069ae <__gesf2+0x52>
 80069de:	2000      	movs	r0, #0
 80069e0:	e7d5      	b.n	800698e <__gesf2+0x32>
 80069e2:	2002      	movs	r0, #2
 80069e4:	4240      	negs	r0, r0
 80069e6:	e7d2      	b.n	800698e <__gesf2+0x32>
 80069e8:	428b      	cmp	r3, r1
 80069ea:	d0eb      	beq.n	80069c4 <__gesf2+0x68>
 80069ec:	e7df      	b.n	80069ae <__gesf2+0x52>
 80069ee:	46c0      	nop			@ (mov r8, r8)

080069f0 <__lesf2>:
 80069f0:	b530      	push	{r4, r5, lr}
 80069f2:	0042      	lsls	r2, r0, #1
 80069f4:	0244      	lsls	r4, r0, #9
 80069f6:	024d      	lsls	r5, r1, #9
 80069f8:	0fc3      	lsrs	r3, r0, #31
 80069fa:	0048      	lsls	r0, r1, #1
 80069fc:	0a64      	lsrs	r4, r4, #9
 80069fe:	0e12      	lsrs	r2, r2, #24
 8006a00:	0a6d      	lsrs	r5, r5, #9
 8006a02:	0e00      	lsrs	r0, r0, #24
 8006a04:	0fc9      	lsrs	r1, r1, #31
 8006a06:	2aff      	cmp	r2, #255	@ 0xff
 8006a08:	d018      	beq.n	8006a3c <__lesf2+0x4c>
 8006a0a:	28ff      	cmp	r0, #255	@ 0xff
 8006a0c:	d00d      	beq.n	8006a2a <__lesf2+0x3a>
 8006a0e:	2a00      	cmp	r2, #0
 8006a10:	d11c      	bne.n	8006a4c <__lesf2+0x5c>
 8006a12:	2800      	cmp	r0, #0
 8006a14:	d10d      	bne.n	8006a32 <__lesf2+0x42>
 8006a16:	2d00      	cmp	r5, #0
 8006a18:	d027      	beq.n	8006a6a <__lesf2+0x7a>
 8006a1a:	2c00      	cmp	r4, #0
 8006a1c:	d00b      	beq.n	8006a36 <__lesf2+0x46>
 8006a1e:	428b      	cmp	r3, r1
 8006a20:	d01b      	beq.n	8006a5a <__lesf2+0x6a>
 8006a22:	2001      	movs	r0, #1
 8006a24:	425b      	negs	r3, r3
 8006a26:	4318      	orrs	r0, r3
 8006a28:	e00f      	b.n	8006a4a <__lesf2+0x5a>
 8006a2a:	2d00      	cmp	r5, #0
 8006a2c:	d10c      	bne.n	8006a48 <__lesf2+0x58>
 8006a2e:	2a00      	cmp	r2, #0
 8006a30:	d11e      	bne.n	8006a70 <__lesf2+0x80>
 8006a32:	2c00      	cmp	r4, #0
 8006a34:	d11c      	bne.n	8006a70 <__lesf2+0x80>
 8006a36:	0048      	lsls	r0, r1, #1
 8006a38:	3801      	subs	r0, #1
 8006a3a:	e006      	b.n	8006a4a <__lesf2+0x5a>
 8006a3c:	2c00      	cmp	r4, #0
 8006a3e:	d103      	bne.n	8006a48 <__lesf2+0x58>
 8006a40:	28ff      	cmp	r0, #255	@ 0xff
 8006a42:	d1ee      	bne.n	8006a22 <__lesf2+0x32>
 8006a44:	2d00      	cmp	r5, #0
 8006a46:	d016      	beq.n	8006a76 <__lesf2+0x86>
 8006a48:	2002      	movs	r0, #2
 8006a4a:	bd30      	pop	{r4, r5, pc}
 8006a4c:	2800      	cmp	r0, #0
 8006a4e:	d0e8      	beq.n	8006a22 <__lesf2+0x32>
 8006a50:	428b      	cmp	r3, r1
 8006a52:	d1e6      	bne.n	8006a22 <__lesf2+0x32>
 8006a54:	4282      	cmp	r2, r0
 8006a56:	dce4      	bgt.n	8006a22 <__lesf2+0x32>
 8006a58:	db04      	blt.n	8006a64 <__lesf2+0x74>
 8006a5a:	42ac      	cmp	r4, r5
 8006a5c:	d8e1      	bhi.n	8006a22 <__lesf2+0x32>
 8006a5e:	2000      	movs	r0, #0
 8006a60:	42ac      	cmp	r4, r5
 8006a62:	d2f2      	bcs.n	8006a4a <__lesf2+0x5a>
 8006a64:	0058      	lsls	r0, r3, #1
 8006a66:	3801      	subs	r0, #1
 8006a68:	e7ef      	b.n	8006a4a <__lesf2+0x5a>
 8006a6a:	2c00      	cmp	r4, #0
 8006a6c:	d0ed      	beq.n	8006a4a <__lesf2+0x5a>
 8006a6e:	e7d8      	b.n	8006a22 <__lesf2+0x32>
 8006a70:	428b      	cmp	r3, r1
 8006a72:	d1d6      	bne.n	8006a22 <__lesf2+0x32>
 8006a74:	e7f6      	b.n	8006a64 <__lesf2+0x74>
 8006a76:	2000      	movs	r0, #0
 8006a78:	428b      	cmp	r3, r1
 8006a7a:	d0e6      	beq.n	8006a4a <__lesf2+0x5a>
 8006a7c:	e7d1      	b.n	8006a22 <__lesf2+0x32>
 8006a7e:	46c0      	nop			@ (mov r8, r8)

08006a80 <__aeabi_fmul>:
 8006a80:	b5f0      	push	{r4, r5, r6, r7, lr}
 8006a82:	464f      	mov	r7, r9
 8006a84:	4646      	mov	r6, r8
 8006a86:	46d6      	mov	lr, sl
 8006a88:	0245      	lsls	r5, r0, #9
 8006a8a:	b5c0      	push	{r6, r7, lr}
 8006a8c:	0046      	lsls	r6, r0, #1
 8006a8e:	1c0f      	adds	r7, r1, #0
 8006a90:	0a6d      	lsrs	r5, r5, #9
 8006a92:	0e36      	lsrs	r6, r6, #24
 8006a94:	0fc4      	lsrs	r4, r0, #31
 8006a96:	2e00      	cmp	r6, #0
 8006a98:	d100      	bne.n	8006a9c <__aeabi_fmul+0x1c>
 8006a9a:	e0c3      	b.n	8006c24 <__aeabi_fmul+0x1a4>
 8006a9c:	2eff      	cmp	r6, #255	@ 0xff
 8006a9e:	d077      	beq.n	8006b90 <__aeabi_fmul+0x110>
 8006aa0:	2380      	movs	r3, #128	@ 0x80
 8006aa2:	00ed      	lsls	r5, r5, #3
 8006aa4:	04db      	lsls	r3, r3, #19
 8006aa6:	431d      	orrs	r5, r3
 8006aa8:	2300      	movs	r3, #0
 8006aaa:	4699      	mov	r9, r3
 8006aac:	469a      	mov	sl, r3
 8006aae:	3e7f      	subs	r6, #127	@ 0x7f
 8006ab0:	027b      	lsls	r3, r7, #9
 8006ab2:	0a5b      	lsrs	r3, r3, #9
 8006ab4:	4698      	mov	r8, r3
 8006ab6:	007b      	lsls	r3, r7, #1
 8006ab8:	0e1b      	lsrs	r3, r3, #24
 8006aba:	0fff      	lsrs	r7, r7, #31
 8006abc:	2b00      	cmp	r3, #0
 8006abe:	d077      	beq.n	8006bb0 <__aeabi_fmul+0x130>
 8006ac0:	2bff      	cmp	r3, #255	@ 0xff
 8006ac2:	d100      	bne.n	8006ac6 <__aeabi_fmul+0x46>
 8006ac4:	e094      	b.n	8006bf0 <__aeabi_fmul+0x170>
 8006ac6:	4642      	mov	r2, r8
 8006ac8:	2180      	movs	r1, #128	@ 0x80
 8006aca:	00d2      	lsls	r2, r2, #3
 8006acc:	04c9      	lsls	r1, r1, #19
 8006ace:	4311      	orrs	r1, r2
 8006ad0:	4688      	mov	r8, r1
 8006ad2:	2100      	movs	r1, #0
 8006ad4:	3b7f      	subs	r3, #127	@ 0x7f
 8006ad6:	18f6      	adds	r6, r6, r3
 8006ad8:	464b      	mov	r3, r9
 8006ada:	1c72      	adds	r2, r6, #1
 8006adc:	2b0a      	cmp	r3, #10
 8006ade:	dc73      	bgt.n	8006bc8 <__aeabi_fmul+0x148>
 8006ae0:	464b      	mov	r3, r9
 8006ae2:	407c      	eors	r4, r7
 8006ae4:	2b02      	cmp	r3, #2
 8006ae6:	dc00      	bgt.n	8006aea <__aeabi_fmul+0x6a>
 8006ae8:	e0a7      	b.n	8006c3a <__aeabi_fmul+0x1ba>
 8006aea:	4648      	mov	r0, r9
 8006aec:	2301      	movs	r3, #1
 8006aee:	4083      	lsls	r3, r0
 8006af0:	20a6      	movs	r0, #166	@ 0xa6
 8006af2:	00c0      	lsls	r0, r0, #3
 8006af4:	4203      	tst	r3, r0
 8006af6:	d167      	bne.n	8006bc8 <__aeabi_fmul+0x148>
 8006af8:	2090      	movs	r0, #144	@ 0x90
 8006afa:	0080      	lsls	r0, r0, #2
 8006afc:	4203      	tst	r3, r0
 8006afe:	d000      	beq.n	8006b02 <__aeabi_fmul+0x82>
 8006b00:	e0ec      	b.n	8006cdc <__aeabi_fmul+0x25c>
 8006b02:	38b9      	subs	r0, #185	@ 0xb9
 8006b04:	38ff      	subs	r0, #255	@ 0xff
 8006b06:	4218      	tst	r0, r3
 8006b08:	d000      	beq.n	8006b0c <__aeabi_fmul+0x8c>
 8006b0a:	e0da      	b.n	8006cc2 <__aeabi_fmul+0x242>
 8006b0c:	4641      	mov	r1, r8
 8006b0e:	0409      	lsls	r1, r1, #16
 8006b10:	0c09      	lsrs	r1, r1, #16
 8006b12:	4643      	mov	r3, r8
 8006b14:	000f      	movs	r7, r1
 8006b16:	0c28      	lsrs	r0, r5, #16
 8006b18:	042d      	lsls	r5, r5, #16
 8006b1a:	0c1b      	lsrs	r3, r3, #16
 8006b1c:	0c2d      	lsrs	r5, r5, #16
 8006b1e:	436f      	muls	r7, r5
 8006b20:	4341      	muls	r1, r0
 8006b22:	435d      	muls	r5, r3
 8006b24:	4358      	muls	r0, r3
 8006b26:	186d      	adds	r5, r5, r1
 8006b28:	0c3b      	lsrs	r3, r7, #16
 8006b2a:	195b      	adds	r3, r3, r5
 8006b2c:	4299      	cmp	r1, r3
 8006b2e:	d903      	bls.n	8006b38 <__aeabi_fmul+0xb8>
 8006b30:	2180      	movs	r1, #128	@ 0x80
 8006b32:	0249      	lsls	r1, r1, #9
 8006b34:	468c      	mov	ip, r1
 8006b36:	4460      	add	r0, ip
 8006b38:	043f      	lsls	r7, r7, #16
 8006b3a:	0419      	lsls	r1, r3, #16
 8006b3c:	0c3f      	lsrs	r7, r7, #16
 8006b3e:	19c9      	adds	r1, r1, r7
 8006b40:	018d      	lsls	r5, r1, #6
 8006b42:	1e6f      	subs	r7, r5, #1
 8006b44:	41bd      	sbcs	r5, r7
 8006b46:	0c1b      	lsrs	r3, r3, #16
 8006b48:	0e89      	lsrs	r1, r1, #26
 8006b4a:	181b      	adds	r3, r3, r0
 8006b4c:	430d      	orrs	r5, r1
 8006b4e:	019b      	lsls	r3, r3, #6
 8006b50:	431d      	orrs	r5, r3
 8006b52:	011b      	lsls	r3, r3, #4
 8006b54:	d400      	bmi.n	8006b58 <__aeabi_fmul+0xd8>
 8006b56:	e0c6      	b.n	8006ce6 <__aeabi_fmul+0x266>
 8006b58:	2301      	movs	r3, #1
 8006b5a:	0869      	lsrs	r1, r5, #1
 8006b5c:	401d      	ands	r5, r3
 8006b5e:	430d      	orrs	r5, r1
 8006b60:	0010      	movs	r0, r2
 8006b62:	307f      	adds	r0, #127	@ 0x7f
 8006b64:	2800      	cmp	r0, #0
 8006b66:	dc00      	bgt.n	8006b6a <__aeabi_fmul+0xea>
 8006b68:	e094      	b.n	8006c94 <__aeabi_fmul+0x214>
 8006b6a:	076b      	lsls	r3, r5, #29
 8006b6c:	d004      	beq.n	8006b78 <__aeabi_fmul+0xf8>
 8006b6e:	230f      	movs	r3, #15
 8006b70:	402b      	ands	r3, r5
 8006b72:	2b04      	cmp	r3, #4
 8006b74:	d000      	beq.n	8006b78 <__aeabi_fmul+0xf8>
 8006b76:	3504      	adds	r5, #4
 8006b78:	012b      	lsls	r3, r5, #4
 8006b7a:	d503      	bpl.n	8006b84 <__aeabi_fmul+0x104>
 8006b7c:	3280      	adds	r2, #128	@ 0x80
 8006b7e:	0010      	movs	r0, r2
 8006b80:	4b5e      	ldr	r3, [pc, #376]	@ (8006cfc <__aeabi_fmul+0x27c>)
 8006b82:	401d      	ands	r5, r3
 8006b84:	28fe      	cmp	r0, #254	@ 0xfe
 8006b86:	dc55      	bgt.n	8006c34 <__aeabi_fmul+0x1b4>
 8006b88:	01ab      	lsls	r3, r5, #6
 8006b8a:	0a5b      	lsrs	r3, r3, #9
 8006b8c:	b2c0      	uxtb	r0, r0
 8006b8e:	e026      	b.n	8006bde <__aeabi_fmul+0x15e>
 8006b90:	2d00      	cmp	r5, #0
 8006b92:	d000      	beq.n	8006b96 <__aeabi_fmul+0x116>
 8006b94:	e078      	b.n	8006c88 <__aeabi_fmul+0x208>
 8006b96:	2308      	movs	r3, #8
 8006b98:	4699      	mov	r9, r3
 8006b9a:	3b06      	subs	r3, #6
 8006b9c:	469a      	mov	sl, r3
 8006b9e:	027b      	lsls	r3, r7, #9
 8006ba0:	0a5b      	lsrs	r3, r3, #9
 8006ba2:	4698      	mov	r8, r3
 8006ba4:	007b      	lsls	r3, r7, #1
 8006ba6:	26ff      	movs	r6, #255	@ 0xff
 8006ba8:	0e1b      	lsrs	r3, r3, #24
 8006baa:	0fff      	lsrs	r7, r7, #31
 8006bac:	2b00      	cmp	r3, #0
 8006bae:	d187      	bne.n	8006ac0 <__aeabi_fmul+0x40>
 8006bb0:	4643      	mov	r3, r8
 8006bb2:	2b00      	cmp	r3, #0
 8006bb4:	d156      	bne.n	8006c64 <__aeabi_fmul+0x1e4>
 8006bb6:	464a      	mov	r2, r9
 8006bb8:	3301      	adds	r3, #1
 8006bba:	431a      	orrs	r2, r3
 8006bbc:	4691      	mov	r9, r2
 8006bbe:	464b      	mov	r3, r9
 8006bc0:	2101      	movs	r1, #1
 8006bc2:	1c72      	adds	r2, r6, #1
 8006bc4:	2b0a      	cmp	r3, #10
 8006bc6:	dd8b      	ble.n	8006ae0 <__aeabi_fmul+0x60>
 8006bc8:	4653      	mov	r3, sl
 8006bca:	2b02      	cmp	r3, #2
 8006bcc:	d032      	beq.n	8006c34 <__aeabi_fmul+0x1b4>
 8006bce:	2b03      	cmp	r3, #3
 8006bd0:	d100      	bne.n	8006bd4 <__aeabi_fmul+0x154>
 8006bd2:	e07c      	b.n	8006cce <__aeabi_fmul+0x24e>
 8006bd4:	4653      	mov	r3, sl
 8006bd6:	2b01      	cmp	r3, #1
 8006bd8:	d1c2      	bne.n	8006b60 <__aeabi_fmul+0xe0>
 8006bda:	2000      	movs	r0, #0
 8006bdc:	2300      	movs	r3, #0
 8006bde:	05c0      	lsls	r0, r0, #23
 8006be0:	4318      	orrs	r0, r3
 8006be2:	07e4      	lsls	r4, r4, #31
 8006be4:	4320      	orrs	r0, r4
 8006be6:	bce0      	pop	{r5, r6, r7}
 8006be8:	46ba      	mov	sl, r7
 8006bea:	46b1      	mov	r9, r6
 8006bec:	46a8      	mov	r8, r5
 8006bee:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8006bf0:	0033      	movs	r3, r6
 8006bf2:	4642      	mov	r2, r8
 8006bf4:	33ff      	adds	r3, #255	@ 0xff
 8006bf6:	2a00      	cmp	r2, #0
 8006bf8:	d03f      	beq.n	8006c7a <__aeabi_fmul+0x1fa>
 8006bfa:	2203      	movs	r2, #3
 8006bfc:	4649      	mov	r1, r9
 8006bfe:	4311      	orrs	r1, r2
 8006c00:	1c72      	adds	r2, r6, #1
 8006c02:	4689      	mov	r9, r1
 8006c04:	32ff      	adds	r2, #255	@ 0xff
 8006c06:	290a      	cmp	r1, #10
 8006c08:	dd73      	ble.n	8006cf2 <__aeabi_fmul+0x272>
 8006c0a:	290f      	cmp	r1, #15
 8006c0c:	d15d      	bne.n	8006cca <__aeabi_fmul+0x24a>
 8006c0e:	2380      	movs	r3, #128	@ 0x80
 8006c10:	03db      	lsls	r3, r3, #15
 8006c12:	421d      	tst	r5, r3
 8006c14:	d05b      	beq.n	8006cce <__aeabi_fmul+0x24e>
 8006c16:	4642      	mov	r2, r8
 8006c18:	421a      	tst	r2, r3
 8006c1a:	d158      	bne.n	8006cce <__aeabi_fmul+0x24e>
 8006c1c:	003c      	movs	r4, r7
 8006c1e:	20ff      	movs	r0, #255	@ 0xff
 8006c20:	4313      	orrs	r3, r2
 8006c22:	e7dc      	b.n	8006bde <__aeabi_fmul+0x15e>
 8006c24:	2d00      	cmp	r5, #0
 8006c26:	d111      	bne.n	8006c4c <__aeabi_fmul+0x1cc>
 8006c28:	2304      	movs	r3, #4
 8006c2a:	4699      	mov	r9, r3
 8006c2c:	3b03      	subs	r3, #3
 8006c2e:	2600      	movs	r6, #0
 8006c30:	469a      	mov	sl, r3
 8006c32:	e73d      	b.n	8006ab0 <__aeabi_fmul+0x30>
 8006c34:	20ff      	movs	r0, #255	@ 0xff
 8006c36:	2300      	movs	r3, #0
 8006c38:	e7d1      	b.n	8006bde <__aeabi_fmul+0x15e>
 8006c3a:	3b01      	subs	r3, #1
 8006c3c:	2b01      	cmp	r3, #1
 8006c3e:	d900      	bls.n	8006c42 <__aeabi_fmul+0x1c2>
 8006c40:	e764      	b.n	8006b0c <__aeabi_fmul+0x8c>
 8006c42:	2902      	cmp	r1, #2
 8006c44:	d0f6      	beq.n	8006c34 <__aeabi_fmul+0x1b4>
 8006c46:	4645      	mov	r5, r8
 8006c48:	468a      	mov	sl, r1
 8006c4a:	e7c3      	b.n	8006bd4 <__aeabi_fmul+0x154>
 8006c4c:	0028      	movs	r0, r5
 8006c4e:	f7fe f897 	bl	8004d80 <__clzsi2>
 8006c52:	2676      	movs	r6, #118	@ 0x76
 8006c54:	1f43      	subs	r3, r0, #5
 8006c56:	409d      	lsls	r5, r3
 8006c58:	2300      	movs	r3, #0
 8006c5a:	4276      	negs	r6, r6
 8006c5c:	4699      	mov	r9, r3
 8006c5e:	469a      	mov	sl, r3
 8006c60:	1a36      	subs	r6, r6, r0
 8006c62:	e725      	b.n	8006ab0 <__aeabi_fmul+0x30>
 8006c64:	4640      	mov	r0, r8
 8006c66:	f7fe f88b 	bl	8004d80 <__clzsi2>
 8006c6a:	4642      	mov	r2, r8
 8006c6c:	1f43      	subs	r3, r0, #5
 8006c6e:	409a      	lsls	r2, r3
 8006c70:	1a36      	subs	r6, r6, r0
 8006c72:	4690      	mov	r8, r2
 8006c74:	2100      	movs	r1, #0
 8006c76:	3e76      	subs	r6, #118	@ 0x76
 8006c78:	e72e      	b.n	8006ad8 <__aeabi_fmul+0x58>
 8006c7a:	4649      	mov	r1, r9
 8006c7c:	3202      	adds	r2, #2
 8006c7e:	4311      	orrs	r1, r2
 8006c80:	4689      	mov	r9, r1
 8006c82:	001e      	movs	r6, r3
 8006c84:	2102      	movs	r1, #2
 8006c86:	e727      	b.n	8006ad8 <__aeabi_fmul+0x58>
 8006c88:	230c      	movs	r3, #12
 8006c8a:	4699      	mov	r9, r3
 8006c8c:	3b09      	subs	r3, #9
 8006c8e:	26ff      	movs	r6, #255	@ 0xff
 8006c90:	469a      	mov	sl, r3
 8006c92:	e70d      	b.n	8006ab0 <__aeabi_fmul+0x30>
 8006c94:	2301      	movs	r3, #1
 8006c96:	1a1b      	subs	r3, r3, r0
 8006c98:	2b1b      	cmp	r3, #27
 8006c9a:	dc9e      	bgt.n	8006bda <__aeabi_fmul+0x15a>
 8006c9c:	329e      	adds	r2, #158	@ 0x9e
 8006c9e:	0029      	movs	r1, r5
 8006ca0:	4095      	lsls	r5, r2
 8006ca2:	40d9      	lsrs	r1, r3
 8006ca4:	1e6a      	subs	r2, r5, #1
 8006ca6:	4195      	sbcs	r5, r2
 8006ca8:	430d      	orrs	r5, r1
 8006caa:	076b      	lsls	r3, r5, #29
 8006cac:	d004      	beq.n	8006cb8 <__aeabi_fmul+0x238>
 8006cae:	230f      	movs	r3, #15
 8006cb0:	402b      	ands	r3, r5
 8006cb2:	2b04      	cmp	r3, #4
 8006cb4:	d000      	beq.n	8006cb8 <__aeabi_fmul+0x238>
 8006cb6:	3504      	adds	r5, #4
 8006cb8:	016b      	lsls	r3, r5, #5
 8006cba:	d516      	bpl.n	8006cea <__aeabi_fmul+0x26a>
 8006cbc:	2001      	movs	r0, #1
 8006cbe:	2300      	movs	r3, #0
 8006cc0:	e78d      	b.n	8006bde <__aeabi_fmul+0x15e>
 8006cc2:	003c      	movs	r4, r7
 8006cc4:	4645      	mov	r5, r8
 8006cc6:	468a      	mov	sl, r1
 8006cc8:	e77e      	b.n	8006bc8 <__aeabi_fmul+0x148>
 8006cca:	003c      	movs	r4, r7
 8006ccc:	4645      	mov	r5, r8
 8006cce:	2380      	movs	r3, #128	@ 0x80
 8006cd0:	03db      	lsls	r3, r3, #15
 8006cd2:	432b      	orrs	r3, r5
 8006cd4:	025b      	lsls	r3, r3, #9
 8006cd6:	20ff      	movs	r0, #255	@ 0xff
 8006cd8:	0a5b      	lsrs	r3, r3, #9
 8006cda:	e780      	b.n	8006bde <__aeabi_fmul+0x15e>
 8006cdc:	2380      	movs	r3, #128	@ 0x80
 8006cde:	2400      	movs	r4, #0
 8006ce0:	20ff      	movs	r0, #255	@ 0xff
 8006ce2:	03db      	lsls	r3, r3, #15
 8006ce4:	e77b      	b.n	8006bde <__aeabi_fmul+0x15e>
 8006ce6:	0032      	movs	r2, r6
 8006ce8:	e73a      	b.n	8006b60 <__aeabi_fmul+0xe0>
 8006cea:	01ab      	lsls	r3, r5, #6
 8006cec:	2000      	movs	r0, #0
 8006cee:	0a5b      	lsrs	r3, r3, #9
 8006cf0:	e775      	b.n	8006bde <__aeabi_fmul+0x15e>
 8006cf2:	001e      	movs	r6, r3
 8006cf4:	2103      	movs	r1, #3
 8006cf6:	407c      	eors	r4, r7
 8006cf8:	e6f7      	b.n	8006aea <__aeabi_fmul+0x6a>
 8006cfa:	46c0      	nop			@ (mov r8, r8)
 8006cfc:	f7ffffff 	.word	0xf7ffffff

08006d00 <__aeabi_fsub>:
 8006d00:	b5f0      	push	{r4, r5, r6, r7, lr}
 8006d02:	4646      	mov	r6, r8
 8006d04:	464f      	mov	r7, r9
 8006d06:	46d6      	mov	lr, sl
 8006d08:	0243      	lsls	r3, r0, #9
 8006d0a:	0a5b      	lsrs	r3, r3, #9
 8006d0c:	b5c0      	push	{r6, r7, lr}
 8006d0e:	469c      	mov	ip, r3
 8006d10:	001f      	movs	r7, r3
 8006d12:	00de      	lsls	r6, r3, #3
 8006d14:	024b      	lsls	r3, r1, #9
 8006d16:	0a5a      	lsrs	r2, r3, #9
 8006d18:	4690      	mov	r8, r2
 8006d1a:	0045      	lsls	r5, r0, #1
 8006d1c:	004a      	lsls	r2, r1, #1
 8006d1e:	0e2d      	lsrs	r5, r5, #24
 8006d20:	0fc4      	lsrs	r4, r0, #31
 8006d22:	0e12      	lsrs	r2, r2, #24
 8006d24:	0fc9      	lsrs	r1, r1, #31
 8006d26:	099b      	lsrs	r3, r3, #6
 8006d28:	2aff      	cmp	r2, #255	@ 0xff
 8006d2a:	d026      	beq.n	8006d7a <__aeabi_fsub+0x7a>
 8006d2c:	2001      	movs	r0, #1
 8006d2e:	4041      	eors	r1, r0
 8006d30:	1aa8      	subs	r0, r5, r2
 8006d32:	428c      	cmp	r4, r1
 8006d34:	d010      	beq.n	8006d58 <__aeabi_fsub+0x58>
 8006d36:	2800      	cmp	r0, #0
 8006d38:	dc00      	bgt.n	8006d3c <__aeabi_fsub+0x3c>
 8006d3a:	e18a      	b.n	8007052 <__aeabi_fsub+0x352>
 8006d3c:	2a00      	cmp	r2, #0
 8006d3e:	d148      	bne.n	8006dd2 <__aeabi_fsub+0xd2>
 8006d40:	2b00      	cmp	r3, #0
 8006d42:	d100      	bne.n	8006d46 <__aeabi_fsub+0x46>
 8006d44:	e0ae      	b.n	8006ea4 <__aeabi_fsub+0x1a4>
 8006d46:	1e42      	subs	r2, r0, #1
 8006d48:	2801      	cmp	r0, #1
 8006d4a:	d100      	bne.n	8006d4e <__aeabi_fsub+0x4e>
 8006d4c:	e13f      	b.n	8006fce <__aeabi_fsub+0x2ce>
 8006d4e:	28ff      	cmp	r0, #255	@ 0xff
 8006d50:	d100      	bne.n	8006d54 <__aeabi_fsub+0x54>
 8006d52:	e0ad      	b.n	8006eb0 <__aeabi_fsub+0x1b0>
 8006d54:	0010      	movs	r0, r2
 8006d56:	e041      	b.n	8006ddc <__aeabi_fsub+0xdc>
 8006d58:	2800      	cmp	r0, #0
 8006d5a:	dc00      	bgt.n	8006d5e <__aeabi_fsub+0x5e>
 8006d5c:	e186      	b.n	800706c <__aeabi_fsub+0x36c>
 8006d5e:	2a00      	cmp	r2, #0
 8006d60:	d100      	bne.n	8006d64 <__aeabi_fsub+0x64>
 8006d62:	e082      	b.n	8006e6a <__aeabi_fsub+0x16a>
 8006d64:	2dff      	cmp	r5, #255	@ 0xff
 8006d66:	d100      	bne.n	8006d6a <__aeabi_fsub+0x6a>
 8006d68:	e0a2      	b.n	8006eb0 <__aeabi_fsub+0x1b0>
 8006d6a:	2280      	movs	r2, #128	@ 0x80
 8006d6c:	04d2      	lsls	r2, r2, #19
 8006d6e:	4313      	orrs	r3, r2
 8006d70:	281b      	cmp	r0, #27
 8006d72:	dc00      	bgt.n	8006d76 <__aeabi_fsub+0x76>
 8006d74:	e083      	b.n	8006e7e <__aeabi_fsub+0x17e>
 8006d76:	3601      	adds	r6, #1
 8006d78:	e054      	b.n	8006e24 <__aeabi_fsub+0x124>
 8006d7a:	0028      	movs	r0, r5
 8006d7c:	38ff      	subs	r0, #255	@ 0xff
 8006d7e:	4682      	mov	sl, r0
 8006d80:	2b00      	cmp	r3, #0
 8006d82:	d169      	bne.n	8006e58 <__aeabi_fsub+0x158>
 8006d84:	2001      	movs	r0, #1
 8006d86:	4041      	eors	r1, r0
 8006d88:	428c      	cmp	r4, r1
 8006d8a:	d100      	bne.n	8006d8e <__aeabi_fsub+0x8e>
 8006d8c:	e0d8      	b.n	8006f40 <__aeabi_fsub+0x240>
 8006d8e:	4650      	mov	r0, sl
 8006d90:	2800      	cmp	r0, #0
 8006d92:	d100      	bne.n	8006d96 <__aeabi_fsub+0x96>
 8006d94:	e09a      	b.n	8006ecc <__aeabi_fsub+0x1cc>
 8006d96:	000c      	movs	r4, r1
 8006d98:	2d00      	cmp	r5, #0
 8006d9a:	d000      	beq.n	8006d9e <__aeabi_fsub+0x9e>
 8006d9c:	e07d      	b.n	8006e9a <__aeabi_fsub+0x19a>
 8006d9e:	20ff      	movs	r0, #255	@ 0xff
 8006da0:	2e00      	cmp	r6, #0
 8006da2:	d100      	bne.n	8006da6 <__aeabi_fsub+0xa6>
 8006da4:	e07c      	b.n	8006ea0 <__aeabi_fsub+0x1a0>
 8006da6:	1e47      	subs	r7, r0, #1
 8006da8:	2801      	cmp	r0, #1
 8006daa:	d100      	bne.n	8006dae <__aeabi_fsub+0xae>
 8006dac:	e12c      	b.n	8007008 <__aeabi_fsub+0x308>
 8006dae:	000c      	movs	r4, r1
 8006db0:	28ff      	cmp	r0, #255	@ 0xff
 8006db2:	d100      	bne.n	8006db6 <__aeabi_fsub+0xb6>
 8006db4:	e109      	b.n	8006fca <__aeabi_fsub+0x2ca>
 8006db6:	2101      	movs	r1, #1
 8006db8:	2f1b      	cmp	r7, #27
 8006dba:	dc07      	bgt.n	8006dcc <__aeabi_fsub+0xcc>
 8006dbc:	2020      	movs	r0, #32
 8006dbe:	1bc0      	subs	r0, r0, r7
 8006dc0:	0031      	movs	r1, r6
 8006dc2:	4086      	lsls	r6, r0
 8006dc4:	40f9      	lsrs	r1, r7
 8006dc6:	1e70      	subs	r0, r6, #1
 8006dc8:	4186      	sbcs	r6, r0
 8006dca:	4331      	orrs	r1, r6
 8006dcc:	0015      	movs	r5, r2
 8006dce:	1a5e      	subs	r6, r3, r1
 8006dd0:	e010      	b.n	8006df4 <__aeabi_fsub+0xf4>
 8006dd2:	2dff      	cmp	r5, #255	@ 0xff
 8006dd4:	d06c      	beq.n	8006eb0 <__aeabi_fsub+0x1b0>
 8006dd6:	2280      	movs	r2, #128	@ 0x80
 8006dd8:	04d2      	lsls	r2, r2, #19
 8006dda:	4313      	orrs	r3, r2
 8006ddc:	2201      	movs	r2, #1
 8006dde:	281b      	cmp	r0, #27
 8006de0:	dc07      	bgt.n	8006df2 <__aeabi_fsub+0xf2>
 8006de2:	2120      	movs	r1, #32
 8006de4:	1a09      	subs	r1, r1, r0
 8006de6:	001a      	movs	r2, r3
 8006de8:	408b      	lsls	r3, r1
 8006dea:	40c2      	lsrs	r2, r0
 8006dec:	1e59      	subs	r1, r3, #1
 8006dee:	418b      	sbcs	r3, r1
 8006df0:	431a      	orrs	r2, r3
 8006df2:	1ab6      	subs	r6, r6, r2
 8006df4:	0173      	lsls	r3, r6, #5
 8006df6:	d566      	bpl.n	8006ec6 <__aeabi_fsub+0x1c6>
 8006df8:	01b6      	lsls	r6, r6, #6
 8006dfa:	09b7      	lsrs	r7, r6, #6
 8006dfc:	0038      	movs	r0, r7
 8006dfe:	f7fd ffbf 	bl	8004d80 <__clzsi2>
 8006e02:	3805      	subs	r0, #5
 8006e04:	4087      	lsls	r7, r0
 8006e06:	4285      	cmp	r5, r0
 8006e08:	dd00      	ble.n	8006e0c <__aeabi_fsub+0x10c>
 8006e0a:	e07a      	b.n	8006f02 <__aeabi_fsub+0x202>
 8006e0c:	2220      	movs	r2, #32
 8006e0e:	003b      	movs	r3, r7
 8006e10:	1b40      	subs	r0, r0, r5
 8006e12:	3001      	adds	r0, #1
 8006e14:	1a12      	subs	r2, r2, r0
 8006e16:	003e      	movs	r6, r7
 8006e18:	4093      	lsls	r3, r2
 8006e1a:	40c6      	lsrs	r6, r0
 8006e1c:	1e5a      	subs	r2, r3, #1
 8006e1e:	4193      	sbcs	r3, r2
 8006e20:	2500      	movs	r5, #0
 8006e22:	431e      	orrs	r6, r3
 8006e24:	0773      	lsls	r3, r6, #29
 8006e26:	d004      	beq.n	8006e32 <__aeabi_fsub+0x132>
 8006e28:	230f      	movs	r3, #15
 8006e2a:	4033      	ands	r3, r6
 8006e2c:	2b04      	cmp	r3, #4
 8006e2e:	d000      	beq.n	8006e32 <__aeabi_fsub+0x132>
 8006e30:	3604      	adds	r6, #4
 8006e32:	0173      	lsls	r3, r6, #5
 8006e34:	d537      	bpl.n	8006ea6 <__aeabi_fsub+0x1a6>
 8006e36:	1c68      	adds	r0, r5, #1
 8006e38:	2dfe      	cmp	r5, #254	@ 0xfe
 8006e3a:	d02e      	beq.n	8006e9a <__aeabi_fsub+0x19a>
 8006e3c:	4b91      	ldr	r3, [pc, #580]	@ (8007084 <__aeabi_fsub+0x384>)
 8006e3e:	b2c0      	uxtb	r0, r0
 8006e40:	4033      	ands	r3, r6
 8006e42:	019b      	lsls	r3, r3, #6
 8006e44:	0a5f      	lsrs	r7, r3, #9
 8006e46:	05c0      	lsls	r0, r0, #23
 8006e48:	4338      	orrs	r0, r7
 8006e4a:	07e4      	lsls	r4, r4, #31
 8006e4c:	4320      	orrs	r0, r4
 8006e4e:	bce0      	pop	{r5, r6, r7}
 8006e50:	46ba      	mov	sl, r7
 8006e52:	46b1      	mov	r9, r6
 8006e54:	46a8      	mov	r8, r5
 8006e56:	bdf0      	pop	{r4, r5, r6, r7, pc}
 8006e58:	428c      	cmp	r4, r1
 8006e5a:	d060      	beq.n	8006f1e <__aeabi_fsub+0x21e>
 8006e5c:	2800      	cmp	r0, #0
 8006e5e:	d035      	beq.n	8006ecc <__aeabi_fsub+0x1cc>
 8006e60:	2d00      	cmp	r5, #0
 8006e62:	d09c      	beq.n	8006d9e <__aeabi_fsub+0x9e>
 8006e64:	000c      	movs	r4, r1
 8006e66:	46c4      	mov	ip, r8
 8006e68:	e022      	b.n	8006eb0 <__aeabi_fsub+0x1b0>
 8006e6a:	2b00      	cmp	r3, #0
 8006e6c:	d01a      	beq.n	8006ea4 <__aeabi_fsub+0x1a4>
 8006e6e:	1e42      	subs	r2, r0, #1
 8006e70:	2801      	cmp	r0, #1
 8006e72:	d100      	bne.n	8006e76 <__aeabi_fsub+0x176>
 8006e74:	e09d      	b.n	8006fb2 <__aeabi_fsub+0x2b2>
 8006e76:	28ff      	cmp	r0, #255	@ 0xff
 8006e78:	d01a      	beq.n	8006eb0 <__aeabi_fsub+0x1b0>
 8006e7a:	0010      	movs	r0, r2
 8006e7c:	e778      	b.n	8006d70 <__aeabi_fsub+0x70>
 8006e7e:	2120      	movs	r1, #32
 8006e80:	1a09      	subs	r1, r1, r0
 8006e82:	001a      	movs	r2, r3
 8006e84:	408b      	lsls	r3, r1
 8006e86:	40c2      	lsrs	r2, r0
 8006e88:	1e59      	subs	r1, r3, #1
 8006e8a:	418b      	sbcs	r3, r1
 8006e8c:	4313      	orrs	r3, r2
 8006e8e:	18f6      	adds	r6, r6, r3
 8006e90:	0173      	lsls	r3, r6, #5
 8006e92:	d518      	bpl.n	8006ec6 <__aeabi_fsub+0x1c6>
 8006e94:	3501      	adds	r5, #1
 8006e96:	2dff      	cmp	r5, #255	@ 0xff
 8006e98:	d16a      	bne.n	8006f70 <__aeabi_fsub+0x270>
 8006e9a:	20ff      	movs	r0, #255	@ 0xff
 8006e9c:	2700      	movs	r7, #0
 8006e9e:	e7d2      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006ea0:	000c      	movs	r4, r1
 8006ea2:	001e      	movs	r6, r3
 8006ea4:	0005      	movs	r5, r0
 8006ea6:	08f3      	lsrs	r3, r6, #3
 8006ea8:	469c      	mov	ip, r3
 8006eaa:	2dff      	cmp	r5, #255	@ 0xff
 8006eac:	d000      	beq.n	8006eb0 <__aeabi_fsub+0x1b0>
 8006eae:	e087      	b.n	8006fc0 <__aeabi_fsub+0x2c0>
 8006eb0:	4663      	mov	r3, ip
 8006eb2:	2b00      	cmp	r3, #0
 8006eb4:	d0f1      	beq.n	8006e9a <__aeabi_fsub+0x19a>
 8006eb6:	2780      	movs	r7, #128	@ 0x80
 8006eb8:	4663      	mov	r3, ip
 8006eba:	03ff      	lsls	r7, r7, #15
 8006ebc:	431f      	orrs	r7, r3
 8006ebe:	027f      	lsls	r7, r7, #9
 8006ec0:	20ff      	movs	r0, #255	@ 0xff
 8006ec2:	0a7f      	lsrs	r7, r7, #9
 8006ec4:	e7bf      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006ec6:	0773      	lsls	r3, r6, #29
 8006ec8:	d1ae      	bne.n	8006e28 <__aeabi_fsub+0x128>
 8006eca:	e7ec      	b.n	8006ea6 <__aeabi_fsub+0x1a6>
 8006ecc:	20fe      	movs	r0, #254	@ 0xfe
 8006ece:	1c6a      	adds	r2, r5, #1
 8006ed0:	4210      	tst	r0, r2
 8006ed2:	d11a      	bne.n	8006f0a <__aeabi_fsub+0x20a>
 8006ed4:	2d00      	cmp	r5, #0
 8006ed6:	d163      	bne.n	8006fa0 <__aeabi_fsub+0x2a0>
 8006ed8:	2e00      	cmp	r6, #0
 8006eda:	d100      	bne.n	8006ede <__aeabi_fsub+0x1de>
 8006edc:	e098      	b.n	8007010 <__aeabi_fsub+0x310>
 8006ede:	2000      	movs	r0, #0
 8006ee0:	2b00      	cmp	r3, #0
 8006ee2:	d0b0      	beq.n	8006e46 <__aeabi_fsub+0x146>
 8006ee4:	2280      	movs	r2, #128	@ 0x80
 8006ee6:	1af7      	subs	r7, r6, r3
 8006ee8:	04d2      	lsls	r2, r2, #19
 8006eea:	4217      	tst	r7, r2
 8006eec:	d100      	bne.n	8006ef0 <__aeabi_fsub+0x1f0>
 8006eee:	e0a8      	b.n	8007042 <__aeabi_fsub+0x342>
 8006ef0:	2401      	movs	r4, #1
 8006ef2:	1b9b      	subs	r3, r3, r6
 8006ef4:	400c      	ands	r4, r1
 8006ef6:	4213      	tst	r3, r2
 8006ef8:	d0a3      	beq.n	8006e42 <__aeabi_fsub+0x142>
 8006efa:	4a62      	ldr	r2, [pc, #392]	@ (8007084 <__aeabi_fsub+0x384>)
 8006efc:	3001      	adds	r0, #1
 8006efe:	4013      	ands	r3, r2
 8006f00:	e79f      	b.n	8006e42 <__aeabi_fsub+0x142>
 8006f02:	4e60      	ldr	r6, [pc, #384]	@ (8007084 <__aeabi_fsub+0x384>)
 8006f04:	1a2d      	subs	r5, r5, r0
 8006f06:	403e      	ands	r6, r7
 8006f08:	e78c      	b.n	8006e24 <__aeabi_fsub+0x124>
 8006f0a:	1af7      	subs	r7, r6, r3
 8006f0c:	017a      	lsls	r2, r7, #5
 8006f0e:	d443      	bmi.n	8006f98 <__aeabi_fsub+0x298>
 8006f10:	2f00      	cmp	r7, #0
 8006f12:	d000      	beq.n	8006f16 <__aeabi_fsub+0x216>
 8006f14:	e772      	b.n	8006dfc <__aeabi_fsub+0xfc>
 8006f16:	2400      	movs	r4, #0
 8006f18:	2000      	movs	r0, #0
 8006f1a:	2700      	movs	r7, #0
 8006f1c:	e793      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006f1e:	2800      	cmp	r0, #0
 8006f20:	d011      	beq.n	8006f46 <__aeabi_fsub+0x246>
 8006f22:	2d00      	cmp	r5, #0
 8006f24:	d151      	bne.n	8006fca <__aeabi_fsub+0x2ca>
 8006f26:	20ff      	movs	r0, #255	@ 0xff
 8006f28:	2e00      	cmp	r6, #0
 8006f2a:	d0ba      	beq.n	8006ea2 <__aeabi_fsub+0x1a2>
 8006f2c:	1e41      	subs	r1, r0, #1
 8006f2e:	2801      	cmp	r0, #1
 8006f30:	d03f      	beq.n	8006fb2 <__aeabi_fsub+0x2b2>
 8006f32:	28ff      	cmp	r0, #255	@ 0xff
 8006f34:	d049      	beq.n	8006fca <__aeabi_fsub+0x2ca>
 8006f36:	291b      	cmp	r1, #27
 8006f38:	dd4c      	ble.n	8006fd4 <__aeabi_fsub+0x2d4>
 8006f3a:	0015      	movs	r5, r2
 8006f3c:	1c5e      	adds	r6, r3, #1
 8006f3e:	e771      	b.n	8006e24 <__aeabi_fsub+0x124>
 8006f40:	4651      	mov	r1, sl
 8006f42:	2900      	cmp	r1, #0
 8006f44:	d11b      	bne.n	8006f7e <__aeabi_fsub+0x27e>
 8006f46:	21fe      	movs	r1, #254	@ 0xfe
 8006f48:	1c6a      	adds	r2, r5, #1
 8006f4a:	4211      	tst	r1, r2
 8006f4c:	d11e      	bne.n	8006f8c <__aeabi_fsub+0x28c>
 8006f4e:	2d00      	cmp	r5, #0
 8006f50:	d14b      	bne.n	8006fea <__aeabi_fsub+0x2ea>
 8006f52:	2e00      	cmp	r6, #0
 8006f54:	d072      	beq.n	800703c <__aeabi_fsub+0x33c>
 8006f56:	2000      	movs	r0, #0
 8006f58:	2b00      	cmp	r3, #0
 8006f5a:	d100      	bne.n	8006f5e <__aeabi_fsub+0x25e>
 8006f5c:	e773      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006f5e:	18f3      	adds	r3, r6, r3
 8006f60:	08df      	lsrs	r7, r3, #3
 8006f62:	027f      	lsls	r7, r7, #9
 8006f64:	0a7f      	lsrs	r7, r7, #9
 8006f66:	015b      	lsls	r3, r3, #5
 8006f68:	d400      	bmi.n	8006f6c <__aeabi_fsub+0x26c>
 8006f6a:	e76c      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006f6c:	2001      	movs	r0, #1
 8006f6e:	e76a      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006f70:	2301      	movs	r3, #1
 8006f72:	4a45      	ldr	r2, [pc, #276]	@ (8007088 <__aeabi_fsub+0x388>)
 8006f74:	4033      	ands	r3, r6
 8006f76:	0876      	lsrs	r6, r6, #1
 8006f78:	4016      	ands	r6, r2
 8006f7a:	431e      	orrs	r6, r3
 8006f7c:	e752      	b.n	8006e24 <__aeabi_fsub+0x124>
 8006f7e:	2d00      	cmp	r5, #0
 8006f80:	d0d1      	beq.n	8006f26 <__aeabi_fsub+0x226>
 8006f82:	e78a      	b.n	8006e9a <__aeabi_fsub+0x19a>
 8006f84:	21fe      	movs	r1, #254	@ 0xfe
 8006f86:	1c6a      	adds	r2, r5, #1
 8006f88:	420a      	tst	r2, r1
 8006f8a:	d0e2      	beq.n	8006f52 <__aeabi_fsub+0x252>
 8006f8c:	2aff      	cmp	r2, #255	@ 0xff
 8006f8e:	d084      	beq.n	8006e9a <__aeabi_fsub+0x19a>
 8006f90:	18f6      	adds	r6, r6, r3
 8006f92:	0015      	movs	r5, r2
 8006f94:	0876      	lsrs	r6, r6, #1
 8006f96:	e745      	b.n	8006e24 <__aeabi_fsub+0x124>
 8006f98:	2401      	movs	r4, #1
 8006f9a:	1b9f      	subs	r7, r3, r6
 8006f9c:	400c      	ands	r4, r1
 8006f9e:	e72d      	b.n	8006dfc <__aeabi_fsub+0xfc>
 8006fa0:	2e00      	cmp	r6, #0
 8006fa2:	d13c      	bne.n	800701e <__aeabi_fsub+0x31e>
 8006fa4:	2b00      	cmp	r3, #0
 8006fa6:	d145      	bne.n	8007034 <__aeabi_fsub+0x334>
 8006fa8:	2780      	movs	r7, #128	@ 0x80
 8006faa:	2400      	movs	r4, #0
 8006fac:	20ff      	movs	r0, #255	@ 0xff
 8006fae:	03ff      	lsls	r7, r7, #15
 8006fb0:	e749      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006fb2:	18f6      	adds	r6, r6, r3
 8006fb4:	2502      	movs	r5, #2
 8006fb6:	0173      	lsls	r3, r6, #5
 8006fb8:	d4da      	bmi.n	8006f70 <__aeabi_fsub+0x270>
 8006fba:	08f3      	lsrs	r3, r6, #3
 8006fbc:	469c      	mov	ip, r3
 8006fbe:	2501      	movs	r5, #1
 8006fc0:	4663      	mov	r3, ip
 8006fc2:	025f      	lsls	r7, r3, #9
 8006fc4:	0a7f      	lsrs	r7, r7, #9
 8006fc6:	b2e8      	uxtb	r0, r5
 8006fc8:	e73d      	b.n	8006e46 <__aeabi_fsub+0x146>
 8006fca:	46c4      	mov	ip, r8
 8006fcc:	e770      	b.n	8006eb0 <__aeabi_fsub+0x1b0>
 8006fce:	2501      	movs	r5, #1
 8006fd0:	1af6      	subs	r6, r6, r3
 8006fd2:	e70f      	b.n	8006df4 <__aeabi_fsub+0xf4>
 8006fd4:	0030      	movs	r0, r6
 8006fd6:	2520      	movs	r5, #32
 8006fd8:	40c8      	lsrs	r0, r1
 8006fda:	1a69      	subs	r1, r5, r1
 8006fdc:	408e      	lsls	r6, r1
 8006fde:	1e71      	subs	r1, r6, #1
 8006fe0:	418e      	sbcs	r6, r1
 8006fe2:	4306      	orrs	r6, r0
 8006fe4:	0015      	movs	r5, r2
 8006fe6:	18f6      	adds	r6, r6, r3
 8006fe8:	e752      	b.n	8006e90 <__aeabi_fsub+0x190>
 8006fea:	2e00      	cmp	r6, #0
 8006fec:	d0ed      	beq.n	8006fca <__aeabi_fsub+0x2ca>
 8006fee:	2b00      	cmp	r3, #0
 8006ff0:	d100      	bne.n	8006ff4 <__aeabi_fsub+0x2f4>
 8006ff2:	e760      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 8006ff4:	2380      	movs	r3, #128	@ 0x80
 8006ff6:	03db      	lsls	r3, r3, #15
 8006ff8:	459c      	cmp	ip, r3
 8006ffa:	d200      	bcs.n	8006ffe <__aeabi_fsub+0x2fe>
 8006ffc:	e75b      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 8006ffe:	4598      	cmp	r8, r3
 8007000:	d300      	bcc.n	8007004 <__aeabi_fsub+0x304>
 8007002:	e758      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 8007004:	46c4      	mov	ip, r8
 8007006:	e756      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 8007008:	000c      	movs	r4, r1
 800700a:	2501      	movs	r5, #1
 800700c:	1b9e      	subs	r6, r3, r6
 800700e:	e6f1      	b.n	8006df4 <__aeabi_fsub+0xf4>
 8007010:	2b00      	cmp	r3, #0
 8007012:	d080      	beq.n	8006f16 <__aeabi_fsub+0x216>
 8007014:	2401      	movs	r4, #1
 8007016:	4647      	mov	r7, r8
 8007018:	2000      	movs	r0, #0
 800701a:	400c      	ands	r4, r1
 800701c:	e713      	b.n	8006e46 <__aeabi_fsub+0x146>
 800701e:	2b00      	cmp	r3, #0
 8007020:	d100      	bne.n	8007024 <__aeabi_fsub+0x324>
 8007022:	e748      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 8007024:	2380      	movs	r3, #128	@ 0x80
 8007026:	03db      	lsls	r3, r3, #15
 8007028:	459c      	cmp	ip, r3
 800702a:	d200      	bcs.n	800702e <__aeabi_fsub+0x32e>
 800702c:	e743      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 800702e:	4598      	cmp	r8, r3
 8007030:	d300      	bcc.n	8007034 <__aeabi_fsub+0x334>
 8007032:	e740      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 8007034:	2401      	movs	r4, #1
 8007036:	46c4      	mov	ip, r8
 8007038:	400c      	ands	r4, r1
 800703a:	e73c      	b.n	8006eb6 <__aeabi_fsub+0x1b6>
 800703c:	4647      	mov	r7, r8
 800703e:	2000      	movs	r0, #0
 8007040:	e701      	b.n	8006e46 <__aeabi_fsub+0x146>
 8007042:	2f00      	cmp	r7, #0
 8007044:	d002      	beq.n	800704c <__aeabi_fsub+0x34c>
 8007046:	01bf      	lsls	r7, r7, #6
 8007048:	0a7f      	lsrs	r7, r7, #9
 800704a:	e6fc      	b.n	8006e46 <__aeabi_fsub+0x146>
 800704c:	2400      	movs	r4, #0
 800704e:	2700      	movs	r7, #0
 8007050:	e6f9      	b.n	8006e46 <__aeabi_fsub+0x146>
 8007052:	2800      	cmp	r0, #0
 8007054:	d100      	bne.n	8007058 <__aeabi_fsub+0x358>
 8007056:	e739      	b.n	8006ecc <__aeabi_fsub+0x1cc>
 8007058:	1b57      	subs	r7, r2, r5
 800705a:	0038      	movs	r0, r7
 800705c:	2d00      	cmp	r5, #0
 800705e:	d100      	bne.n	8007062 <__aeabi_fsub+0x362>
 8007060:	e69e      	b.n	8006da0 <__aeabi_fsub+0xa0>
 8007062:	2080      	movs	r0, #128	@ 0x80
 8007064:	04c0      	lsls	r0, r0, #19
 8007066:	000c      	movs	r4, r1
 8007068:	4306      	orrs	r6, r0
 800706a:	e6a4      	b.n	8006db6 <__aeabi_fsub+0xb6>
 800706c:	2800      	cmp	r0, #0
 800706e:	d089      	beq.n	8006f84 <__aeabi_fsub+0x284>
 8007070:	1b51      	subs	r1, r2, r5
 8007072:	2d00      	cmp	r5, #0
 8007074:	d101      	bne.n	800707a <__aeabi_fsub+0x37a>
 8007076:	0008      	movs	r0, r1
 8007078:	e756      	b.n	8006f28 <__aeabi_fsub+0x228>
 800707a:	2080      	movs	r0, #128	@ 0x80
 800707c:	04c0      	lsls	r0, r0, #19
 800707e:	4306      	orrs	r6, r0
 8007080:	e759      	b.n	8006f36 <__aeabi_fsub+0x236>
 8007082:	46c0      	nop			@ (mov r8, r8)
 8007084:	fbffffff 	.word	0xfbffffff
 8007088:	7dffffff 	.word	0x7dffffff

0800708c <__aeabi_i2f>:
 800708c:	b570      	push	{r4, r5, r6, lr}
 800708e:	2800      	cmp	r0, #0
 8007090:	d013      	beq.n	80070ba <__aeabi_i2f+0x2e>
 8007092:	17c3      	asrs	r3, r0, #31
 8007094:	18c5      	adds	r5, r0, r3
 8007096:	405d      	eors	r5, r3
 8007098:	0fc4      	lsrs	r4, r0, #31
 800709a:	0028      	movs	r0, r5
 800709c:	f7fd fe70 	bl	8004d80 <__clzsi2>
 80070a0:	239e      	movs	r3, #158	@ 0x9e
 80070a2:	0001      	movs	r1, r0
 80070a4:	1a1b      	subs	r3, r3, r0
 80070a6:	2b96      	cmp	r3, #150	@ 0x96
 80070a8:	dc0f      	bgt.n	80070ca <__aeabi_i2f+0x3e>
 80070aa:	2808      	cmp	r0, #8
 80070ac:	d031      	beq.n	8007112 <__aeabi_i2f+0x86>
 80070ae:	3908      	subs	r1, #8
 80070b0:	408d      	lsls	r5, r1
 80070b2:	026d      	lsls	r5, r5, #9
 80070b4:	0a6d      	lsrs	r5, r5, #9
 80070b6:	b2d8      	uxtb	r0, r3
 80070b8:	e002      	b.n	80070c0 <__aeabi_i2f+0x34>
 80070ba:	2400      	movs	r4, #0
 80070bc:	2000      	movs	r0, #0
 80070be:	2500      	movs	r5, #0
 80070c0:	05c0      	lsls	r0, r0, #23
 80070c2:	4328      	orrs	r0, r5
 80070c4:	07e4      	lsls	r4, r4, #31
 80070c6:	4320      	orrs	r0, r4
 80070c8:	bd70      	pop	{r4, r5, r6, pc}
 80070ca:	2b99      	cmp	r3, #153	@ 0x99
 80070cc:	dc15      	bgt.n	80070fa <__aeabi_i2f+0x6e>
 80070ce:	1f42      	subs	r2, r0, #5
 80070d0:	4095      	lsls	r5, r2
 80070d2:	002a      	movs	r2, r5
 80070d4:	0015      	movs	r5, r2
 80070d6:	4811      	ldr	r0, [pc, #68]	@ (800711c <__aeabi_i2f+0x90>)
 80070d8:	4005      	ands	r5, r0
 80070da:	0756      	lsls	r6, r2, #29
 80070dc:	d009      	beq.n	80070f2 <__aeabi_i2f+0x66>
 80070de:	260f      	movs	r6, #15
 80070e0:	4032      	ands	r2, r6
 80070e2:	2a04      	cmp	r2, #4
 80070e4:	d005      	beq.n	80070f2 <__aeabi_i2f+0x66>
 80070e6:	3504      	adds	r5, #4
 80070e8:	016a      	lsls	r2, r5, #5
 80070ea:	d502      	bpl.n	80070f2 <__aeabi_i2f+0x66>
 80070ec:	239f      	movs	r3, #159	@ 0x9f
 80070ee:	4005      	ands	r5, r0
 80070f0:	1a5b      	subs	r3, r3, r1
 80070f2:	01ad      	lsls	r5, r5, #6
 80070f4:	0a6d      	lsrs	r5, r5, #9
 80070f6:	b2d8      	uxtb	r0, r3
 80070f8:	e7e2      	b.n	80070c0 <__aeabi_i2f+0x34>
 80070fa:	2205      	movs	r2, #5
 80070fc:	1a12      	subs	r2, r2, r0
 80070fe:	0028      	movs	r0, r5
 8007100:	40d0      	lsrs	r0, r2
 8007102:	000a      	movs	r2, r1
 8007104:	321b      	adds	r2, #27
 8007106:	4095      	lsls	r5, r2
 8007108:	002a      	movs	r2, r5
 800710a:	1e55      	subs	r5, r2, #1
 800710c:	41aa      	sbcs	r2, r5
 800710e:	4302      	orrs	r2, r0
 8007110:	e7e0      	b.n	80070d4 <__aeabi_i2f+0x48>
 8007112:	026d      	lsls	r5, r5, #9
 8007114:	2096      	movs	r0, #150	@ 0x96
 8007116:	0a6d      	lsrs	r5, r5, #9
 8007118:	e7d2      	b.n	80070c0 <__aeabi_i2f+0x34>
 800711a:	46c0      	nop			@ (mov r8, r8)
 800711c:	fbffffff 	.word	0xfbffffff

08007120 <__aeabi_lmul>:
 8007120:	b5f0      	push	{r4, r5, r6, r7, lr}
 8007122:	46ce      	mov	lr, r9
 8007124:	4699      	mov	r9, r3
 8007126:	0c03      	lsrs	r3, r0, #16
 8007128:	469c      	mov	ip, r3
 800712a:	0413      	lsls	r3, r2, #16
 800712c:	4647      	mov	r7, r8
 800712e:	0c1b      	lsrs	r3, r3, #16
 8007130:	001d      	movs	r5, r3
 8007132:	000e      	movs	r6, r1
 8007134:	4661      	mov	r1, ip
 8007136:	0404      	lsls	r4, r0, #16
 8007138:	0c24      	lsrs	r4, r4, #16
 800713a:	b580      	push	{r7, lr}
 800713c:	0007      	movs	r7, r0
 800713e:	0c10      	lsrs	r0, r2, #16
 8007140:	434b      	muls	r3, r1
 8007142:	4365      	muls	r5, r4
 8007144:	4341      	muls	r1, r0
 8007146:	4360      	muls	r0, r4
 8007148:	0c2c      	lsrs	r4, r5, #16
 800714a:	18c0      	adds	r0, r0, r3
 800714c:	1824      	adds	r4, r4, r0
 800714e:	468c      	mov	ip, r1
 8007150:	42a3      	cmp	r3, r4
 8007152:	d903      	bls.n	800715c <__aeabi_lmul+0x3c>
 8007154:	2380      	movs	r3, #128	@ 0x80
 8007156:	025b      	lsls	r3, r3, #9
 8007158:	4698      	mov	r8, r3
 800715a:	44c4      	add	ip, r8
 800715c:	4649      	mov	r1, r9
 800715e:	4379      	muls	r1, r7
 8007160:	4356      	muls	r6, r2
 8007162:	0c23      	lsrs	r3, r4, #16
 8007164:	042d      	lsls	r5, r5, #16
 8007166:	0c2d      	lsrs	r5, r5, #16
 8007168:	1989      	adds	r1, r1, r6
 800716a:	4463      	add	r3, ip
 800716c:	0424      	lsls	r4, r4, #16
 800716e:	1960      	adds	r0, r4, r5
 8007170:	18c9      	adds	r1, r1, r3
 8007172:	bcc0      	pop	{r6, r7}
 8007174:	46b9      	mov	r9, r7
 8007176:	46b0      	mov	r8, r6
 8007178:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800717a:	46c0      	nop			@ (mov r8, r8)

0800717c <__aeabi_f2uiz>:
 800717c:	219e      	movs	r1, #158	@ 0x9e
 800717e:	b510      	push	{r4, lr}
 8007180:	05c9      	lsls	r1, r1, #23
 8007182:	1c04      	adds	r4, r0, #0
 8007184:	f7fd fdf2 	bl	8004d6c <__aeabi_fcmpge>
 8007188:	2800      	cmp	r0, #0
 800718a:	d103      	bne.n	8007194 <__aeabi_f2uiz+0x18>
 800718c:	1c20      	adds	r0, r4, #0
 800718e:	f000 f8d9 	bl	8007344 <__aeabi_f2iz>
 8007192:	bd10      	pop	{r4, pc}
 8007194:	219e      	movs	r1, #158	@ 0x9e
 8007196:	1c20      	adds	r0, r4, #0
 8007198:	05c9      	lsls	r1, r1, #23
 800719a:	f7ff fdb1 	bl	8006d00 <__aeabi_fsub>
 800719e:	f000 f8d1 	bl	8007344 <__aeabi_f2iz>
 80071a2:	2380      	movs	r3, #128	@ 0x80
 80071a4:	061b      	lsls	r3, r3, #24
 80071a6:	469c      	mov	ip, r3
 80071a8:	4460      	add	r0, ip
 80071aa:	e7f2      	b.n	8007192 <__aeabi_f2uiz+0x16>

080071ac <__udivmoddi4>:
 80071ac:	b5f0      	push	{r4, r5, r6, r7, lr}
 80071ae:	4657      	mov	r7, sl
 80071b0:	464e      	mov	r6, r9
 80071b2:	4645      	mov	r5, r8
 80071b4:	46de      	mov	lr, fp
 80071b6:	b5e0      	push	{r5, r6, r7, lr}
 80071b8:	0004      	movs	r4, r0
 80071ba:	000d      	movs	r5, r1
 80071bc:	4692      	mov	sl, r2
 80071be:	4699      	mov	r9, r3
 80071c0:	b083      	sub	sp, #12
 80071c2:	428b      	cmp	r3, r1
 80071c4:	d830      	bhi.n	8007228 <__udivmoddi4+0x7c>
 80071c6:	d02d      	beq.n	8007224 <__udivmoddi4+0x78>
 80071c8:	4649      	mov	r1, r9
 80071ca:	4650      	mov	r0, sl
 80071cc:	f7fd fea0 	bl	8004f10 <__clzdi2>
 80071d0:	0029      	movs	r1, r5
 80071d2:	0006      	movs	r6, r0
 80071d4:	0020      	movs	r0, r4
 80071d6:	f7fd fe9b 	bl	8004f10 <__clzdi2>
 80071da:	1a33      	subs	r3, r6, r0
 80071dc:	4698      	mov	r8, r3
 80071de:	3b20      	subs	r3, #32
 80071e0:	d434      	bmi.n	800724c <__udivmoddi4+0xa0>
 80071e2:	469b      	mov	fp, r3
 80071e4:	4653      	mov	r3, sl
 80071e6:	465a      	mov	r2, fp
 80071e8:	4093      	lsls	r3, r2
 80071ea:	4642      	mov	r2, r8
 80071ec:	001f      	movs	r7, r3
 80071ee:	4653      	mov	r3, sl
 80071f0:	4093      	lsls	r3, r2
 80071f2:	001e      	movs	r6, r3
 80071f4:	42af      	cmp	r7, r5
 80071f6:	d83b      	bhi.n	8007270 <__udivmoddi4+0xc4>
 80071f8:	42af      	cmp	r7, r5
 80071fa:	d100      	bne.n	80071fe <__udivmoddi4+0x52>
 80071fc:	e079      	b.n	80072f2 <__udivmoddi4+0x146>
 80071fe:	465b      	mov	r3, fp
 8007200:	1ba4      	subs	r4, r4, r6
 8007202:	41bd      	sbcs	r5, r7
 8007204:	2b00      	cmp	r3, #0
 8007206:	da00      	bge.n	800720a <__udivmoddi4+0x5e>
 8007208:	e076      	b.n	80072f8 <__udivmoddi4+0x14c>
 800720a:	2200      	movs	r2, #0
 800720c:	2300      	movs	r3, #0
 800720e:	9200      	str	r2, [sp, #0]
 8007210:	9301      	str	r3, [sp, #4]
 8007212:	2301      	movs	r3, #1
 8007214:	465a      	mov	r2, fp
 8007216:	4093      	lsls	r3, r2
 8007218:	9301      	str	r3, [sp, #4]
 800721a:	2301      	movs	r3, #1
 800721c:	4642      	mov	r2, r8
 800721e:	4093      	lsls	r3, r2
 8007220:	9300      	str	r3, [sp, #0]
 8007222:	e029      	b.n	8007278 <__udivmoddi4+0xcc>
 8007224:	4282      	cmp	r2, r0
 8007226:	d9cf      	bls.n	80071c8 <__udivmoddi4+0x1c>
 8007228:	2200      	movs	r2, #0
 800722a:	2300      	movs	r3, #0
 800722c:	9200      	str	r2, [sp, #0]
 800722e:	9301      	str	r3, [sp, #4]
 8007230:	9b0c      	ldr	r3, [sp, #48]	@ 0x30
 8007232:	2b00      	cmp	r3, #0
 8007234:	d001      	beq.n	800723a <__udivmoddi4+0x8e>
 8007236:	601c      	str	r4, [r3, #0]
 8007238:	605d      	str	r5, [r3, #4]
 800723a:	9800      	ldr	r0, [sp, #0]
 800723c:	9901      	ldr	r1, [sp, #4]
 800723e:	b003      	add	sp, #12
 8007240:	bcf0      	pop	{r4, r5, r6, r7}
 8007242:	46bb      	mov	fp, r7
 8007244:	46b2      	mov	sl, r6
 8007246:	46a9      	mov	r9, r5
 8007248:	46a0      	mov	r8, r4
 800724a:	bdf0      	pop	{r4, r5, r6, r7, pc}
 800724c:	4642      	mov	r2, r8
 800724e:	469b      	mov	fp, r3
 8007250:	2320      	movs	r3, #32
 8007252:	1a9b      	subs	r3, r3, r2
 8007254:	4652      	mov	r2, sl
 8007256:	40da      	lsrs	r2, r3
 8007258:	4641      	mov	r1, r8
 800725a:	0013      	movs	r3, r2
 800725c:	464a      	mov	r2, r9
 800725e:	408a      	lsls	r2, r1
 8007260:	0017      	movs	r7, r2
 8007262:	4642      	mov	r2, r8
 8007264:	431f      	orrs	r7, r3
 8007266:	4653      	mov	r3, sl
 8007268:	4093      	lsls	r3, r2
 800726a:	001e      	movs	r6, r3
 800726c:	42af      	cmp	r7, r5
 800726e:	d9c3      	bls.n	80071f8 <__udivmoddi4+0x4c>
 8007270:	2200      	movs	r2, #0
 8007272:	2300      	movs	r3, #0
 8007274:	9200      	str	r2, [sp, #0]
 8007276:	9301      	str	r3, [sp, #4]
 8007278:	4643      	mov	r3, r8
 800727a:	2b00      	cmp	r3, #0
 800727c:	d0d8      	beq.n	8007230 <__udivmoddi4+0x84>
 800727e:	07fb      	lsls	r3, r7, #31
 8007280:	0872      	lsrs	r2, r6, #1
 8007282:	431a      	orrs	r2, r3
 8007284:	4646      	mov	r6, r8
 8007286:	087b      	lsrs	r3, r7, #1
 8007288:	e00e      	b.n	80072a8 <__udivmoddi4+0xfc>
 800728a:	42ab      	cmp	r3, r5
 800728c:	d101      	bne.n	8007292 <__udivmoddi4+0xe6>
 800728e:	42a2      	cmp	r2, r4
 8007290:	d80c      	bhi.n	80072ac <__udivmoddi4+0x100>
 8007292:	1aa4      	subs	r4, r4, r2
 8007294:	419d      	sbcs	r5, r3
 8007296:	2001      	movs	r0, #1
 8007298:	1924      	adds	r4, r4, r4
 800729a:	416d      	adcs	r5, r5
 800729c:	2100      	movs	r1, #0
 800729e:	3e01      	subs	r6, #1
 80072a0:	1824      	adds	r4, r4, r0
 80072a2:	414d      	adcs	r5, r1
 80072a4:	2e00      	cmp	r6, #0
 80072a6:	d006      	beq.n	80072b6 <__udivmoddi4+0x10a>
 80072a8:	42ab      	cmp	r3, r5
 80072aa:	d9ee      	bls.n	800728a <__udivmoddi4+0xde>
 80072ac:	3e01      	subs	r6, #1
 80072ae:	1924      	adds	r4, r4, r4
 80072b0:	416d      	adcs	r5, r5
 80072b2:	2e00      	cmp	r6, #0
 80072b4:	d1f8      	bne.n	80072a8 <__udivmoddi4+0xfc>
 80072b6:	9800      	ldr	r0, [sp, #0]
 80072b8:	9901      	ldr	r1, [sp, #4]
 80072ba:	465b      	mov	r3, fp
 80072bc:	1900      	adds	r0, r0, r4
 80072be:	4169      	adcs	r1, r5
 80072c0:	2b00      	cmp	r3, #0
 80072c2:	db24      	blt.n	800730e <__udivmoddi4+0x162>
 80072c4:	002b      	movs	r3, r5
 80072c6:	465a      	mov	r2, fp
 80072c8:	4644      	mov	r4, r8
 80072ca:	40d3      	lsrs	r3, r2
 80072cc:	002a      	movs	r2, r5
 80072ce:	40e2      	lsrs	r2, r4
 80072d0:	001c      	movs	r4, r3
 80072d2:	465b      	mov	r3, fp
 80072d4:	0015      	movs	r5, r2
 80072d6:	2b00      	cmp	r3, #0
 80072d8:	db2a      	blt.n	8007330 <__udivmoddi4+0x184>
 80072da:	0026      	movs	r6, r4
 80072dc:	409e      	lsls	r6, r3
 80072de:	0033      	movs	r3, r6
 80072e0:	0026      	movs	r6, r4
 80072e2:	4647      	mov	r7, r8
 80072e4:	40be      	lsls	r6, r7
 80072e6:	0032      	movs	r2, r6
 80072e8:	1a80      	subs	r0, r0, r2
 80072ea:	4199      	sbcs	r1, r3
 80072ec:	9000      	str	r0, [sp, #0]
 80072ee:	9101      	str	r1, [sp, #4]
 80072f0:	e79e      	b.n	8007230 <__udivmoddi4+0x84>
 80072f2:	42a3      	cmp	r3, r4
 80072f4:	d8bc      	bhi.n	8007270 <__udivmoddi4+0xc4>
 80072f6:	e782      	b.n	80071fe <__udivmoddi4+0x52>
 80072f8:	4642      	mov	r2, r8
 80072fa:	2320      	movs	r3, #32
 80072fc:	2100      	movs	r1, #0
 80072fe:	1a9b      	subs	r3, r3, r2
 8007300:	2200      	movs	r2, #0
 8007302:	9100      	str	r1, [sp, #0]
 8007304:	9201      	str	r2, [sp, #4]
 8007306:	2201      	movs	r2, #1
 8007308:	40da      	lsrs	r2, r3
 800730a:	9201      	str	r2, [sp, #4]
 800730c:	e785      	b.n	800721a <__udivmoddi4+0x6e>
 800730e:	4642      	mov	r2, r8
 8007310:	2320      	movs	r3, #32
 8007312:	1a9b      	subs	r3, r3, r2
 8007314:	002a      	movs	r2, r5
 8007316:	4646      	mov	r6, r8
 8007318:	409a      	lsls	r2, r3
 800731a:	0023      	movs	r3, r4
 800731c:	40f3      	lsrs	r3, r6
 800731e:	4644      	mov	r4, r8
 8007320:	4313      	orrs	r3, r2
 8007322:	002a      	movs	r2, r5
 8007324:	40e2      	lsrs	r2, r4
 8007326:	001c      	movs	r4, r3
 8007328:	465b      	mov	r3, fp
 800732a:	0015      	movs	r5, r2
 800732c:	2b00      	cmp	r3, #0
 800732e:	dad4      	bge.n	80072da <__udivmoddi4+0x12e>
 8007330:	4642      	mov	r2, r8
 8007332:	002f      	movs	r7, r5
 8007334:	2320      	movs	r3, #32
 8007336:	0026      	movs	r6, r4
 8007338:	4097      	lsls	r7, r2
 800733a:	1a9b      	subs	r3, r3, r2
 800733c:	40de      	lsrs	r6, r3
 800733e:	003b      	movs	r3, r7
 8007340:	4333      	orrs	r3, r6
 8007342:	e7cd      	b.n	80072e0 <__udivmoddi4+0x134>

08007344 <__aeabi_f2iz>:
 8007344:	0241      	lsls	r1, r0, #9
 8007346:	0042      	lsls	r2, r0, #1
 8007348:	0fc3      	lsrs	r3, r0, #31
 800734a:	0a49      	lsrs	r1, r1, #9
 800734c:	2000      	movs	r0, #0
 800734e:	0e12      	lsrs	r2, r2, #24
 8007350:	2a7e      	cmp	r2, #126	@ 0x7e
 8007352:	dd03      	ble.n	800735c <__aeabi_f2iz+0x18>
 8007354:	2a9d      	cmp	r2, #157	@ 0x9d
 8007356:	dd02      	ble.n	800735e <__aeabi_f2iz+0x1a>
 8007358:	4a09      	ldr	r2, [pc, #36]	@ (8007380 <__aeabi_f2iz+0x3c>)
 800735a:	1898      	adds	r0, r3, r2
 800735c:	4770      	bx	lr
 800735e:	2080      	movs	r0, #128	@ 0x80
 8007360:	0400      	lsls	r0, r0, #16
 8007362:	4301      	orrs	r1, r0
 8007364:	2a95      	cmp	r2, #149	@ 0x95
 8007366:	dc07      	bgt.n	8007378 <__aeabi_f2iz+0x34>
 8007368:	2096      	movs	r0, #150	@ 0x96
 800736a:	1a82      	subs	r2, r0, r2
 800736c:	40d1      	lsrs	r1, r2
 800736e:	4248      	negs	r0, r1
 8007370:	2b00      	cmp	r3, #0
 8007372:	d1f3      	bne.n	800735c <__aeabi_f2iz+0x18>
 8007374:	0008      	movs	r0, r1
 8007376:	e7f1      	b.n	800735c <__aeabi_f2iz+0x18>
 8007378:	3a96      	subs	r2, #150	@ 0x96
 800737a:	4091      	lsls	r1, r2
 800737c:	e7f7      	b.n	800736e <__aeabi_f2iz+0x2a>
 800737e:	46c0      	nop			@ (mov r8, r8)
 8007380:	7fffffff 	.word	0x7fffffff

08007384 <__aeabi_ui2f>:
 8007384:	b570      	push	{r4, r5, r6, lr}
 8007386:	1e04      	subs	r4, r0, #0
 8007388:	d00e      	beq.n	80073a8 <__aeabi_ui2f+0x24>
 800738a:	f7fd fcf9 	bl	8004d80 <__clzsi2>
 800738e:	0003      	movs	r3, r0
 8007390:	209e      	movs	r0, #158	@ 0x9e
 8007392:	1ac0      	subs	r0, r0, r3
 8007394:	2896      	cmp	r0, #150	@ 0x96
 8007396:	dc0c      	bgt.n	80073b2 <__aeabi_ui2f+0x2e>
 8007398:	2b08      	cmp	r3, #8
 800739a:	d02d      	beq.n	80073f8 <__aeabi_ui2f+0x74>
 800739c:	3b08      	subs	r3, #8
 800739e:	409c      	lsls	r4, r3
 80073a0:	0264      	lsls	r4, r4, #9
 80073a2:	0a64      	lsrs	r4, r4, #9
 80073a4:	b2c0      	uxtb	r0, r0
 80073a6:	e001      	b.n	80073ac <__aeabi_ui2f+0x28>
 80073a8:	2000      	movs	r0, #0
 80073aa:	2400      	movs	r4, #0
 80073ac:	05c0      	lsls	r0, r0, #23
 80073ae:	4320      	orrs	r0, r4
 80073b0:	bd70      	pop	{r4, r5, r6, pc}
 80073b2:	2899      	cmp	r0, #153	@ 0x99
 80073b4:	dc14      	bgt.n	80073e0 <__aeabi_ui2f+0x5c>
 80073b6:	1f5a      	subs	r2, r3, #5
 80073b8:	4094      	lsls	r4, r2
 80073ba:	0022      	movs	r2, r4
 80073bc:	4910      	ldr	r1, [pc, #64]	@ (8007400 <__aeabi_ui2f+0x7c>)
 80073be:	400a      	ands	r2, r1
 80073c0:	0765      	lsls	r5, r4, #29
 80073c2:	d009      	beq.n	80073d8 <__aeabi_ui2f+0x54>
 80073c4:	250f      	movs	r5, #15
 80073c6:	402c      	ands	r4, r5
 80073c8:	2c04      	cmp	r4, #4
 80073ca:	d005      	beq.n	80073d8 <__aeabi_ui2f+0x54>
 80073cc:	3204      	adds	r2, #4
 80073ce:	0154      	lsls	r4, r2, #5
 80073d0:	d502      	bpl.n	80073d8 <__aeabi_ui2f+0x54>
 80073d2:	209f      	movs	r0, #159	@ 0x9f
 80073d4:	400a      	ands	r2, r1
 80073d6:	1ac0      	subs	r0, r0, r3
 80073d8:	0192      	lsls	r2, r2, #6
 80073da:	0a54      	lsrs	r4, r2, #9
 80073dc:	b2c0      	uxtb	r0, r0
 80073de:	e7e5      	b.n	80073ac <__aeabi_ui2f+0x28>
 80073e0:	001a      	movs	r2, r3
 80073e2:	0021      	movs	r1, r4
 80073e4:	321b      	adds	r2, #27
 80073e6:	4091      	lsls	r1, r2
 80073e8:	000a      	movs	r2, r1
 80073ea:	1e51      	subs	r1, r2, #1
 80073ec:	418a      	sbcs	r2, r1
 80073ee:	2105      	movs	r1, #5
 80073f0:	1ac9      	subs	r1, r1, r3
 80073f2:	40cc      	lsrs	r4, r1
 80073f4:	4314      	orrs	r4, r2
 80073f6:	e7e0      	b.n	80073ba <__aeabi_ui2f+0x36>
 80073f8:	0264      	lsls	r4, r4, #9
 80073fa:	2096      	movs	r0, #150	@ 0x96
 80073fc:	0a64      	lsrs	r4, r4, #9
 80073fe:	e7d5      	b.n	80073ac <__aeabi_ui2f+0x28>
 8007400:	fbffffff 	.word	0xfbffffff

08007404 <__errno>:
 8007404:	4b01      	ldr	r3, [pc, #4]	@ (800740c <__errno+0x8>)
 8007406:	6818      	ldr	r0, [r3, #0]
 8007408:	4770      	bx	lr
 800740a:	46c0      	nop			@ (mov r8, r8)
 800740c:	20000010 	.word	0x20000010

08007410 <__libc_init_array>:
 8007410:	b570      	push	{r4, r5, r6, lr}
 8007412:	2600      	movs	r6, #0
 8007414:	4c0c      	ldr	r4, [pc, #48]	@ (8007448 <__libc_init_array+0x38>)
 8007416:	4d0d      	ldr	r5, [pc, #52]	@ (800744c <__libc_init_array+0x3c>)
 8007418:	1b64      	subs	r4, r4, r5
 800741a:	10a4      	asrs	r4, r4, #2
 800741c:	42a6      	cmp	r6, r4
 800741e:	d109      	bne.n	8007434 <__libc_init_array+0x24>
 8007420:	2600      	movs	r6, #0
 8007422:	f000 f849 	bl	80074b8 <_init>
 8007426:	4c0a      	ldr	r4, [pc, #40]	@ (8007450 <__libc_init_array+0x40>)
 8007428:	4d0a      	ldr	r5, [pc, #40]	@ (8007454 <__libc_init_array+0x44>)
 800742a:	1b64      	subs	r4, r4, r5
 800742c:	10a4      	asrs	r4, r4, #2
 800742e:	42a6      	cmp	r6, r4
 8007430:	d105      	bne.n	800743e <__libc_init_array+0x2e>
 8007432:	bd70      	pop	{r4, r5, r6, pc}
 8007434:	00b3      	lsls	r3, r6, #2
 8007436:	58eb      	ldr	r3, [r5, r3]
 8007438:	4798      	blx	r3
 800743a:	3601      	adds	r6, #1
 800743c:	e7ee      	b.n	800741c <__libc_init_array+0xc>
 800743e:	00b3      	lsls	r3, r6, #2
 8007440:	58eb      	ldr	r3, [r5, r3]
 8007442:	4798      	blx	r3
 8007444:	3601      	adds	r6, #1
 8007446:	e7f2      	b.n	800742e <__libc_init_array+0x1e>
 8007448:	08007f98 	.word	0x08007f98
 800744c:	08007f98 	.word	0x08007f98
 8007450:	08007f9c 	.word	0x08007f9c
 8007454:	08007f98 	.word	0x08007f98

08007458 <memset>:
 8007458:	0003      	movs	r3, r0
 800745a:	1882      	adds	r2, r0, r2
 800745c:	4293      	cmp	r3, r2
 800745e:	d100      	bne.n	8007462 <memset+0xa>
 8007460:	4770      	bx	lr
 8007462:	7019      	strb	r1, [r3, #0]
 8007464:	3301      	adds	r3, #1
 8007466:	e7f9      	b.n	800745c <memset+0x4>

08007468 <memcpy>:
 8007468:	2300      	movs	r3, #0
 800746a:	b510      	push	{r4, lr}
 800746c:	429a      	cmp	r2, r3
 800746e:	d100      	bne.n	8007472 <memcpy+0xa>
 8007470:	bd10      	pop	{r4, pc}
 8007472:	5ccc      	ldrb	r4, [r1, r3]
 8007474:	54c4      	strb	r4, [r0, r3]
 8007476:	3301      	adds	r3, #1
 8007478:	e7f8      	b.n	800746c <memcpy+0x4>

0800747a <strncmp>:
 800747a:	b530      	push	{r4, r5, lr}
 800747c:	0005      	movs	r5, r0
 800747e:	1e10      	subs	r0, r2, #0
 8007480:	d00b      	beq.n	800749a <strncmp+0x20>
 8007482:	2400      	movs	r4, #0
 8007484:	3a01      	subs	r2, #1
 8007486:	5d2b      	ldrb	r3, [r5, r4]
 8007488:	5d08      	ldrb	r0, [r1, r4]
 800748a:	4283      	cmp	r3, r0
 800748c:	d104      	bne.n	8007498 <strncmp+0x1e>
 800748e:	4294      	cmp	r4, r2
 8007490:	d002      	beq.n	8007498 <strncmp+0x1e>
 8007492:	3401      	adds	r4, #1
 8007494:	2b00      	cmp	r3, #0
 8007496:	d1f6      	bne.n	8007486 <strncmp+0xc>
 8007498:	1a18      	subs	r0, r3, r0
 800749a:	bd30      	pop	{r4, r5, pc}

0800749c <memcmp>:
 800749c:	b530      	push	{r4, r5, lr}
 800749e:	2400      	movs	r4, #0
 80074a0:	3901      	subs	r1, #1
 80074a2:	42a2      	cmp	r2, r4
 80074a4:	d101      	bne.n	80074aa <memcmp+0xe>
 80074a6:	2000      	movs	r0, #0
 80074a8:	e005      	b.n	80074b6 <memcmp+0x1a>
 80074aa:	5d03      	ldrb	r3, [r0, r4]
 80074ac:	3401      	adds	r4, #1
 80074ae:	5d0d      	ldrb	r5, [r1, r4]
 80074b0:	42ab      	cmp	r3, r5
 80074b2:	d0f6      	beq.n	80074a2 <memcmp+0x6>
 80074b4:	1b58      	subs	r0, r3, r5
 80074b6:	bd30      	pop	{r4, r5, pc}

080074b8 <_init>:
 80074b8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 80074ba:	46c0      	nop			@ (mov r8, r8)
 80074bc:	bcf8      	pop	{r3, r4, r5, r6, r7}
 80074be:	bc08      	pop	{r3}
 80074c0:	469e      	mov	lr, r3
 80074c2:	4770      	bx	lr

080074c4 <_fini>:
 80074c4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
 80074c6:	46c0      	nop			@ (mov r8, r8)
 80074c8:	bcf8      	pop	{r3, r4, r5, r6, r7}
 80074ca:	bc08      	pop	{r3}
 80074cc:	469e      	mov	lr, r3
 80074ce:	4770      	bx	lr
