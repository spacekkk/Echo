pluseq:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%ecx, %ecx
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %r8d
	andl	$-8, %r8d
	je	 .L1
	movl	%r8d, %ecx
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	(%rsi,%rbx,4), %eax
	addl	%eax, (%rdi,%rbx,4)
	movl	4(%rsi,%rbx,4), %eax
	addl	%eax, 4(%rdi,%rbx,4)
	movl	8(%rsi,%rbx,4), %eax
	addl	%eax, 8(%rdi,%rbx,4)
	movl	12(%rsi,%rbx,4), %eax
	addl	%eax, 12(%rdi,%rbx,4)
	movl	16(%rsi,%rbx,4), %eax
	addl	%eax, 16(%rdi,%rbx,4)
	movl	20(%rsi,%rbx,4), %eax
	addl	%eax, 20(%rdi,%rbx,4)
	movl	24(%rsi,%rbx,4), %eax
	addl	%eax, 24(%rdi,%rbx,4)
	movl	28(%rsi,%rbx,4), %eax
	addl	%eax, 28(%rdi,%rbx,4)
	addq	$8, %rbx
	cmpq	%rcx, %rbx
	jb	 .L2
	movl	%r8d, %ecx
.L1:
	cmpl	%edx, %ecx
	jge	 .L0
	movslq	%ecx, %rax
	movslq	%edx, %r10
	movq	%r10, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jb	 .L3
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r10,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L4
	leaq	(%rdi,%r10,4), %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L3
.L4:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rcx, %rcx
	je	 .L5
	movq	%r11, %r14
	andq	$-2, %r14
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r15
	addq	$48, %r15
	xorl	%ecx, %ecx
	nop
.L6:
	movdqu	-48(%r15,%rcx,4), %xmm0
	movdqu	-32(%r15,%rcx,4), %xmm1
	movdqu	-48(%rbx,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rcx,4), %xmm1
	movdqu	(%rbx,%rcx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rcx,4)
	movdqu	%xmm0, -32(%rbx,%rcx,4)
	movdqu	-16(%r15,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	(%r15,%rcx,4), %xmm1
	paddd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rbx,%rcx,4)
	movdqu	%xmm1, (%rbx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r14
	jne	 .L6
	testb	$1, %r11b
	je	 .L7
.L11:
	addq	%rax, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
.L7:
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rax
.L3:
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r10, %rcx
	andq	$3, %rdx
	je	 .L8
	nop
.L9:
	movl	(%rsi,%rax,4), %ebx
	addl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L9
.L8:
	cmpq	$3, %rcx
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L10:
	movl	(%rsi,%rax,4), %ecx
	addl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	addl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	addl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	addl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r10
	jne	 .L10
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.L5:
	xorl	%ecx, %ecx
	testb	$1, %r11b
	jne	 .L11
	jmp	 .L7