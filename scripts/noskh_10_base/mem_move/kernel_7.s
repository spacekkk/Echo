mem_move:
	.cfi_startproc
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	%rdi, %rax
	cmpq	%rsi, %rdi
	jb	 .L0
	leaq	(%rsi,%rdx), %rdi
	cmpq	%rax, %rdi
	jbe	 .L0
	leaq	(%rax,%rdx), %r8
	cmpq	$8, %rdx
	jb	 .L1
	leaq	-8(%rdx), %r11
	cmpq	$24, %r11
	jb	 .L2
	movl	%edx, %ecx
	andl	$7, %ecx
	leaq	(%rax,%rcx), %rbx
	cmpq	%rdi, %rbx
	jae	 .L3
	addq	%rsi, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L3:
	shrq	$3, %r11
	addq	$1, %r11
	movq	%r11, %r9
	andq	$-4, %r9
	leaq	-4(%r9), %rcx
	movq	%rcx, %r10
	shrq	$2, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L4
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rsi,%rdx), %r14
	addq	$-16, %r14
	leaq	(%rax,%rdx), %rbx
	addq	$-16, %rbx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movups	-16(%r14,%rsi,8), %xmm0
	movups	(%r14,%rsi,8), %xmm1
	movups	%xmm1, (%rbx,%rsi,8)
	movups	%xmm0, -16(%rbx,%rsi,8)
	movups	-48(%r14,%rsi,8), %xmm0
	movups	-32(%r14,%rsi,8), %xmm1
	movups	%xmm1, -32(%rbx,%rsi,8)
	movups	%xmm0, -48(%rbx,%rsi,8)
	addq	$-8, %rsi
	addq	$-2, %rcx
	jne	 .L5
	negq	%rsi
	jmp	 .L6
.L0:
	cmpq	$8, %rdx
	jb	 .L7
	leaq	-8(%rdx), %r10
	cmpq	$24, %r10
	jb	 .L8
	movq	%rdx, %rcx
	andq	$-8, %rcx
	leaq	(%rsi,%rcx), %rdi
	cmpq	%rax, %rdi
	jbe	 .L9
	addq	%rax, %rcx
	cmpq	%rsi, %rcx
	jbe	 .L9
.L8:
	movq	%rax, %r9
	nop
.L10:
	movq	(%rsi), %rcx
	movq	%rcx, (%r9)
	addq	$8, %r9
	addq	$8, %rsi
	addq	$-8, %rdx
	cmpq	$7, %rdx
	ja	 .L10
.L23:
	testq	%rdx, %rdx
	jne	 .L11
	jmp	 .L12
.L7:
	movq	%rax, %r9
	testq	%rdx, %rdx
	je	 .L12
.L11:
	cmpq	$8, %rdx
	jb	 .L13
	leaq	(%rsi,%rdx), %rcx
	cmpq	%rcx, %r9
	jae	 .L14
	leaq	(%r9,%rdx), %rcx
	cmpq	%rcx, %rsi
	jae	 .L14
.L13:
	movq	%rsi, %rdi
	movq	%r9, %rcx
	movq	%rdx, %r10
.L32:
	leaq	-1(%r10), %r8
	movq	%r10, %rbx
	andq	$7, %rbx
	je	 .L15
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
.L16:
	movzbl	(%rdi,%rsi), %edx
	movb	%dl, (%rcx,%rsi)
	addq	$1, %rsi
	cmpq	%rsi, %rbx
	jne	 .L16
	addq	%rsi, %rdi
	addq	%rsi, %rcx
	subq	%rsi, %r10
.L15:
	cmpq	$7, %r8
	jb	 .L12
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L17:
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
	cmpq	%rdx, %r10
	jne	 .L17
	jmp	 .L12
.L14:
	cmpq	$32, %rdx
	jae	 .L18
	xorl	%r8d, %r8d
	jmp	 .L19
.L9:
	shrq	$3, %r10
	addq	$1, %r10
	movq	%r10, %r8
	andq	$-4, %r8
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L20
	movq	%r9, %rcx
	andq	$-2, %rcx
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
.L21:
	movups	(%rsi,%rdi,8), %xmm0
	movups	16(%rsi,%rdi,8), %xmm1
	movups	%xmm0, (%rax,%rdi,8)
	movups	%xmm1, 16(%rax,%rdi,8)
	movups	32(%rsi,%rdi,8), %xmm0
	movups	48(%rsi,%rdi,8), %xmm1
	movups	%xmm0, 32(%rax,%rdi,8)
	movups	%xmm1, 48(%rax,%rdi,8)
	addq	$8, %rdi
	addq	$-2, %rcx
	jne	 .L21
	leaq	(,%r8,8), %rcx
	testb	$1, %r9b
	je	 .L22
.L26:
	movups	(%rsi,%rdi,8), %xmm0
	movups	16(%rsi,%rdi,8), %xmm1
	movups	%xmm0, (%rax,%rdi,8)
	movups	%xmm1, 16(%rax,%rdi,8)
.L22:
	leaq	(%rsi,%r8,8), %rsi
	leaq	(%rax,%r8,8), %r9
	subq	%rcx, %rdx
	cmpq	%r8, %r10
	jne	 .L10
	jmp	 .L23
.L18:
	movq	%rdx, %r8
	andq	$-32, %r8
	leaq	-32(%r8), %rcx
	movq	%rcx, %rdi
	shrq	$5, %rdi
	addq	$1, %rdi
	movl	%edi, %r10d
	andl	$3, %r10d
	cmpq	$96, %rcx
	jae	 .L24
	xorl	%ecx, %ecx
	jmp	 .L25
.L20:
	xorl	%edi, %edi
	leaq	(,%r8,8), %rcx
	testb	$1, %r9b
	jne	 .L26
	jmp	 .L22
.L24:
	andq	$-4, %rdi
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L27:
	movups	(%rsi,%rcx), %xmm0
	movups	16(%rsi,%rcx), %xmm1
	movups	%xmm0, (%r9,%rcx)
	movups	%xmm1, 16(%r9,%rcx)
	movups	32(%rsi,%rcx), %xmm0
	movups	48(%rsi,%rcx), %xmm1
	movups	%xmm0, 32(%r9,%rcx)
	movups	%xmm1, 48(%r9,%rcx)
	movups	64(%rsi,%rcx), %xmm0
	movups	80(%rsi,%rcx), %xmm1
	movups	%xmm0, 64(%r9,%rcx)
	movups	%xmm1, 80(%r9,%rcx)
	movups	96(%rsi,%rcx), %xmm0
	movups	112(%rsi,%rcx), %xmm1
	movups	%xmm0, 96(%r9,%rcx)
	movups	%xmm1, 112(%r9,%rcx)
	subq	$-128, %rcx
	addq	$-4, %rdi
	jne	 .L27
.L25:
	testq	%r10, %r10
	je	 .L28
	leaq	(%r9,%rcx), %rdi
	addq	$16, %rdi
	addq	%rsi, %rcx
	addq	$16, %rcx
	shlq	$5, %r10
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L29:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%rdi,%rbx)
	movups	%xmm1, (%rdi,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	 .L29
.L28:
	cmpq	%r8, %rdx
	je	 .L12
	testb	$24, %dl
	je	 .L30
.L19:
	movq	%rdx, %r11
	andq	$-8, %r11
	leaq	(%rsi,%r11), %rdi
	leaq	(%r9,%r11), %rcx
	movl	%edx, %r10d
	andl	$7, %r10d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L31:
	movq	(%rsi,%r8), %rbx
	movq	%rbx, (%r9,%r8)
	addq	$8, %r8
	cmpq	%r8, %r11
	jne	 .L31
	cmpq	%r11, %rdx
	jne	 .L32
	jmp	 .L12
.L4:
	xorl	%esi, %esi
.L6:
	leaq	(,%r9,8), %rcx
	testb	$1, %r10b
	je	 .L33
	shlq	$3, %rsi
	movq	%rdi, %rbx
	subq	%rsi, %rbx
	movq	%r8, %r10
	subq	%rsi, %r10
	movups	-32(%rbx), %xmm0
	movups	-16(%rbx), %xmm1
	movups	%xmm1, -16(%r10)
	movups	%xmm0, -32(%r10)
.L33:
	subq	%rcx, %rdi
	subq	%rcx, %r8
	subq	%rcx, %rdx
	cmpq	%r9, %r11
	je	 .L1
	nop
.L2:
	movq	-8(%rdi), %rcx
	addq	$-8, %rdi
	movq	%rcx, -8(%r8)
	addq	$-8, %r8
	addq	$-8, %rdx
	cmpq	$7, %rdx
	ja	 .L2
.L1:
	testq	%rdx, %rdx
	je	 .L12
	cmpq	$4, %rdx
	jb	 .L34
	movq	%r8, %rcx
	subq	%rdx, %rcx
	cmpq	%rdi, %rcx
	jae	 .L35
	movq	%rdi, %rcx
	subq	%rdx, %rcx
	cmpq	%r8, %rcx
	jae	 .L35
.L34:
	movq	%rdi, %rcx
	movq	%r8, %rsi
	movq	%rdx, %r10
.L48:
	leaq	-1(%r10), %r8
	movq	%r10, %rdi
	andq	$7, %rdi
	je	 .L36
	xorl	%edx, %edx
	nop
.L37:
	movzbl	-1(%rcx), %ebx
	addq	$-1, %rcx
	movb	%bl, -1(%rsi)
	addq	$-1, %rsi
	addq	$1, %rdx
	cmpq	%rdx, %rdi
	jne	 .L37
	subq	%rdx, %r10
.L36:
	cmpq	$7, %r8
	jb	 .L12
	negq	%r10
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L38:
	movzbl	-1(%rcx,%rdx), %ebx
	movb	%bl, -1(%rsi,%rdx)
	movzbl	-2(%rcx,%rdx), %ebx
	movb	%bl, -2(%rsi,%rdx)
	movzbl	-3(%rcx,%rdx), %ebx
	movb	%bl, -3(%rsi,%rdx)
	movzbl	-4(%rcx,%rdx), %ebx
	movb	%bl, -4(%rsi,%rdx)
	movzbl	-5(%rcx,%rdx), %ebx
	movb	%bl, -5(%rsi,%rdx)
	movzbl	-6(%rcx,%rdx), %ebx
	movb	%bl, -6(%rsi,%rdx)
	movzbl	-7(%rcx,%rdx), %ebx
	movb	%bl, -7(%rsi,%rdx)
	movzbl	-8(%rcx,%rdx), %ebx
	movb	%bl, -8(%rsi,%rdx)
	addq	$-8, %rdx
	cmpq	%rdx, %r10
	jne	 .L38
.L12:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.L35:
	cmpq	$16, %rdx
	jae	 .L39
	xorl	%r9d, %r9d
	jmp	 .L40
.L39:
	movq	%rdx, %r9
	andq	$-16, %r9
	leaq	-16(%r9), %rsi
	movq	%rsi, %rcx
	shrq	$4, %rcx
	addq	$1, %rcx
	movl	%ecx, %r10d
	andl	$3, %r10d
	cmpq	$48, %rsi
	jae	 .L41
	xorl	%esi, %esi
	jmp	 .L42
.L30:
	andl	$31, %edx
	addq	%r8, %r9
	addq	%r8, %rsi
	jmp	 .L13
.L41:
	andq	$-4, %rcx
	xorl	%esi, %esi
	nop
.L43:
	movups	-16(%rdi,%rsi), %xmm0
	movups	%xmm0, -16(%r8,%rsi)
	movups	-32(%rdi,%rsi), %xmm0
	movups	%xmm0, -32(%r8,%rsi)
	movups	-48(%rdi,%rsi), %xmm0
	movups	%xmm0, -48(%r8,%rsi)
	movups	-64(%rdi,%rsi), %xmm0
	movups	%xmm0, -64(%r8,%rsi)
	addq	$-64, %rsi
	addq	$-4, %rcx
	jne	 .L43
	negq	%rsi
.L42:
	testq	%r10, %r10
	je	 .L44
	movq	$-16, %rcx
	subq	%rsi, %rcx
	leaq	(%r8,%rcx), %r11
	addq	%rdi, %rcx
	shlq	$4, %r10
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nop
.L45:
	movups	(%rcx,%rbx), %xmm0
	movups	%xmm0, (%r11,%rbx)
	addq	$-16, %rbx
	movq	%r10, %rsi
	addq	%rbx, %rsi
	jne	 .L45
.L44:
	cmpq	%r9, %rdx
	je	 .L12
	testb	$12, %dl
	je	 .L46
.L40:
	movq	%rdx, %r11
	andq	$-4, %r11
	movq	%r11, %rbx
	negq	%rbx
	movq	%rdi, %rcx
	subq	%r11, %rcx
	movq	%r8, %rsi
	subq	%r11, %rsi
	movl	%edx, %r10d
	andl	$3, %r10d
	negq	%r9
nopw	%cs:(%rax,%rax)
.L47:
	movl	-4(%rdi,%r9), %ebp
	movl	%ebp, -4(%r8,%r9)
	addq	$-4, %r9
	cmpq	%r9, %rbx
	jne	 .L47
	cmpq	%r11, %rdx
	jne	 .L48
	jmp	 .L12
.L46:
	andl	$15, %edx
	subq	%r9, %r8
	subq	%r9, %rdi
	jmp	 .L34