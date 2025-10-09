mem_move:
	.cfi_startproc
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
	xorl	%r11d, %r11d
.L24:
	movq	%r11, %r8
	notq	%r8
	addq	%rdx, %r8
	movq	%rdx, %rdi
	andq	$3, %rdi
	je	 .L4
	nopl	(%rax,%rax)
.L5:
	movzbl	(%rsi,%r11), %ecx
	movb	%cl, (%rax,%r11)
	addq	$1, %r11
	addq	$-1, %rdi
	jne	 .L5
.L4:
	cmpq	$3, %r8
	jb	 .L1
	nopl	(%rax)
.L6:
	movzbl	(%rsi,%r11), %ecx
	movb	%cl, (%rax,%r11)
	movzbl	1(%rsi,%r11), %ecx
	movb	%cl, 1(%rax,%r11)
	movzbl	2(%rsi,%r11), %ecx
	movb	%cl, 2(%rax,%r11)
	movzbl	3(%rsi,%r11), %ecx
	movb	%cl, 3(%rax,%r11)
	addq	$4, %r11
	cmpq	%r11, %rdx
	jne	 .L6
	jmp	 .L1
.L0:
	jbe	 .L1
	testq	%rdx, %rdx
	je	 .L1
	cmpq	$4, %rdx
	jb	 .L7
	leaq	(%rsi,%rdx), %rcx
	cmpq	%rax, %rcx
	jbe	 .L8
	leaq	(%rax,%rdx), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L8
.L7:
	movq	%rdx, %r9
.L31:
	leaq	-1(%r9), %rdx
	movq	%r9, %rdi
	andq	$3, %rdi
	je	 .L9
	nopw	(%rax,%rax)
.L10:
	leaq	-1(%r9), %rcx
	movzbl	-1(%rsi,%r9), %ebx
	movb	%bl, -1(%rax,%r9)
	movq	%rcx, %r9
	addq	$-1, %rdi
	jne	 .L10
	cmpq	$3, %rdx
	jae	 .L11
	jmp	 .L1
.L9:
	movq	%r9, %rcx
	cmpq	$3, %rdx
	jb	 .L1
.L11:
	movq	%rcx, %rdx
	nopl	(%rax)
.L12:
	movzbl	-1(%rsi,%rcx), %ebx
	movb	%bl, -1(%rax,%rcx)
	movzbl	-2(%rsi,%rcx), %ebx
	movb	%bl, -2(%rax,%rcx)
	movzbl	-3(%rsi,%rcx), %ebx
	movb	%bl, -3(%rax,%rcx)
	movzbl	-4(%rsi,%rcx), %ebx
	movb	%bl, -4(%rax,%rcx)
	addq	$-4, %rdx
	movq	%rdx, %rcx
	jne	 .L12
.L1:
	popq	%rbx
	retq
.L3:
	cmpq	$32, %rdx
	jae	 .L13
	xorl	%r11d, %r11d
	jmp	 .L14
.L8:
	cmpq	$16, %rdx
	jae	 .L15
	xorl	%ebx, %ebx
	jmp	 .L16
.L13:
	movq	%rdx, %r11
	andq	$-32, %r11
	leaq	-32(%r11), %rdi
	movq	%rdi, %r9
	shrq	$5, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$3, %r8d
	cmpq	$96, %rdi
	jae	 .L17
	xorl	%edi, %edi
	jmp	 .L18
.L15:
	movq	%rdx, %rbx
	andq	$-16, %rbx
	leaq	-16(%rbx), %rdi
	movq	%rdi, %r9
	shrq	$4, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$3, %r8d
	cmpq	$48, %rdi
	jae	 .L19
	xorl	%edi, %edi
	jmp	 .L20
.L17:
	andq	$-4, %r9
	xorl	%edi, %edi
	nopl	(%rax,%rax)
.L21:
	movups	(%rsi,%rdi), %xmm0
	movups	16(%rsi,%rdi), %xmm1
	movups	%xmm0, (%rax,%rdi)
	movups	%xmm1, 16(%rax,%rdi)
	movups	32(%rsi,%rdi), %xmm0
	movups	48(%rsi,%rdi), %xmm1
	movups	%xmm0, 32(%rax,%rdi)
	movups	%xmm1, 48(%rax,%rdi)
	movups	64(%rsi,%rdi), %xmm0
	movups	80(%rsi,%rdi), %xmm1
	movups	%xmm0, 64(%rax,%rdi)
	movups	%xmm1, 80(%rax,%rdi)
	movups	96(%rsi,%rdi), %xmm0
	movups	112(%rsi,%rdi), %xmm1
	movups	%xmm0, 96(%rax,%rdi)
	movups	%xmm1, 112(%rax,%rdi)
	subq	$-128, %rdi
	addq	$-4, %r9
	jne	 .L21
.L18:
	testq	%r8, %r8
	je	 .L22
	leaq	(%rax,%rdi), %r9
	addq	$16, %r9
	leaq	(%rsi,%rdi), %r10
	addq	$16, %r10
	shlq	$5, %r8
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L23:
	movups	-16(%r10,%rdi), %xmm0
	movups	(%r10,%rdi), %xmm1
	movups	%xmm0, -16(%r9,%rdi)
	movups	%xmm1, (%r9,%rdi)
	addq	$32, %rdi
	cmpq	%rdi, %r8
	jne	 .L23
.L22:
	cmpq	%rdx, %r11
	je	 .L1
	testb	$24, %dl
	je	 .L24
.L14:
	movq	%r11, %r8
	movq	%rdx, %r11
	andq	$-8, %r11
	nopl	(%rax,%rax)
.L25:
	movq	(%rsi,%r8), %rdi
	movq	%rdi, (%rax,%r8)
	addq	$8, %r8
	cmpq	%r8, %r11
	jne	 .L25
	cmpq	%rdx, %r11
	je	 .L1
	jmp	 .L24
.L19:
	andq	$-4, %r9
	leaq	(%rax,%rdx), %r10
	addq	$-16, %r10
	leaq	(%rsi,%rdx), %r11
	addq	$-16, %r11
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nop
.L26:
	movups	(%r11,%rdi), %xmm0
	movups	%xmm0, (%r10,%rdi)
	movups	-16(%r11,%rdi), %xmm0
	movups	%xmm0, -16(%r10,%rdi)
	movups	-32(%r11,%rdi), %xmm0
	movups	%xmm0, -32(%r10,%rdi)
	movups	-48(%r11,%rdi), %xmm0
	movups	%xmm0, -48(%r10,%rdi)
	addq	$-64, %rdi
	addq	$-4, %r9
	jne	 .L26
	negq	%rdi
.L20:
	testq	%r8, %r8
	je	 .L27
	movq	%rdx, %r10
	subq	%rdi, %r10
	leaq	(%rax,%r10), %r9
	addq	$-16, %r9
	addq	%rsi, %r10
	addq	$-16, %r10
	shlq	$4, %r8
	xorl	%edi, %edi
	nopl	(%rax,%rax)
.L28:
	movups	(%r10,%rdi), %xmm0
	movups	%xmm0, (%r9,%rdi)
	addq	$-16, %rdi
	movq	%r8, %rcx
	addq	%rdi, %rcx
	jne	 .L28
.L27:
	cmpq	%rdx, %rbx
	je	 .L1
	testb	$12, %dl
	je	 .L29
.L16:
	movq	%rdx, %r8
	andq	$-4, %r8
	movl	%edx, %r9d
	andl	$3, %r9d
	leaq	(%rax,%rdx), %r10
	addq	$-4, %r10
	negq	%rbx
	leaq	(%rsi,%rdx), %r11
	addq	$-4, %r11
	movq	%r8, %rdi
	negq	%rdi
	nopl	(%rax,%rax)
.L30:
	movl	(%r11,%rbx), %ecx
	movl	%ecx, (%r10,%rbx)
	addq	$-4, %rbx
	cmpq	%rbx, %rdi
	jne	 .L30
	cmpq	%rdx, %r8
	jne	 .L31
	jmp	 .L1
.L29:
	andl	$15, %edx
	jmp	 .L7