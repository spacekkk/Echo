triangle_sum:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	xorl	%eax, %eax
	cmpl	$2, %edi
	jb	 .L0
	movl	%edi, %ecx
	andl	$-8, %ecx
	addl	$-1, %ecx
	cmpl	$9, %edi
	cmovbl	%eax, %ecx
	testl	%ecx, %ecx
	jle	 .L1
	movl	%ecx, %r8d
	movl	$8, %edx
	xorl	%r15d, %r15d
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	leaq	-8(%rdx), %rcx
	leaq	-7(%rdx), %r11
	leaq	-6(%rdx), %r9
	leaq	-5(%rdx), %r10
	leaq	-4(%rdx), %r14
	leaq	-3(%rdx), %rbx
	leaq	-2(%rdx), %rsi
	leaq	-1(%rdx), %rax
	imulq	%r11, %rcx
	shrq	%rcx
	addq	%r15, %rcx
	imulq	%r9, %r11
	shrq	%r11
	imulq	%r10, %r9
	shrq	%r9
	imulq	%r14, %r10
	shrq	%r10
	imulq	%rbx, %r14
	shrq	%r14
	imulq	%rsi, %rbx
	shrq	%rbx
	imulq	%rax, %rsi
	shrq	%rsi
	imulq	%rdx, %rax
	shrq	%rax
	addq	%rcx, %rax
	addq	%rsi, %rax
	addq	%rbx, %rax
	addq	%r14, %rax
	addq	%r11, %rax
	addq	%r10, %rax
	addq	%r9, %rax
	leaq	8(%rdx), %rcx
	movq	%rax, %r15
	cmpq	%r8, %rdx
	movq	%rcx, %rdx
	jb	 .L2
.L1:
	cmpl	$9, %edi
	jae	 .L0
	addl	$-1, %edi
	cmpl	$2, %edi
	movl	$1, %r9d
	cmovael	%edi, %r9d
	movabsq	$8589934590, %r8
	leaq	1(%r8), %rsi
	leaq	2(%r8), %rbx
	xorl	%r11d, %r11d
	movdqa	, %xmm8 <triangle_sum+0xf6>
	movdqa	, %xmm10 <triangle_sum+0xff>
	movdqa	, %xmm9 <triangle_sum+0x108>
	movq	%r8, %r10
	xorl	%edi, %edi
	jmp	 .L3
	nop
.L4:
	movq	%rdx, %rdi
.L7:
	addq	$1, %rsi
	addq	%rcx, %rax
	addq	$1, %rbx
	addq	$1, %r11
	addq	$1, %r10
	cmpl	%ebx, %r9d
	je	 .L0
.L3:
	leaq	1(%rdi), %rcx
	imulq	%rdi, %rcx
	shrq	%rcx
	addq	%rax, %rcx
	leaq	2(%rdi), %rdx
	cmpq	%rsi, %rdx
	ja	 .L4
	leaq	(%r11,%r8), %r15
	subq	%rdi, %r15
	cmpq	$4, %r15
	jb	 .L5
	movq	%r15, %r14
	andq	$-4, %r14
	movq	%rdx, %xmm3
	addq	%r14, %rdx
	pshufd	$68, %xmm3, %xmm1
	paddq	%xmm8, %xmm1
	movq	%rax, %xmm4
	movq	%rcx, %xmm5
	pshufd	$68, %xmm5, %xmm6
	movq	%r10, %rax
	subq	%rdi, %rax
	andq	$-4, %rax
	pxor	%xmm5, %xmm5
	nopl	(%rax)
.L6:
	movdqa	%xmm1, %xmm2
	paddq	%xmm10, %xmm2
	paddq	%xmm6, %xmm4
	paddq	%xmm6, %xmm5
	movdqa	%xmm1, %xmm3
	psrlq	$32, %xmm3
	pmuludq	%xmm1, %xmm3
	paddq	%xmm3, %xmm3
	psllq	$32, %xmm3
	movdqa	%xmm1, %xmm0
	pmuludq	%xmm1, %xmm0
	paddq	%xmm3, %xmm0
	movdqa	%xmm2, %xmm3
	psrlq	$32, %xmm3
	pmuludq	%xmm2, %xmm3
	paddq	%xmm3, %xmm3
	psllq	$32, %xmm3
	movdqa	%xmm2, %xmm7
	pmuludq	%xmm2, %xmm7
	paddq	%xmm3, %xmm7
	psubq	%xmm1, %xmm0
	psubq	%xmm2, %xmm7
	psrlq	$1, %xmm0
	psrlq	$1, %xmm7
	paddq	%xmm10, %xmm4
	paddq	%xmm0, %xmm4
	paddq	%xmm10, %xmm5
	paddq	%xmm7, %xmm5
	paddq	%xmm9, %xmm1
	addq	$-4, %rax
	jne	 .L6
	paddq	%xmm4, %xmm5
	pshufd	$238, %xmm5, %xmm0
	paddq	%xmm5, %xmm0
	movq	%xmm0, %rax
	movq	%rbx, %rdi
	cmpq	%r14, %r15
	je	 .L7
nopw	%cs:(%rax,%rax)
.L5:
	addq	%rcx, %rax
	movq	%rdx, %rdi
	imulq	%rdx, %rdi
	subq	%rdx, %rdi
	shrq	%rdi
	addq	%rdi, %rax
	addq	$2, %rax
	leaq	1(%rdx), %rdi
	cmpq	%rsi, %rdx
	movq	%rdi, %rdx
	jb	 .L5
	movq	%rbx, %rdi
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq