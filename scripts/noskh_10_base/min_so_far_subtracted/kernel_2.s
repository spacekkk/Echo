min_so_far_subtracted:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	testq	%rcx, %rcx
	je	 .L0
	movq	%rsp, %r8
	leaq	15(,%rcx,4), %rax
	andq	$-16, %rax
	subq	%rax, %r8
	movq	%r8, %rsp
	cmpq	$8, %rcx
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movq	%rcx, %rax
	andq	$-8, %rax
	leaq	-8(%rax), %rbx
	movq	%rbx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movl	%r10d, %r9d
	andl	$7, %r9d
	cmpq	$56, %rbx
	jae	 .L3
	xorl	%ebx, %ebx
	jmp	 .L4
.L3:
	movabsq	$4611686018427387902, %rbx
	addq	$-6, %rbx
	andq	%rbx, %r10
	xorl	%ebx, %ebx
	movdqa	, %xmm0 <min_so_far_subtracted+0x7e>
	nop
.L5:
	movdqa	%xmm0, (%r8,%rbx,4)
	movdqa	%xmm0, 16(%r8,%rbx,4)
	movdqa	%xmm0, 32(%r8,%rbx,4)
	movdqa	%xmm0, 48(%r8,%rbx,4)
	movdqa	%xmm0, 64(%r8,%rbx,4)
	movdqa	%xmm0, 80(%r8,%rbx,4)
	movdqa	%xmm0, 96(%r8,%rbx,4)
	movdqa	%xmm0, 112(%r8,%rbx,4)
	movdqa	%xmm0, 128(%r8,%rbx,4)
	movdqa	%xmm0, 144(%r8,%rbx,4)
	movdqa	%xmm0, 160(%r8,%rbx,4)
	movdqa	%xmm0, 176(%r8,%rbx,4)
	movdqa	%xmm0, 192(%r8,%rbx,4)
	movdqa	%xmm0, 208(%r8,%rbx,4)
	movdqa	%xmm0, 224(%r8,%rbx,4)
	movdqa	%xmm0, 240(%r8,%rbx,4)
	addq	$64, %rbx
	addq	$-8, %r10
	jne	 .L5
.L4:
	testq	%r9, %r9
	je	 .L6
	leaq	(%r8,%rbx,4), %r10
	addq	$16, %r10
	shlq	$5, %r9
	xorl	%ebx, %ebx
	movdqa	, %xmm0 .L7
.L7:
	movdqa	%xmm0, -16(%r10,%rbx)
	movdqa	%xmm0, (%r10,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r9
	jne	 .L7
.L6:
	cmpq	%rcx, %rax
	je	 .L8
	nopl	(%rax,%rax)
.L2:
	movl	$2147483647, (%r8,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rcx
	jne	 .L2
.L8:
	cmpq	$7, %rcx
	jbe	 .L9
	movq	%rcx, %rax
	andq	$-8, %rax
	je	 .L10
	addq	$-1, %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	cmpq	$7, %rax
	jne	 .L11
	xorl	%r13d, %r13d
	jmp	 .L12
.L9:
	movl	(%rsi), %eax
	movl	(%r8), %ebx
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	$1, %r9d
	movl	%ebx, (%r8)
	cmpq	$2, %rcx
	cmovaeq	%rcx, %r9
	jb	 .L13
	movl	4(%rsi), %ebx
	movl	4(%r8), %eax
	cmpl	%eax, %ebx
	cmovll	%ebx, %eax
	movl	%eax, 4(%r8)
	cmpq	$2, %r9
	je	 .L13
	movl	8(%rsi), %eax
	movl	8(%r8), %ebx
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	%ebx, 8(%r8)
	cmpq	$3, %r9
	je	 .L13
	movl	12(%rsi), %eax
	movl	12(%r8), %ebx
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	%ebx, 12(%r8)
	cmpq	$4, %r9
	je	 .L13
	movl	16(%rsi), %eax
	movl	16(%r8), %ebx
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	%ebx, 16(%r8)
	cmpq	$5, %r9
	je	 .L13
	movl	20(%rsi), %eax
	movl	20(%r8), %ebx
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	%ebx, 20(%r8)
	cmpq	$6, %r9
	je	 .L13
	movl	24(%rsi), %eax
	movl	24(%r8), %esi
	cmpl	%esi, %eax
	cmovll	%eax, %esi
	movl	%esi, 24(%r8)
	jmp	 .L13
.L10:
	xorl	%r13d, %r13d
	jmp	 .L14
.L11:
	movq	%r9, %rbx
	andq	$-2, %rbx
	xorl	%r13d, %r13d
	nop
.L15:
	movdqu	(%rsi,%r13,4), %xmm1
	movdqa	(%r8,%r13,4), %xmm2
	movdqa	16(%r8,%r13,4), %xmm3
	movdqa	32(%r8,%r13,4), %xmm4
	movdqa	48(%r8,%r13,4), %xmm0
	movdqa	%xmm2, %xmm5
	pcmpgtd	%xmm1, %xmm5
	pand	%xmm5, %xmm1
	pandn	%xmm2, %xmm5
	por	%xmm1, %xmm5
	movdqa	%xmm5, (%r8,%r13,4)
	movdqu	16(%rsi,%r13,4), %xmm1
	movdqa	%xmm3, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm3, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm2, 16(%r8,%r13,4)
	movdqu	32(%rsi,%r13,4), %xmm1
	movdqa	%xmm4, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm4, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm2, 32(%r8,%r13,4)
	movdqu	48(%rsi,%r13,4), %xmm1
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm2, 48(%r8,%r13,4)
	addq	$16, %r13
	addq	$-2, %rbx
	jne	 .L15
.L12:
	testb	$1, %r9b
	je	 .L14
	leaq	(,%r13,4), %rbx
	movdqu	(%rsi,%r13,4), %xmm0
	movdqa	(%r8,%r13,4), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, (%r8,%r13,4)
	orq	$16, %rbx
	movdqu	(%rsi,%rbx), %xmm0
	movdqa	(%r8,%rbx), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, (%r8,%rbx)
	addq	$8, %r13
.L14:
	cmpq	%rcx, %r13
	jae	 .L13
	movq	%rcx, %r9
	subq	%r13, %r9
	cmpq	$8, %r9
	jb	 .L16
	movq	%r9, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rbx
	movq	%rbx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rbx, %rbx
	je	 .L17
	movq	%r14, %r15
	andq	$-2, %r15
	leaq	(%r8,%r13,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%r13,4), %r12
	addq	$48, %r12
	xorl	%r11d, %r11d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L18:
	movdqu	-48(%r12,%r11,4), %xmm1
	movdqu	-32(%r12,%r11,4), %xmm2
	movdqu	-48(%rbx,%r11,4), %xmm3
	movdqu	-32(%rbx,%r11,4), %xmm4
	movdqu	-16(%rbx,%r11,4), %xmm5
	movdqu	(%rbx,%r11,4), %xmm0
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
	movdqu	%xmm6, -48(%rbx,%r11,4)
	movdqu	%xmm1, -32(%rbx,%r11,4)
	movdqu	-16(%r12,%r11,4), %xmm1
	movdqu	(%r12,%r11,4), %xmm2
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
	movdqu	%xmm3, -16(%rbx,%r11,4)
	movdqu	%xmm1, (%rbx,%r11,4)
	addq	$16, %r11
	addq	$-2, %r15
	jne	 .L18
	testb	$1, %r14b
	je	 .L19
.L30:
	addq	%r13, %r11
	movdqu	(%rsi,%r11,4), %xmm0
	movdqu	16(%rsi,%r11,4), %xmm1
	movdqu	(%r8,%r11,4), %xmm2
	movdqu	16(%r8,%r11,4), %xmm3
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
	movdqu	%xmm4, (%r8,%r11,4)
	movdqu	%xmm0, 16(%r8,%r11,4)
.L19:
	cmpq	%r10, %r9
	je	 .L13
	addq	%r10, %r13
	nop
.L16:
	movl	(%rsi,%r13,4), %ebx
	movl	(%r8,%r13,4), %eax
	cmpl	%eax, %ebx
	cmovll	%ebx, %eax
	movl	%eax, (%r8,%r13,4)
	addq	$1, %r13
	cmpq	%r13, %rcx
	jne	 .L16
.L13:
	cmpq	$2, %rcx
	movl	$1, %r10d
	cmovaeq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L20
	leaq	(%rdi,%r10,4), %rax
	cmpq	%rdx, %rax
	jbe	 .L21
	leaq	(%rdx,%r10,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L21
.L20:
	xorl	%ecx, %ecx
.L28:
	movq	%rcx, %rsi
	notq	%rsi
	addq	%r10, %rsi
	movq	%r10, %rax
	andq	$3, %rax
	je	 .L22
	nopl	(%rax,%rax)
.L23:
	movl	(%rdi,%rcx,4), %ebx
	subl	(%r8,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rax
	jne	 .L23
.L22:
	cmpq	$3, %rsi
	jb	 .L0
	nop
.L24:
	movl	(%rdi,%rcx,4), %eax
	subl	(%r8,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	subl	4(%r8,%rcx,4), %eax
	movl	%eax, 4(%rdx,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	subl	8(%r8,%rcx,4), %eax
	movl	%eax, 8(%rdx,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	subl	12(%r8,%rcx,4), %eax
	movl	%eax, 12(%rdx,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r10
	jne	 .L24
	jmp	 .L0
.L21:
	movq	%r10, %rcx
	andq	$-8, %rcx
	leaq	-8(%rcx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L25
	movq	%r9, %rbx
	andq	$-2, %rbx
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L26:
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	psubd	(%r8,%rsi,4), %xmm0
	psubd	16(%r8,%rsi,4), %xmm1
	movdqu	%xmm0, (%rdx,%rsi,4)
	movdqu	%xmm1, 16(%rdx,%rsi,4)
	movdqu	32(%rdi,%rsi,4), %xmm0
	movdqu	48(%rdi,%rsi,4), %xmm1
	psubd	32(%r8,%rsi,4), %xmm0
	psubd	48(%r8,%rsi,4), %xmm1
	movdqu	%xmm0, 32(%rdx,%rsi,4)
	movdqu	%xmm1, 48(%rdx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rbx
	jne	 .L26
	testb	$1, %r9b
	je	 .L27
.L29:
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	psubd	(%r8,%rsi,4), %xmm0
	psubd	16(%r8,%rsi,4), %xmm1
	movdqu	%xmm0, (%rdx,%rsi,4)
	movdqu	%xmm1, 16(%rdx,%rsi,4)
.L27:
	cmpq	%rcx, %r10
	jne	 .L28
.L0:
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L25:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L29
	jmp	 .L27
.L17:
	xorl	%r11d, %r11d
	testb	$1, %r14b
	jne	 .L30
	jmp	 .L19