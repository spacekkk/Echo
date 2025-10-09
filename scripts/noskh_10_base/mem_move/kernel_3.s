mem_move:
	.cfi_startproc
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	%rdi, %rax
	cmpq	%rdi, %rsi
	jae	 .L0
	leaq	(%rsi,%rdx), %r9
	cmpq	%rax, %r9
	jbe	 .L0
	testq	%rdx, %rdx
	je	 .L1
	leaq	(%rax,%rdx), %r8
	cmpq	$4, %rdx
	jb	 .L2
	cmpq	%rax, %r9
	jbe	 .L3
	cmpq	%rsi, %r8
	jbe	 .L3
.L2:
	movq	%r9, %rsi
	movq	%r8, %rcx
	movq	%rdx, %r10
.L32:
	leaq	-1(%r10), %r8
	movq	%r10, %rdi
	andq	$7, %rdi
	je	 .L4
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L5:
	movzbl	-1(%rsi), %ebx
	addq	$-1, %rsi
	movb	%bl, -1(%rcx)
	addq	$-1, %rcx
	addq	$1, %rdx
	cmpq	%rdx, %rdi
	jne	 .L5
	subq	%rdx, %r10
.L4:
	cmpq	$7, %r8
	jb	 .L1
	negq	%r10
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L6:
	movzbl	-1(%rsi,%rdx), %ebx
	movb	%bl, -1(%rcx,%rdx)
	movzbl	-2(%rsi,%rdx), %ebx
	movb	%bl, -2(%rcx,%rdx)
	movzbl	-3(%rsi,%rdx), %ebx
	movb	%bl, -3(%rcx,%rdx)
	movzbl	-4(%rsi,%rdx), %ebx
	movb	%bl, -4(%rcx,%rdx)
	movzbl	-5(%rsi,%rdx), %ebx
	movb	%bl, -5(%rcx,%rdx)
	movzbl	-6(%rsi,%rdx), %ebx
	movb	%bl, -6(%rcx,%rdx)
	movzbl	-7(%rsi,%rdx), %ebx
	movb	%bl, -7(%rcx,%rdx)
	movzbl	-8(%rsi,%rdx), %ebx
	movb	%bl, -8(%rcx,%rdx)
	addq	$-8, %rdx
	cmpq	%rdx, %r10
	jne	 .L6
	jmp	 .L1
.L0:
	testq	%rdx, %rdx
	je	 .L1
	cmpq	$8, %rdx
	jb	 .L7
	leaq	(%rsi,%rdx), %rcx
	cmpq	%rax, %rcx
	jbe	 .L8
	leaq	(%rax,%rdx), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L8
.L7:
	movq	%rsi, %rdi
	movq	%rax, %rcx
.L26:
	movq	%rdx, %r9
.L23:
	leaq	-1(%r9), %rbp
	movq	%r9, %rbx
	andq	$7, %rbx
	je	 .L9
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L10:
	movzbl	(%rdi,%rsi), %edx
	movb	%dl, (%rcx,%rsi)
	addq	$1, %rsi
	cmpq	%rsi, %rbx
	jne	 .L10
	addq	%rsi, %rdi
	addq	%rsi, %rcx
	subq	%rsi, %r9
.L9:
	cmpq	$7, %rbp
	jb	 .L1
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L11:
	movzbl	(%rdi,%rdx), %ebx
	movb	%bl, (%rcx,%rdx)
	movzbl	1(%rdi,%rdx), %ebx
	movb	%bl, 1(%rcx,%rdx)
	movzbl	2(%rdi,%rdx), %ebx
	movb	%bl, 2(%rcx,%rdx)
	movzbl	3(%rdi,%rdx), %ebx
	movb	%bl, 3(%rcx,%rdx)
	movzbl	4(%rdi,%rdx), %ebx
	movb	%bl, 4(%rcx,%rdx)
	movzbl	5(%rdi,%rdx), %ebx
	movb	%bl, 5(%rcx,%rdx)
	movzbl	6(%rdi,%rdx), %ebx
	movb	%bl, 6(%rcx,%rdx)
	movzbl	7(%rdi,%rdx), %ebx
	movb	%bl, 7(%rcx,%rdx)
	addq	$8, %rdx
	cmpq	%rdx, %r9
	jne	 .L11
.L1:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.L8:
	cmpq	$32, %rdx
	jae	 .L12
	xorl	%r8d, %r8d
	jmp	 .L13
.L12:
	movq	%rdx, %r8
	andq	$-32, %r8
	leaq	-32(%r8), %rcx
	movq	%rcx, %rdi
	shrq	$5, %rdi
	addq	$1, %rdi
	movl	%edi, %r9d
	andl	$3, %r9d
	cmpq	$96, %rcx
	jae	 .L14
	xorl	%ecx, %ecx
	jmp	 .L15
.L3:
	cmpq	$16, %rdx
	jae	 .L16
	xorl	%edi, %edi
	jmp	 .L17
.L14:
	andq	$-4, %rdi
	xorl	%ecx, %ecx
.L18:
	movups	(%rsi,%rcx), %xmm0
	movups	16(%rsi,%rcx), %xmm1
	movups	%xmm0, (%rax,%rcx)
	movups	%xmm1, 16(%rax,%rcx)
	movups	32(%rsi,%rcx), %xmm0
	movups	48(%rsi,%rcx), %xmm1
	movups	%xmm0, 32(%rax,%rcx)
	movups	%xmm1, 48(%rax,%rcx)
	movups	64(%rsi,%rcx), %xmm0
	movups	80(%rsi,%rcx), %xmm1
	movups	%xmm0, 64(%rax,%rcx)
	movups	%xmm1, 80(%rax,%rcx)
	movups	96(%rsi,%rcx), %xmm0
	movups	112(%rsi,%rcx), %xmm1
	movups	%xmm0, 96(%rax,%rcx)
	movups	%xmm1, 112(%rax,%rcx)
	subq	$-128, %rcx
	addq	$-4, %rdi
	jne	 .L18
.L15:
	testq	%r9, %r9
	je	 .L19
	leaq	(%rax,%rcx), %rdi
	addq	$16, %rdi
	addq	%rsi, %rcx
	addq	$16, %rcx
	shlq	$5, %r9
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L20:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%rdi,%rbx)
	movups	%xmm1, (%rdi,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r9
	jne	 .L20
.L19:
	cmpq	%rdx, %r8
	je	 .L1
	testb	$24, %dl
	je	 .L21
.L13:
	movq	%rdx, %rbx
	andq	$-8, %rbx
	leaq	(%rsi,%rbx), %rdi
	leaq	(%rax,%rbx), %rcx
	movl	%edx, %r9d
	andl	$7, %r9d
	nop
.L22:
	movq	(%rsi,%r8), %rbp
	movq	%rbp, (%rax,%r8)
	addq	$8, %r8
	cmpq	%r8, %rbx
	jne	 .L22
	cmpq	%rdx, %rbx
	jne	 .L23
	jmp	 .L1
.L16:
	movq	%rdx, %rdi
	andq	$-16, %rdi
	leaq	-16(%rdi), %rcx
	movq	%rcx, %r11
	shrq	$4, %r11
	addq	$1, %r11
	movl	%r11d, %r10d
	andl	$3, %r10d
	cmpq	$48, %rcx
	jae	 .L24
	xorl	%ecx, %ecx
	jmp	 .L25
.L21:
	andl	$31, %edx
	leaq	(%rax,%r8), %rcx
	addq	%r8, %rsi
	movq	%rsi, %rdi
	jmp	 .L26
.L24:
	andq	$-4, %r11
	leaq	-16(%r9), %r14
	leaq	-16(%r8), %rbx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L27:
	movups	(%r14,%rcx), %xmm0
	movups	%xmm0, (%rbx,%rcx)
	movups	-16(%r14,%rcx), %xmm0
	movups	%xmm0, -16(%rbx,%rcx)
	movups	-32(%r14,%rcx), %xmm0
	movups	%xmm0, -32(%rbx,%rcx)
	movups	-48(%r14,%rcx), %xmm0
	movups	%xmm0, -48(%rbx,%rcx)
	addq	$-64, %rcx
	addq	$-4, %r11
	jne	 .L27
	negq	%rcx
.L25:
	testq	%r10, %r10
	je	 .L28
	movq	%rdx, %rbx
	subq	%rcx, %rbx
	leaq	(%rax,%rbx), %r11
	addq	$-16, %r11
	addq	%rbx, %rsi
	addq	$-16, %rsi
	shlq	$4, %r10
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L29:
	movups	(%rsi,%rbx), %xmm0
	movups	%xmm0, (%r11,%rbx)
	addq	$-16, %rbx
	movq	%r10, %rcx
	addq	%rbx, %rcx
	jne	 .L29
.L28:
	cmpq	%rdx, %rdi
	je	 .L1
	testb	$12, %dl
	je	 .L30
.L17:
	movq	%rdx, %r11
	andq	$-4, %r11
	movq	%r11, %rbx
	negq	%rbx
	movq	%r9, %rsi
	subq	%r11, %rsi
	movq	%r8, %rcx
	subq	%r11, %rcx
	movl	%edx, %r10d
	andl	$3, %r10d
	negq	%rdi
nopw	%cs:(%rax,%rax)
.L31:
	movl	-4(%r9,%rdi), %ebp
	movl	%ebp, -4(%r8,%rdi)
	addq	$-4, %rdi
	cmpq	%rdi, %rbx
	jne	 .L31
	cmpq	%rdx, %r11
	jne	 .L32
	jmp	 .L1
.L30:
	andl	$15, %edx
	subq	%rdi, %r8
	subq	%rdi, %r9
	jmp	 .L2