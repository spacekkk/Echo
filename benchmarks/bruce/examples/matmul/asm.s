	.text
	.file	"ref.c"
	.globl	matmul
	.p2align	4, 0x90
	.type	matmul,@function
matmul:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$72, %rsp
	xorl	%ebp, %ebp
	testl	%r8d, %r8d
	movl	$0, %r14d
	cmovgl	%r8d, %r14d
	testl	%r9d, %r9d
	movl	$0, %r11d
	cmovgl	%r9d, %r11d
	movq	%rsi, 24(%rsp)
	movq	%rdi, 16(%rsp)
	testl	%ecx, %ecx
	cmovgl	%ecx, %ebp
	movq	%rbp, 8(%rsp)
	jle	.LBB0_12
	testl	%r9d, %r9d
	jle	.LBB0_12
	movl	%r8d, %eax
	testl	%r8d, %r8d
	jle	.LBB0_11
	movslq	%r9d, %r15
	movslq	%eax, %rsi
	movl	%r14d, %eax
	andl	$2147483646, %eax
	movq	16(%rsp), %rcx
	leaq	4(%rcx), %rbx
	movq	%rsi, 40(%rsp)
	leaq	(,%rsi,4), %rcx
	movq	%rcx, 32(%rsp)
	leaq	(,%r15,8), %rcx
	xorl	%esi, %esi
	movq	%r14, 56(%rsp)
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_10:
	movq	48(%rsp), %rsi
	addq	$1, %rsi
	addq	32(%rsp), %rbx
	cmpq	8(%rsp), %rsi
	je	.LBB0_12
.LBB0_4:
	movq	%rsi, %r13
	imulq	%r15, %r13
	movq	%rsi, 48(%rsp)
	imulq	40(%rsp), %rsi
	movq	%rsi, 64(%rsp)
	movq	24(%rsp), %rbp
	xorl	%r9d, %r9d
	jmp	.LBB0_5
	.p2align	4, 0x90
.LBB0_9:
	addq	$1, %r9
	addq	$4, %rbp
	cmpq	%r11, %r9
	je	.LBB0_10
.LBB0_5:
	leaq	(%r9,%r13), %r8
	movl	$0, (%rdx,%r8,4)
	xorl	%r12d, %r12d
	cmpl	$1, %r14d
	jne	.LBB0_13
	xorl	%r10d, %r10d
	jmp	.LBB0_7
	.p2align	4, 0x90
.LBB0_13:
	movq	%rbp, %rsi
	xorl	%r10d, %r10d
	.p2align	4, 0x90
.LBB0_14:
	movl	(%rsi), %edi
	imull	-4(%rbx,%r12,4), %edi
	addl	%r10d, %edi
	movl	%edi, (%rdx,%r8,4)
	movl	(%rsi,%r15,4), %r10d
	imull	(%rbx,%r12,4), %r10d
	addl	%edi, %r10d
	movl	%r10d, (%rdx,%r8,4)
	addq	$2, %r12
	addq	%rcx, %rsi
	cmpq	%r12, %rax
	jne	.LBB0_14
.LBB0_7:
	testb	$1, %r14b
	je	.LBB0_9
	movq	%r13, %r14
	movq	%r11, %r13
	movq	64(%rsp), %rsi
	leaq	(%r12,%rsi), %r11
	imulq	%r15, %r12
	addq	%r9, %r12
	movq	24(%rsp), %rdi
	movl	(%rdi,%r12,4), %edi
	movq	16(%rsp), %rsi
	imull	(%rsi,%r11,4), %edi
	movq	%r13, %r11
	movq	%r14, %r13
	movq	56(%rsp), %r14
	addl	%r10d, %edi
	movl	%edi, (%rdx,%r8,4)
	jmp	.LBB0_9
.LBB0_11:
	imulq	8(%rsp), %r11
	shlq	$2, %r11
	movq	%rdx, %rdi
	xorl	%esi, %esi
	movq	%r11, %rdx
	callq	memset@PLT
.LBB0_12:
	addq	$72, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	matmul, .Lfunc_end0-matmul

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
