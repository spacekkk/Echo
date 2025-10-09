elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	pushq	%rbx
	movdqa	, %xmm0 <elementwise_sum_of_negated_sum_and_max+0x9>
	movdqa	%xmm0, -16(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r9d
	leaq	-5(%r9), %r8
	xorl	%r11d, %r11d
	cmpl	$8, %ecx
	jb	 .L1
	cmpq	$-4, %r8
	jb	 .L1
	movl	%r9d, %r11d
	andl	$-8, %r11d
	leaq	-8(%r11), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L2
	movq	%r10, %rbx
	andq	$-2, %rbx
	movdqa	-16(%rsp), %xmm1
	movdqa	(%rsp), %xmm0
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L3:
	movdqu	(%rdi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	32(%rdi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	48(%rdi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	addq	$16, %rax
	addq	$-2, %rbx
	jne	 .L3
	movdqa	%xmm1, -16(%rsp)
	movdqa	%xmm0, (%rsp)
	testb	$1, %r10b
	je	 .L4
.L12:
	movdqa	-16(%rsp), %xmm0
	movdqa	(%rsp), %xmm1
	movdqu	(%rdi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rdi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqa	%xmm0, -16(%rsp)
	movdqa	%xmm1, (%rsp)
.L4:
	cmpq	%r9, %r11
	je	 .L5
.L1:
	movq	%r11, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L6
	movl	(%rdi,%r11,4), %ebx
	subl	%ebx, -16(%rsp)
	orq	$1, %r11
.L6:
	addq	%r9, %rax
	je	 .L5
	nopl	(%rax)
.L7:
	movl	%r11d, %eax
	andl	$3, %eax
	movl	(%rdi,%r11,4), %ebx
	subl	%ebx, -16(%rsp,%rax,4)
	leal	1(%r11), %eax
	andl	$3, %eax
	movl	4(%rdi,%r11,4), %ebx
	subl	%ebx, -16(%rsp,%rax,4)
	addq	$2, %r11
	cmpq	%r11, %r9
	jne	 .L7
.L5:
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%r11d, %r11d
	cmpl	$8, %ecx
	jb	 .L8
	cmpq	$-4, %r8
	jb	 .L8
	leaq	(%rdx,%r9,4), %rax
	leaq	(%rdi,%r9,4), %rcx
	cmpq	%rdx, %rcx
	seta	%r10b
	leaq	(%rsi,%r9,4), %rcx
	cmpq	%rdi, %rax
	seta	%bl
	cmpq	%rdx, %rcx
	seta	%cl
	cmpq	%rsi, %rax
	seta	%r8b
	xorl	%r11d, %r11d
	testb	%bl, %r10b
	jne	 .L8
	andb	%r8b, %cl
	jne	 .L8
	movl	%r9d, %r11d
	andl	$-8, %r11d
	movdqa	-16(%rsp), %xmm0
	movdqa	(%rsp), %xmm1
	leaq	(,%r9,4), %rcx
	andq	$-32, %rcx
	xorl	%ebx, %ebx
.L9:
	movdqu	(%rdi,%rbx), %xmm2
	movdqu	16(%rdi,%rbx), %xmm3
	movdqu	(%rsi,%rbx), %xmm4
	movdqu	16(%rsi,%rbx), %xmm5
	movdqa	%xmm2, %xmm6
	pcmpgtd	%xmm4, %xmm6
	pand	%xmm6, %xmm2
	pandn	%xmm4, %xmm6
	por	%xmm2, %xmm6
	paddd	%xmm0, %xmm6
	movdqa	%xmm3, %xmm2
	pcmpgtd	%xmm5, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm5, %xmm2
	por	%xmm3, %xmm2
	paddd	%xmm1, %xmm2
	movdqu	%xmm6, (%rdx,%rbx)
	movdqu	%xmm2, 16(%rdx,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %rcx
	jne	 .L9
	cmpq	%r9, %r11
	je	 .L0
.L8:
	movq	%r11, %rcx
	notq	%rcx
	testb	$1, %r9b
	je	 .L10
	movl	(%rdi,%r11,4), %r8d
	movl	(%rsi,%r11,4), %ebx
	cmpl	%ebx, %r8d
	cmovgl	%r8d, %ebx
	addl	-16(%rsp), %ebx
	movl	%ebx, (%rdx,%r11,4)
	orq	$1, %r11
.L10:
	addq	%r9, %rcx
	je	 .L0
	nopl	(%rax,%rax)
.L11:
	movl	%r11d, %ecx
	andl	$3, %ecx
	movl	(%rdi,%r11,4), %ebx
	movl	(%rsi,%r11,4), %eax
	cmpl	%eax, %ebx
	cmovgl	%ebx, %eax
	addl	-16(%rsp,%rcx,4), %eax
	movl	%eax, (%rdx,%r11,4)
	leal	1(%r11), %eax
	andl	$3, %eax
	movl	4(%rdi,%r11,4), %ecx
	movl	4(%rsi,%r11,4), %ebx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	addl	-16(%rsp,%rax,4), %ebx
	movl	%ebx, 4(%rdx,%r11,4)
	addq	$2, %r11
	cmpq	%r11, %r9
	jne	 .L11
.L0:
	popq	%rbx
	retq
.L2:
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	 .L12
	jmp	 .L4