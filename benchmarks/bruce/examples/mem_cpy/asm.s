	.text
	.file	"ref.c"
	.globl	mem_cpy
	.p2align	4, 0x90
	.type	mem_cpy,@function
mem_cpy:
	xorl	%r9d, %r9d
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	jle	.LBB0_24
	cmpl	$8, %r9d
	jb	.LBB0_2
	leaq	(%rsi,%r9), %rax
	cmpq	%rdi, %rax
	jbe	.LBB0_6
	leaq	(%rdi,%r9), %rax
	cmpq	%rsi, %rax
	jbe	.LBB0_6
.LBB0_2:
	xorl	%ecx, %ecx
.LBB0_20:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	.LBB0_22
	.p2align	4, 0x90
.LBB0_21:
	movzbl	(%rsi,%rcx), %eax
	movb	%al, (%rdi,%rcx)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	.LBB0_21
.LBB0_22:
	cmpq	$3, %r8
	jb	.LBB0_24
	.p2align	4, 0x90
.LBB0_23:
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
	jne	.LBB0_23
.LBB0_24:
	retq
.LBB0_6:
	cmpl	$32, %r9d
	jae	.LBB0_8
	xorl	%ecx, %ecx
	jmp	.LBB0_17
.LBB0_8:
	movl	%r9d, %ecx
	andl	$2147483616, %ecx
	leaq	-32(%rcx), %rax
	movq	%rax, %rdx
	shrq	$5, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$96, %rax
	jae	.LBB0_10
	xorl	%eax, %eax
	jmp	.LBB0_12
.LBB0_10:
	andq	$-4, %rdx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_11:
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
	jne	.LBB0_11
.LBB0_12:
	testq	%r8, %r8
	je	.LBB0_15
	leaq	(%rdi,%rax), %r10
	addq	$16, %r10
	addq	%rsi, %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_14:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	.LBB0_14
.LBB0_15:
	cmpq	%r9, %rcx
	je	.LBB0_24
	testb	$24, %r9b
	je	.LBB0_20
.LBB0_17:
	movq	%rcx, %rax
	movl	%r9d, %ecx
	andl	$2147483640, %ecx
	.p2align	4, 0x90
.LBB0_18:
	movq	(%rsi,%rax), %rdx
	movq	%rdx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_18
	cmpq	%r9, %rcx
	je	.LBB0_24
	jmp	.LBB0_20
.Lfunc_end0:
	.size	mem_cpy, .Lfunc_end0-mem_cpy

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
