
output/verilog/main_2.o:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <start>:
   0:	00000093          	li	ra,0
   4:	00000113          	li	sp,0
   8:	00000193          	li	gp,0
   c:	00000213          	li	tp,0
  10:	00000293          	li	t0,0
  14:	00000313          	li	t1,0
  18:	00000393          	li	t2,0
  1c:	00000413          	li	s0,0
  20:	00000493          	li	s1,0
  24:	00000513          	li	a0,0
  28:	00000593          	li	a1,0
  2c:	00000613          	li	a2,0
  30:	00000693          	li	a3,0
  34:	00000713          	li	a4,0
  38:	00000793          	li	a5,0
  3c:	00002117          	auipc	sp,0x2
  40:	fc410113          	addi	sp,sp,-60 # 2000 <_stack>
  44:	00001197          	auipc	gp,0x1
  48:	30818193          	addi	gp,gp,776 # 134c <_global>
  4c:	00018213          	mv	tp,gp
  50:	00000513          	li	a0,0
  54:	f1402573          	csrr	a0,mhartid
  58:	249000ef          	jal	ra,aa0 <main>

0000005c <exit>:
  5c:	00000013          	nop
  60:	ffdff06f          	j	5c <exit>

00000064 <bswap32>:
  64:	01051613          	slli	a2,a0,0x10
  68:	01055793          	srli	a5,a0,0x10
  6c:	01855693          	srli	a3,a0,0x18
  70:	01865713          	srli	a4,a2,0x18
  74:	0ff7f793          	andi	a5,a5,255
  78:	00851513          	slli	a0,a0,0x8
  7c:	00a70533          	add	a0,a4,a0
  80:	00879793          	slli	a5,a5,0x8
  84:	00d7e7b3          	or	a5,a5,a3
  88:	01051513          	slli	a0,a0,0x10
  8c:	00a7e533          	or	a0,a5,a0
  90:	00008067          	ret

00000094 <bswap16>:
  94:	00855793          	srli	a5,a0,0x8
  98:	00851513          	slli	a0,a0,0x8
  9c:	00a78533          	add	a0,a5,a0
  a0:	01051513          	slli	a0,a0,0x10
  a4:	01055513          	srli	a0,a0,0x10
  a8:	00008067          	ret

000000ac <check4rv32i>:
  ac:	00000793          	li	a5,0
  b0:	00100f93          	li	t6,1
  b4:	40ff8533          	sub	a0,t6,a5
  b8:	00008067          	ret

000000bc <get_mstatus>:
  bc:	00000513          	li	a0,0
  c0:	30002573          	csrr	a0,mstatus
  c4:	00008067          	ret

000000c8 <get_mcause>:
  c8:	00000513          	li	a0,0
  cc:	34202573          	csrr	a0,mcause
  d0:	00008067          	ret

000000d4 <get_scause>:
  d4:	00000513          	li	a0,0
  d8:	14202573          	csrr	a0,scause
  dc:	00008067          	ret

000000e0 <get_mhartid>:
  e0:	00000513          	li	a0,0
  e4:	f1402573          	csrr	a0,mhartid
  e8:	00008067          	ret

000000ec <get_mtvec>:
  ec:	00000513          	li	a0,0
  f0:	30502573          	csrr	a0,mtvec
  f4:	00008067          	ret

000000f8 <get_mepc>:
  f8:	00000513          	li	a0,0
  fc:	34102573          	csrr	a0,mepc
 100:	00008067          	ret

00000104 <get_stvec>:
 104:	00000513          	li	a0,0
 108:	10502573          	csrr	a0,stvec
 10c:	00008067          	ret

00000110 <get_sepc>:
 110:	00000513          	li	a0,0
 114:	14102573          	csrr	a0,sepc
 118:	00008067          	ret

0000011c <get_mie>:
 11c:	00000513          	li	a0,0
 120:	30402573          	csrr	a0,mie
 124:	00008067          	ret

00000128 <get_mip>:
 128:	00000513          	li	a0,0
 12c:	34402573          	csrr	a0,mip
 130:	00008067          	ret

00000134 <get_mcycle>:
 134:	00000513          	li	a0,0
 138:	00000593          	li	a1,0
 13c:	c80025f3          	rdcycleh	a1
 140:	c0002573          	rdcycle	a0
 144:	00100073          	ebreak
 148:	c8002673          	rdcycleh	a2
 14c:	fec594e3          	bne	a1,a2,134 <get_mcycle>
 150:	00008067          	ret

00000154 <get_minstret>:
 154:	00000513          	li	a0,0
 158:	00000593          	li	a1,0
 15c:	c82025f3          	rdinstreth	a1
 160:	c0202573          	rdinstret	a0
 164:	c8202673          	rdinstreth	a2
 168:	fec596e3          	bne	a1,a2,154 <get_minstret>
 16c:	00008067          	ret

00000170 <set_mstatus>:
 170:	30051073          	csrw	mstatus,a0
 174:	00008067          	ret

00000178 <set_mtvec>:
 178:	30551073          	csrw	mtvec,a0
 17c:	00008067          	ret

00000180 <set_mepc>:
 180:	34151073          	csrw	mepc,a0
 184:	00008067          	ret

00000188 <set_stvec>:
 188:	10551073          	csrw	stvec,a0
 18c:	00008067          	ret

00000190 <set_sepc>:
 190:	14151073          	csrw	sepc,a0
 194:	00008067          	ret

00000198 <set_mie>:
 198:	30451073          	csrw	mie,a0
 19c:	00008067          	ret

000001a0 <set_sp>:
 1a0:	00050113          	mv	sp,a0
 1a4:	00008067          	ret

000001a8 <reboot>:
 1a8:	00058113          	mv	sp,a1

000001ac <set_pc>:
 1ac:	00050093          	mv	ra,a0
 1b0:	00000513          	li	a0,0
 1b4:	00000593          	li	a1,0
 1b8:	00000613          	li	a2,0
 1bc:	00008067          	ret

000001c0 <irq_handler>:
 1c0:	fd810113          	addi	sp,sp,-40
 1c4:	00f12023          	sw	a5,0(sp)
 1c8:	000017b7          	lui	a5,0x1
 1cc:	00b12823          	sw	a1,16(sp)
 1d0:	a847a583          	lw	a1,-1404(a5) # a84 <irq.1188>
 1d4:	00a12a23          	sw	a0,20(sp)
 1d8:	00001537          	lui	a0,0x1
 1dc:	00158593          	addi	a1,a1,1
 1e0:	a7050513          	addi	a0,a0,-1424 # a70 <__modsi3+0x8>
 1e4:	02112223          	sw	ra,36(sp)
 1e8:	02512023          	sw	t0,32(sp)
 1ec:	00612e23          	sw	t1,28(sp)
 1f0:	00712c23          	sw	t2,24(sp)
 1f4:	00c12623          	sw	a2,12(sp)
 1f8:	00d12423          	sw	a3,8(sp)
 1fc:	00e12223          	sw	a4,4(sp)
 200:	a8b7a223          	sw	a1,-1404(a5)
 204:	510000ef          	jal	ra,714 <iostream_print>
 208:	02412083          	lw	ra,36(sp)
 20c:	02012283          	lw	t0,32(sp)
 210:	01c12303          	lw	t1,28(sp)
 214:	01812383          	lw	t2,24(sp)
 218:	01412503          	lw	a0,20(sp)
 21c:	01012583          	lw	a1,16(sp)
 220:	00c12603          	lw	a2,12(sp)
 224:	00812683          	lw	a3,8(sp)
 228:	00412703          	lw	a4,4(sp)
 22c:	00012783          	lw	a5,0(sp)
 230:	02810113          	addi	sp,sp,40
 234:	30200073          	mret

00000238 <set_irq>:
 238:	00000537          	lui	a0,0x0
 23c:	ff410113          	addi	sp,sp,-12
 240:	1c050513          	addi	a0,a0,448 # 1c0 <irq_handler>
 244:	00112423          	sw	ra,8(sp)
 248:	f31ff0ef          	jal	ra,178 <set_mtvec>
 24c:	e71ff0ef          	jal	ra,bc <get_mstatus>
 250:	00856513          	ori	a0,a0,8
 254:	f1dff0ef          	jal	ra,170 <set_mstatus>
 258:	ec5ff0ef          	jal	ra,11c <get_mie>
 25c:	00812083          	lw	ra,8(sp)
 260:	000017b7          	lui	a5,0x1
 264:	80078793          	addi	a5,a5,-2048 # 800 <strtok+0x1c>
 268:	00f56533          	or	a0,a0,a5
 26c:	00c10113          	addi	sp,sp,12
 270:	f29ff06f          	j	198 <set_mie>

00000274 <dbg_handler>:
 274:	fd810113          	addi	sp,sp,-40
 278:	02112223          	sw	ra,36(sp)
 27c:	02512023          	sw	t0,32(sp)
 280:	00612e23          	sw	t1,28(sp)
 284:	00712c23          	sw	t2,24(sp)
 288:	00b12823          	sw	a1,16(sp)
 28c:	00c12623          	sw	a2,12(sp)
 290:	00d12423          	sw	a3,8(sp)
 294:	00e12223          	sw	a4,4(sp)
 298:	00f12023          	sw	a5,0(sp)
 29c:	00a12a23          	sw	a0,20(sp)
 2a0:	e35ff0ef          	jal	ra,d4 <get_scause>
 2a4:	e6dff0ef          	jal	ra,110 <get_sepc>
 2a8:	00450513          	addi	a0,a0,4
 2ac:	ee5ff0ef          	jal	ra,190 <set_sepc>
 2b0:	02412083          	lw	ra,36(sp)
 2b4:	02012283          	lw	t0,32(sp)
 2b8:	01c12303          	lw	t1,28(sp)
 2bc:	01812383          	lw	t2,24(sp)
 2c0:	01412503          	lw	a0,20(sp)
 2c4:	01012583          	lw	a1,16(sp)
 2c8:	00c12603          	lw	a2,12(sp)
 2cc:	00812683          	lw	a3,8(sp)
 2d0:	00412703          	lw	a4,4(sp)
 2d4:	00012783          	lw	a5,0(sp)
 2d8:	02810113          	addi	sp,sp,40
 2dc:	10200073          	sret

000002e0 <getchar>:
 2e0:	00052783          	lw	a5,0(a0)
 2e4:	0007a503          	lw	a0,0(a5)
 2e8:	0ff57513          	andi	a0,a0,255
 2ec:	00008067          	ret

000002f0 <putchar>:
 2f0:	00052783          	lw	a5,0(a0)
 2f4:	00b7a023          	sw	a1,0(a5)
 2f8:	00008067          	ret

000002fc <gets>:
 2fc:	fe410113          	addi	sp,sp,-28
 300:	00812a23          	sw	s0,20(sp)
 304:	00912823          	sw	s1,16(sp)
 308:	00112c23          	sw	ra,24(sp)
 30c:	00050493          	mv	s1,a0
 310:	00058793          	mv	a5,a1
 314:	00058413          	mv	s0,a1
 318:	fff60693          	addi	a3,a2,-1
 31c:	02068863          	beqz	a3,34c <gets+0x50>
 320:	0044a703          	lw	a4,4(s1)
 324:	00048513          	mv	a0,s1
 328:	00c12423          	sw	a2,8(sp)
 32c:	00f12223          	sw	a5,4(sp)
 330:	00d12023          	sw	a3,0(sp)
 334:	000700e7          	jalr	a4
 338:	00a00593          	li	a1,10
 33c:	00012683          	lw	a3,0(sp)
 340:	00412783          	lw	a5,4(sp)
 344:	00812603          	lw	a2,8(sp)
 348:	04b51063          	bne	a0,a1,388 <gets+0x8c>
 34c:	0084a703          	lw	a4,8(s1)
 350:	00a00593          	li	a1,10
 354:	00048513          	mv	a0,s1
 358:	00f12023          	sw	a5,0(sp)
 35c:	000700e7          	jalr	a4
 360:	00012783          	lw	a5,0(sp)
 364:	00040023          	sb	zero,0(s0)
 368:	00f41463          	bne	s0,a5,370 <gets+0x74>
 36c:	00000793          	li	a5,0
 370:	01812083          	lw	ra,24(sp)
 374:	01412403          	lw	s0,20(sp)
 378:	01012483          	lw	s1,16(sp)
 37c:	00078513          	mv	a0,a5
 380:	01c10113          	addi	sp,sp,28
 384:	00008067          	ret
 388:	00c12623          	sw	a2,12(sp)
 38c:	00d12423          	sw	a3,8(sp)
 390:	00d00593          	li	a1,13
 394:	0084a303          	lw	t1,8(s1)
 398:	fab50ae3          	beq	a0,a1,34c <gets+0x50>
 39c:	00050593          	mv	a1,a0
 3a0:	00a12023          	sw	a0,0(sp)
 3a4:	00048513          	mv	a0,s1
 3a8:	00f12223          	sw	a5,4(sp)
 3ac:	000300e7          	jalr	t1
 3b0:	00012703          	lw	a4,0(sp)
 3b4:	00800593          	li	a1,8
 3b8:	00412783          	lw	a5,4(sp)
 3bc:	00812683          	lw	a3,8(sp)
 3c0:	00c12603          	lw	a2,12(sp)
 3c4:	00b71e63          	bne	a4,a1,3e0 <gets+0xe4>
 3c8:	00f40863          	beq	s0,a5,3d8 <gets+0xdc>
 3cc:	fe040fa3          	sb	zero,-1(s0)
 3d0:	00060693          	mv	a3,a2
 3d4:	fff40413          	addi	s0,s0,-1
 3d8:	00068613          	mv	a2,a3
 3dc:	f3dff06f          	j	318 <gets+0x1c>
 3e0:	00e40023          	sb	a4,0(s0)
 3e4:	00140413          	addi	s0,s0,1
 3e8:	ff1ff06f          	j	3d8 <gets+0xdc>

000003ec <puts>:
 3ec:	01052783          	lw	a5,16(a0)
 3f0:	ff410113          	addi	sp,sp,-12
 3f4:	00812223          	sw	s0,4(sp)
 3f8:	00112423          	sw	ra,8(sp)
 3fc:	00050413          	mv	s0,a0
 400:	000780e7          	jalr	a5
 404:	00842303          	lw	t1,8(s0)
 408:	00040513          	mv	a0,s0
 40c:	00412403          	lw	s0,4(sp)
 410:	00812083          	lw	ra,8(sp)
 414:	00a00593          	li	a1,10
 418:	00c10113          	addi	sp,sp,12
 41c:	00030067          	jr	t1

00000420 <putnum>:
 420:	fb010113          	addi	sp,sp,-80
 424:	04812423          	sw	s0,72(sp)
 428:	00058413          	mv	s0,a1
 42c:	000015b7          	lui	a1,0x1
 430:	04912223          	sw	s1,68(sp)
 434:	00c12023          	sw	a2,0(sp)
 438:	00050493          	mv	s1,a0
 43c:	01100613          	li	a2,17
 440:	b2858593          	addi	a1,a1,-1240 # b28 <inst.1150+0x20>
 444:	01010513          	addi	a0,sp,16
 448:	04112623          	sw	ra,76(sp)
 44c:	434000ef          	jal	ra,880 <memcpy>
 450:	00012703          	lw	a4,0(sp)
 454:	00a00793          	li	a5,10
 458:	00f71e63          	bne	a4,a5,474 <putnum+0x54>
 45c:	00045c63          	bgez	s0,474 <putnum+0x54>
 460:	0084a783          	lw	a5,8(s1)
 464:	02d00593          	li	a1,45
 468:	00048513          	mv	a0,s1
 46c:	000780e7          	jalr	a5
 470:	40800433          	neg	s0,s0
 474:	00000793          	li	a5,0
 478:	00012583          	lw	a1,0(sp)
 47c:	04410713          	addi	a4,sp,68
 480:	00f70633          	add	a2,a4,a5
 484:	00178693          	addi	a3,a5,1
 488:	00040513          	mv	a0,s0
 48c:	00d12623          	sw	a3,12(sp)
 490:	00f12423          	sw	a5,8(sp)
 494:	00c12223          	sw	a2,4(sp)
 498:	5d0000ef          	jal	ra,a68 <__modsi3>
 49c:	04410793          	addi	a5,sp,68
 4a0:	00a78533          	add	a0,a5,a0
 4a4:	fcc54583          	lbu	a1,-52(a0)
 4a8:	00412603          	lw	a2,4(sp)
 4ac:	00040513          	mv	a0,s0
 4b0:	feb60023          	sb	a1,-32(a2)
 4b4:	00012583          	lw	a1,0(sp)
 4b8:	5a8000ef          	jal	ra,a60 <__divsi3>
 4bc:	00012783          	lw	a5,0(sp)
 4c0:	00a00713          	li	a4,10
 4c4:	00050413          	mv	s0,a0
 4c8:	00c12683          	lw	a3,12(sp)
 4cc:	08e78663          	beq	a5,a4,558 <putnum+0x138>
 4d0:	00812783          	lw	a5,8(sp)
 4d4:	00012583          	lw	a1,0(sp)
 4d8:	00278793          	addi	a5,a5,2
 4dc:	00f12423          	sw	a5,8(sp)
 4e0:	04410793          	addi	a5,sp,68
 4e4:	00d786b3          	add	a3,a5,a3
 4e8:	00d12223          	sw	a3,4(sp)
 4ec:	57c000ef          	jal	ra,a68 <__modsi3>
 4f0:	04410793          	addi	a5,sp,68
 4f4:	00a78533          	add	a0,a5,a0
 4f8:	fcc54603          	lbu	a2,-52(a0)
 4fc:	00412683          	lw	a3,4(sp)
 500:	00012583          	lw	a1,0(sp)
 504:	00040513          	mv	a0,s0
 508:	fec68023          	sb	a2,-32(a3)
 50c:	554000ef          	jal	ra,a60 <__divsi3>
 510:	00812783          	lw	a5,8(sp)
 514:	00050413          	mv	s0,a0
 518:	f60410e3          	bnez	s0,478 <putnum+0x58>
 51c:	fff78793          	addi	a5,a5,-1
 520:	02410713          	addi	a4,sp,36
 524:	00f706b3          	add	a3,a4,a5
 528:	0006c583          	lbu	a1,0(a3)
 52c:	0084a703          	lw	a4,8(s1)
 530:	00048513          	mv	a0,s1
 534:	00f12023          	sw	a5,0(sp)
 538:	000700e7          	jalr	a4
 53c:	00012783          	lw	a5,0(sp)
 540:	fc079ee3          	bnez	a5,51c <putnum+0xfc>
 544:	04c12083          	lw	ra,76(sp)
 548:	04812403          	lw	s0,72(sp)
 54c:	04412483          	lw	s1,68(sp)
 550:	05010113          	addi	sp,sp,80
 554:	00008067          	ret
 558:	00068793          	mv	a5,a3
 55c:	fbdff06f          	j	518 <putnum+0xf8>

00000560 <printf>:
 560:	fdc10113          	addi	sp,sp,-36
 564:	02f12023          	sw	a5,32(sp)
 568:	01410793          	addi	a5,sp,20
 56c:	00812623          	sw	s0,12(sp)
 570:	00112823          	sw	ra,16(sp)
 574:	00912423          	sw	s1,8(sp)
 578:	00050413          	mv	s0,a0
 57c:	00058313          	mv	t1,a1
 580:	00c12a23          	sw	a2,20(sp)
 584:	00d12c23          	sw	a3,24(sp)
 588:	00e12e23          	sw	a4,28(sp)
 58c:	00f12223          	sw	a5,4(sp)
 590:	00034583          	lbu	a1,0(t1)
 594:	00059e63          	bnez	a1,5b0 <printf+0x50>
 598:	01012083          	lw	ra,16(sp)
 59c:	00c12403          	lw	s0,12(sp)
 5a0:	00812483          	lw	s1,8(sp)
 5a4:	00000513          	li	a0,0
 5a8:	02410113          	addi	sp,sp,36
 5ac:	00008067          	ret
 5b0:	02500793          	li	a5,37
 5b4:	00130493          	addi	s1,t1,1
 5b8:	08f59863          	bne	a1,a5,648 <printf+0xe8>
 5bc:	00134583          	lbu	a1,1(t1)
 5c0:	07300793          	li	a5,115
 5c4:	02f59463          	bne	a1,a5,5ec <printf+0x8c>
 5c8:	00412783          	lw	a5,4(sp)
 5cc:	01042703          	lw	a4,16(s0)
 5d0:	00040513          	mv	a0,s0
 5d4:	0007a583          	lw	a1,0(a5)
 5d8:	00478693          	addi	a3,a5,4
 5dc:	00d12223          	sw	a3,4(sp)
 5e0:	000700e7          	jalr	a4
 5e4:	00148313          	addi	t1,s1,1
 5e8:	fa9ff06f          	j	590 <printf+0x30>
 5ec:	07800793          	li	a5,120
 5f0:	02f59463          	bne	a1,a5,618 <printf+0xb8>
 5f4:	00412783          	lw	a5,4(sp)
 5f8:	01842703          	lw	a4,24(s0)
 5fc:	01000613          	li	a2,16
 600:	00478693          	addi	a3,a5,4
 604:	00d12223          	sw	a3,4(sp)
 608:	0007a583          	lw	a1,0(a5)
 60c:	00040513          	mv	a0,s0
 610:	000700e7          	jalr	a4
 614:	fd1ff06f          	j	5e4 <printf+0x84>
 618:	06400793          	li	a5,100
 61c:	00f59e63          	bne	a1,a5,638 <printf+0xd8>
 620:	00412783          	lw	a5,4(sp)
 624:	01842703          	lw	a4,24(s0)
 628:	00a00613          	li	a2,10
 62c:	00478693          	addi	a3,a5,4
 630:	00d12223          	sw	a3,4(sp)
 634:	fd5ff06f          	j	608 <printf+0xa8>
 638:	00842783          	lw	a5,8(s0)
 63c:	00040513          	mv	a0,s0
 640:	000780e7          	jalr	a5
 644:	fa1ff06f          	j	5e4 <printf+0x84>
 648:	00842783          	lw	a5,8(s0)
 64c:	00040513          	mv	a0,s0
 650:	00612023          	sw	t1,0(sp)
 654:	000780e7          	jalr	a5
 658:	00012303          	lw	t1,0(sp)
 65c:	00030493          	mv	s1,t1
 660:	f85ff06f          	j	5e4 <printf+0x84>

00000664 <putstr>:
 664:	ff410113          	addi	sp,sp,-12
 668:	00812223          	sw	s0,4(sp)
 66c:	00912023          	sw	s1,0(sp)
 670:	00112423          	sw	ra,8(sp)
 674:	00050493          	mv	s1,a0
 678:	00058413          	mv	s0,a1
 67c:	02059a63          	bnez	a1,6b0 <putstr+0x4c>
 680:	00412403          	lw	s0,4(sp)
 684:	00812083          	lw	ra,8(sp)
 688:	00012483          	lw	s1,0(sp)
 68c:	01052303          	lw	t1,16(a0)
 690:	000015b7          	lui	a1,0x1
 694:	b3c58593          	addi	a1,a1,-1220 # b3c <inst.1150+0x34>
 698:	00c10113          	addi	sp,sp,12
 69c:	00030067          	jr	t1
 6a0:	0084a783          	lw	a5,8(s1)
 6a4:	00048513          	mv	a0,s1
 6a8:	00140413          	addi	s0,s0,1
 6ac:	000780e7          	jalr	a5
 6b0:	00044583          	lbu	a1,0(s0)
 6b4:	fe0596e3          	bnez	a1,6a0 <putstr+0x3c>
 6b8:	00812083          	lw	ra,8(sp)
 6bc:	00412403          	lw	s0,4(sp)
 6c0:	00012483          	lw	s1,0(sp)
 6c4:	00c10113          	addi	sp,sp,12
 6c8:	00008067          	ret

000006cc <get_iostream>:
 6cc:	000017b7          	lui	a5,0x1
 6d0:	b447a703          	lw	a4,-1212(a5) # b44 <ptr.1149>
 6d4:	00071863          	bnez	a4,6e4 <get_iostream+0x18>
 6d8:	00001737          	lui	a4,0x1
 6dc:	b0870713          	addi	a4,a4,-1272 # b08 <inst.1150>
 6e0:	b4e7a223          	sw	a4,-1212(a5)
 6e4:	b447a503          	lw	a0,-1212(a5)
 6e8:	00008067          	ret

000006ec <init_iostream>:
 6ec:	ff410113          	addi	sp,sp,-12
 6f0:	00812223          	sw	s0,4(sp)
 6f4:	00112423          	sw	ra,8(sp)
 6f8:	00050413          	mv	s0,a0
 6fc:	fd1ff0ef          	jal	ra,6cc <get_iostream>
 700:	00852023          	sw	s0,0(a0)
 704:	00812083          	lw	ra,8(sp)
 708:	00412403          	lw	s0,4(sp)
 70c:	00c10113          	addi	sp,sp,12
 710:	00008067          	ret

00000714 <iostream_print>:
 714:	fe010113          	addi	sp,sp,-32
 718:	00112423          	sw	ra,8(sp)
 71c:	00812223          	sw	s0,4(sp)
 720:	00b12623          	sw	a1,12(sp)
 724:	00050413          	mv	s0,a0
 728:	00c12823          	sw	a2,16(sp)
 72c:	00d12a23          	sw	a3,20(sp)
 730:	00e12c23          	sw	a4,24(sp)
 734:	00f12e23          	sw	a5,28(sp)
 738:	f95ff0ef          	jal	ra,6cc <get_iostream>
 73c:	01c52783          	lw	a5,28(a0)
 740:	00040593          	mv	a1,s0
 744:	000780e7          	jalr	a5
 748:	00812083          	lw	ra,8(sp)
 74c:	00412403          	lw	s0,4(sp)
 750:	02010113          	addi	sp,sp,32
 754:	00008067          	ret

00000758 <strncpy>:
 758:	fff60613          	addi	a2,a2,-1
 75c:	00000793          	li	a5,0
 760:	00c78e63          	beq	a5,a2,77c <strncpy+0x24>
 764:	00f58733          	add	a4,a1,a5
 768:	00074703          	lbu	a4,0(a4)
 76c:	00f506b3          	add	a3,a0,a5
 770:	00178793          	addi	a5,a5,1
 774:	00e68023          	sb	a4,0(a3)
 778:	fe0714e3          	bnez	a4,760 <strncpy+0x8>
 77c:	00008067          	ret

00000780 <strcpy>:
 780:	fff00613          	li	a2,-1
 784:	fd5ff06f          	j	758 <strncpy>

00000788 <strncmp>:
 788:	fff60613          	addi	a2,a2,-1
 78c:	00000793          	li	a5,0
 790:	00f50733          	add	a4,a0,a5
 794:	00074683          	lbu	a3,0(a4)
 798:	00f58733          	add	a4,a1,a5
 79c:	00074703          	lbu	a4,0(a4)
 7a0:	00c78a63          	beq	a5,a2,7b4 <strncmp+0x2c>
 7a4:	00068863          	beqz	a3,7b4 <strncmp+0x2c>
 7a8:	00070663          	beqz	a4,7b4 <strncmp+0x2c>
 7ac:	00178793          	addi	a5,a5,1
 7b0:	fee680e3          	beq	a3,a4,790 <strncmp+0x8>
 7b4:	40e68533          	sub	a0,a3,a4
 7b8:	00008067          	ret

000007bc <strcmp>:
 7bc:	fff00613          	li	a2,-1
 7c0:	fc9ff06f          	j	788 <strncmp>

000007c4 <strlen>:
 7c4:	00050713          	mv	a4,a0
 7c8:	00050793          	mv	a5,a0
 7cc:	40e78533          	sub	a0,a5,a4
 7d0:	00078863          	beqz	a5,7e0 <strlen+0x1c>
 7d4:	00178793          	addi	a5,a5,1
 7d8:	fff7c683          	lbu	a3,-1(a5)
 7dc:	fe0698e3          	bnez	a3,7cc <strlen+0x8>
 7e0:	00008067          	ret

000007e4 <strtok>:
 7e4:	fec10113          	addi	sp,sp,-20
 7e8:	00812623          	sw	s0,12(sp)
 7ec:	00050413          	mv	s0,a0
 7f0:	00058513          	mv	a0,a1
 7f4:	00912423          	sw	s1,8(sp)
 7f8:	00112823          	sw	ra,16(sp)
 7fc:	00058493          	mv	s1,a1
 800:	fc5ff0ef          	jal	ra,7c4 <strlen>
 804:	00050693          	mv	a3,a0
 808:	00041863          	bnez	s0,818 <strtok+0x34>
 80c:	000017b7          	lui	a5,0x1
 810:	b487a403          	lw	s0,-1208(a5) # b48 <nxt.1060>
 814:	04040663          	beqz	s0,860 <strtok+0x7c>
 818:	00040793          	mv	a5,s0
 81c:	0007c703          	lbu	a4,0(a5)
 820:	00071863          	bnez	a4,830 <strtok+0x4c>
 824:	000017b7          	lui	a5,0x1
 828:	b407a423          	sw	zero,-1208(a5) # b48 <nxt.1060>
 82c:	0340006f          	j	860 <strtok+0x7c>
 830:	00068613          	mv	a2,a3
 834:	00078513          	mv	a0,a5
 838:	00048593          	mv	a1,s1
 83c:	00d12223          	sw	a3,4(sp)
 840:	00f12023          	sw	a5,0(sp)
 844:	f45ff0ef          	jal	ra,788 <strncmp>
 848:	00012783          	lw	a5,0(sp)
 84c:	00412683          	lw	a3,4(sp)
 850:	02051463          	bnez	a0,878 <strtok+0x94>
 854:	000017b7          	lui	a5,0x1
 858:	00100713          	li	a4,1
 85c:	b4e7a423          	sw	a4,-1208(a5) # b48 <nxt.1060>
 860:	00040513          	mv	a0,s0
 864:	01012083          	lw	ra,16(sp)
 868:	00c12403          	lw	s0,12(sp)
 86c:	00812483          	lw	s1,8(sp)
 870:	01410113          	addi	sp,sp,20
 874:	00008067          	ret
 878:	00178793          	addi	a5,a5,1
 87c:	fa1ff06f          	j	81c <strtok+0x38>

00000880 <memcpy>:
 880:	00000793          	li	a5,0
 884:	00c79463          	bne	a5,a2,88c <memcpy+0xc>
 888:	00008067          	ret
 88c:	00f58733          	add	a4,a1,a5
 890:	00074683          	lbu	a3,0(a4)
 894:	00f50733          	add	a4,a0,a5
 898:	00178793          	addi	a5,a5,1
 89c:	00d70023          	sb	a3,0(a4)
 8a0:	fe5ff06f          	j	884 <memcpy+0x4>

000008a4 <memcmp>:
 8a4:	00c58633          	add	a2,a1,a2
 8a8:	00c59663          	bne	a1,a2,8b4 <memcmp+0x10>
 8ac:	00000513          	li	a0,0
 8b0:	00008067          	ret
 8b4:	00158593          	addi	a1,a1,1
 8b8:	00054683          	lbu	a3,0(a0)
 8bc:	fff5c703          	lbu	a4,-1(a1)
 8c0:	00150793          	addi	a5,a0,1
 8c4:	fee696e3          	bne	a3,a4,8b0 <memcmp+0xc>
 8c8:	00078513          	mv	a0,a5
 8cc:	fddff06f          	j	8a8 <memcmp+0x4>

000008d0 <memset>:
 8d0:	00c50633          	add	a2,a0,a2
 8d4:	00050793          	mv	a5,a0
 8d8:	00c79463          	bne	a5,a2,8e0 <memset+0x10>
 8dc:	00008067          	ret
 8e0:	00178793          	addi	a5,a5,1
 8e4:	feb78fa3          	sb	a1,-1(a5)
 8e8:	ff1ff06f          	j	8d8 <memset+0x8>

000008ec <__umulsi3>:
 8ec:	00050793          	mv	a5,a0
 8f0:	00b57663          	bgeu	a0,a1,8fc <__umulsi3+0x10>
 8f4:	00058793          	mv	a5,a1
 8f8:	00050593          	mv	a1,a0
 8fc:	00000513          	li	a0,0
 900:	00059463          	bnez	a1,908 <__umulsi3+0x1c>
 904:	00008067          	ret
 908:	0015f713          	andi	a4,a1,1
 90c:	00070463          	beqz	a4,914 <__umulsi3+0x28>
 910:	00f50533          	add	a0,a0,a5
 914:	00179793          	slli	a5,a5,0x1
 918:	0015d593          	srli	a1,a1,0x1
 91c:	fe5ff06f          	j	900 <__umulsi3+0x14>

00000920 <__mulsi3>:
 920:	ff410113          	addi	sp,sp,-12
 924:	00912023          	sw	s1,0(sp)
 928:	00112423          	sw	ra,8(sp)
 92c:	00812223          	sw	s0,4(sp)
 930:	00000493          	li	s1,0
 934:	00055663          	bgez	a0,940 <__mulsi3+0x20>
 938:	40a00533          	neg	a0,a0
 93c:	00100493          	li	s1,1
 940:	00000413          	li	s0,0
 944:	0005d663          	bgez	a1,950 <__mulsi3+0x30>
 948:	40b005b3          	neg	a1,a1
 94c:	00100413          	li	s0,1
 950:	f9dff0ef          	jal	ra,8ec <__umulsi3>
 954:	00050793          	mv	a5,a0
 958:	00848463          	beq	s1,s0,960 <__mulsi3+0x40>
 95c:	40a007b3          	neg	a5,a0
 960:	00812083          	lw	ra,8(sp)
 964:	00412403          	lw	s0,4(sp)
 968:	00012483          	lw	s1,0(sp)
 96c:	00078513          	mv	a0,a5
 970:	00c10113          	addi	sp,sp,12
 974:	00008067          	ret

00000978 <__udiv_umod_si3>:
 978:	00100793          	li	a5,1
 97c:	00059a63          	bnez	a1,990 <__udiv_umod_si3+0x18>
 980:	00058513          	mv	a0,a1
 984:	00008067          	ret
 988:	00179793          	slli	a5,a5,0x1
 98c:	00159593          	slli	a1,a1,0x1
 990:	00a5f463          	bgeu	a1,a0,998 <__udiv_umod_si3+0x20>
 994:	fe05dae3          	bgez	a1,988 <__udiv_umod_si3+0x10>
 998:	00058713          	mv	a4,a1
 99c:	00000593          	li	a1,0
 9a0:	00050463          	beqz	a0,9a8 <__udiv_umod_si3+0x30>
 9a4:	00079863          	bnez	a5,9b4 <__udiv_umod_si3+0x3c>
 9a8:	fc061ce3          	bnez	a2,980 <__udiv_umod_si3+0x8>
 9ac:	00050593          	mv	a1,a0
 9b0:	fd1ff06f          	j	980 <__udiv_umod_si3+0x8>
 9b4:	00e56663          	bltu	a0,a4,9c0 <__udiv_umod_si3+0x48>
 9b8:	40e50533          	sub	a0,a0,a4
 9bc:	00f585b3          	add	a1,a1,a5
 9c0:	0017d793          	srli	a5,a5,0x1
 9c4:	00175713          	srli	a4,a4,0x1
 9c8:	fd9ff06f          	j	9a0 <__udiv_umod_si3+0x28>

000009cc <__udivsi3>:
 9cc:	00100613          	li	a2,1
 9d0:	fa9ff06f          	j	978 <__udiv_umod_si3>

000009d4 <__umodsi3>:
 9d4:	00000613          	li	a2,0
 9d8:	fa1ff06f          	j	978 <__udiv_umod_si3>

000009dc <__div_mod_si3>:
 9dc:	06058e63          	beqz	a1,a58 <__div_mod_si3+0x7c>
 9e0:	ff010113          	addi	sp,sp,-16
 9e4:	00812423          	sw	s0,8(sp)
 9e8:	00112623          	sw	ra,12(sp)
 9ec:	00912223          	sw	s1,4(sp)
 9f0:	00060793          	mv	a5,a2
 9f4:	00000413          	li	s0,0
 9f8:	00055663          	bgez	a0,a04 <__div_mod_si3+0x28>
 9fc:	40a00533          	neg	a0,a0
 a00:	00100413          	li	s0,1
 a04:	00000493          	li	s1,0
 a08:	0005d663          	bgez	a1,a14 <__div_mod_si3+0x38>
 a0c:	40b005b3          	neg	a1,a1
 a10:	00100493          	li	s1,1
 a14:	00078613          	mv	a2,a5
 a18:	00f12023          	sw	a5,0(sp)
 a1c:	f5dff0ef          	jal	ra,978 <__udiv_umod_si3>
 a20:	00012783          	lw	a5,0(sp)
 a24:	00050593          	mv	a1,a0
 a28:	02078263          	beqz	a5,a4c <__div_mod_si3+0x70>
 a2c:	00940463          	beq	s0,s1,a34 <__div_mod_si3+0x58>
 a30:	40a005b3          	neg	a1,a0
 a34:	00c12083          	lw	ra,12(sp)
 a38:	00812403          	lw	s0,8(sp)
 a3c:	00412483          	lw	s1,4(sp)
 a40:	00058513          	mv	a0,a1
 a44:	01010113          	addi	sp,sp,16
 a48:	00008067          	ret
 a4c:	fe0404e3          	beqz	s0,a34 <__div_mod_si3+0x58>
 a50:	40a005b3          	neg	a1,a0
 a54:	fe1ff06f          	j	a34 <__div_mod_si3+0x58>
 a58:	00058513          	mv	a0,a1
 a5c:	00008067          	ret

00000a60 <__divsi3>:
 a60:	00100613          	li	a2,1
 a64:	f79ff06f          	j	9dc <__div_mod_si3>

00000a68 <__modsi3>:
 a68:	00000613          	li	a2,0
 a6c:	f71ff06f          	j	9dc <__div_mod_si3>
 a70:	7269                	lui	tp,0xffffa
 a72:	2071                	jal	afe <main+0x5e>
 a74:	756e                	flw	fa0,248(sp)
 a76:	626d                	lui	tp,0x1b
 a78:	7265                	lui	tp,0xffff9
 a7a:	3a20                	fld	fs0,112(a2)
 a7c:	2520                	fld	fs0,72(a0)
 a7e:	0a64                	addi	s1,sp,284
 a80:	0000                	unimp
	...

00000a84 <irq.1188>:
 a84:	0000                	unimp
	...

00000a88 <utimers>:
 a88:	0000                	unimp
 a8a:	0000                	unimp
 a8c:	3a434347          	fmsub.d	ft6,ft6,ft4,ft7,rmm
 a90:	2820                	fld	fs0,80(s0)
 a92:	29554e47          	fmsub.s	ft8,fa0,fs5,ft5,rmm
 a96:	3820                	fld	fs0,112(s0)
 a98:	322e                	fld	ft4,232(sp)
 a9a:	302e                	fld	ft0,232(sp)
 a9c:	0000                	unimp
	...

00000aa0 <main>:
 aa0:	ff410113          	addi	sp,sp,-12
 aa4:	00112423          	sw	ra,8(sp)
 aa8:	00812223          	sw	s0,4(sp)
 aac:	f8cff0ef          	jal	ra,238 <set_irq>
 ab0:	10000537          	lui	a0,0x10000
 ab4:	c39ff0ef          	jal	ra,6ec <init_iostream>
 ab8:	01c52783          	lw	a5,28(a0) # 1000001c <_stack+0xfffe01c>
 abc:	000015b7          	lui	a1,0x1
 ac0:	af458593          	addi	a1,a1,-1292 # af4 <main+0x54>
 ac4:	00050413          	mv	s0,a0
 ac8:	000780e7          	jalr	a5
 acc:	01c42783          	lw	a5,28(s0)
 ad0:	000015b7          	lui	a1,0x1
 ad4:	00040513          	mv	a0,s0
 ad8:	b0058593          	addi	a1,a1,-1280 # b00 <main+0x60>
 adc:	000780e7          	jalr	a5
 ae0:	00812083          	lw	ra,8(sp)
 ae4:	00412403          	lw	s0,4(sp)
 ae8:	00000513          	li	a0,0
 aec:	00c10113          	addi	sp,sp,12
 af0:	00008067          	ret
 af4:	6568                	flw	fa0,76(a0)
 af6:	6c6c                	flw	fa1,92(s0)
 af8:	7564206f          	j	4324e <_stack+0x4124e>
 afc:	6564                	flw	fs1,76(a0)
 afe:	000a                	c.slli	zero,0x2
 b00:	0a676d6f          	jal	s10,76ba6 <_stack+0x74ba6>
 b04:	0000                	unimp
	...

00000b08 <inst.1150>:
 b08:	0000                	unimp
 b0a:	0000                	unimp
 b0c:	02e0                	addi	s0,sp,332
 b0e:	0000                	unimp
 b10:	02f0                	addi	a2,sp,332
 b12:	0000                	unimp
 b14:	02fc                	addi	a5,sp,332
 b16:	0000                	unimp
 b18:	0664                	addi	s1,sp,780
 b1a:	0000                	unimp
 b1c:	03ec                	addi	a1,sp,460
 b1e:	0000                	unimp
 b20:	0420                	addi	s0,sp,520
 b22:	0000                	unimp
 b24:	0560                	addi	s0,sp,652
 b26:	0000                	unimp
 b28:	3130                	fld	fa2,96(a0)
 b2a:	3332                	fld	ft6,296(sp)
 b2c:	3534                	fld	fa3,104(a0)
 b2e:	3736                	fld	fa4,360(sp)
 b30:	3938                	fld	fa4,112(a0)
 b32:	6261                	lui	tp,0x18
 b34:	66656463          	bltu	a0,t1,119c <end+0x650>
 b38:	0000                	unimp
 b3a:	0000                	unimp
 b3c:	4e28                	lw	a0,88(a2)
 b3e:	4c55                	li	s8,21
 b40:	294c                	fld	fa1,144(a0)
	...

00000b44 <ptr.1149>:
 b44:	0000                	unimp
	...

00000b48 <nxt.1060>:
 b48:	0000                	unimp
	...
