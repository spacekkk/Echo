min_so_far_subtracted:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$24, %rsp
	movq	%rdi, -56(%rbp)
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r12d
	movl	%edx, %r15d
	movq	%rsp, %rbx
	leaq	15(,%r15,4), %r9
	andq	$-16, %r9
	subq	%r9, %rbx
	movq	%rbx, %rsp
	cmpl	$8, %edx
	jae	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	movl	%r15d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rdi
	movq	%rdi, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %eax
	andl	$7, %eax
	cmpq	$56, %rdi
	jae	 .L3
	xorl	%edi, %edi
	jmp	 .L4
.L3:
	movabsq	$4611686018427387902, %rdi
	addq	$-6, %rdi
	andq	%rdi, %rdx
	xorl	%edi, %edi
	movdqa	, %xmm0 <min_so_far_subtracted+0x86>
nopw	%cs:(%rax,%rax)
.L5:
	movdqa	%xmm0, (%rbx,%rdi,4)
	movdqa	%xmm0, 16(%rbx,%rdi,4)
	movdqa	%xmm0, 32(%rbx,%rdi,4)
	movdqa	%xmm0, 48(%rbx,%rdi,4)
	movdqa	%xmm0, 64(%rbx,%rdi,4)
	movdqa	%xmm0, 80(%rbx,%rdi,4)
	movdqa	%xmm0, 96(%rbx,%rdi,4)
	movdqa	%xmm0, 112(%rbx,%rdi,4)
	movdqa	%xmm0, 128(%rbx,%rdi,4)
	movdqa	%xmm0, 144(%rbx,%rdi,4)
	movdqa	%xmm0, 160(%rbx,%rdi,4)
	movdqa	%xmm0, 176(%rbx,%rdi,4)
	movdqa	%xmm0, 192(%rbx,%rdi,4)
	movdqa	%xmm0, 208(%rbx,%rdi,4)
	movdqa	%xmm0, 224(%rbx,%rdi,4)
	movdqa	%xmm0, 240(%rbx,%rdi,4)
	addq	$64, %rdi
	addq	$-8, %rdx
	jne	 .L5
.L4:
	testq	%rax, %rax
	je	 .L6
	leaq	(%rbx,%rdi,4), %rdx
	addq	$16, %rdx
	shlq	$5, %rax
	xorl	%edi, %edi
	movdqa	, %xmm0 .L7
.L7:
	movdqa	%xmm0, -16(%rdx,%rdi)
	movdqa	%xmm0, (%rdx,%rdi)
	addq	$32, %rdi
	cmpq	%rdi, %rax
	jne	 .L7
.L6:
	cmpq	%r15, %rcx
	je	 .L8
	nopl	(%rax)
.L2:
	movl	$1, (%rbx,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r15
	jne	 .L2
.L8:
	cmpl	$7, %r12d
	jle	 .L9
	movl	%r12d, %r8d
	shrl	$3, %r8d
	leaq	-1(%r8), %rcx
	movl	%r8d, %eax
	andl	$3, %eax
	cmpq	$3, %rcx
	jae	 .L10
	xorl	%edi, %edi
	jmp	 .L11
.L9:
	testl	%r12d, %r12d
	jle	 .L0
	movl	$1, (%rbx)
	cmpl	$1, %r12d
	je	 .L12
	movl	$1, 4(%rbx)
	cmpl	$2, %r12d
	je	 .L12
	movl	$1, 8(%rbx)
	cmpl	$3, %r12d
	je	 .L12
	movl	$1, 12(%rbx)
	cmpl	$4, %r12d
	je	 .L12
	movl	$1, 16(%rbx)
	cmpl	$5, %r12d
	je	 .L12
	movl	$1, 20(%rbx)
	cmpl	$6, %r12d
	je	 .L12
	movl	$1, 24(%rbx)
	jmp	 .L12
.L10:
	movl	%r8d, %ecx
	andl	$-4, %ecx
	leaq	112(%rbx), %rdx
	xorl	%edi, %edi
	movdqa	, %xmm0 <min_so_far_subtracted+0x216>
nopw	%cs:(%rax,%rax)
.L13:
	movdqa	%xmm0, -112(%rdx)
	movdqa	%xmm0, -96(%rdx)
	movdqa	%xmm0, -80(%rdx)
	movdqa	%xmm0, -64(%rdx)
	movdqa	%xmm0, -48(%rdx)
	movdqa	%xmm0, -32(%rdx)
	movdqa	%xmm0, -16(%rdx)
	movdqa	%xmm0, (%rdx)
	addq	$4, %rdi
	subq	$-128, %rdx
	cmpq	%rdi, %rcx
	jne	 .L13
.L11:
	movl	%r12d, %r10d
	andl	$7, %r10d
	testq	%rax, %rax
	je	 .L14
	shlq	$5, %rdi
	leaq	(%rdi,%rbx), %rcx
	addq	$16, %rcx
	shlq	$5, %rax
	xorl	%edx, %edx
	movdqa	, %xmm0 <min_so_far_subtracted+0x27a>
	nopw	(%rax,%rax)
.L15:
	movdqa	%xmm0, -16(%rcx,%rdx)
	movdqa	%xmm0, (%rcx,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %rax
	jne	 .L15
.L14:
	testl	%r10d, %r10d
	je	 .L16
	movl	%r12d, %eax
	andl	$-8, %eax
	cltq
	movl	$1, (%rbx,%rax,4)
	cmpl	$1, %r10d
	je	 .L16
	shlq	$2, %rax
	movq	%rax, %rcx
	orq	$4, %rcx
	movl	$1, (%rbx,%rcx)
	cmpl	$2, %r10d
	je	 .L16
	movq	%rax, %rcx
	orq	$8, %rcx
	movl	$1, (%rbx,%rcx)
	cmpl	$3, %r10d
	je	 .L16
	movq	%rax, %rcx
	orq	$12, %rcx
	movl	$1, (%rbx,%rcx)
	cmpl	$4, %r10d
	je	 .L16
	movq	%rax, %rcx
	orq	$16, %rcx
	movl	$1, (%rbx,%rcx)
	cmpl	$5, %r10d
	je	 .L16
	movq	%rax, %rcx
	orq	$20, %rcx
	movl	$1, (%rbx,%rcx)
	cmpl	$6, %r10d
	je	 .L16
	orq	$24, %rax
	movl	$1, (%rbx,%rax)
.L16:
	cmpl	$2, %r8d
	movl	$1, %edi
	cmovael	%r8d, %edi
	leaq	-1(%rdi), %rcx
	movl	%edi, %eax
	andl	$3, %eax
	cmpq	$3, %rcx
	jae	 .L17
	xorl	%edx, %edx
	jmp	 .L18
.L17:
	andl	$-4, %edi
	leaq	112(%rbx), %rcx
	xorl	%edx, %edx
	movdqa	, %xmm0 <min_so_far_subtracted+0x356>
nopw	%cs:(%rax,%rax)
.L19:
	movdqa	%xmm0, -112(%rcx)
	movdqa	%xmm0, -96(%rcx)
	movdqa	%xmm0, -80(%rcx)
	movdqa	%xmm0, -64(%rcx)
	movdqa	%xmm0, -48(%rcx)
	movdqa	%xmm0, -32(%rcx)
	movdqa	%xmm0, -16(%rcx)
	movdqa	%xmm0, (%rcx)
	addq	$4, %rdx
	subq	$-128, %rcx
	cmpq	%rdx, %rdi
	jne	 .L19
.L18:
	testq	%rax, %rax
	je	 .L20
	shlq	$5, %rdx
	leaq	(%rdx,%rbx), %rcx
	addq	$16, %rcx
	shlq	$5, %rax
	xorl	%edx, %edx
	movdqa	, %xmm0 <min_so_far_subtracted+0x3b3>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L21:
	movdqa	%xmm0, -16(%rcx,%rdx)
	movdqa	%xmm0, (%rcx,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %rax
	jne	 .L21
.L20:
	testl	%r10d, %r10d
	je	 .L12
	movl	%r12d, %eax
	andl	$-8, %eax
	cmpl	%r12d, %eax
	jge	 .L12
	movslq	%eax, %rcx
	movslq	%r12d, %r14
	movq	%r14, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L22
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %rdi
	shrq	$3, %rdi
	addq	$1, %rdi
	movl	%edi, %r11d
	andl	$3, %r11d
	cmpq	$24, %rax
	jae	 .L23
	xorl	%eax, %eax
	jmp	 .L24
.L23:
	movabsq	$4611686018427387902, %rax
	addq	$-2, %rax
	andq	%rax, %rdi
	leaq	(%rbx,%rcx,4), %rdx
	addq	$112, %rdx
	xorl	%eax, %eax
	movdqa	, %xmm0 <min_so_far_subtracted+0x44c>
	nopl	(%rax)
.L25:
	movdqa	%xmm0, -112(%rdx,%rax,4)
	movdqa	%xmm0, -96(%rdx,%rax,4)
	movdqa	%xmm0, -80(%rdx,%rax,4)
	movdqa	%xmm0, -64(%rdx,%rax,4)
	movdqa	%xmm0, -48(%rdx,%rax,4)
	movdqa	%xmm0, -32(%rdx,%rax,4)
	movdqa	%xmm0, -16(%rdx,%rax,4)
	movdqa	%xmm0, (%rdx,%rax,4)
	addq	$32, %rax
	addq	$-4, %rdi
	jne	 .L25
.L24:
	testq	%r11, %r11
	je	 .L26
	addq	%rcx, %rax
	leaq	(%rbx,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r11
	xorl	%edx, %edx
	movdqa	, %xmm0 <min_so_far_subtracted+0x4a7>
	nopw	(%rax,%rax)
.L27:
	movdqa	%xmm0, -16(%rax,%rdx)
	movdqa	%xmm0, (%rax,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r11
	jne	 .L27
.L26:
	cmpq	%r8, %r10
	je	 .L12
	addq	%r8, %rcx
	nopl	(%rax)
.L22:
	movl	$1, (%rbx,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r14
	jne	 .L22
.L12:
	testl	%r12d, %r12d
	setg	%r14b
	jle	 .L28
	cmpl	$8, %r12d
	jae	 .L29
	xorl	%ecx, %ecx
	jmp	 .L30
.L28:
	xorl	%r14d, %r14d
	jmp	 .L31
.L29:
	movl	%r15d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	testq	%rax, %rax
	je	 .L32
	movq	%rdx, %rdi
	andq	$-2, %rdi
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L33:
	movdqu	(%rsi,%rax,4), %xmm1
	movdqu	16(%rsi,%rax,4), %xmm2
	movdqa	(%rbx,%rax,4), %xmm3
	movdqa	16(%rbx,%rax,4), %xmm4
	movdqa	32(%rbx,%rax,4), %xmm5
	movdqa	48(%rbx,%rax,4), %xmm0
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
	movdqa	%xmm6, (%rbx,%rax,4)
	movdqa	%xmm1, 16(%rbx,%rax,4)
	movdqu	32(%rsi,%rax,4), %xmm1
	movdqu	48(%rsi,%rax,4), %xmm2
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
	movdqa	%xmm3, 32(%rbx,%rax,4)
	movdqa	%xmm1, 48(%rbx,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdi
	jne	 .L33
	testb	$1, %dl
	je	 .L34
.L63:
	movdqu	(%rsi,%rax,4), %xmm0
	movdqu	16(%rsi,%rax,4), %xmm1
	movdqa	(%rbx,%rax,4), %xmm2
	movdqa	16(%rbx,%rax,4), %xmm3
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
	movdqa	%xmm4, (%rbx,%rax,4)
	movdqa	%xmm0, 16(%rbx,%rax,4)
.L34:
	cmpq	%r15, %rcx
	je	 .L31
nopw	%cs:(%rax,%rax)
.L30:
	movl	(%rsi,%rcx,4), %eax
	movl	(%rbx,%rcx,4), %edx
	cmpl	%edx, %eax
	cmovll	%eax, %edx
	movl	%edx, (%rbx,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r15
	jne	 .L30
.L31:
	cmpl	$7, %r12d
	jle	 .L35
	movl	%r12d, %eax
	shrl	$3, %eax
	cmpl	$1, %eax
	jne	 .L36
	xorl	%ecx, %ecx
	jmp	 .L37
.L35:
	testb	%r14b, %r14b
	je	 .L0
	cmpl	$8, %r12d
	jae	 .L38
	xorl	%ecx, %ecx
	jmp	 .L39
.L36:
	movl	%eax, %edx
	andl	$-2, %edx
	movl	$48, %edi
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L40:
	movdqu	-48(%rsi,%rdi), %xmm1
	movdqa	-48(%rbx,%rdi), %xmm2
	movdqa	-32(%rbx,%rdi), %xmm3
	movdqa	-16(%rbx,%rdi), %xmm4
	movdqa	(%rbx,%rdi), %xmm0
	movdqa	%xmm2, %xmm5
	pcmpgtd	%xmm1, %xmm5
	pand	%xmm5, %xmm1
	pandn	%xmm2, %xmm5
	por	%xmm1, %xmm5
	movdqa	%xmm5, -48(%rbx,%rdi)
	movdqu	-32(%rsi,%rdi), %xmm1
	movdqa	%xmm3, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm3, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm2, -32(%rbx,%rdi)
	movdqu	-16(%rsi,%rdi), %xmm1
	movdqa	%xmm4, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm4, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm2, -16(%rbx,%rdi)
	movdqu	(%rsi,%rdi), %xmm1
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm2, (%rbx,%rdi)
	addq	$2, %rcx
	addq	$64, %rdi
	cmpq	%rcx, %rdx
	jne	 .L40
.L37:
	testb	$1, %al
	je	 .L41
	shlq	$5, %rcx
	movdqu	(%rsi,%rcx), %xmm0
	movdqa	(%rbx,%rcx), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, (%rbx,%rcx)
	movdqu	16(%rsi,%rcx), %xmm0
	movdqa	16(%rbx,%rcx), %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm2, 16(%rbx,%rcx)
.L41:
	testb	$7, %r12b
	je	 .L42
	movl	%r12d, %eax
	andl	$-8, %eax
	cmpl	%r12d, %eax
	jge	 .L42
	movslq	%eax, %rcx
	movslq	%r12d, %r13
	movq	%r13, %r11
	subq	%rcx, %r11
	cmpq	$8, %r11
	jb	 .L43
	movq	%r11, %rdx
	andq	$-8, %rdx
	leaq	-8(%rdx), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	movq	%rdx, -48(%rbp)
	je	 .L44
	movq	%r10, %rdi
	andq	$-2, %rdi
	leaq	(%rbx,%rcx,4), %rdx
	addq	$48, %rdx
	leaq	(%rsi,%rcx,4), %r8
	addq	$48, %r8
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L45:
	movdqu	-48(%r8,%rax,4), %xmm1
	movdqu	-32(%r8,%rax,4), %xmm2
	movdqa	-48(%rdx,%rax,4), %xmm3
	movdqa	-32(%rdx,%rax,4), %xmm4
	movdqa	-16(%rdx,%rax,4), %xmm5
	movdqa	(%rdx,%rax,4), %xmm0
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
	movdqa	%xmm6, -48(%rdx,%rax,4)
	movdqa	%xmm1, -32(%rdx,%rax,4)
	movdqu	-16(%r8,%rax,4), %xmm1
	movdqu	(%r8,%rax,4), %xmm2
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
	movdqa	%xmm3, -16(%rdx,%rax,4)
	movdqa	%xmm1, (%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdi
	jne	 .L45
	testb	$1, %r10b
	je	 .L46
.L67:
	addq	%rcx, %rax
	movdqu	(%rsi,%rax,4), %xmm0
	movdqu	16(%rsi,%rax,4), %xmm1
	movdqa	(%rbx,%rax,4), %xmm2
	movdqa	16(%rbx,%rax,4), %xmm3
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
	movdqa	%xmm4, (%rbx,%rax,4)
	movdqa	%xmm0, 16(%rbx,%rax,4)
.L46:
	movq	-48(%rbp), %rax
	cmpq	%rax, %r11
	je	 .L42
	addq	%rax, %rcx
	nopl	(%rax)
.L43:
	movl	(%rsi,%rcx,4), %eax
	movl	(%rbx,%rcx,4), %edx
	cmpl	%edx, %eax
	cmovll	%eax, %edx
	movl	%edx, (%rbx,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r13
	jne	 .L43
	jmp	 .L42
.L38:
	movl	%r15d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	testq	%rax, %rax
	je	 .L47
	movq	%rdx, %rdi
	andq	$-2, %rdi
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L48:
	movdqu	(%rsi,%rax,4), %xmm1
	movdqu	16(%rsi,%rax,4), %xmm2
	movdqa	(%rbx,%rax,4), %xmm3
	movdqa	16(%rbx,%rax,4), %xmm4
	movdqa	32(%rbx,%rax,4), %xmm5
	movdqa	48(%rbx,%rax,4), %xmm0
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
	movdqa	%xmm6, (%rbx,%rax,4)
	movdqa	%xmm1, 16(%rbx,%rax,4)
	movdqu	32(%rsi,%rax,4), %xmm1
	movdqu	48(%rsi,%rax,4), %xmm2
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
	movdqa	%xmm3, 32(%rbx,%rax,4)
	movdqa	%xmm1, 48(%rbx,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdi
	jne	 .L48
	testb	$1, %dl
	je	 .L49
.L68:
	movdqu	(%rsi,%rax,4), %xmm0
	movdqu	16(%rsi,%rax,4), %xmm1
	movdqa	(%rbx,%rax,4), %xmm2
	movdqa	16(%rbx,%rax,4), %xmm3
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
	movdqa	%xmm4, (%rbx,%rax,4)
	movdqa	%xmm0, 16(%rbx,%rax,4)
.L49:
	movb	$1, %r14b
	cmpq	%r15, %rcx
	je	 .L42
	nopl	(%rax)
.L39:
	movl	(%rsi,%rcx,4), %eax
	movl	(%rbx,%rcx,4), %edx
	cmpl	%edx, %eax
	cmovll	%eax, %edx
	movl	%edx, (%rbx,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r15
	jne	 .L39
	movb	$1, %r14b
.L42:
	movq	%rsp, %r13
	subq	%r9, %r13
	movq	%r13, %rsp
	testb	%r14b, %r14b
	je	 .L50
	leaq	(,%r15,4), %rdx
	movq	%r13, %rdi
	movq	%rbx, %rsi
	callq	 .L50
.L50:
	cmpl	$7, %r12d
	jle	 .L51
	movl	%r12d, %eax
	shrl	$3, %eax
	cmpl	$1, %eax
	jne	 .L52
	xorl	%ecx, %ecx
	jmp	 .L53
.L51:
	testb	%r14b, %r14b
	je	 .L0
	cmpl	$8, %r12d
	jae	 .L54
	xorl	%eax, %eax
	jmp	 .L55
.L52:
	movl	%eax, %edx
	andl	$-2, %edx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L56:
	movdqa	(%rbx,%rcx,4), %xmm0
	psubd	(%r13,%rcx,4), %xmm0
	movdqa	%xmm0, (%r13,%rcx,4)
	movdqa	16(%rbx,%rcx,4), %xmm0
	psubd	16(%r13,%rcx,4), %xmm0
	movdqa	%xmm0, 16(%r13,%rcx,4)
	movdqa	32(%rbx,%rcx,4), %xmm0
	psubd	32(%r13,%rcx,4), %xmm0
	movdqa	%xmm0, 32(%r13,%rcx,4)
	movdqa	48(%rbx,%rcx,4), %xmm0
	psubd	48(%r13,%rcx,4), %xmm0
	movdqa	%xmm0, 48(%r13,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rdx
	jne	 .L56
.L53:
	testb	$1, %al
	je	 .L57
	leaq	(,%rcx,4), %rax
	movdqa	(%rbx,%rcx,4), %xmm0
	psubd	(%r13,%rcx,4), %xmm0
	movdqa	%xmm0, (%r13,%rcx,4)
	orq	$16, %rax
	movdqa	(%rbx,%rax), %xmm0
	psubd	(%r13,%rax), %xmm0
	movdqa	%xmm0, (%r13,%rax)
.L57:
	testb	$7, %r12b
	je	 .L58
	movl	%r12d, %eax
	andl	$-8, %eax
	cmpl	%r12d, %eax
	jge	 .L58
	cltq
	movslq	%r12d, %r11
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L59
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L60
	movq	%r9, %rsi
	andq	$-2, %rsi
	leaq	48(,%rax,4), %rdx
	addq	%r13, %rdx
	leaq	(%rbx,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%edi, %edi
	nopl	(%rax,%rax)
.L61:
	movdqa	-48(%rcx,%rdi,4), %xmm0
	movdqa	-32(%rcx,%rdi,4), %xmm1
	psubd	-48(%rdx,%rdi,4), %xmm0
	psubd	-32(%rdx,%rdi,4), %xmm1
	movdqa	%xmm0, -48(%rdx,%rdi,4)
	movdqa	%xmm1, -32(%rdx,%rdi,4)
	movdqa	-16(%rcx,%rdi,4), %xmm0
	movdqa	(%rcx,%rdi,4), %xmm1
	psubd	-16(%rdx,%rdi,4), %xmm0
	psubd	(%rdx,%rdi,4), %xmm1
	movdqa	%xmm0, -16(%rdx,%rdi,4)
	movdqa	%xmm1, (%rdx,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rsi
	jne	 .L61
	testb	$1, %r9b
	je	 .L62
.L69:
	addq	%rax, %rdi
	movdqa	(%rbx,%rdi,4), %xmm0
	movdqa	16(%rbx,%rdi,4), %xmm1
	psubd	(%r13,%rdi,4), %xmm0
	psubd	16(%r13,%rdi,4), %xmm1
	movdqa	%xmm0, (%r13,%rdi,4)
	movdqa	%xmm1, 16(%r13,%rdi,4)
.L62:
	cmpq	%r8, %r10
	je	 .L58
	addq	%r8, %rax
	nopl	(%rax,%rax)
.L59:
	movl	(%rbx,%rax,4), %ecx
	subl	(%r13,%rax,4), %ecx
	movl	%ecx, (%r13,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L59
	jmp	 .L58
.L32:
	xorl	%eax, %eax
	testb	$1, %dl
	jne	 .L63
	jmp	 .L34
.L54:
	movl	%r15d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	testq	%rcx, %rcx
	je	 .L64
	movq	%rdx, %rsi
	andq	$-2, %rsi
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L65:
	movdqa	(%rbx,%rcx,4), %xmm0
	movdqa	16(%rbx,%rcx,4), %xmm1
	psubd	(%r13,%rcx,4), %xmm0
	psubd	16(%r13,%rcx,4), %xmm1
	movdqa	%xmm0, (%r13,%rcx,4)
	movdqa	%xmm1, 16(%r13,%rcx,4)
	movdqa	32(%rbx,%rcx,4), %xmm0
	movdqa	48(%rbx,%rcx,4), %xmm1
	psubd	32(%r13,%rcx,4), %xmm0
	psubd	48(%r13,%rcx,4), %xmm1
	movdqa	%xmm0, 32(%r13,%rcx,4)
	movdqa	%xmm1, 48(%r13,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rsi
	jne	 .L65
	testb	$1, %dl
	je	 .L66
.L70:
	movdqa	(%rbx,%rcx,4), %xmm0
	movdqa	16(%rbx,%rcx,4), %xmm1
	psubd	(%r13,%rcx,4), %xmm0
	psubd	16(%r13,%rcx,4), %xmm1
	movdqa	%xmm0, (%r13,%rcx,4)
	movdqa	%xmm1, 16(%r13,%rcx,4)
.L66:
	cmpq	%r15, %rax
	je	 .L58
	nopw	(%rax,%rax)
.L55:
	movl	(%rbx,%rax,4), %ecx
	subl	(%r13,%rax,4), %ecx
	movl	%ecx, (%r13,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r15
	jne	 .L55
.L58:
	testb	%r14b, %r14b
	je	 .L0
	shlq	$2, %r15
	movq	-56(%rbp), %rdi
	movq	%r13, %rsi
	movq	%r15, %rdx
	callq	 .L0
.L0:
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L44:
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	 .L67
	jmp	 .L46
.L47:
	xorl	%eax, %eax
	testb	$1, %dl
	jne	 .L68
	jmp	 .L49
.L60:
	xorl	%edi, %edi
	testb	$1, %r9b
	jne	 .L69
	jmp	 .L62
.L64:
	xorl	%ecx, %ecx
	testb	$1, %dl
	jne	 .L70
	jmp	 .L66