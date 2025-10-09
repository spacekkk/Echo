pluseq:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	andl	$3, %eax
	je	 .L1
	movl	(%rsi), %ecx
	addl	%ecx, (%rdi)
	cmpl	$1, %eax
	je	 .L1
	movl	4(%rsi), %ecx
	addl	%ecx, 4(%rdi)
	cmpl	$2, %eax
	je	 .L1
	movl	8(%rsi), %ecx
	addl	%ecx, 8(%rdi)
.L1:
	movl	%edx, %ecx
	andl	$-4, %ecx
	cmpl	$8, %ecx
	jl	 .L2
	cmpl	$8, %edx
	jb	 .L2
	movl	%edx, %ecx
	shrl	$3, %ecx
	movl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L3:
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
	addl	$-1, %ecx
	jne	 .L3
.L2:
	cmpl	%edx, %eax
	jge	 .L0
	cltq
	movslq	%edx, %r10
	movq	%r10, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jb	 .L4
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r10,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L5
	leaq	(%rdi,%r10,4), %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L4
.L5:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rcx, %rcx
	je	 .L6
	movq	%r11, %r14
	andq	$-2, %r14
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r15
	addq	$48, %r15
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L7:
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
	jne	 .L7
	testb	$1, %r11b
	je	 .L8
.L12:
	addq	%rax, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
.L8:
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rax
.L4:
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r10, %rcx
	andq	$3, %rdx
	je	 .L9
	nop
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
	cmpq	%rax, %r10
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.L6:
	xorl	%ecx, %ecx
	testb	$1, %r11b
	jne	 .L12
	jmp	 .L8