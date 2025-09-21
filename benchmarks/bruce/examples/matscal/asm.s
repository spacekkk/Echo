	.text
	.file	"ref.c"
	.globl	matscal
	.p2align	4, 0x90
	.type	matscal,@function
matscal:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	movl	$0, %eax
	cmovgl	%ecx, %eax
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_14
	testl	%ecx, %ecx
	jle	.LBB0_14
	movslq	%ecx, %r9
	movl	%eax, %r15d
	andl	$2147483640, %r15d
	leaq	-8(%r15), %r10
	movq	%r10, %r14
	shrq	$3, %r14
	addq	$1, %r14
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%r14, %r11
	andq	$-2, %r11
	leaq	48(%rdi), %rbx
	leaq	(,%r9,4), %r12
	xorl	%r13d, %r13d
	pshufd	$245, %xmm0, %xmm1
	movq	%rdi, %rcx
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_13:
	addq	$1, %r13
	addq	%r12, %rbx
	addq	%r12, %rcx
	cmpq	%r8, %r13
	je	.LBB0_14
.LBB0_3:
	cmpl	$8, %eax
	jae	.LBB0_6
	xorl	%edx, %edx
	jmp	.LBB0_5
	.p2align	4, 0x90
.LBB0_6:
	testq	%r10, %r10
	je	.LBB0_7
	movq	%r11, %rbp
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_9:
	movdqu	-48(%rbx,%rdx,4), %xmm3
	movdqu	-32(%rbx,%rdx,4), %xmm4
	movdqu	-16(%rbx,%rdx,4), %xmm5
	movdqu	(%rbx,%rdx,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm4
	movdqu	%xmm3, -48(%rbx,%rdx,4)
	movdqu	%xmm4, -32(%rbx,%rdx,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm4, -16(%rbx,%rdx,4)
	movdqu	%xmm2, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rbp
	jne	.LBB0_9
	testb	$1, %r14b
	je	.LBB0_12
.LBB0_11:
	movq	%r13, %rbp
	imulq	%r9, %rbp
	addq	%rbp, %rdx
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm3, 16(%rdi,%rdx,4)
.LBB0_12:
	movq	%r15, %rdx
	cmpq	%rax, %r15
	je	.LBB0_13
	.p2align	4, 0x90
.LBB0_5:
	movl	(%rcx,%rdx,4), %ebp
	imull	%esi, %ebp
	movl	%ebp, (%rcx,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_5
	jmp	.LBB0_13
.LBB0_7:
	xorl	%edx, %edx
	testb	$1, %r14b
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_14:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	matscal, .Lfunc_end0-matscal

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
