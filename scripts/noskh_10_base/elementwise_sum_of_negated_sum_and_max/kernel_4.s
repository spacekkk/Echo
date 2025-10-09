elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	testq	%rcx, %rcx
	je	 .L0
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r14
	pushq	%rbx
	movq	%rsp, %r8
	movq	%rsp, %r10
	leaq	15(,%rcx,4), %rax
	andq	$-16, %rax
	subq	%rax, %r10
	movq	%r10, %rsp
	leaq	-1(%rcx), %rax
	movl	%ecx, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L1
	movl	$1, %eax
	xorl	%r11d, %r11d
	jmp	 .L2
.L0:
	retq
.L1:
	movq	%rcx, %rbx
	andq	$-4, %rbx
	movl	$1, %eax
	xorl	%r11d, %r11d
	nop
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
	cmpq	$2, %rcx
	movl	$1, %r9d
	cmovaeq	%rcx, %r9
	cmpq	$8, %r9
	jae	 .L6
	xorl	%ecx, %ecx
	jmp	 .L7
.L6:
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
	seta	%r11b
	xorl	%ecx, %ecx
	testb	%bl, %r14b
	jne	 .L7
	andb	%r11b, %al
	jne	 .L7
	movq	%r9, %rcx
	andq	$-8, %rcx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L8:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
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
	paddd	(%r10,%rax,4), %xmm4
	paddd	16(%r10,%rax,4), %xmm0
	movdqu	%xmm4, (%rdx,%rax,4)
	movdqu	%xmm0, 16(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	 .L8
	cmpq	%rcx, %r9
	je	 .L9
.L7:
	movq	%rcx, %rax
	orq	$1, %rax
	testb	$1, %r9b
	je	 .L10
	movl	(%rdi,%rcx,4), %r11d
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %r11d
	cmovgl	%r11d, %ebx
	addl	(%r10,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	movq	%rax, %rcx
.L10:
	cmpq	%rax, %r9
	je	 .L9
	nop
.L11:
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
	cmpq	%rcx, %r9
	jne	 .L11
.L9:
	movq	%r8, %rsp
	leaq	-16(%rbp), %rsp
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq