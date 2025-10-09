subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jae	 .L1
	xorl	%r10d, %r10d
	movq	%rcx, %r8
	jmp	 .L2
.L1:
	leaq	(%rdx,%rcx,4), %r8
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%rdx, %rax
	seta	%bpl
	leaq	(%rdi,%rcx,4), %rax
	cmpq	%rsi, %r8
	seta	%bl
	cmpq	%rdx, %rax
	seta	%r11b
	cmpq	%rdi, %r8
	seta	%r9b
	xorl	%r10d, %r10d
	movq	%rcx, %r8
	testb	%bl, %bpl
	jne	 .L2
	andb	%r9b, %r11b
	jne	 .L2
	movq	%rcx, %r10
	andq	$-8, %r10
	movl	%ecx, %r8d
	andl	$7, %r8d
	leaq	(%rsi,%rcx,4), %r9
	addq	$-16, %r9
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movdqu	-16(%r9), %xmm0
	movdqu	(%r9), %xmm1
	pshufd	$27, %xmm1, %xmm1
	pshufd	$27, %xmm0, %xmm0
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	%xmm2, %xmm4
	pcmpgtd	%xmm1, %xmm4
	movdqa	%xmm3, %xmm5
	pcmpgtd	%xmm0, %xmm5
	psubd	%xmm1, %xmm2
	pand	%xmm4, %xmm2
	psubd	%xmm0, %xmm3
	pand	%xmm5, %xmm3
	movdqu	%xmm2, (%rdx,%rax,4)
	movdqu	%xmm3, 16(%rdx,%rax,4)
	addq	$8, %rax
	addq	$-32, %r9
	cmpq	%rax, %r10
	jne	 .L3
	cmpq	%rcx, %r10
	je	 .L0
.L2:
	movq	%r10, %rax
	notq	%rax
	testb	$1, %cl
	je	 .L4
	movl	(%rdi,%r10,4), %ebp
	xorl	%ebx, %ebx
	subl	-4(%rsi,%r8,4), %ebp
	leaq	-1(%r8), %r8
	cmovlel	%ebx, %ebp
	movl	%ebp, (%rdx,%r10,4)
	orq	$1, %r10
.L4:
	addq	%rcx, %rax
	je	 .L0
	leaq	(%rsi,%r8,4), %rax
	addq	$-4, %rax
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	movl	(%rdi,%r10,4), %ebp
	subl	(%rax), %ebp
	cmovlel	%esi, %ebp
	movl	%ebp, (%rdx,%r10,4)
	movl	4(%rdi,%r10,4), %ebp
	subl	-4(%rax), %ebp
	cmovlel	%esi, %ebp
	movl	%ebp, 4(%rdx,%r10,4)
	addq	$2, %r10
	addq	$-8, %rax
	cmpq	%r10, %rcx
	jne	 .L5
.L0:
	popq	%rbx
	popq	%rbp
	retq