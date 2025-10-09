min_so_far_subtracted:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	movq	%rsp, %r8
	leaq	15(,%rcx,4), %rax
	andq	$-16, %rax
	subq	%rax, %r8
	movq	%r8, %rsp
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jae	 .L1
	xorl	%r11d, %r11d
	jmp	 .L2
.L1:
	movq	%rcx, %r11
	andq	$-8, %r11
	leaq	-8(%r11), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movl	%r10d, %r9d
	andl	$7, %r9d
	cmpq	$56, %rax
	jae	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L3:
	movabsq	$4611686018427387902, %rax
	addq	$-6, %rax
	andq	%rax, %r10
	xorl	%eax, %eax
	movdqa	, %xmm0 <min_so_far_subtracted+0x75>
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movdqa	%xmm0, (%r8,%rax,4)
	movdqa	%xmm0, 16(%r8,%rax,4)
	movdqa	%xmm0, 32(%r8,%rax,4)
	movdqa	%xmm0, 48(%r8,%rax,4)
	movdqa	%xmm0, 64(%r8,%rax,4)
	movdqa	%xmm0, 80(%r8,%rax,4)
	movdqa	%xmm0, 96(%r8,%rax,4)
	movdqa	%xmm0, 112(%r8,%rax,4)
	movdqa	%xmm0, 128(%r8,%rax,4)
	movdqa	%xmm0, 144(%r8,%rax,4)
	movdqa	%xmm0, 160(%r8,%rax,4)
	movdqa	%xmm0, 176(%r8,%rax,4)
	movdqa	%xmm0, 192(%r8,%rax,4)
	movdqa	%xmm0, 208(%r8,%rax,4)
	movdqa	%xmm0, 224(%r8,%rax,4)
	movdqa	%xmm0, 240(%r8,%rax,4)
	addq	$64, %rax
	addq	$-8, %r10
	jne	 .L5
.L4:
	testq	%r9, %r9
	je	 .L6
	leaq	(%r8,%rax,4), %r10
	addq	$16, %r10
	shlq	$5, %r9
	xorl	%eax, %eax
	movdqa	, %xmm0 .L7
.L7:
	movdqa	%xmm0, -16(%r10,%rax)
	movdqa	%xmm0, (%r10,%rax)
	addq	$32, %rax
	cmpq	%rax, %r9
	jne	 .L7
.L6:
	cmpq	%rcx, %r11
	je	 .L8
	nopl	(%rax,%rax)
.L2:
	movl	$1, (%r8,%r11,4)
	addq	$1, %r11
	cmpq	%r11, %rcx
	jne	 .L2
.L8:
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jae	 .L9
	xorl	%r9d, %r9d
	jmp	 .L10
.L9:
	movq	%rcx, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L11
	movq	%r10, %r11
	andq	$-2, %r11
	xorl	%eax, %eax
.L12:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	movdqa	(%r8,%rax,4), %xmm3
	movdqa	16(%r8,%rax,4), %xmm4
	movdqa	32(%r8,%rax,4), %xmm5
	movdqa	48(%r8,%rax,4), %xmm0
	movdqa	%xmm3, %xmm6
	pcmpgtd	%xmm1, %xmm6
	pand	%xmm6, %xmm1
	pandn	%xmm3, %xmm6
	por	%xmm1, %xmm6
	movdqa	%xmm4, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm6, (%r8,%rax,4)
	movdqa	%xmm1, 16(%r8,%rax,4)
	movdqu	32(%rdi,%rax,4), %xmm1
	movdqu	48(%rdi,%rax,4), %xmm2
	movdqa	%xmm5, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm1
	pandn	%xmm5, %xmm3
	por	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm3, 32(%r8,%rax,4)
	movdqa	%xmm1, 48(%r8,%rax,4)
	addq	$16, %rax
	addq	$-2, %r11
	jne	 .L12
	testb	$1, %r10b
	je	 .L13
.L20:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqa	(%r8,%rax,4), %xmm2
	movdqa	16(%r8,%rax,4), %xmm3
	movdqa	%xmm2, %xmm4
	pcmpgtd	%xmm0, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm3, %xmm0
	pcmpgtd	%xmm1, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm4, (%r8,%rax,4)
	movdqa	%xmm0, 16(%r8,%rax,4)
.L13:
	cmpq	%rcx, %r9
	je	 .L14
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movl	(%rdi,%r9,4), %r10d
	movl	(%r8,%r9,4), %eax
	cmpl	%eax, %r10d
	cmovll	%r10d, %eax
	movl	%eax, (%r8,%r9,4)
	addq	$1, %r9
	cmpq	%r9, %rcx
	jne	 .L10
.L14:
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jb	 .L15
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%rdx, %rax
	jbe	 .L16
	leaq	(%rdx,%rcx,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L16
.L15:
	xorl	%edi, %edi
.L24:
	movq	%rdi, %r9
	notq	%r9
	addq	%rcx, %r9
	movq	%rcx, %r10
	andq	$3, %r10
	je	 .L17
	nopl	(%rax)
.L18:
	movl	(%r8,%rdi,4), %eax
	subl	(%rsi,%rdi,4), %eax
	movl	%eax, (%rdx,%rdi,4)
	addq	$1, %rdi
	addq	$-1, %r10
	jne	 .L18
.L17:
	cmpq	$3, %r9
	jb	 .L0
	nop
.L19:
	movl	(%r8,%rdi,4), %eax
	subl	(%rsi,%rdi,4), %eax
	movl	%eax, (%rdx,%rdi,4)
	movl	4(%r8,%rdi,4), %eax
	subl	4(%rsi,%rdi,4), %eax
	movl	%eax, 4(%rdx,%rdi,4)
	movl	8(%r8,%rdi,4), %eax
	subl	8(%rsi,%rdi,4), %eax
	movl	%eax, 8(%rdx,%rdi,4)
	movl	12(%r8,%rdi,4), %eax
	subl	12(%rsi,%rdi,4), %eax
	movl	%eax, 12(%rdx,%rdi,4)
	addq	$4, %rdi
	cmpq	%rdi, %rcx
	jne	 .L19
	jmp	 .L0
.L11:
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	 .L20
	jmp	 .L13
.L16:
	movq	%rcx, %rdi
	andq	$-8, %rdi
	leaq	-8(%rdi), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L21
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L22:
	movdqa	(%r8,%rax,4), %xmm0
	movdqa	16(%r8,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
	movdqa	32(%r8,%rax,4), %xmm0
	movdqa	48(%r8,%rax,4), %xmm1
	movdqu	32(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	48(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, 32(%rdx,%rax,4)
	movdqu	%xmm1, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L22
	testb	$1, %r9b
	je	 .L23
.L25:
	movdqa	(%r8,%rax,4), %xmm0
	movdqa	16(%r8,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
.L23:
	cmpq	%rcx, %rdi
	jne	 .L24
.L0:
	movq	%rbp, %rsp
	popq	%rbp
	retq
.L21:
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L25
	jmp	 .L23