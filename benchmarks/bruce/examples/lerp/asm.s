	.text
	.file	"ref.c"
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2
.LCPI0_0:
	.long	0x3f800000
	.text
	.globl	lerp
	.p2align	4, 0x90
	.type	lerp,@function
lerp:
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r8d
	jle	.LBB0_16
	movss	.LCPI0_0(%rip), %xmm1
	subss	%xmm0, %xmm1
	cmpl	$8, %r8d
	jae	.LBB0_3
	xorl	%ecx, %ecx
.LBB0_12:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r8b
	je	.LBB0_14
	movss	(%rdx,%rcx,4), %xmm2
	mulss	%xmm1, %xmm2
	movss	(%rsi,%rcx,4), %xmm3
	mulss	%xmm0, %xmm3
	addss	%xmm2, %xmm3
	movss	%xmm3, (%rdi,%rcx,4)
	orq	$1, %rcx
.LBB0_14:
	addq	%r8, %rax
	je	.LBB0_16
	.p2align	4, 0x90
.LBB0_15:
	movss	(%rdx,%rcx,4), %xmm2
	mulss	%xmm1, %xmm2
	movss	(%rsi,%rcx,4), %xmm3
	mulss	%xmm0, %xmm3
	addss	%xmm2, %xmm3
	movss	%xmm3, (%rdi,%rcx,4)
	movss	4(%rdx,%rcx,4), %xmm2
	mulss	%xmm1, %xmm2
	movss	4(%rsi,%rcx,4), %xmm3
	mulss	%xmm0, %xmm3
	addss	%xmm2, %xmm3
	movss	%xmm3, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	.LBB0_15
	jmp	.LBB0_16
.LBB0_3:
	leaq	(%rdi,%r8,4), %rcx
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	seta	%r10b
	leaq	(%rdx,%r8,4), %rax
	cmpq	%rsi, %rcx
	seta	%r11b
	cmpq	%rdi, %rax
	seta	%al
	cmpq	%rdx, %rcx
	seta	%r9b
	xorl	%ecx, %ecx
	testb	%r11b, %r10b
	jne	.LBB0_12
	andb	%r9b, %al
	jne	.LBB0_12
	movl	%r8d, %ecx
	andl	$2147483640, %ecx
	movaps	%xmm1, %xmm3
	shufps	$0, %xmm1, %xmm3
	movaps	%xmm0, %xmm2
	shufps	$0, %xmm0, %xmm2
	leaq	-8(%rcx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	.LBB0_6
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_8:
	movups	(%rsi,%rax,4), %xmm4
	movups	16(%rsi,%rax,4), %xmm5
	movups	(%rdx,%rax,4), %xmm6
	movups	16(%rdx,%rax,4), %xmm7
	mulps	%xmm3, %xmm6
	mulps	%xmm3, %xmm7
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	mulps	%xmm2, %xmm5
	addps	%xmm7, %xmm5
	movups	%xmm4, (%rdi,%rax,4)
	movups	%xmm5, 16(%rdi,%rax,4)
	movups	32(%rsi,%rax,4), %xmm4
	movups	48(%rsi,%rax,4), %xmm5
	movups	32(%rdx,%rax,4), %xmm6
	movups	48(%rdx,%rax,4), %xmm7
	mulps	%xmm3, %xmm6
	mulps	%xmm3, %xmm7
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	mulps	%xmm2, %xmm5
	addps	%xmm7, %xmm5
	movups	%xmm4, 32(%rdi,%rax,4)
	movups	%xmm5, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	.LBB0_8
	testb	$1, %r9b
	je	.LBB0_11
.LBB0_10:
	movups	(%rsi,%rax,4), %xmm4
	movups	16(%rsi,%rax,4), %xmm5
	movups	(%rdx,%rax,4), %xmm6
	movups	16(%rdx,%rax,4), %xmm7
	mulps	%xmm3, %xmm6
	mulps	%xmm3, %xmm7
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	mulps	%xmm2, %xmm5
	addps	%xmm7, %xmm5
	movups	%xmm4, (%rdi,%rax,4)
	movups	%xmm5, 16(%rdi,%rax,4)
.LBB0_11:
	cmpq	%r8, %rcx
	jne	.LBB0_12
.LBB0_16:
	retq
.LBB0_6:
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	.LBB0_10
	jmp	.LBB0_11
.Lfunc_end0:
	.size	lerp, .Lfunc_end0-lerp

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
