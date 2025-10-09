elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%rax
	movl	%ecx, %r8d
	movq	%rsp, %r9
	leaq	15(,%r8,4), %rax
	andq	$-16, %rax
	subq	%rax, %r9
	movq	%r9, %rsp
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movl	%r8d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rbx
	movq	%rbx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rbx, %rbx
	je	 .L3
	movq	%r11, %rbx
	andq	$-2, %rbx
	xorl	%r10d, %r10d
	movdqa	, %xmm0 <elementwise_sum_of_negated_sum_and_max+0x62>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%r10,4), %xmm1
	movdqu	16(%rdi,%r10,4), %xmm2
	movdqa	%xmm0, %xmm3
	psubd	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movdqa	%xmm3, (%r9,%r10,4)
	movdqa	%xmm1, 16(%r9,%r10,4)
	movdqu	32(%rdi,%r10,4), %xmm1
	movdqu	48(%rdi,%r10,4), %xmm2
	movdqa	%xmm0, %xmm3
	psubd	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movdqa	%xmm3, 32(%r9,%r10,4)
	movdqa	%xmm1, 48(%r9,%r10,4)
	addq	$16, %r10
	addq	$-2, %rbx
	jne	 .L4
	testb	$1, %r11b
	je	 .L5
.L12:
	movdqu	(%rdi,%r10,4), %xmm0
	movdqu	16(%rdi,%r10,4), %xmm1
	movdqa	, %xmm2 <elementwise_sum_of_negated_sum_and_max+0xeb>
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqa	%xmm3, (%r9,%r10,4)
	movdqa	%xmm2, 16(%r9,%r10,4)
.L5:
	cmpq	%r8, %rax
	je	 .L6
	nopl	(%rax)
.L2:
	movl	$1, %ebx
	subl	(%rdi,%rax,4), %ebx
	movl	%ebx, (%r9,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r8
	jne	 .L2
.L6:
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L7
	xorl	%ecx, %ecx
	jmp	 .L8
.L7:
	leaq	(%rdx,%r8,4), %rcx
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdx, %rax
	seta	%r11b
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rcx
	seta	%bl
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rdi, %rcx
	seta	%r10b
	xorl	%ecx, %ecx
	testb	%bl, %r11b
	jne	 .L8
	andb	%r10b, %al
	jne	 .L8
	movl	%r8d, %ecx
	andl	$-8, %ecx
	leaq	(,%r8,4), %r10
	andq	$-32, %r10
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L9:
	movdqu	(%rsi,%rax), %xmm0
	movdqu	16(%rsi,%rax), %xmm1
	movdqu	(%rdi,%rax), %xmm2
	movdqu	16(%rdi,%rax), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	paddd	(%r9,%rax), %xmm4
	paddd	16(%r9,%rax), %xmm0
	movdqu	%xmm4, (%rdx,%rax)
	movdqu	%xmm0, 16(%rdx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r10
	jne	 .L9
	cmpq	%r8, %rcx
	je	 .L0
.L8:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r8b
	je	 .L10
	movl	(%rsi,%rcx,4), %r10d
	movl	(%rdi,%rcx,4), %ebx
	cmpl	%ebx, %r10d
	cmovgl	%r10d, %ebx
	addl	(%r9,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	orq	$1, %rcx
.L10:
	addq	%r8, %rax
	je	 .L0
	nop
.L11:
	movl	(%rsi,%rcx,4), %eax
	movl	(%rdi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	(%r9,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	movl	4(%rsi,%rcx,4), %eax
	movl	4(%rdi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	4(%r9,%rcx,4), %ebx
	movl	%ebx, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	 .L11
.L0:
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.L3:
	xorl	%r10d, %r10d
	testb	$1, %r11b
	jne	 .L12
	jmp	 .L5