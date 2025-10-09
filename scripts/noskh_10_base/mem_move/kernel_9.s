mem_move:
	.cfi_startproc
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	%rdi, %rax
	cmpq	%rsi, %rdi
	jae	 .L0
	testq	%rdx, %rdx
	je	 .L1
	cmpq	$8, %rdx
	jb	 .L2
	leaq	(%rsi,%rdx), %rcx
	cmpq	%rax, %rcx
	jbe	 .L3
	leaq	(%rax,%rdx), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L3
.L2:
	movq	%rsi, %rdi
	movq	%rax, %rcx
.L32:
	movq	%rdx, %r9
.L25:
	leaq	-1(%r9), %r8
	movq	%r9, %rbx
	andq	$7, %rbx
	je	 .L4
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	movzbl	(%rdi,%rsi), %edx
	movb	%dl, (%rcx,%rsi)
	addq	$1, %rsi
	cmpq	%rsi, %rbx
	jne	 .L5
	addq	%rsi, %rdi
	addq	%rsi, %rcx
	subq	%rsi, %r9
.L4:
	cmpq	$7, %r8
	jb	 .L1
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L6:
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
	jne	 .L6
	jmp	 .L1
.L0:
	testq	%rdx, %rdx
	je	 .L1
	leaq	(%rsi,%rdx), %r9
	leaq	(%rax,%rdx), %r8
	cmpq	$4, %rdx
	jb	 .L7
	cmpq	%rax, %r9
	jbe	 .L8
	cmpq	%rsi, %r8
	jbe	 .L8
.L7:
	movq	%r9, %rsi
	movq	%r8, %rdi
	movq	%rdx, %r10
.L31:
	leaq	-1(%r10), %r8
	movq	%r10, %rdx
	andq	$7, %rdx
	je	 .L9
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L10:
	movzbl	-1(%rsi), %ebx
	addq	$-1, %rsi
	movb	%bl, -1(%rdi)
	addq	$-1, %rdi
	addq	$1, %rcx
	cmpq	%rcx, %rdx
	jne	 .L10
	subq	%rcx, %r10
.L9:
	cmpq	$7, %r8
	jb	 .L1
	negq	%r10
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L11:
	movzbl	-1(%rsi,%rcx), %edx
	movb	%dl, -1(%rdi,%rcx)
	movzbl	-2(%rsi,%rcx), %edx
	movb	%dl, -2(%rdi,%rcx)
	movzbl	-3(%rsi,%rcx), %edx
	movb	%dl, -3(%rdi,%rcx)
	movzbl	-4(%rsi,%rcx), %edx
	movb	%dl, -4(%rdi,%rcx)
	movzbl	-5(%rsi,%rcx), %edx
	movb	%dl, -5(%rdi,%rcx)
	movzbl	-6(%rsi,%rcx), %edx
	movb	%dl, -6(%rdi,%rcx)
	movzbl	-7(%rsi,%rcx), %edx
	movb	%dl, -7(%rdi,%rcx)
	movzbl	-8(%rsi,%rcx), %edx
	movb	%dl, -8(%rdi,%rcx)
	addq	$-8, %rcx
	cmpq	%rcx, %r10
	jne	 .L11
.L1:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.L3:
	cmpq	$32, %rdx
	jae	 .L12
	xorl	%r8d, %r8d
	jmp	 .L13
.L8:
	cmpq	$16, %rdx
	jae	 .L14
	xorl	%ecx, %ecx
	jmp	 .L15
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
	jae	 .L16
	xorl	%ecx, %ecx
	jmp	 .L17
.L14:
	movq	%rdx, %rcx
	andq	$-16, %rcx
	leaq	-16(%rcx), %rdi
	movq	%rdi, %r11
	shrq	$4, %r11
	addq	$1, %r11
	movl	%r11d, %r10d
	andl	$3, %r10d
	cmpq	$48, %rdi
	jae	 .L18
	xorl	%edi, %edi
	jmp	 .L19
.L16:
	andq	$-4, %rdi
	xorl	%ecx, %ecx
	nop
.L20:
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
	jne	 .L20
.L17:
	testq	%r9, %r9
	je	 .L21
	leaq	(%rax,%rcx), %rdi
	addq	$16, %rdi
	addq	%rsi, %rcx
	addq	$16, %rcx
	shlq	$5, %r9
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L22:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%rdi,%rbx)
	movups	%xmm1, (%rdi,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r9
	jne	 .L22
.L21:
	cmpq	%rdx, %r8
	je	 .L1
	testb	$24, %dl
	je	 .L23
.L13:
	movq	%rdx, %r10
	andq	$-8, %r10
	leaq	(%rsi,%r10), %rdi
	leaq	(%rax,%r10), %rcx
	movl	%edx, %r9d
	andl	$7, %r9d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L24:
	movq	(%rsi,%r8), %rbx
	movq	%rbx, (%rax,%r8)
	addq	$8, %r8
	cmpq	%r8, %r10
	jne	 .L24
	cmpq	%rdx, %r10
	jne	 .L25
	jmp	 .L1
.L18:
	andq	$-4, %r11
	leaq	-16(%r9), %r14
	leaq	-16(%r8), %rbx
	xorl	%edi, %edi
	nopl	(%rax)
.L26:
	movups	(%r14,%rdi), %xmm0
	movups	%xmm0, (%rbx,%rdi)
	movups	-16(%r14,%rdi), %xmm0
	movups	%xmm0, -16(%rbx,%rdi)
	movups	-32(%r14,%rdi), %xmm0
	movups	%xmm0, -32(%rbx,%rdi)
	movups	-48(%r14,%rdi), %xmm0
	movups	%xmm0, -48(%rbx,%rdi)
	addq	$-64, %rdi
	addq	$-4, %r11
	jne	 .L26
	negq	%rdi
.L19:
	testq	%r10, %r10
	je	 .L27
	movq	%rdx, %rbx
	subq	%rdi, %rbx
	leaq	(%rax,%rbx), %r11
	addq	$-16, %r11
	addq	%rbx, %rsi
	addq	$-16, %rsi
	shlq	$4, %r10
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L28:
	movups	(%rsi,%rbx), %xmm0
	movups	%xmm0, (%r11,%rbx)
	addq	$-16, %rbx
	movq	%r10, %rdi
	addq	%rbx, %rdi
	jne	 .L28
.L27:
	cmpq	%rdx, %rcx
	je	 .L1
	testb	$12, %dl
	je	 .L29
.L15:
	movq	%rdx, %r11
	andq	$-4, %r11
	movq	%r11, %rbx
	negq	%rbx
	movq	%r9, %rsi
	subq	%r11, %rsi
	movq	%r8, %rdi
	subq	%r11, %rdi
	movl	%edx, %r10d
	andl	$3, %r10d
	negq	%rcx
nopw	%cs:(%rax,%rax)
.L30:
	movl	-4(%r9,%rcx), %ebp
	movl	%ebp, -4(%r8,%rcx)
	addq	$-4, %rcx
	cmpq	%rcx, %rbx
	jne	 .L30
	cmpq	%rdx, %r11
	jne	 .L31
	jmp	 .L1
.L23:
	andl	$31, %edx
	leaq	(%rax,%r8), %rcx
	addq	%r8, %rsi
	movq	%rsi, %rdi
	jmp	 .L32
.L29:
	andl	$15, %edx
	subq	%rcx, %r8
	subq	%rcx, %r9
	jmp	 .L7