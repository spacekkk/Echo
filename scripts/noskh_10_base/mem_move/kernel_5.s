mem_move:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	cmpq	%rdi, %rsi
	jae	 .L0
	leaq	(%rsi,%rdx), %r9
	cmpq	%rdi, %r9
	jbe	 .L0
	testq	%rdx, %rdx
	je	 .L1
	leaq	(%rdi,%rdx), %r8
	cmpq	$4, %rdx
	jb	 .L2
	cmpq	%rdi, %r9
	jbe	 .L3
	cmpq	%rsi, %r8
	jbe	 .L3
.L2:
	movq	%r8, %rsi
	movq	%r9, %rdi
	movq	%rdx, %rax
.L31:
	leaq	-1(%rax), %r8
	movq	%rax, %rdx
	andq	$7, %rdx
	je	 .L4
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L5:
	movzbl	-1(%rdi), %ebx
	addq	$-1, %rdi
	movb	%bl, -1(%rsi)
	addq	$-1, %rsi
	addq	$1, %rcx
	cmpq	%rcx, %rdx
	jne	 .L5
	subq	%rcx, %rax
.L4:
	cmpq	$7, %r8
	jb	 .L1
	negq	%rax
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L6:
	movzbl	-1(%rdi,%rcx), %edx
	movb	%dl, -1(%rsi,%rcx)
	movzbl	-2(%rdi,%rcx), %edx
	movb	%dl, -2(%rsi,%rcx)
	movzbl	-3(%rdi,%rcx), %edx
	movb	%dl, -3(%rsi,%rcx)
	movzbl	-4(%rdi,%rcx), %edx
	movb	%dl, -4(%rsi,%rcx)
	movzbl	-5(%rdi,%rcx), %edx
	movb	%dl, -5(%rsi,%rcx)
	movzbl	-6(%rdi,%rcx), %edx
	movb	%dl, -6(%rsi,%rcx)
	movzbl	-7(%rdi,%rcx), %edx
	movb	%dl, -7(%rsi,%rcx)
	movzbl	-8(%rdi,%rcx), %edx
	movb	%dl, -8(%rsi,%rcx)
	addq	$-8, %rcx
	cmpq	%rcx, %rax
	jne	 .L6
	jmp	 .L1
.L0:
	testq	%rdx, %rdx
	je	 .L1
	cmpq	$8, %rdx
	jb	 .L7
	leaq	(%rsi,%rdx), %rax
	cmpq	%rdi, %rax
	jbe	 .L8
	leaq	(%rdi,%rdx), %rax
	cmpq	%rsi, %rax
	jbe	 .L8
.L7:
	movq	%rdi, %rcx
	movq	%rsi, %rax
	movq	%rdx, %r9
.L23:
	leaq	-1(%r9), %rdx
	movq	%r9, %rdi
	andq	$7, %rdi
	je	 .L9
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L10:
	movzbl	(%rax,%rsi), %ebx
	movb	%bl, (%rcx,%rsi)
	addq	$1, %rsi
	cmpq	%rsi, %rdi
	jne	 .L10
	addq	%rsi, %rcx
	addq	%rsi, %rax
	subq	%rsi, %r9
.L9:
	cmpq	$7, %rdx
	jb	 .L1
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L11:
	movzbl	(%rax,%rdx), %ebx
	movb	%bl, (%rcx,%rdx)
	movzbl	1(%rax,%rdx), %ebx
	movb	%bl, 1(%rcx,%rdx)
	movzbl	2(%rax,%rdx), %ebx
	movb	%bl, 2(%rcx,%rdx)
	movzbl	3(%rax,%rdx), %ebx
	movb	%bl, 3(%rcx,%rdx)
	movzbl	4(%rax,%rdx), %ebx
	movb	%bl, 4(%rcx,%rdx)
	movzbl	5(%rax,%rdx), %ebx
	movb	%bl, 5(%rcx,%rdx)
	movzbl	6(%rax,%rdx), %ebx
	movb	%bl, 6(%rcx,%rdx)
	movzbl	7(%rax,%rdx), %ebx
	movb	%bl, 7(%rcx,%rdx)
	addq	$8, %rdx
	cmpq	%rdx, %r9
	jne	 .L11
.L1:
	popq	%rbx
	popq	%r14
	retq
.L8:
	cmpq	$32, %rdx
	jae	 .L12
	xorl	%r8d, %r8d
	jmp	 .L13
.L12:
	movq	%rdx, %r8
	andq	$-32, %r8
	leaq	-32(%r8), %rax
	movq	%rax, %rcx
	shrq	$5, %rcx
	addq	$1, %rcx
	movl	%ecx, %r9d
	andl	$3, %r9d
	cmpq	$96, %rax
	jae	 .L14
	xorl	%eax, %eax
	jmp	 .L15
.L3:
	cmpq	$16, %rdx
	jae	 .L16
	xorl	%ecx, %ecx
	jmp	 .L17
.L14:
	andq	$-4, %rcx
	xorl	%eax, %eax
	nop
.L18:
	movups	(%rsi,%rax), %xmm0
	movups	16(%rsi,%rax), %xmm1
	movups	%xmm0, (%rdi,%rax)
	movups	%xmm1, 16(%rdi,%rax)
	movups	32(%rsi,%rax), %xmm0
	movups	48(%rsi,%rax), %xmm1
	movups	%xmm0, 32(%rdi,%rax)
	movups	%xmm1, 48(%rdi,%rax)
	movups	64(%rsi,%rax), %xmm0
	movups	80(%rsi,%rax), %xmm1
	movups	%xmm0, 64(%rdi,%rax)
	movups	%xmm1, 80(%rdi,%rax)
	movups	96(%rsi,%rax), %xmm0
	movups	112(%rsi,%rax), %xmm1
	movups	%xmm0, 96(%rdi,%rax)
	movups	%xmm1, 112(%rdi,%rax)
	subq	$-128, %rax
	addq	$-4, %rcx
	jne	 .L18
.L15:
	testq	%r9, %r9
	je	 .L19
	leaq	(%rsi,%rax), %rcx
	addq	$16, %rcx
	addq	%rdi, %rax
	addq	$16, %rax
	shlq	$5, %r9
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L20:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%rax,%rbx)
	movups	%xmm1, (%rax,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r9
	jne	 .L20
.L19:
	cmpq	%rdx, %r8
	je	 .L1
	testb	$24, %dl
	je	 .L21
.L13:
	movq	%rdx, %r10
	andq	$-8, %r10
	leaq	(%rdi,%r10), %rcx
	leaq	(%rsi,%r10), %rax
	movl	%edx, %r9d
	andl	$7, %r9d
	nop
.L22:
	movq	(%rsi,%r8), %rbx
	movq	%rbx, (%rdi,%r8)
	addq	$8, %r8
	cmpq	%r8, %r10
	jne	 .L22
	cmpq	%rdx, %r10
	jne	 .L23
	jmp	 .L1
.L16:
	movq	%rdx, %rcx
	andq	$-16, %rcx
	leaq	-16(%rcx), %rax
	movq	%rax, %r11
	shrq	$4, %r11
	addq	$1, %r11
	movl	%r11d, %r10d
	andl	$3, %r10d
	cmpq	$48, %rax
	jae	 .L24
	xorl	%eax, %eax
	jmp	 .L25
.L21:
	andl	$31, %edx
	addq	%r8, %rsi
	addq	%r8, %rdi
	jmp	 .L7
.L24:
	andq	$-4, %r11
	leaq	-16(%r9), %r14
	leaq	-16(%r8), %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L26:
	movups	(%r14,%rax), %xmm0
	movups	%xmm0, (%rbx,%rax)
	movups	-16(%r14,%rax), %xmm0
	movups	%xmm0, -16(%rbx,%rax)
	movups	-32(%r14,%rax), %xmm0
	movups	%xmm0, -32(%rbx,%rax)
	movups	-48(%r14,%rax), %xmm0
	movups	%xmm0, -48(%rbx,%rax)
	addq	$-64, %rax
	addq	$-4, %r11
	jne	 .L26
	negq	%rax
.L25:
	testq	%r10, %r10
	je	 .L27
	movq	%rdx, %rbx
	subq	%rax, %rbx
	leaq	(%rsi,%rbx), %rax
	addq	$-16, %rax
	leaq	(%rdi,%rbx), %rsi
	addq	$-16, %rsi
	shlq	$4, %r10
	xorl	%edi, %edi
	nopl	(%rax,%rax)
.L28:
	movups	(%rax,%rdi), %xmm0
	movups	%xmm0, (%rsi,%rdi)
	addq	$-16, %rdi
	movq	%r10, %rbx
	addq	%rdi, %rbx
	jne	 .L28
.L27:
	cmpq	%rdx, %rcx
	je	 .L1
	testb	$12, %dl
	je	 .L29
.L17:
	movq	%rdx, %r10
	andq	$-4, %r10
	movq	%r10, %r11
	negq	%r11
	movq	%r8, %rsi
	subq	%r10, %rsi
	movq	%r9, %rdi
	subq	%r10, %rdi
	movl	%edx, %eax
	andl	$3, %eax
	negq	%rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L30:
	movl	-4(%r9,%rcx), %ebx
	movl	%ebx, -4(%r8,%rcx)
	addq	$-4, %rcx
	cmpq	%rcx, %r11
	jne	 .L30
	cmpq	%rdx, %r10
	jne	 .L31
	jmp	 .L1
.L29:
	andl	$15, %edx
	subq	%rcx, %r9
	subq	%rcx, %r8
	jmp	 .L2