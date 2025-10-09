count_odds:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	$0, %r10d
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %eax
	movl	%eax, %r8d
	shrl	$3, %r8d
	addl	$1, %r8d
	cmpl	$8, %eax
	jae	 .L2
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%edx, %edx
	movdqa	, %xmm0 <count_odds+0x46>
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	movdqu	32(%rdi,%rdx,4), %xmm3
	movdqu	48(%rdi,%rdx,4), %xmm4
	pand	%xmm0, %xmm2
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$85, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	movd	%xmm1, %ecx
	addl	%eax, %ecx
	pand	%xmm0, %xmm4
	pand	%xmm0, %xmm3
	paddd	%xmm4, %xmm3
	pshufd	$238, %xmm3, %xmm1
	paddd	%xmm3, %xmm1
	pshufd	$85, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	movd	%xmm2, %eax
	addl	%ecx, %eax
	addq	$16, %rdx
	addq	$-2, %r9
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L5
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	movdqa	, %xmm2 <count_odds+0xd2>
	pand	%xmm2, %xmm1
	pand	%xmm2, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %ecx
	addl	%ecx, %eax
.L5:
	movl	%esi, %r10d
	andl	$-8, %r10d
.L1:
	cmpl	%esi, %r10d
	jge	 .L0
	movl	%r10d, %ecx
	notl	%r10d
	addl	%esi, %r10d
	cmpl	$7, %r10d
	jb	 .L6
	addq	$1, %r10
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L7
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %r11
	addq	$48, %r11
	pxor	%xmm3, %xmm3
	xorl	%eax, %eax
	movdqa	, %xmm2 <count_odds+0x15d>
	movdqa	%xmm0, %xmm4
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L8:
	movdqu	-48(%r11,%rax,4), %xmm5
	movdqu	-32(%r11,%rax,4), %xmm6
	movdqu	-16(%r11,%rax,4), %xmm0
	movdqu	(%r11,%rax,4), %xmm1
	pand	%xmm2, %xmm5
	paddd	%xmm4, %xmm5
	pand	%xmm2, %xmm6
	paddd	%xmm3, %xmm6
	pand	%xmm2, %xmm0
	paddd	%xmm5, %xmm0
	pand	%xmm2, %xmm1
	paddd	%xmm6, %xmm1
	addq	$16, %rax
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm3
	addq	$-2, %rdx
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L10:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	, %xmm4 <count_odds+0x1d9>
	pand	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pand	%xmm4, %xmm3
	paddd	%xmm3, %xmm1
.L9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax,%rax)
.L6:
	movl	(%rdi,%rcx,4), %edx
	andl	$1, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpl	%esi, %ecx
	jl	 .L6
.L0:
	retq
.L7:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L9