max_elt:
	.cfi_startproc
	movl	$2147483648, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	$2147483648, %eax
	nopw	(%rax,%rax)
.L2:
	movl	%eax, %ecx
	movl	(%rdi), %eax
	movl	4(%rdi), %edx
	cmpl	%eax, %edx
	cmovgl	%edx, %eax
	movl	8(%rdi), %edx
	cmpl	%eax, %edx
	cmovgl	%edx, %eax
	movl	12(%rdi), %edx
	cmpl	%eax, %edx
	cmovgl	%edx, %eax
	movl	16(%rdi), %edx
	cmpl	%eax, %edx
	cmovgl	%edx, %eax
	movl	20(%rdi), %edx
	cmpl	%eax, %edx
	cmovgl	%edx, %eax
	movl	24(%rdi), %edx
	cmpl	%eax, %edx
	cmovgl	%edx, %eax
	movl	28(%rdi), %edx
	cmpl	%eax, %edx
	cmovgl	%edx, %eax
	cmpl	%ecx, %eax
	cmovlel	%ecx, %eax
	movl	%esi, %ecx
	addq	$32, %rdi
	leal	-8(%rcx), %esi
	cmpl	$15, %ecx
	ja	 .L2
	testl	%esi, %esi
	je	 .L0
.L1:
	movl	%esi, %ecx
	cmpl	$8, %esi
	jae	 .L3
	xorl	%edx, %edx
	jmp	 .L4
.L3:
	movl	%ecx, %edx
	andl	$-8, %edx
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rdx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L5
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	nopl	(%rax,%rax)
.L6:
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	movdqu	32(%rdi,%rsi,4), %xmm4
	movdqu	48(%rdi,%rsi,4), %xmm5
	movdqa	%xmm2, %xmm6
	pcmpgtd	%xmm0, %xmm6
	pand	%xmm6, %xmm2
	pandn	%xmm0, %xmm6
	por	%xmm2, %xmm6
	movdqa	%xmm3, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm4
	pandn	%xmm6, %xmm0
	por	%xmm4, %xmm0
	movdqa	%xmm5, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm5
	pandn	%xmm2, %xmm1
	por	%xmm5, %xmm1
	addq	$16, %rsi
	addq	$-2, %rax
	jne	 .L6
	testb	$1, %r8b
	je	 .L7
.L8:
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	movdqa	%xmm2, %xmm4
	pcmpgtd	%xmm0, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm0, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L7:
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm0, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpq	%rcx, %rdx
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movl	(%rdi,%rdx,4), %esi
	cmpl	%eax, %esi
	cmovgl	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	 .L4
.L0:
	retq
.L5:
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	testb	$1, %r8b
	jne	 .L8
	jmp	 .L7