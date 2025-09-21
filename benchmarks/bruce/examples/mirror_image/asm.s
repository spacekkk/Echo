	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	mirror_image
	.p2align	4, 0x90
	.type	mirror_image,@function
mirror_image:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_1
	pushq	%rbx
	movb	$1, %al
	cmpl	$8, %r8d
	jae	.LBB0_4
	xorl	%r9d, %r9d
	jmp	.LBB0_9
.LBB0_1:
	movb	$1, %al
	retq
.LBB0_4:
	leaq	-1(%r8), %r10
	leal	-1(%rdx), %ecx
	movl	%ecx, %r11d
	subl	%r10d, %r11d
	xorl	%r9d, %r9d
	cmpl	%ecx, %r11d
	jg	.LBB0_9
	shrq	$32, %r10
	jne	.LBB0_9
	movl	%r8d, %r9d
	andl	$2147483640, %r9d
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	.p2align	4, 0x90
.LBB0_7:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movslq	%ecx, %rcx
	movdqu	-28(%rsi,%rcx,4), %xmm4
	movdqu	-12(%rsi,%rcx,4), %xmm5
	pshufd	$27, %xmm5, %xmm5
	pcmpeqd	%xmm2, %xmm5
	packssdw	%xmm5, %xmm5
	pshufd	$27, %xmm4, %xmm2
	pcmpeqd	%xmm3, %xmm2
	packssdw	%xmm2, %xmm2
	packsswb	%xmm5, %xmm5
	pand	%xmm5, %xmm0
	packsswb	%xmm2, %xmm2
	pand	%xmm2, %xmm1
	addq	$8, %rax
	addl	$-8, %ecx
	cmpq	%rax, %r9
	jne	.LBB0_7
	movdqa	.LCPI0_0(%rip), %xmm2
	pcmpeqb	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpl	$16843009, %eax
	sete	%al
	cmpq	%r8, %r9
	je	.LBB0_14
.LBB0_9:
	movq	%r9, %r11
	notq	%r11
	testb	$1, %r8b
	je	.LBB0_11
	movl	(%rdi,%r9,4), %r10d
	movl	%r9d, %ecx
	notl	%ecx
	addl	%edx, %ecx
	movslq	%ecx, %rcx
	xorl	%ebx, %ebx
	cmpl	(%rsi,%rcx,4), %r10d
	movzbl	%al, %eax
	cmovnel	%ebx, %eax
	orq	$1, %r9
.LBB0_11:
	addq	%r8, %r11
	je	.LBB0_14
	subl	%r9d, %edx
	addl	$-2, %edx
	xorl	%r10d, %r10d
	.p2align	4, 0x90
.LBB0_13:
	leal	1(%rdx), %ebx
	movslq	%ebx, %rbx
	movl	(%rdi,%r9,4), %ecx
	xorl	(%rsi,%rbx,4), %ecx
	movl	4(%rdi,%r9,4), %ebx
	movslq	%edx, %rdx
	xorl	(%rsi,%rdx,4), %ebx
	movzbl	%al, %eax
	orl	%ecx, %ebx
	cmovnel	%r10d, %eax
	addq	$2, %r9
	addl	$-2, %edx
	cmpq	%r9, %r8
	jne	.LBB0_13
.LBB0_14:
	andb	$1, %al
	popq	%rbx
	retq
.Lfunc_end0:
	.size	mirror_image, .Lfunc_end0-mirror_image

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
