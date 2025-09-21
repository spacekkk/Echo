	.text
	.file	"ref.c"
	.globl	w_vec
	.p2align	4, 0x90
	.type	w_vec,@function
w_vec:
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r8d
	jle	.LBB0_16
	cmpl	$8, %r8d
	jae	.LBB0_3
	xorl	%ecx, %ecx
.LBB0_12:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r8b
	je	.LBB0_14
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rcx,4), %xmm1
	movss	%xmm1, (%rdx,%rcx,4)
	orq	$1, %rcx
.LBB0_14:
	addq	%r8, %rax
	je	.LBB0_16
	.p2align	4, 0x90
.LBB0_15:
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rcx,4), %xmm1
	movss	%xmm1, (%rdx,%rcx,4)
	movss	4(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi,%rcx,4), %xmm1
	movss	%xmm1, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	.LBB0_15
	jmp	.LBB0_16
.LBB0_3:
	leaq	(%rdx,%r8,4), %rcx
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rdx, %rax
	seta	%r10b
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rcx
	seta	%r11b
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rsi, %rcx
	seta	%r9b
	xorl	%ecx, %ecx
	testb	%r11b, %r10b
	jne	.LBB0_12
	andb	%r9b, %al
	jne	.LBB0_12
	movl	%r8d, %ecx
	andl	$2147483640, %ecx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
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
	movups	(%rdi,%rax,4), %xmm2
	movups	16(%rdi,%rax,4), %xmm3
	movups	(%rsi,%rax,4), %xmm4
	movups	16(%rsi,%rax,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdx,%rax,4)
	movups	%xmm3, 16(%rdx,%rax,4)
	movups	32(%rdi,%rax,4), %xmm2
	movups	48(%rdi,%rax,4), %xmm3
	movups	32(%rsi,%rax,4), %xmm4
	movups	48(%rsi,%rax,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, 32(%rdx,%rax,4)
	movups	%xmm3, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	.LBB0_8
	testb	$1, %r9b
	je	.LBB0_11
.LBB0_10:
	movups	(%rdi,%rax,4), %xmm2
	movups	16(%rdi,%rax,4), %xmm3
	movups	(%rsi,%rax,4), %xmm4
	movups	16(%rsi,%rax,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdx,%rax,4)
	movups	%xmm3, 16(%rdx,%rax,4)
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
	.size	w_vec, .Lfunc_end0-w_vec

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
