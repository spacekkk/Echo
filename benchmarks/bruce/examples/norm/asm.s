	.text
	.file	"ref.c"
	.globl	norm
	.p2align	4, 0x90
	.type	norm,@function
norm:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_17
	leaq	-1(%r8), %rax
	movl	%r8d, %r9d
	andl	$7, %r9d
	cmpq	$7, %rax
	jae	.LBB0_18
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_18:
	movl	%r8d, %ecx
	andl	$2147483640, %ecx
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_19:
	addss	(%rdi,%rax,4), %xmm0
	addss	4(%rdi,%rax,4), %xmm0
	addss	8(%rdi,%rax,4), %xmm0
	addss	12(%rdi,%rax,4), %xmm0
	addss	16(%rdi,%rax,4), %xmm0
	addss	20(%rdi,%rax,4), %xmm0
	addss	24(%rdi,%rax,4), %xmm0
	addss	28(%rdi,%rax,4), %xmm0
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_19
.LBB0_3:
	testq	%r9, %r9
	je	.LBB0_6
	leaq	(%rdi,%rax,4), %rax
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_5:
	addss	(%rax,%rcx,4), %xmm0
	addq	$1, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_5
.LBB0_6:
	testl	%edx, %edx
	jle	.LBB0_17
	cmpl	$4, %r8d
	jae	.LBB0_10
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_10:
	movl	%r8d, %ecx
	andl	$2147483644, %ecx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%rcx), %rdx
	movq	%rdx, %rax
	shrq	$2, %rax
	addq	$1, %rax
	testq	%rdx, %rdx
	je	.LBB0_11
	movq	%rax, %rdi
	andq	$-2, %rdi
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_13:
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rdx,4)
	divps	%xmm1, %xmm3
	movups	%xmm3, 16(%rsi,%rdx,4)
	addq	$8, %rdx
	addq	$-2, %rdi
	jne	.LBB0_13
	testb	$1, %al
	je	.LBB0_16
.LBB0_15:
	movups	(%rsi,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rdx,4)
.LBB0_16:
	cmpq	%r8, %rcx
	je	.LBB0_17
	.p2align	4, 0x90
.LBB0_9:
	movss	(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	.LBB0_9
.LBB0_17:
	retq
.LBB0_11:
	xorl	%edx, %edx
	testb	$1, %al
	jne	.LBB0_15
	jmp	.LBB0_16
.Lfunc_end0:
	.size	norm, .Lfunc_end0-norm

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
