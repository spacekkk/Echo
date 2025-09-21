	.text
	.file	"ref.c"
	.globl	matsub
	.p2align	4, 0x90
	.type	matsub,@function
matsub:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	movl	$0, %r12d
	cmovgl	%ecx, %r12d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_20
	testl	%ecx, %ecx
	jle	.LBB0_20
	movq	%rdi, %r11
	movslq	%ecx, %r14
	movl	%r12d, %eax
	andl	$2147483640, %eax
	movq	%rax, -16(%rsp)
	addq	$-8, %rax
	movq	%rax, -24(%rsp)
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movq	%rcx, %rax
	movq	%rcx, -32(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -40(%rsp)
	movq	%r12, %rax
	negq	%rax
	movq	%rax, -8(%rsp)
	leaq	48(%rdi), %rdx
	leaq	(,%r14,4), %r13
	leaq	48(%rsi), %rcx
	leaq	4(%rsi), %rbx
	xorl	%r15d, %r15d
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_3:
	addq	$1, %r15
	addq	%r13, %rdx
	addq	%r13, %rcx
	addq	%r13, %rdi
	addq	%r13, %rbx
	cmpq	%r8, %r15
	je	.LBB0_20
.LBB0_4:
	movq	%r15, %r9
	imulq	%r14, %r9
	cmpl	$8, %r12d
	jb	.LBB0_5
	leaq	(%r9,%r12), %rax
	leaq	(%rsi,%rax,4), %r10
	leaq	(%r11,%r9,4), %rbp
	cmpq	%r10, %rbp
	jae	.LBB0_9
	leaq	(%rsi,%r9,4), %rbp
	leaq	(%r11,%rax,4), %rax
	cmpq	%rax, %rbp
	jae	.LBB0_9
.LBB0_5:
	xorl	%eax, %eax
.LBB0_15:
	movq	%rax, %rbp
	testb	$1, %r12b
	je	.LBB0_17
	addq	%rax, %r9
	movl	(%rsi,%r9,4), %ebp
	subl	%ebp, (%r11,%r9,4)
	movq	%rax, %rbp
	orq	$1, %rbp
.LBB0_17:
	notq	%rax
	cmpq	-8(%rsp), %rax
	je	.LBB0_3
	.p2align	4, 0x90
.LBB0_18:
	movl	-4(%rbx,%rbp,4), %eax
	subl	%eax, (%rdi,%rbp,4)
	movl	(%rbx,%rbp,4), %eax
	subl	%eax, 4(%rdi,%rbp,4)
	addq	$2, %rbp
	cmpq	%rbp, %r12
	jne	.LBB0_18
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_9:
	movq	%r14, %rax
	cmpq	$0, -24(%rsp)
	je	.LBB0_19
	movq	-40(%rsp), %r14
	xorl	%r10d, %r10d
	.p2align	4, 0x90
.LBB0_11:
	movdqu	-48(%rcx,%r10,4), %xmm0
	movdqu	-32(%rcx,%r10,4), %xmm1
	movdqu	-48(%rdx,%r10,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rdx,%r10,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rdx,%r10,4), %xmm1
	movdqu	(%rdx,%r10,4), %xmm3
	movdqu	%xmm2, -48(%rdx,%r10,4)
	movdqu	%xmm0, -32(%rdx,%r10,4)
	movdqu	-16(%rcx,%r10,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%rcx,%r10,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rdx,%r10,4)
	movdqu	%xmm3, (%rdx,%r10,4)
	addq	$16, %r10
	addq	$-2, %r14
	jne	.LBB0_11
	testb	$1, -32(%rsp)
	movq	%rax, %r14
	je	.LBB0_14
.LBB0_13:
	addq	%r9, %r10
	movdqu	(%rsi,%r10,4), %xmm0
	movdqu	16(%rsi,%r10,4), %xmm1
	movdqu	(%r11,%r10,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%r11,%r10,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%r11,%r10,4)
	movdqu	%xmm0, 16(%r11,%r10,4)
.LBB0_14:
	movq	-16(%rsp), %rbp
	movq	%rbp, %rax
	cmpq	%r12, %rbp
	je	.LBB0_3
	jmp	.LBB0_15
.LBB0_19:
	xorl	%r10d, %r10d
	testb	$1, -32(%rsp)
	movq	%rax, %r14
	jne	.LBB0_13
	jmp	.LBB0_14
.LBB0_20:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	matsub, .Lfunc_end0-matsub

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
