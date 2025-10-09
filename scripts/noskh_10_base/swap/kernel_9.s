swap:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%ebx, %ebx
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %r8d
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L2:
	movq	%rbx, %rcx
	movl	(%rdi,%rbx,4), %ebx
	movl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	movl	%ebx, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %ebx
	movl	%ebx, 4(%rdi,%rcx,4)
	movl	%eax, 4(%rsi,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	movl	8(%rsi,%rcx,4), %ebx
	movl	%ebx, 8(%rdi,%rcx,4)
	movl	%eax, 8(%rsi,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	movl	12(%rsi,%rcx,4), %ebx
	movl	%ebx, 12(%rdi,%rcx,4)
	movl	%eax, 12(%rsi,%rcx,4)
	movl	16(%rdi,%rcx,4), %eax
	movl	16(%rsi,%rcx,4), %ebx
	movl	%ebx, 16(%rdi,%rcx,4)
	movl	%eax, 16(%rsi,%rcx,4)
	movl	20(%rdi,%rcx,4), %eax
	movl	20(%rsi,%rcx,4), %ebx
	movl	%ebx, 20(%rdi,%rcx,4)
	movl	%eax, 20(%rsi,%rcx,4)
	movl	24(%rdi,%rcx,4), %eax
	movl	24(%rsi,%rcx,4), %ebx
	movl	%ebx, 24(%rdi,%rcx,4)
	movl	%eax, 24(%rsi,%rcx,4)
	movl	28(%rdi,%rcx,4), %r9d
	movl	28(%rsi,%rcx,4), %eax
	leaq	8(%rcx), %rbx
	movl	%eax, 28(%rdi,%rcx,4)
	movl	%r9d, 28(%rsi,%rcx,4)
	addq	$16, %rcx
	cmpq	%r8, %rcx
	jbe	 .L2
.L1:
	cmpl	%edx, %ebx
	jge	 .L0
	movl	%ebx, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L3
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L4
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L3
.L4:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %r14
	andq	$-2, %r14
	leaq	(%rsi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movups	-48(%rcx,%rdx,4), %xmm0
	movups	-32(%rcx,%rdx,4), %xmm1
	movups	-48(%rbx,%rdx,4), %xmm2
	movups	-32(%rbx,%rdx,4), %xmm3
	movups	%xmm2, -48(%rcx,%rdx,4)
	movups	%xmm3, -32(%rcx,%rdx,4)
	movups	%xmm0, -48(%rbx,%rdx,4)
	movups	%xmm1, -32(%rbx,%rdx,4)
	movups	-16(%rcx,%rdx,4), %xmm0
	movups	(%rcx,%rdx,4), %xmm1
	movups	-16(%rbx,%rdx,4), %xmm2
	movups	(%rbx,%rdx,4), %xmm3
	movups	%xmm2, -16(%rcx,%rdx,4)
	movups	%xmm3, (%rcx,%rdx,4)
	movups	%xmm0, -16(%rbx,%rdx,4)
	movups	%xmm1, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %r14
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L10:
	addq	%rax, %rdx
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L3:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	testb	$1, %dl
	je	 .L8
	movl	(%rdi,%rax,4), %edx
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	%edx, (%rsi,%rax,4)
	addq	$1, %rax
.L8:
	addq	%r11, %rcx
	je	 .L0
.L9:
	movl	(%rdi,%rax,4), %ecx
	movl	(%rsi,%rax,4), %edx
	movl	%edx, (%rdi,%rax,4)
	movl	%ecx, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %ecx
	movl	4(%rsi,%rax,4), %edx
	movl	%edx, 4(%rdi,%rax,4)
	movl	%ecx, 4(%rsi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r11
	jne	 .L9
.L0:
	popq	%rbx
	popq	%r14
	retq
.L5:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L10
	jmp	 .L7