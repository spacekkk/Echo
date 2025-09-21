	.text
	.file	"ref.c"
	.globl	mem_move
	.p2align	4, 0x90
	.type	mem_move,@function
mem_move:
	pushq	%rax
	cmpq	%rsi, %rdi
	jb	.LBB0_4
	movslq	%edx, %rax
	addq	%rsi, %rax
	cmpq	%rdi, %rax
	jbe	.LBB0_4
	testl	%edx, %edx
	jle	.LBB0_28
	movl	%edx, %edx
	callq	memmove@PLT
	popq	%rax
	retq
.LBB0_4:
	xorl	%r9d, %r9d
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	jle	.LBB0_28
	cmpl	$8, %r9d
	jb	.LBB0_6
	leaq	(%rsi,%r9), %rax
	cmpq	%rdi, %rax
	jbe	.LBB0_10
	leaq	(%rdi,%r9), %rax
	cmpq	%rsi, %rax
	jbe	.LBB0_10
.LBB0_6:
	xorl	%ecx, %ecx
.LBB0_24:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	.LBB0_26
	.p2align	4, 0x90
.LBB0_25:
	movzbl	(%rsi,%rcx), %eax
	movb	%al, (%rdi,%rcx)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	.LBB0_25
.LBB0_26:
	cmpq	$3, %r8
	jb	.LBB0_28
	.p2align	4, 0x90
.LBB0_27:
	movzbl	(%rsi,%rcx), %eax
	movb	%al, (%rdi,%rcx)
	movzbl	1(%rsi,%rcx), %eax
	movb	%al, 1(%rdi,%rcx)
	movzbl	2(%rsi,%rcx), %eax
	movb	%al, 2(%rdi,%rcx)
	movzbl	3(%rsi,%rcx), %eax
	movb	%al, 3(%rdi,%rcx)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_27
.LBB0_28:
	popq	%rax
	retq
.LBB0_10:
	cmpl	$32, %r9d
	jae	.LBB0_12
	xorl	%ecx, %ecx
	jmp	.LBB0_21
.LBB0_12:
	movl	%r9d, %ecx
	andl	$2147483616, %ecx
	leaq	-32(%rcx), %rax
	movq	%rax, %rdx
	shrq	$5, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$96, %rax
	jae	.LBB0_14
	xorl	%eax, %eax
	jmp	.LBB0_16
.LBB0_14:
	andq	$-4, %rdx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_15:
	movups	(%rsi,%rax), %xmm0
	movups	16(%rsi,%rax), %xmm1
	movups	%xmm0, (%rdi,%rax)
	movups	%xmm1, 16(%rdi,%rax)
	movups	32(%rsi,%rax), %xmm0
	movups	48(%rsi,%rax), %xmm1
	movups	%xmm0, 32(%rdi,%rax)
	movups	%xmm1, 48(%rdi,%rax)
	movups	64(%rsi,%rax), %xmm0
	movups	80(%rsi,%rax), %xmm1
	movups	%xmm0, 64(%rdi,%rax)
	movups	%xmm1, 80(%rdi,%rax)
	movups	96(%rsi,%rax), %xmm0
	movups	112(%rsi,%rax), %xmm1
	movups	%xmm0, 96(%rdi,%rax)
	movups	%xmm1, 112(%rdi,%rax)
	subq	$-128, %rax
	addq	$-4, %rdx
	jne	.LBB0_15
.LBB0_16:
	testq	%r8, %r8
	je	.LBB0_19
	leaq	(%rdi,%rax), %r10
	addq	$16, %r10
	addq	%rsi, %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_18:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	.LBB0_18
.LBB0_19:
	cmpq	%r9, %rcx
	je	.LBB0_28
	testb	$24, %r9b
	je	.LBB0_24
.LBB0_21:
	movq	%rcx, %rax
	movl	%r9d, %ecx
	andl	$2147483640, %ecx
	.p2align	4, 0x90
.LBB0_22:
	movq	(%rsi,%rax), %rdx
	movq	%rdx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_22
	cmpq	%r9, %rcx
	je	.LBB0_28
	jmp	.LBB0_24
.Lfunc_end0:
	.size	mem_move, .Lfunc_end0-mem_move

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
