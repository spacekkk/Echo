	.text
	.file	"ref.c"
	.globl	vcopy
	.p2align	4, 0x90
	.type	vcopy,@function
vcopy:
	xorl	%r9d, %r9d
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	jle	.LBB0_18
	cmpl	$8, %r9d
	jb	.LBB0_2
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	.LBB0_6
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	.LBB0_6
.LBB0_2:
	xorl	%ecx, %ecx
.LBB0_14:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	.LBB0_16
	.p2align	4, 0x90
.LBB0_15:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	.LBB0_15
.LBB0_16:
	cmpq	$3, %r8
	jb	.LBB0_18
	.p2align	4, 0x90
.LBB0_17:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	%eax, 4(%rsi,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	movl	%eax, 8(%rsi,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	movl	%eax, 12(%rsi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_17
	jmp	.LBB0_18
.LBB0_6:
	movl	%r9d, %ecx
	andl	$2147483640, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	.LBB0_8
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_8:
	andq	$-4, %rdx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_9:
	movups	(%rdi,%rax,4), %xmm0
	movups	16(%rdi,%rax,4), %xmm1
	movups	%xmm0, (%rsi,%rax,4)
	movups	%xmm1, 16(%rsi,%rax,4)
	movups	32(%rdi,%rax,4), %xmm0
	movups	48(%rdi,%rax,4), %xmm1
	movups	%xmm0, 32(%rsi,%rax,4)
	movups	%xmm1, 48(%rsi,%rax,4)
	movups	64(%rdi,%rax,4), %xmm0
	movups	80(%rdi,%rax,4), %xmm1
	movups	%xmm0, 64(%rsi,%rax,4)
	movups	%xmm1, 80(%rsi,%rax,4)
	movups	96(%rdi,%rax,4), %xmm0
	movups	112(%rdi,%rax,4), %xmm1
	movups	%xmm0, 96(%rsi,%rax,4)
	movups	%xmm1, 112(%rsi,%rax,4)
	addq	$32, %rax
	addq	$-4, %rdx
	jne	.LBB0_9
.LBB0_10:
	testq	%r8, %r8
	je	.LBB0_13
	leaq	(%rsi,%rax,4), %r10
	addq	$16, %r10
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_12:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	.LBB0_12
.LBB0_13:
	cmpq	%r9, %rcx
	jne	.LBB0_14
.LBB0_18:
	retq
.Lfunc_end0:
	.size	vcopy, .Lfunc_end0-vcopy

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
