vcopy:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testq	%rdx, %rdx
	jle	 .L0
	cmpq	$8, %rdx
	jb	 .L1
	leaq	(%rsi,%rdx,4), %r10
	leaq	(%rdi,%rdx,4), %r8
	cmpq	%rdi, %r10
	jbe	 .L2
	cmpq	%rsi, %r8
	jbe	 .L2
.L1:
	cmpq	$8, %rdx
	jb	 .L3
	leaq	(%rsi,%rdx,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L4
	leaq	(%rdi,%rdx,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L4
.L3:
	xorl	%eax, %eax
.L18:
	movq	%rax, %r8
	notq	%r8
	addq	%rdx, %r8
	movq	%rdx, %rbx
	andq	$3, %rbx
	je	 .L5
.L6:
	movl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L6
.L5:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L7:
	movl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	 .L7
	jmp	 .L0
.L2:
	leaq	-8(%rdx), %r9
	shrq	$3, %r9
	leaq	1(%r9), %rbx
	movq	%rdi, %rcx
	movq	%rsi, %rax
	nop
.L8:
	movups	(%rax), %xmm0
	movups	16(%rax), %xmm1
	movups	%xmm0, (%rcx)
	movups	%xmm1, 16(%rcx)
	movups	32(%rax), %xmm0
	movups	48(%rax), %xmm1
	movups	%xmm0, 32(%rcx)
	movups	%xmm1, 48(%rcx)
	movups	64(%rax), %xmm0
	movups	80(%rax), %xmm1
	movups	%xmm0, 64(%rcx)
	movups	%xmm1, 80(%rcx)
	movups	96(%rax), %xmm0
	movups	112(%rax), %xmm1
	movups	%xmm0, 96(%rcx)
	movups	%xmm1, 112(%rcx)
	subq	$-128, %rax
	subq	$-128, %rcx
	addq	$-1, %rbx
	jne	 .L8
	leal	8(,%r9,8), %eax
	cltq
	cmpq	%rdx, %rax
	jge	 .L0
	movq	%rdx, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L9
	leaq	(%rdi,%rax,4), %rcx
	cmpq	%r10, %rcx
	jae	 .L10
	leaq	(%rsi,%rax,4), %rcx
	cmpq	%r8, %rcx
	jb	 .L9
.L10:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	movl	%r11d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rcx
	jae	 .L11
	xorl	%ecx, %ecx
	jmp	 .L12
.L4:
	movq	%rdx, %rax
	andq	$-8, %rax
	leaq	-8(%rax), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$3, %r8d
	cmpq	$24, %rcx
	jae	 .L13
	xorl	%ecx, %ecx
	jmp	 .L14
.L13:
	andq	$-4, %r9
	xorl	%ecx, %ecx
.L15:
	movups	(%rsi,%rcx,4), %xmm0
	movups	16(%rsi,%rcx,4), %xmm1
	movups	%xmm0, (%rdi,%rcx,4)
	movups	%xmm1, 16(%rdi,%rcx,4)
	movups	32(%rsi,%rcx,4), %xmm0
	movups	48(%rsi,%rcx,4), %xmm1
	movups	%xmm0, 32(%rdi,%rcx,4)
	movups	%xmm1, 48(%rdi,%rcx,4)
	movups	64(%rsi,%rcx,4), %xmm0
	movups	80(%rsi,%rcx,4), %xmm1
	movups	%xmm0, 64(%rdi,%rcx,4)
	movups	%xmm1, 80(%rdi,%rcx,4)
	movups	96(%rsi,%rcx,4), %xmm0
	movups	112(%rsi,%rcx,4), %xmm1
	movups	%xmm0, 96(%rdi,%rcx,4)
	movups	%xmm1, 112(%rdi,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %r9
	jne	 .L15
.L14:
	testq	%r8, %r8
	je	 .L16
	leaq	(%rdi,%rcx,4), %r9
	addq	$16, %r9
	leaq	(%rsi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r8
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L17:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%r9,%rbx)
	movups	%xmm1, (%r9,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r8
	jne	 .L17
.L16:
	cmpq	%rdx, %rax
	je	 .L0
	jmp	 .L18
.L11:
	andq	$-4, %r11
	leaq	(%rdi,%rax,4), %r14
	addq	$112, %r14
	leaq	(%rsi,%rax,4), %rbx
	addq	$112, %rbx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L19:
	movups	-112(%rbx,%rcx,4), %xmm0
	movups	-96(%rbx,%rcx,4), %xmm1
	movups	%xmm0, -112(%r14,%rcx,4)
	movups	%xmm1, -96(%r14,%rcx,4)
	movups	-80(%rbx,%rcx,4), %xmm0
	movups	-64(%rbx,%rcx,4), %xmm1
	movups	%xmm0, -80(%r14,%rcx,4)
	movups	%xmm1, -64(%r14,%rcx,4)
	movups	-48(%rbx,%rcx,4), %xmm0
	movups	-32(%rbx,%rcx,4), %xmm1
	movups	%xmm0, -48(%r14,%rcx,4)
	movups	%xmm1, -32(%r14,%rcx,4)
	movups	-16(%rbx,%rcx,4), %xmm0
	movups	(%rbx,%rcx,4), %xmm1
	movups	%xmm0, -16(%r14,%rcx,4)
	movups	%xmm1, (%r14,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %r11
	jne	 .L19
.L12:
	testq	%r10, %r10
	je	 .L20
	addq	%rax, %rcx
	leaq	(%rdi,%rcx,4), %r11
	addq	$16, %r11
	leaq	(%rsi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r10
	xorl	%ebx, %ebx
	nop
.L21:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%r11,%rbx)
	movups	%xmm1, (%r11,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	 .L21
.L20:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L9:
	movl	%edx, %ebx
	subl	%eax, %ebx
	movq	%rax, %r8
	notq	%r8
	addq	%rdx, %r8
	andq	$3, %rbx
	je	 .L22
	nopl	(%rax,%rax)
.L23:
	movl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L23
.L22:
	cmpq	$3, %r8
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L24:
	movl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	 .L24
.L0:
	popq	%rbx
	popq	%r14
	retq