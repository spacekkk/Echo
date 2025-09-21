	.text
	.file	"ref.c"
	.globl	vsub
	.p2align	4, 0x90
	.type	vsub,@function
vsub:
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r8d
	jle	.LBB0_16
	cmpl	$8, %r8d
	jae	.LBB0_3
	xorl	%ecx, %ecx
.LBB0_12:
	movq	%rcx, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %r10
	andq	$3, %r10
	je	.LBB0_14
	.p2align	4, 0x90
.LBB0_13:
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %r10
	jne	.LBB0_13
.LBB0_14:
	cmpq	$3, %r9
	jb	.LBB0_16
	.p2align	4, 0x90
.LBB0_15:
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	subl	4(%rsi,%rcx,4), %eax
	movl	%eax, 4(%rdx,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	subl	8(%rsi,%rcx,4), %eax
	movl	%eax, 8(%rdx,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	subl	12(%rsi,%rcx,4), %eax
	movl	%eax, 12(%rdx,%rcx,4)
	addq	$4, %rcx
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
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
	movdqu	32(%rdi,%rax,4), %xmm0
	movdqu	48(%rdi,%rax,4), %xmm1
	movdqu	32(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	48(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, 32(%rdx,%rax,4)
	movdqu	%xmm1, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	.LBB0_8
	testb	$1, %r9b
	je	.LBB0_11
.LBB0_10:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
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
	.size	vsub, .Lfunc_end0-vsub

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
