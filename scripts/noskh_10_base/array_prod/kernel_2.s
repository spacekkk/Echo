array_prod:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
	xorl	%r9d, %r9d
	movl	$1, %eax
	cmpl	%esi, %r9d
	jl	 .L2
	jmp	 .L3
.L0:
	movl	$1, %eax
	retq
.L1:
	leal	-8(%rsi), %ecx
	movl	$1, %eax
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L4:
	imull	(%rdi,%rdx,4), %eax
	imull	4(%rdi,%rdx,4), %eax
	imull	8(%rdi,%rdx,4), %eax
	imull	12(%rdi,%rdx,4), %eax
	imull	16(%rdi,%rdx,4), %eax
	imull	20(%rdi,%rdx,4), %eax
	imull	24(%rdi,%rdx,4), %eax
	imull	28(%rdi,%rdx,4), %eax
	addq	$8, %rdx
	cmpq	%rcx, %rdx
	jbe	 .L4
	movl	%esi, %r9d
	andl	$-8, %r9d
	cmpl	%esi, %r9d
	jge	 .L3
.L2:
	movl	%r9d, %ecx
	notl	%r9d
	addl	%esi, %r9d
	cmpl	$7, %r9d
	jb	 .L5
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm1
	movaps	, %xmm0 <array_prod+0x99>
	movss	%xmm1, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r11
	shrq	$3, %r11
	addq	$1, %r11
	movl	%r11d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rax
	jae	 .L6
	movdqa	, %xmm1 <array_prod+0xc1>
	xorl	%edx, %edx
	jmp	 .L7
.L6:
	andq	$-4, %r11
	leaq	(%rdi,%rcx,4), %rax
	addq	$112, %rax
	movdqa	, %xmm1 <array_prod+0xdc>
	xorl	%edx, %edx
	nop
.L8:
	movdqu	-112(%rax,%rdx,4), %xmm3
	movdqu	-96(%rax,%rdx,4), %xmm2
	movdqu	-80(%rax,%rdx,4), %xmm4
	movdqu	-64(%rax,%rdx,4), %xmm5
	pshufd	$245, %xmm3, %xmm6
	pshufd	$245, %xmm0, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm0, %xmm3
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm1, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm7, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm6, %xmm1
	movdqu	-48(%rax,%rdx,4), %xmm4
	movdqu	-32(%rax,%rdx,4), %xmm5
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm5, %xmm2
	movdqu	-16(%rax,%rdx,4), %xmm1
	movdqu	(%rax,%rdx,4), %xmm5
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pshufd	$245, %xmm5, %xmm2
	pmuludq	%xmm4, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	addq	$32, %rdx
	addq	$-4, %r11
	jne	 .L8
.L7:
	movdqa	%xmm0, %xmm2
	movdqa	%xmm1, %xmm3
	testq	%r10, %r10
	je	 .L9
	addq	%rcx, %rdx
	leaq	(%rdi,%rdx,4), %rax
	addq	$16, %rax
	shlq	$5, %r10
	xorl	%edx, %edx
	nopl	(%rax)
.L10:
	movdqu	-16(%rax,%rdx), %xmm2
	movdqu	(%rax,%rdx), %xmm3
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
	addq	$32, %rdx
	movdqa	%xmm2, %xmm0
	movdqa	%xmm3, %xmm1
	cmpq	%rdx, %r10
	jne	 .L10
.L9:
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$170, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm2
	movd	%xmm2, %eax
	cmpq	%r8, %r9
	je	 .L3
	addq	%r8, %rcx
.L5:
	imull	(%rdi,%rcx,4), %eax
	addq	$1, %rcx
	cmpl	%esi, %ecx
	jl	 .L5
.L3:
	retq