mem_cpy:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	je	 .L0
	movl	%edx, %r8d
	andl	$-8, %r8d
	je	 .L1
	movl	%r8d, %r11d
	leaq	-1(%r11), %r9
	cmpq	$24, %r9
	jb	 .L2
	leaq	(%rsi,%r11), %rax
	cmpq	%rdi, %rax
	jbe	 .L3
	leaq	(%rdi,%r11), %rax
	cmpq	%rsi, %rax
	jbe	 .L3
.L2:
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movq	(%rsi,%rcx), %rax
	movq	%rax, (%rdi,%rcx)
	addq	$8, %rcx
	cmpq	%r11, %rcx
	jb	 .L4
.L1:
	cmpl	%edx, %r8d
	jae	 .L0
	movl	%edx, %eax
	andl	$-8, %eax
	addl	%r8d, %edx
	subl	%r8d, %edx
	movl	%edx, %r11d
	notl	%r11d
	orl	$7, %r11d
	addl	%edx, %r11d
	cmpl	$7, %r11d
	jb	 .L5
	leaq	(%rdi,%rax), %r8
	leaq	(%r11,%rax), %rcx
	leaq	(%rsi,%rax), %r9
	leaq	(%rsi,%rcx), %rbp
	addq	$1, %rbp
	cmpq	%rbp, %r8
	jae	 .L6
	addq	%rdi, %rcx
	addq	$1, %rcx
	cmpq	%rcx, %r9
	jb	 .L5
.L6:
	movabsq	$8589934560, %r10
	cmpl	$31, %r11d
	jae	 .L7
	xorl	%ecx, %ecx
	jmp	 .L8
.L3:
	shrq	$3, %r9
	addq	$1, %r9
	movq	%r9, %rcx
	andq	$-4, %rcx
	leaq	-4(%rcx), %rax
	movq	%rax, %rbx
	shrq	$2, %rbx
	addq	$1, %rbx
	movl	%ebx, %r10d
	andl	$3, %r10d
	cmpq	$12, %rax
	jae	 .L9
	xorl	%eax, %eax
	jmp	 .L10
.L9:
	andq	$-4, %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L11:
	movups	(%rsi,%rax,8), %xmm0
	movups	16(%rsi,%rax,8), %xmm1
	movups	%xmm0, (%rdi,%rax,8)
	movups	%xmm1, 16(%rdi,%rax,8)
	movups	32(%rsi,%rax,8), %xmm0
	movups	48(%rsi,%rax,8), %xmm1
	movups	%xmm0, 32(%rdi,%rax,8)
	movups	%xmm1, 48(%rdi,%rax,8)
	movups	64(%rsi,%rax,8), %xmm0
	movups	80(%rsi,%rax,8), %xmm1
	movups	%xmm0, 64(%rdi,%rax,8)
	movups	%xmm1, 80(%rdi,%rax,8)
	movups	96(%rsi,%rax,8), %xmm0
	movups	112(%rsi,%rax,8), %xmm1
	movups	%xmm0, 96(%rdi,%rax,8)
	movups	%xmm1, 112(%rdi,%rax,8)
	addq	$16, %rax
	addq	$-4, %rbx
	jne	 .L11
.L10:
	testq	%r10, %r10
	je	 .L12
	leaq	(%rdi,%rax,8), %rbx
	addq	$16, %rbx
	leaq	(%rsi,%rax,8), %rax
	addq	$16, %rax
	shlq	$5, %r10
	xorl	%ebp, %ebp
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L13:
	movups	-16(%rax,%rbp), %xmm0
	movups	(%rax,%rbp), %xmm1
	movups	%xmm0, -16(%rbx,%rbp)
	movups	%xmm1, (%rbx,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r10
	jne	 .L13
.L12:
	cmpq	%rcx, %r9
	je	 .L1
	shlq	$3, %rcx
	jmp	 .L4
.L7:
	leaq	1(%r11), %r14
	movq	%r14, %rcx
	andq	%r10, %rcx
	leaq	-32(%rcx), %rbx
	movq	%rbx, %r12
	shrq	$5, %r12
	addq	$1, %r12
	movl	%r12d, %r15d
	andl	$3, %r15d
	cmpq	$96, %rbx
	jae	 .L14
	xorl	%ebx, %ebx
	jmp	 .L15
.L14:
	andq	$-4, %r12
	leaq	(%rdi,%rax), %r13
	addq	$112, %r13
	leaq	(%rsi,%rax), %rbp
	addq	$112, %rbp
	xorl	%ebx, %ebx
.L16:
	movups	-112(%rbp,%rbx), %xmm0
	movups	-96(%rbp,%rbx), %xmm1
	movups	%xmm0, -112(%r13,%rbx)
	movups	%xmm1, -96(%r13,%rbx)
	movups	-80(%rbp,%rbx), %xmm0
	movups	-64(%rbp,%rbx), %xmm1
	movups	%xmm0, -80(%r13,%rbx)
	movups	%xmm1, -64(%r13,%rbx)
	movups	-48(%rbp,%rbx), %xmm0
	movups	-32(%rbp,%rbx), %xmm1
	movups	%xmm0, -48(%r13,%rbx)
	movups	%xmm1, -32(%r13,%rbx)
	movups	-16(%rbp,%rbx), %xmm0
	movups	(%rbp,%rbx), %xmm1
	movups	%xmm0, -16(%r13,%rbx)
	movups	%xmm1, (%r13,%rbx)
	subq	$-128, %rbx
	addq	$-4, %r12
	jne	 .L16
.L15:
	testq	%r15, %r15
	je	 .L17
	addq	%rax, %rbx
	leaq	(%rdi,%rbx), %r12
	addq	$16, %r12
	addq	%rsi, %rbx
	addq	$16, %rbx
	shlq	$5, %r15
	xorl	%ebp, %ebp
	nop
.L18:
	movups	-16(%rbx,%rbp), %xmm0
	movups	(%rbx,%rbp), %xmm1
	movups	%xmm0, -16(%r12,%rbp)
	movups	%xmm1, (%r12,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r15
	jne	 .L18
.L17:
	cmpq	%rcx, %r14
	je	 .L0
	testb	$24, %r14b
	je	 .L19
.L8:
	addq	$1, %r11
	addq	$24, %r10
	andq	%r11, %r10
	addq	%r10, %rax
	nopw	(%rax,%rax)
.L20:
	movq	(%r9,%rcx), %rbx
	movq	%rbx, (%r8,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %r10
	jne	 .L20
	cmpq	%r10, %r11
	jne	 .L5
	jmp	 .L0
.L19:
	addq	%rcx, %rax
.L5:
	movl	%edx, %ebp
	subl	%eax, %ebp
	movl	%eax, %ecx
	notl	%ecx
	addl	%edx, %ecx
	andl	$3, %ebp
	je	 .L21
	nopw	(%rax,%rax)
.L22:
	movzbl	(%rsi,%rax), %ebx
	movb	%bl, (%rdi,%rax)
	addq	$1, %rax
	addl	$-1, %ebp
	jne	 .L22
.L21:
	cmpl	$3, %ecx
	jb	 .L0
	movl	%edx, %ecx
	nopw	(%rax,%rax)
.L23:
	movzbl	(%rsi,%rax), %edx
	movb	%dl, (%rdi,%rax)
	movzbl	1(%rsi,%rax), %edx
	movb	%dl, 1(%rdi,%rax)
	movzbl	2(%rsi,%rax), %edx
	movb	%dl, 2(%rdi,%rax)
	movzbl	3(%rsi,%rax), %edx
	movb	%dl, 3(%rdi,%rax)
	addq	$4, %rax
	cmpl	%eax, %ecx
	jne	 .L23
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq