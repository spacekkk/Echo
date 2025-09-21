	.text
	.file	"ref.c"
	.globl	matmul_sca
	.p2align	4, 0x90
	.type	matmul_sca,@function
matmul_sca:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	xorl	%r15d, %r15d
	testl	%r8d, %r8d
	movl	$0, %r12d
	cmovgl	%r8d, %r12d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r15d
	jle	.LBB0_20
	testl	%r8d, %r8d
	jle	.LBB0_20
	movq	%rsi, %rcx
	movslq	%r8d, %rax
	movl	%r12d, %esi
	andl	$2147483640, %esi
	movq	%rsi, -32(%rsp)
	addq	$-8, %rsi
	movq	%rsi, -40(%rsp)
	movq	%rsi, %rbp
	shrq	$3, %rbp
	addq	$1, %rbp
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rbp, %rsi
	movq	%rbp, -48(%rsp)
	andq	$-2, %rbp
	movq	%rbp, -56(%rsp)
	movl	%r12d, %r10d
	andl	$3, %r10d
	leaq	48(%rcx), %r14
	movq	%rax, -16(%rsp)
	leaq	(,%rax,4), %r13
	leaq	48(%rdi), %rbx
	xorl	%r8d, %r8d
	pshufd	$245, %xmm0, %xmm1
	movq	%rdi, %r9
	movq	%rcx, %rsi
	movq	%rcx, -8(%rsp)
	movq	%r15, -24(%rsp)
	movq	%r10, -64(%rsp)
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_19:
	addq	$1, %r8
	addq	%r13, %r14
	addq	%r13, %rbx
	addq	%r13, %rsi
	addq	%r13, %r9
	cmpq	%r15, %r8
	je	.LBB0_20
.LBB0_3:
	cmpl	$8, %r12d
	jae	.LBB0_5
	xorl	%ebp, %ebp
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_5:
	movq	%r8, %r10
	imulq	-16(%rsp), %r10
	leaq	(%r10,%r12), %rax
	leaq	(%rdi,%rax,4), %r11
	leaq	(%rcx,%r10,4), %rbp
	cmpq	%r11, %rbp
	jae	.LBB0_8
	leaq	(%rdi,%r10,4), %rbp
	leaq	(%rcx,%rax,4), %rax
	cmpq	%rax, %rbp
	jae	.LBB0_8
	xorl	%ebp, %ebp
	movq	-64(%rsp), %r10
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_8:
	cmpq	$0, -40(%rsp)
	je	.LBB0_9
	movq	-56(%rsp), %r15
	xorl	%r11d, %r11d
	.p2align	4, 0x90
.LBB0_11:
	movdqu	-48(%rbx,%r11,4), %xmm2
	movdqu	-32(%rbx,%r11,4), %xmm3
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
	movdqu	%xmm2, -48(%r14,%r11,4)
	movdqu	%xmm3, -32(%r14,%r11,4)
	movdqu	-16(%rbx,%r11,4), %xmm2
	movdqu	(%rbx,%r11,4), %xmm3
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
	movdqu	%xmm2, -16(%r14,%r11,4)
	movdqu	%xmm3, (%r14,%r11,4)
	addq	$16, %r11
	addq	$-2, %r15
	jne	.LBB0_11
	testb	$1, -48(%rsp)
	je	.LBB0_14
.LBB0_13:
	addq	%r10, %r11
	movq	%rdi, %rbp
	movdqu	(%rdi,%r11,4), %xmm2
	movdqu	16(%rdi,%r11,4), %xmm3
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
	movdqu	%xmm2, (%rcx,%r11,4)
	movdqu	%xmm3, 16(%rcx,%r11,4)
.LBB0_14:
	movq	-32(%rsp), %rax
	movq	%rax, %rbp
	cmpq	%r12, %rax
	movq	-24(%rsp), %r15
	movq	-64(%rsp), %r10
	je	.LBB0_19
	.p2align	4, 0x90
.LBB0_15:
	movq	%rbp, %r11
	notq	%r11
	addq	%r12, %r11
	testq	%r10, %r10
	je	.LBB0_18
	movq	%r10, %rax
	.p2align	4, 0x90
.LBB0_17:
	movl	(%r9,%rbp,4), %ecx
	imull	%edx, %ecx
	movl	%ecx, (%rsi,%rbp,4)
	addq	$1, %rbp
	addq	$-1, %rax
	jne	.LBB0_17
.LBB0_18:
	cmpq	$3, %r11
	movq	-8(%rsp), %rcx
	jb	.LBB0_19
	.p2align	4, 0x90
.LBB0_21:
	movl	(%r9,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, (%rsi,%rbp,4)
	movl	4(%r9,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, 4(%rsi,%rbp,4)
	movl	8(%r9,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, 8(%rsi,%rbp,4)
	movl	12(%r9,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, 12(%rsi,%rbp,4)
	addq	$4, %rbp
	cmpq	%rbp, %r12
	jne	.LBB0_21
	jmp	.LBB0_19
.LBB0_9:
	xorl	%r11d, %r11d
	testb	$1, -48(%rsp)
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
	.size	matmul_sca, .Lfunc_end0-matmul_sca

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
