pluseq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L2:
	movl	(%rsi,%rax,4), %ebx
	addl	%ebx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ebx
	addl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ebx
	addl	%ebx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ebx
	addl	%ebx, 12(%rdi,%rax,4)
	movl	16(%rsi,%rax,4), %ebx
	addl	%ebx, 16(%rdi,%rax,4)
	movl	20(%rsi,%rax,4), %ebx
	addl	%ebx, 20(%rdi,%rax,4)
	movl	24(%rsi,%rax,4), %ebx
	addl	%ebx, 24(%rdi,%rax,4)
	movl	28(%rsi,%rax,4), %ebx
	addl	%ebx, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L2
	cmpl	%edx, %eax
	jl	 .L3
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	cmpl	%edx, %eax
	jge	 .L0
.L3:
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L5
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L4
.L5:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L6
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movdqu	-48(%r14,%rdx,4), %xmm0
	movdqu	-32(%r14,%rdx,4), %xmm1
	movdqu	-48(%rbx,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rdx,4), %xmm1
	movdqu	(%rbx,%rdx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rdx,4)
	movdqu	%xmm0, -32(%rbx,%rdx,4)
	movdqu	-16(%r14,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	(%r14,%rdx,4), %xmm1
	paddd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rbx,%rdx,4)
	movdqu	%xmm1, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L7
	testb	$1, %r10b
	je	 .L8
.L12:
	addq	%rax, %rdx
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L8:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L4:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L9
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	movl	(%rsi,%rax,4), %ebx
	addl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L10
.L9:
	cmpq	$3, %rcx
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L11:
	movl	(%rsi,%rax,4), %ecx
	addl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	addl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	addl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	addl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r14
	retq
.L6:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L12
	jmp	 .L8