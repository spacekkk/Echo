voffset:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L2
	leaq	(%rdi,%rax,4), %rax
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	movdqu	(%rdi), %xmm1
	movdqu	16(%rdi), %xmm2
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi)
	paddd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi)
	addq	$32, %rdi
	cmpq	%rax, %rdi
	jb	 .L3
.L2:
	testl	%esi, %esi
	jle	 .L0
.L1:
	movl	%esi, %r9d
	cmpl	$8, %esi
	jae	 .L4
	xorl	%ecx, %ecx
	jmp	 .L5
.L4:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L6
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L7:
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	movdqu	32(%rdi,%rsi,4), %xmm3
	movdqu	48(%rdi,%rsi,4), %xmm4
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
	paddd	%xmm0, %xmm3
	paddd	%xmm0, %xmm4
	movdqu	%xmm3, 32(%rdi,%rsi,4)
	movdqu	%xmm4, 48(%rdi,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rax
	jne	 .L7
	testb	$1, %r8b
	je	 .L8
.L9:
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L8:
	cmpq	%r9, %rcx
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	addl	%edx, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r9
	jne	 .L5
.L0:
	retq
.L6:
	xorl	%esi, %esi
	testb	$1, %r8b
	jne	 .L9
	jmp	 .L8