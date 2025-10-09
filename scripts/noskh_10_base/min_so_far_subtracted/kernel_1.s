min_so_far_subtracted:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	leaq	52(%rdi), %r15
	leaq	-9(%rcx), %r8
	xorl	%r9d, %r9d
	jmp	 .L1
	nopl	(%rax)
.L2:
	movl	(%rsi,%r10,4), %ebx
	subl	%eax, %ebx
	movl	%ebx, (%rdx,%r10,4)
	addq	$4, %r15
	addq	$-1, %r8
	cmpq	%rcx, %r9
	je	 .L0
.L1:
	movq	%r9, %r10
	movl	(%rdi,%r9,4), %eax
	addq	$1, %r9
	cmpq	%rcx, %r9
	jae	 .L2
	movq	%r10, %rbx
	notq	%rbx
	leaq	(%rbx,%rcx), %r11
	cmpq	$8, %r11
	jae	 .L3
	movq	%r9, %r12
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	addq	%rcx, %rbx
	addq	$-8, %rbx
	movq	%rbx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	cmpq	$8, %rbx
	jae	 .L5
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	jmp	 .L6
.L5:
	movq	%r8, %rbx
	shrq	$3, %rbx
	addq	$1, %rbx
	andq	$-2, %rbx
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movdqu	-48(%r15,%rax,4), %xmm2
	movdqu	-32(%r15,%rax,4), %xmm3
	movdqu	-16(%r15,%rax,4), %xmm4
	movdqu	(%r15,%rax,4), %xmm5
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm2, %xmm6
	pand	%xmm6, %xmm2
	pandn	%xmm0, %xmm6
	por	%xmm2, %xmm6
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm6, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm4
	pandn	%xmm6, %xmm0
	por	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm5, %xmm1
	pand	%xmm1, %xmm5
	pandn	%xmm2, %xmm1
	por	%xmm5, %xmm1
	addq	$16, %rax
	addq	$-2, %rbx
	jne	 .L7
.L6:
	movq	%r11, %r12
	andq	$-8, %r12
	testb	$1, %r14b
	je	 .L8
	addq	%r9, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm0, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L8:
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpq	%r12, %r11
	je	 .L2
	addq	%r9, %r12
nopw	%cs:(%rax,%rax)
.L4:
	movl	(%rdi,%r12,4), %ebx
	cmpl	%eax, %ebx
	cmovll	%ebx, %eax
	addq	$1, %r12
	cmpq	%rcx, %r12
	jb	 .L4
	jmp	 .L2
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq