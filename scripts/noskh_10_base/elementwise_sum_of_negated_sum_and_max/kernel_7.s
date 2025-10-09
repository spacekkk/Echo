elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rsp, %r8
	movl	%ecx, %r9d
	movq	%rsp, %r11
	leaq	15(,%r9,4), %rax
	andq	$-16, %rax
	subq	%rax, %r11
	movq	%r11, %rsp
	leaq	-1(%r9), %rax
	movl	%r9d, %r10d
	andl	$3, %r10d
	cmpq	$3, %rax
	jae	 .L1
	movl	$1, %eax
	xorl	%ebx, %ebx
	jmp	 .L2
.L0:
	retq
.L1:
	movl	%r9d, %r14d
	andl	$-4, %r14d
	movl	$1, %eax
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	subl	(%rdi,%rbx,4), %eax
	movl	%eax, (%r11,%rbx,4)
	subl	4(%rdi,%rbx,4), %eax
	movl	%eax, 4(%r11,%rbx,4)
	subl	8(%rdi,%rbx,4), %eax
	movl	%eax, 8(%r11,%rbx,4)
	subl	12(%rdi,%rbx,4), %eax
	movl	%eax, 12(%r11,%rbx,4)
	addq	$4, %rbx
	cmpq	%rbx, %r14
	jne	 .L3
.L2:
	testq	%r10, %r10
	je	 .L4
	leaq	(%r11,%rbx,4), %r14
	leaq	(%rdi,%rbx,4), %r15
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L5:
	subl	(%r15,%rbx,4), %eax
	movl	%eax, (%r14,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r10
	jne	 .L5
.L4:
	testl	%ecx, %ecx
	jle	 .L6
	cmpl	$8, %ecx
	jae	 .L7
	xorl	%ecx, %ecx
	jmp	 .L8
.L7:
	leaq	(%rdx,%r9,4), %rcx
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rdx, %rax
	seta	%r14b
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rcx
	seta	%bl
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rsi, %rcx
	seta	%r10b
	xorl	%ecx, %ecx
	testb	%bl, %r14b
	jne	 .L8
	andb	%r10b, %al
	jne	 .L8
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	(,%r9,4), %rax
	andq	$-32, %rax
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	movdqu	(%rdi,%rbx), %xmm0
	movdqu	16(%rdi,%rbx), %xmm1
	movdqu	(%rsi,%rbx), %xmm2
	movdqu	16(%rsi,%rbx), %xmm3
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
	paddd	(%r11,%rbx), %xmm4
	paddd	16(%r11,%rbx), %xmm0
	movdqu	%xmm4, (%rdx,%rbx)
	movdqu	%xmm0, 16(%rdx,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %rax
	jne	 .L9
	cmpq	%r9, %rcx
	je	 .L6
.L8:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L10
	movl	(%rdi,%rcx,4), %r10d
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %r10d
	cmovgl	%r10d, %ebx
	addl	(%r11,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	orq	$1, %rcx
.L10:
	addq	%r9, %rax
	je	 .L6
	nop
.L11:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	(%r11,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	4(%r11,%rcx,4), %ebx
	movl	%ebx, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L11
.L6:
	movq	%r8, %rsp
	leaq	-24(%rbp), %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq