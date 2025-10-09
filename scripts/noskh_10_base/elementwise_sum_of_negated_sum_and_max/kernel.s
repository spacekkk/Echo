elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r14
	pushq	%rbx
	movl	%ecx, %r8d
	movq	%rsp, %r10
	leaq	15(,%r8,4), %rax
	andq	$-16, %rax
	subq	%rax, %r10
	movq	%r10, %rsp
	testl	%ecx, %ecx
	jle	 .L0
	leaq	-1(%r8), %rax
	movl	%r8d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L1
	movl	$1, %eax
	xorl	%r11d, %r11d
	jmp	 .L2
.L1:
	movl	%r8d, %ebx
	andl	$-4, %ebx
	movl	$1, %eax
	xorl	%r11d, %r11d
.L3:
	subl	(%rdi,%r11,4), %eax
	movl	%eax, (%r10,%r11,4)
	subl	4(%rdi,%r11,4), %eax
	movl	%eax, 4(%r10,%r11,4)
	subl	8(%rdi,%r11,4), %eax
	movl	%eax, 8(%r10,%r11,4)
	subl	12(%rdi,%r11,4), %eax
	movl	%eax, 12(%r10,%r11,4)
	addq	$4, %r11
	cmpq	%r11, %rbx
	jne	 .L3
.L2:
	testq	%r9, %r9
	je	 .L4
	leaq	(%r10,%r11,4), %r14
	leaq	(%rdi,%r11,4), %r11
	xorl	%ebx, %ebx
	nop
.L5:
	subl	(%r11,%rbx,4), %eax
	movl	%eax, (%r14,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r9
	jne	 .L5
.L4:
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L6
	xorl	%ecx, %ecx
	jmp	 .L7
.L6:
	leaq	(%rdx,%r8,4), %rcx
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rdx, %rax
	seta	%r11b
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rcx
	seta	%bl
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rsi, %rcx
	seta	%r9b
	xorl	%ecx, %ecx
	testb	%bl, %r11b
	jne	 .L7
	andb	%r9b, %al
	jne	 .L7
	movl	%r8d, %ecx
	andl	$-8, %ecx
	leaq	(,%r8,4), %r9
	andq	$-32, %r9
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L8:
	movdqu	(%rdi,%rax), %xmm0
	movdqu	16(%rdi,%rax), %xmm1
	movdqu	(%rsi,%rax), %xmm2
	movdqu	16(%rsi,%rax), %xmm3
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
	paddd	(%r10,%rax), %xmm4
	paddd	16(%r10,%rax), %xmm0
	movdqu	%xmm4, (%rdx,%rax)
	movdqu	%xmm0, 16(%rdx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r9
	jne	 .L8
	cmpq	%r8, %rcx
	je	 .L0
.L7:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r8b
	je	 .L9
	movl	(%rdi,%rcx,4), %r9d
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %r9d
	cmovgl	%r9d, %ebx
	addl	(%r10,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	orq	$1, %rcx
.L9:
	addq	%r8, %rax
	je	 .L0
	nop
.L10:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	(%r10,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	4(%r10,%rcx,4), %ebx
	movl	%ebx, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	 .L10
.L0:
	leaq	-16(%rbp), %rsp
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq