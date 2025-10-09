noteq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jae	 .L1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r9d, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L3
	movq	%r8, %rcx
	andq	$-2, %rcx
	pxor	%xmm3, %xmm3
	xorl	%eax, %eax
	movdqa	, %xmm8 <noteq+0x4c>
	pxor	%xmm4, %xmm4
.L4:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	32(%rdi,%rax,4), %xmm5
	movdqu	48(%rdi,%rax,4), %xmm6
	movdqu	(%rsi,%rax,4), %xmm7
	pcmpeqd	%xmm0, %xmm7
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm1, %xmm2
	movdqu	32(%rsi,%rax,4), %xmm0
	pcmpeqd	%xmm5, %xmm0
	por	%xmm7, %xmm0
	packssdw	%xmm0, %xmm0
	movdqu	48(%rsi,%rax,4), %xmm1
	pcmpeqd	%xmm6, %xmm1
	por	%xmm2, %xmm1
	packssdw	%xmm1, %xmm1
	packsswb	%xmm0, %xmm0
	movdqa	%xmm0, %xmm2
	pandn	%xmm3, %xmm2
	pand	%xmm8, %xmm0
	por	%xmm2, %xmm0
	packsswb	%xmm1, %xmm1
	movdqa	%xmm1, %xmm2
	pandn	%xmm4, %xmm2
	pand	%xmm8, %xmm1
	por	%xmm2, %xmm1
	addq	$16, %rax
	movdqa	%xmm0, %xmm3
	movdqa	%xmm1, %xmm4
	addq	$-2, %rcx
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L8:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	pcmpeqd	%xmm2, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm3, %xmm2
	packssdw	%xmm4, %xmm4
	packsswb	%xmm4, %xmm4
	packssdw	%xmm2, %xmm2
	packsswb	%xmm2, %xmm2
	movdqa	%xmm4, %xmm3
	pandn	%xmm0, %xmm3
	movdqa	, %xmm0 <noteq+0x122>
	pand	%xmm0, %xmm4
	por	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pandn	%xmm1, %xmm3
	pand	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L5:
	pxor	%xmm2, %xmm2
	pcmpeqb	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	testl	%eax, %eax
	setne	%al
	cmpq	%r9, %rdx
	je	 .L6
.L2:
	movl	$1, %r8d
	nopw	(%rax,%rax)
.L7:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	(%rsi,%rdx,4), %ecx
	movzbl	%al, %eax
	cmovel	%r8d, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r9
	jne	 .L7
.L6:
	andb	$1, %al
	retq
.L3:
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	testb	$1, %r8b
	jne	 .L8
	jmp	 .L5