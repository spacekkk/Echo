eq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r10d
	xorl	%r8d, %r8d
	cmpl	$8, %edx
	jae	 .L1
	movb	$1, %al
	xorl	%edx, %edx
	jmp	 .L2
.L0:
	movb	$1, %al
	retq
.L1:
	movl	%r10d, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L3
	movq	%r9, %rcx
	andq	$-2, %rcx
	movdqa	, %xmm0 <eq+0x48>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	nop
.L4:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	32(%rdi,%rax,4), %xmm4
	movdqu	48(%rdi,%rax,4), %xmm5
	movdqu	(%rsi,%rax,4), %xmm6
	pcmpeqd	%xmm2, %xmm6
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm3, %xmm2
	movdqu	32(%rsi,%rax,4), %xmm3
	pcmpeqd	%xmm4, %xmm3
	pand	%xmm6, %xmm3
	packssdw	%xmm3, %xmm3
	movdqu	48(%rsi,%rax,4), %xmm4
	pcmpeqd	%xmm5, %xmm4
	pand	%xmm2, %xmm4
	packssdw	%xmm4, %xmm4
	packsswb	%xmm3, %xmm3
	pand	%xmm3, %xmm0
	packsswb	%xmm4, %xmm4
	pand	%xmm4, %xmm1
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L4
	testb	$1, %r9b
	je	 .L5
.L7:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	pcmpeqd	%xmm2, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm3, %xmm2
	packssdw	%xmm4, %xmm4
	packsswb	%xmm4, %xmm4
	pand	%xmm4, %xmm0
	packssdw	%xmm2, %xmm2
	packsswb	%xmm2, %xmm2
	pand	%xmm2, %xmm1
.L5:
	movdqa	, %xmm2 <eq+0xfc>
	pcmpeqb	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpl	$16843009, %eax
	sete	%al
	cmpq	%r10, %rdx
	je	 .L6
	nopl	(%rax)
.L2:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	(%rsi,%rdx,4), %ecx
	movzbl	%al, %eax
	cmovnel	%r8d, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r10
	jne	 .L2
.L6:
	andb	$1, %al
	retq
.L3:
	movdqa	, %xmm0 <eq+0x141>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r9b
	jne	 .L7
	jmp	 .L5