min_so_far_subtracted:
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
	movl	%r11d, %r10d
	andl	$7, %r10d
	cmpq	$56, %rbx
	jae	 .L3
	xorl	%ebx, %ebx
	jmp	 .L4
.L3:
	andq	$-8, %r11
	xorl	%ebx, %ebx
	movdqa	, %xmm0 <min_so_far_subtracted+0x69>
	nopl	(%rax)
.L5:
	movdqa	%xmm0, (%r9,%rbx,4)
	movdqa	%xmm0, 16(%r9,%rbx,4)
	movdqa	%xmm0, 32(%r9,%rbx,4)
	movdqa	%xmm0, 48(%r9,%rbx,4)
	movdqa	%xmm0, 64(%r9,%rbx,4)
	movdqa	%xmm0, 80(%r9,%rbx,4)
	movdqa	%xmm0, 96(%r9,%rbx,4)
	movdqa	%xmm0, 112(%r9,%rbx,4)
	movdqa	%xmm0, 128(%r9,%rbx,4)
	movdqa	%xmm0, 144(%r9,%rbx,4)
	movdqa	%xmm0, 160(%r9,%rbx,4)
	movdqa	%xmm0, 176(%r9,%rbx,4)
	movdqa	%xmm0, 192(%r9,%rbx,4)
	movdqa	%xmm0, 208(%r9,%rbx,4)
	movdqa	%xmm0, 224(%r9,%rbx,4)
	movdqa	%xmm0, 240(%r9,%rbx,4)
	addq	$64, %rbx
	addq	$-8, %r11
	jne	 .L5
.L4:
	testq	%r10, %r10
	je	 .L6
	leaq	(%r9,%rbx,4), %r11
	addq	$16, %r11
	shlq	$5, %r10
	xorl	%ebx, %ebx
	movdqa	, %xmm0 .L7
.L7:
	movdqa	%xmm0, -16(%r11,%rbx)
	movdqa	%xmm0, (%r11,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	 .L7
.L6:
	cmpq	%r8, %rax
	je	 .L8
	nopl	(%rax,%rax)
.L2:
	movl	$2147483647, (%r9,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r8
	jne	 .L2
.L8:
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L9
	xorl	%r11d, %r11d
	jmp	 .L10
.L9:
	movl	%r8d, %r11d
	andl	$-8, %r11d
	leaq	(,%r8,4), %r10
	andq	$-32, %r10
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L11:
	movdqu	(%rdi,%rax), %xmm0
	movdqu	16(%rdi,%rax), %xmm1
	movdqa	(%r9,%rax), %xmm2
	movdqa	16(%r9,%rax), %xmm3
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
	movdqu	(%rsi,%rax), %xmm1
	movdqu	16(%rsi,%rax), %xmm2
	movdqa	%xmm4, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm1
	pandn	%xmm4, %xmm3
	por	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	movdqa	%xmm3, (%r9,%rax)
	movdqa	%xmm1, 16(%r9,%rax)
	addq	$32, %rax
	cmpq	%rax, %r10
	jne	 .L11
	cmpq	%r8, %r11
	je	 .L12
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movl	(%rdi,%r11,4), %eax
	movl	(%r9,%r11,4), %ebx
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	(%rsi,%r11,4), %eax
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	%ebx, (%r9,%r11,4)
	addq	$1, %r11
	cmpq	%r11, %r8
	jne	 .L10
.L12:
	cmpl	$8, %ecx
	jb	 .L13
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdx, %rax
	jbe	 .L14
	leaq	(%rdx,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L14
.L13:
	xorl	%ecx, %ecx
.L21:
	movq	%rcx, %rax
	notq	%rax
	addq	%r8, %rax
	movq	%r8, %rdi
	andq	$3, %rdi
	je	 .L15
	nop
.L16:
	movl	(%r9,%rcx,4), %ebx
	subl	(%rsi,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdi
	jne	 .L16
.L15:
	cmpq	$3, %rax
	jb	 .L0
	nop
.L17:
	movl	(%r9,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	movl	4(%r9,%rcx,4), %eax
	subl	4(%rsi,%rcx,4), %eax
	movl	%eax, 4(%rdx,%rcx,4)
	movl	8(%r9,%rcx,4), %eax
	subl	8(%rsi,%rcx,4), %eax
	movl	%eax, 8(%rdx,%rcx,4)
	movl	12(%r9,%rcx,4), %eax
	subl	12(%rsi,%rcx,4), %eax
	movl	%eax, 12(%rdx,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r8
	jne	 .L17
	jmp	 .L0
.L14:
	movl	%r8d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rdi
	movq	%rdi, %rax
	shrq	$3, %rax
	addq	$1, %rax
	testq	%rdi, %rdi
	je	 .L18
	movabsq	$4611686018427387896, %rbx
	orq	$6, %rbx
	andq	%rax, %rbx
	xorl	%edi, %edi
.L19:
	movdqa	(%r9,%rdi,4), %xmm0
	movdqa	16(%r9,%rdi,4), %xmm1
	movdqu	(%rsi,%rdi,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rdi,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rdi,4)
	movdqu	%xmm1, 16(%rdx,%rdi,4)
	movdqa	32(%r9,%rdi,4), %xmm0
	movdqa	48(%r9,%rdi,4), %xmm1
	movdqu	32(%rsi,%rdi,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	48(%rsi,%rdi,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, 32(%rdx,%rdi,4)
	movdqu	%xmm1, 48(%rdx,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rbx
	jne	 .L19
	testb	$1, %al
	je	 .L20
.L22:
	movdqa	(%r9,%rdi,4), %xmm0
	movdqa	16(%r9,%rdi,4), %xmm1
	movdqu	(%rsi,%rdi,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rdi,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rdi,4)
	movdqu	%xmm1, 16(%rdx,%rdi,4)
.L20:
	cmpq	%r8, %rcx
	jne	 .L21
.L0:
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.L18:
	xorl	%edi, %edi
	testb	$1, %al
	jne	 .L22
	jmp	 .L20