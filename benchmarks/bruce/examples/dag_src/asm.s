	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	1
	.long	1
	.long	1
	.long	1
	.text
	.globl	dag_src
	.p2align	4, 0x90
	.type	dag_src,@function
dag_src:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdi, -32(%rsp)
	xorl	%r13d, %r13d
	movl	$0, %r9d
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	jle	.LBB0_13
	movslq	%edx, %rdi
	movl	%edx, %ecx
	movl	%ecx, %r10d
	andl	$-8, %r10d
	leaq	-8(%r10), %r15
	movq	%r15, -8(%rsp)
	shrq	$3, %r15
	addq	$1, %r15
	movq	%r15, %rax
	andq	$-2, %rax
	movq	%rax, -16(%rsp)
	movq	-32(%rsp), %rax
	leaq	48(%rax), %rbx
	movq	%rdi, -24(%rsp)
	leaq	(,%rdi,4), %r12
	movdqa	.LCPI0_0(%rip), %xmm0
	pxor	%xmm1, %xmm1
	xorl	%r11d, %r11d
	jmp	.LBB0_2
	.p2align	4, 0x90
.LBB0_12:
	movl	%ebp, (%rsi,%r11,4)
	addq	$1, %r11
	addq	%r12, %rbx
	addq	%r12, %rax
	cmpq	%r9, %r11
	je	.LBB0_13
.LBB0_2:
	cmpl	$8, %edx
	jae	.LBB0_5
	movl	$1, %ebp
	xorl	%edi, %edi
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_5:
	cmpq	$0, -8(%rsp)
	je	.LBB0_6
	movq	-16(%rsp), %r14
	xorl	%r8d, %r8d
	movdqa	%xmm0, %xmm2
	movdqa	%xmm0, %xmm3
	.p2align	4, 0x90
.LBB0_8:
	movdqu	-48(%rbx,%r8,4), %xmm4
	movdqu	-32(%rbx,%r8,4), %xmm5
	movdqu	-16(%rbx,%r8,4), %xmm6
	por	%xmm4, %xmm6
	movdqu	(%rbx,%r8,4), %xmm4
	por	%xmm5, %xmm4
	pcmpeqd	%xmm1, %xmm6
	pand	%xmm6, %xmm2
	pcmpeqd	%xmm1, %xmm4
	pand	%xmm4, %xmm3
	addq	$16, %r8
	addq	$-2, %r14
	jne	.LBB0_8
	testb	$1, %r15b
	je	.LBB0_11
.LBB0_10:
	movq	%r11, %rdi
	imulq	-24(%rsp), %rdi
	addq	%rdi, %r8
	movq	-32(%rsp), %rdi
	movdqu	(%rdi,%r8,4), %xmm4
	movdqu	16(%rdi,%r8,4), %xmm5
	pcmpeqd	%xmm1, %xmm4
	pand	%xmm4, %xmm2
	pcmpeqd	%xmm1, %xmm5
	pand	%xmm5, %xmm3
.LBB0_11:
	movdqa	%xmm2, %xmm4
	pcmpeqd	%xmm0, %xmm4
	pand	%xmm4, %xmm3
	pandn	%xmm2, %xmm4
	por	%xmm3, %xmm4
	pcmpeqd	%xmm0, %xmm4
	movmskps	%xmm4, %edi
	xorl	%ebp, %ebp
	cmpl	$15, %edi
	sete	%bpl
	movq	%r10, %rdi
	cmpq	%rcx, %r10
	je	.LBB0_12
	.p2align	4, 0x90
.LBB0_4:
	cmpl	$0, (%rax,%rdi,4)
	cmovnel	%r13d, %ebp
	addq	$1, %rdi
	cmpq	%rdi, %rcx
	jne	.LBB0_4
	jmp	.LBB0_12
.LBB0_6:
	xorl	%r8d, %r8d
	movdqa	%xmm0, %xmm2
	movdqa	%xmm0, %xmm3
	testb	$1, %r15b
	jne	.LBB0_10
	jmp	.LBB0_11
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	dag_src, .Lfunc_end0-dag_src

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
