multiply_min_diff:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	movl	$2147483647, %r11d
	cmpq	$8, %rcx
	jae	 .L1
	xorl	%r8d, %r8d
	jmp	 .L2
.L1:
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movdqu	(%rdi,%rbx,4), %xmm0
	movdqu	16(%rdi,%rbx,4), %xmm1
	movdqu	(%rsi,%rbx,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rbx,4), %xmm2
	psubd	%xmm2, %xmm1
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
	cmpl	%r11d, %eax
	cmovll	%eax, %r11d
	leaq	8(%rbx), %r8
	addq	$16, %rbx
	cmpq	%rcx, %rbx
	movq	%r8, %rbx
	jbe	 .L3
.L2:
	cmpq	%rcx, %r8
	jae	 .L4
	movq	%rcx, %r9
	subq	%r8, %r9
	cmpq	$8, %r9
	jb	 .L5
	movq	%r9, %r10
	andq	$-8, %r10
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r10), %rax
	movq	%rax, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rax, %rax
	je	 .L6
	movq	%r11, %rbx
	andq	$-2, %rbx
	leaq	(%rsi,%r8,4), %r14
	addq	$48, %r14
	leaq	(%rdi,%r8,4), %r15
	addq	$48, %r15
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	nop
.L7:
	movdqu	-48(%r15,%rax,4), %xmm4
	movdqu	-32(%r15,%rax,4), %xmm5
	movdqu	-16(%r15,%rax,4), %xmm3
	movdqu	(%r15,%rax,4), %xmm2
	movdqu	-48(%r14,%rax,4), %xmm6
	psubd	%xmm6, %xmm4
	movdqu	-32(%r14,%rax,4), %xmm6
	psubd	%xmm6, %xmm5
	movdqu	-16(%r14,%rax,4), %xmm6
	psubd	%xmm6, %xmm3
	movdqu	(%r14,%rax,4), %xmm6
	psubd	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm4, %xmm6
	pand	%xmm6, %xmm4
	pandn	%xmm0, %xmm6
	por	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	pcmpgtd	%xmm5, %xmm4
	pand	%xmm4, %xmm5
	pandn	%xmm1, %xmm4
	por	%xmm5, %xmm4
	movdqa	%xmm6, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm3
	pandn	%xmm6, %xmm0
	por	%xmm3, %xmm0
	movdqa	%xmm4, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	addq	$16, %rax
	addq	$-2, %rbx
	jne	 .L7
	testb	$1, %r11b
	je	 .L8
.L18:
	addq	%r8, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	psubd	%xmm4, %xmm2
	movdqu	16(%rsi,%rax,4), %xmm4
	psubd	%xmm4, %xmm3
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
	movd	%xmm2, %r11d
	cmpq	%r10, %r9
	je	 .L4
	addq	%r10, %r8
	nop
.L5:
	movl	(%rdi,%r8,4), %eax
	subl	(%rsi,%r8,4), %eax
	cmpl	%r11d, %eax
	cmovll	%eax, %r11d
	addq	$1, %r8
	cmpq	%r8, %rcx
	jne	 .L5
.L4:
	cmpl	$2147483647, %r11d
	je	 .L0
	cmpq	$2, %rcx
	movl	$1, %r9d
	cmovaeq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L9
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rdx, %rax
	jbe	 .L10
	leaq	(%rdx,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L10
.L9:
	xorl	%ecx, %ecx
.L17:
	movq	%rcx, %rsi
	notq	%rsi
	addq	%r9, %rsi
	movq	%r9, %rbx
	andq	$3, %rbx
	je	 .L11
	nop
.L12:
	movl	(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, (%rdx,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rbx
	jne	 .L12
.L11:
	cmpq	$3, %rsi
	jb	 .L0
	nopl	(%rax)
.L13:
	movl	(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 4(%rdx,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 8(%rdx,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 12(%rdx,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	 .L13
	jmp	 .L0
.L10:
	movq	%r9, %rcx
	andq	$-8, %rcx
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L14
	movq	%r8, %rsi
	andq	$-2, %rsi
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L15:
	movdqu	(%rdi,%rbx,4), %xmm1
	movdqu	16(%rdi,%rbx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdx,%rbx,4)
	movdqu	%xmm2, 16(%rdx,%rbx,4)
	movdqu	32(%rdi,%rbx,4), %xmm1
	movdqu	48(%rdi,%rbx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, 32(%rdx,%rbx,4)
	movdqu	%xmm2, 48(%rdx,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rsi
	jne	 .L15
	testb	$1, %r8b
	je	 .L16
.L19:
	movdqu	(%rdi,%rbx,4), %xmm1
	movdqu	16(%rdi,%rbx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdx,%rbx,4)
	movdqu	%xmm2, 16(%rdx,%rbx,4)
.L16:
	cmpq	%rcx, %r9
	jne	 .L17
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.L6:
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r11b
	jne	 .L18
	jmp	 .L8
.L14:
	xorl	%ebx, %ebx
	testb	$1, %r8b
	jne	 .L19
	jmp	 .L16