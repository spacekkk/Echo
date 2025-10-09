swap:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r11d
	leaq	(%rdi,%r11,4), %r8
	leaq	(%rsi,%r11,4), %r9
	cmpq	%rsi, %r8
	jbe	 .L1
	cmpq	%rdi, %r9
	jbe	 .L1
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L2
	movl	$7, %eax
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movups	-28(%rdi,%rax,4), %xmm0
	movups	-12(%rdi,%rax,4), %xmm1
	movups	-28(%rsi,%rax,4), %xmm2
	movups	-12(%rsi,%rax,4), %xmm3
	movups	%xmm2, -28(%rdi,%rax,4)
	movups	%xmm3, -12(%rdi,%rax,4)
	movups	%xmm0, -28(%rsi,%rax,4)
	movups	%xmm1, -12(%rsi,%rax,4)
	addq	$8, %rax
	cmpq	%r11, %rax
	jb	 .L3
	addl	$-7, %eax
.L2:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %ecx
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L4
	leaq	(%rdi,%rcx,4), %rax
	cmpq	%r9, %rax
	jae	 .L5
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%r8, %rax
	jb	 .L4
.L5:
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L6
	movq	%r9, %r14
	andq	$-2, %r14
	leaq	(%rsi,%rcx,4), %rbx
	addq	$48, %rbx
	leaq	(%rdi,%rcx,4), %rax
	addq	$48, %rax
	xorl	%edx, %edx
	nopl	(%rax)
.L7:
	movups	-48(%rax,%rdx,4), %xmm0
	movups	-32(%rax,%rdx,4), %xmm1
	movups	-48(%rbx,%rdx,4), %xmm2
	movups	-32(%rbx,%rdx,4), %xmm3
	movups	%xmm2, -48(%rax,%rdx,4)
	movups	%xmm3, -32(%rax,%rdx,4)
	movups	%xmm0, -48(%rbx,%rdx,4)
	movups	%xmm1, -32(%rbx,%rdx,4)
	movups	-16(%rax,%rdx,4), %xmm0
	movups	(%rax,%rdx,4), %xmm1
	movups	-16(%rbx,%rdx,4), %xmm2
	movups	(%rbx,%rdx,4), %xmm3
	movups	%xmm2, -16(%rax,%rdx,4)
	movups	%xmm3, (%rax,%rdx,4)
	movups	%xmm0, -16(%rbx,%rdx,4)
	movups	%xmm1, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %r14
	jne	 .L7
	jmp	 .L8
.L1:
	cmpl	$8, %edx
	jb	 .L9
	cmpq	%rdi, %r9
	jbe	 .L10
	cmpq	%rsi, %r8
	jbe	 .L10
.L9:
	xorl	%ecx, %ecx
.L16:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r11b
	je	 .L11
	movl	(%rdi,%rcx,4), %edx
	movl	(%rsi,%rcx,4), %ebx
	movl	%ebx, (%rdi,%rcx,4)
	movl	%edx, (%rsi,%rcx,4)
	orq	$1, %rcx
.L11:
	addq	%r11, %rax
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L12:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	%eax, 4(%rsi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r11
	jne	 .L12
	jmp	 .L0
.L10:
	movl	%r11d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L13
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L14:
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
	movups	32(%rdi,%rdx,4), %xmm0
	movups	48(%rdi,%rdx,4), %xmm1
	movups	32(%rsi,%rdx,4), %xmm2
	movups	48(%rsi,%rdx,4), %xmm3
	movups	%xmm2, 32(%rdi,%rdx,4)
	movups	%xmm3, 48(%rdi,%rdx,4)
	movups	%xmm0, 32(%rsi,%rdx,4)
	movups	%xmm1, 48(%rsi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L14
	testb	$1, %r8b
	je	 .L15
.L17:
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
.L15:
	cmpq	%r11, %rcx
	je	 .L0
	jmp	 .L16
.L13:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L17
	jmp	 .L15
.L6:
	xorl	%edx, %edx
.L8:
	testb	$1, %r9b
	je	 .L18
	addq	%rcx, %rdx
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
.L18:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
.L4:
	movl	%r11d, %edx
	subl	%ecx, %edx
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %dl
	je	 .L19
	movl	(%rdi,%rcx,4), %edx
	movl	(%rsi,%rcx,4), %ebx
	movl	%ebx, (%rdi,%rcx,4)
	movl	%edx, (%rsi,%rcx,4)
	addq	$1, %rcx
.L19:
	addq	%r11, %rax
	je	 .L0
nopw	%cs:(%rax,%rax)
	nop
.L20:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	%eax, 4(%rsi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r11
	jne	 .L20
.L0:
	popq	%rbx
	popq	%r14
	retq