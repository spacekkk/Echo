subtract_of_min_reverse:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	addl	$-1, %ecx
	cmpl	$7, %ecx
	jae	 .L1
.L5:
	movq	%rcx, %r11
	testb	$1, %r11b
	je	 .L2
.L7:
	movq	%r11, %r9
	testq	%r11, %r11
	jne	 .L3
	jmp	 .L0
.L1:
	leaq	(%rdx,%rcx,4), %rbx
	addq	$4, %rbx
	movq	%rcx, %rax
	notq	%rax
	addq	%r8, %rax
	leaq	(%rsi,%rax,4), %r9
	leaq	(%rsi,%r8,4), %rax
	leaq	(%rdi,%rcx,4), %r10
	addq	$4, %r10
	cmpq	%rdx, %rax
	seta	%r11b
	cmpq	%rbx, %r9
	setb	%r9b
	cmpq	%rdx, %r10
	seta	%al
	cmpq	%rdi, %rbx
	seta	%bl
	testb	%r9b, %r11b
	jne	 .L4
	andb	%bl, %al
	jne	 .L5
	leaq	1(%rcx), %r9
	movq	%r9, %r10
	andq	$-8, %r10
	movq	%rcx, %r11
	subq	%r10, %r11
	leaq	(%rsi,%r8,4), %r15
	addq	$-16, %r15
	subq	%r10, %r8
	movq	%r10, %r14
	negq	%r14
	leaq	(%rdi,%rcx,4), %rbx
	addq	$-12, %rbx
	leaq	(%rdx,%rcx,4), %rcx
	addq	$-12, %rcx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movdqu	-16(%r15,%rax,4), %xmm0
	movdqu	(%r15,%rax,4), %xmm1
	pshufd	$27, %xmm1, %xmm1
	pshufd	$27, %xmm0, %xmm0
	movdqu	-16(%rbx,%rax,4), %xmm2
	movdqu	(%rbx,%rax,4), %xmm3
	pshufd	$27, %xmm3, %xmm3
	pshufd	$27, %xmm2, %xmm2
	movdqa	%xmm3, %xmm4
	psubd	%xmm1, %xmm4
	movdqa	%xmm2, %xmm5
	psubd	%xmm0, %xmm5
	pcmpgtd	%xmm3, %xmm1
	pandn	%xmm4, %xmm1
	pcmpgtd	%xmm2, %xmm0
	pandn	%xmm5, %xmm0
	pshufd	$27, %xmm1, %xmm1
	movdqu	%xmm1, (%rcx,%rax,4)
	pshufd	$27, %xmm0, %xmm0
	movdqu	%xmm0, -16(%rcx,%rax,4)
	addq	$-8, %rax
	cmpq	%rax, %r14
	jne	 .L6
	cmpq	%r10, %r9
	je	 .L0
	testb	$1, %r11b
	jne	 .L7
.L2:
	movl	(%rdi,%r11,4), %eax
	xorl	%ecx, %ecx
	subl	-4(%rsi,%r8,4), %eax
	leaq	-1(%r8), %r8
	cmovll	%ecx, %eax
	movl	%eax, (%rdx,%r11,4)
	leaq	-1(%r11), %r9
	testq	%r11, %r11
	je	 .L0
.L3:
	leaq	(%rdx,%r9,4), %rcx
	leaq	(%rdi,%r9,4), %rdx
	notq	%r9
	leaq	(%rsi,%r8,4), %rsi
	addq	$-4, %rsi
	xorl	%edi, %edi
	xorl	%ebx, %ebx
	nop
.L8:
	movl	(%rdx,%rbx,4), %eax
	subl	(%rsi,%rbx,4), %eax
	cmovll	%edi, %eax
	movl	%eax, (%rcx,%rbx,4)
	movl	-4(%rdx,%rbx,4), %eax
	subl	-4(%rsi,%rbx,4), %eax
	cmovll	%edi, %eax
	movl	%eax, -4(%rcx,%rbx,4)
	addq	$-2, %rbx
	cmpq	%rbx, %r9
	jne	 .L8
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.L4:
	movq	%rcx, %r11
	testb	$1, %r11b
	jne	 .L7
	jmp	 .L2