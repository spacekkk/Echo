	.text
	.file	"ref.c"
	.globl	matinit
	.p2align	4, 0x90
	.type	matinit,@function
matinit:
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
	jle	.LBB0_15
	testl	%ecx, %ecx
	jle	.LBB0_15
	movslq	%ecx, %r15
	movl	%eax, %r14d
	andl	$2147483640, %r14d
	leaq	-8(%r14), %r9
	movq	%r9, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%r10d, %r11d
	andl	$3, %r11d
	andq	$-4, %r10
	leaq	112(%rdi), %rbx
	shlq	$2, %r15
	leaq	16(%rdi), %r12
	movq	%r11, %rcx
	shlq	$5, %rcx
	xorl	%r13d, %r13d
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_14:
	addq	$1, %r13
	addq	%r15, %rbx
	addq	%r15, %r12
	addq	%r15, %rdi
	cmpq	%r8, %r13
	je	.LBB0_15
.LBB0_3:
	cmpl	$8, %eax
	jae	.LBB0_6
	xorl	%edx, %edx
	jmp	.LBB0_5
	.p2align	4, 0x90
.LBB0_6:
	cmpq	$24, %r9
	jae	.LBB0_8
	xorl	%edx, %edx
	jmp	.LBB0_10
	.p2align	4, 0x90
.LBB0_8:
	movq	%r10, %rbp
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_9:
	movdqu	%xmm0, -112(%rbx,%rdx,4)
	movdqu	%xmm0, -96(%rbx,%rdx,4)
	movdqu	%xmm0, -80(%rbx,%rdx,4)
	movdqu	%xmm0, -64(%rbx,%rdx,4)
	movdqu	%xmm0, -48(%rbx,%rdx,4)
	movdqu	%xmm0, -32(%rbx,%rdx,4)
	movdqu	%xmm0, -16(%rbx,%rdx,4)
	movdqu	%xmm0, (%rbx,%rdx,4)
	addq	$32, %rdx
	addq	$-4, %rbp
	jne	.LBB0_9
.LBB0_10:
	testq	%r11, %r11
	je	.LBB0_13
	leaq	(%r12,%rdx,4), %rdx
	xorl	%ebp, %ebp
	.p2align	4, 0x90
.LBB0_12:
	movdqu	%xmm0, -16(%rdx,%rbp)
	movdqu	%xmm0, (%rdx,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %rcx
	jne	.LBB0_12
.LBB0_13:
	movq	%r14, %rdx
	cmpq	%rax, %r14
	je	.LBB0_14
	.p2align	4, 0x90
.LBB0_5:
	movl	%esi, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_5
	jmp	.LBB0_14
.LBB0_15:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	matinit, .Lfunc_end0-matinit

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
