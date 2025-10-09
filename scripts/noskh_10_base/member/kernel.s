member:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r9d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%esi, %esi
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r9d, %esi
	andl	$-8, %esi
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rsi), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L3
	movq	%r8, %rcx
	andq	$-2, %rcx
	pxor	%xmm4, %xmm4
	xorl	%eax, %eax
	movdqa	, %xmm3 <member+0x54>
	pxor	%xmm5, %xmm5
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rax,4), %xmm6
	movdqu	16(%rdi,%rax,4), %xmm7
	movdqu	32(%rdi,%rax,4), %xmm1
	movdqu	48(%rdi,%rax,4), %xmm2
	pcmpeqd	%xmm0, %xmm6
	pcmpeqd	%xmm0, %xmm7
	pcmpeqd	%xmm0, %xmm1
	por	%xmm6, %xmm1
	packssdw	%xmm1, %xmm1
	pcmpeqd	%xmm0, %xmm2
	por	%xmm7, %xmm2
	packssdw	%xmm2, %xmm2
	packsswb	%xmm1, %xmm1
	movdqa	%xmm1, %xmm6
	pandn	%xmm4, %xmm6
	pand	%xmm3, %xmm1
	por	%xmm6, %xmm1
	packsswb	%xmm2, %xmm2
	movdqa	%xmm2, %xmm4
	pandn	%xmm5, %xmm4
	pand	%xmm3, %xmm2
	por	%xmm4, %xmm2
	addq	$16, %rax
	movdqa	%xmm1, %xmm4
	movdqa	%xmm2, %xmm5
	addq	$-2, %rcx
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L8:
	movdqu	(%rdi,%rax,4), %xmm3
	movdqu	16(%rdi,%rax,4), %xmm4
	pcmpeqd	%xmm0, %xmm3
	packssdw	%xmm3, %xmm3
	packsswb	%xmm3, %xmm3
	pcmpeqd	%xmm0, %xmm4
	packssdw	%xmm4, %xmm4
	packsswb	%xmm4, %xmm4
	movdqa	%xmm3, %xmm0
	pandn	%xmm1, %xmm0
	movdqa	, %xmm1 <member+0x10a>
	pand	%xmm1, %xmm3
	por	%xmm0, %xmm3
	movdqa	%xmm4, %xmm0
	pandn	%xmm2, %xmm0
	pand	%xmm1, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm3, %xmm1
	movdqa	%xmm4, %xmm2
.L5:
	pxor	%xmm0, %xmm0
	pcmpeqb	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm0
	movd	%xmm0, %eax
	testl	%eax, %eax
	setne	%al
	cmpq	%r9, %rsi
	je	 .L6
.L2:
	movl	$1, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	cmpl	%edx, (%rdi,%rsi,4)
	movzbl	%al, %eax
	cmovel	%ecx, %eax
	addq	$1, %rsi
	cmpq	%rsi, %r9
	jne	 .L7
.L6:
	andb	$1, %al
	retq
.L3:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	pxor	%xmm2, %xmm2
	testb	$1, %r8b
	jne	 .L8
	jmp	 .L5