	.text
	.file	"ref.c"
	.globl	vmul
	.p2align	4, 0x90
	.type	vmul,@function
vmul:
	pushq	%rbx
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r8d
	jle	.LBB0_16
	cmpl	$8, %r8d
	jae	.LBB0_3
	xorl	%ebx, %ebx
.LBB0_12:
	movq	%rbx, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %rax
	andq	$3, %rax
	je	.LBB0_14
	.p2align	4, 0x90
.LBB0_13:
	movl	(%rsi,%rbx,4), %ecx
	imull	(%rdi,%rbx,4), %ecx
	movl	%ecx, (%rdx,%rbx,4)
	addq	$1, %rbx
	addq	$-1, %rax
	jne	.LBB0_13
.LBB0_14:
	cmpq	$3, %r9
	jb	.LBB0_16
	.p2align	4, 0x90
.LBB0_15:
	movl	(%rsi,%rbx,4), %eax
	imull	(%rdi,%rbx,4), %eax
	movl	%eax, (%rdx,%rbx,4)
	movl	4(%rsi,%rbx,4), %eax
	imull	4(%rdi,%rbx,4), %eax
	movl	%eax, 4(%rdx,%rbx,4)
	movl	8(%rsi,%rbx,4), %eax
	imull	8(%rdi,%rbx,4), %eax
	movl	%eax, 8(%rdx,%rbx,4)
	movl	12(%rsi,%rbx,4), %eax
	imull	12(%rdi,%rbx,4), %eax
	movl	%eax, 12(%rdx,%rbx,4)
	addq	$4, %rbx
	cmpq	%rbx, %r8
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
	xorl	%ebx, %ebx
	testb	%r11b, %r10b
	jne	.LBB0_12
	andb	%r9b, %al
	jne	.LBB0_12
	movl	%r8d, %ebx
	andl	$2147483640, %ebx
	leaq	-8(%rbx), %rax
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
	movdqu	16(%rsi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, (%rdx,%rax,4)
	movdqu	%xmm3, 16(%rdx,%rax,4)
	movdqu	32(%rdi,%rax,4), %xmm0
	movdqu	48(%rdi,%rax,4), %xmm1
	movdqu	32(%rsi,%rax,4), %xmm2
	movdqu	48(%rsi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, 32(%rdx,%rax,4)
	movdqu	%xmm3, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	.LBB0_8
	testb	$1, %r9b
	je	.LBB0_11
.LBB0_10:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, (%rdx,%rax,4)
	movdqu	%xmm3, 16(%rdx,%rax,4)
.LBB0_11:
	cmpq	%r8, %rbx
	jne	.LBB0_12
.LBB0_16:
	popq	%rbx
	retq
.LBB0_6:
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	.LBB0_10
	jmp	.LBB0_11
.Lfunc_end0:
	.size	vmul, .Lfunc_end0-vmul

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
