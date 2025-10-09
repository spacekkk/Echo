subeq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %rax
	andq	$3, %rax
	je	 .L1
	movl	(%rsi), %ecx
	subl	%ecx, (%rdi)
	cmpq	$1, %rax
	je	 .L1
	movl	4(%rsi), %ecx
	subl	%ecx, 4(%rdi)
	cmpq	$2, %rax
	je	 .L1
	movl	8(%rsi), %ecx
	subl	%ecx, 8(%rdi)
.L1:
	cmpq	$16, %rdx
	jb	 .L2
	movq	%rdx, %rcx
	shrq	$4, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movl	(%rsi,%rax,4), %ebx
	subl	%ebx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ebx
	subl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ebx
	subl	%ebx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ebx
	subl	%ebx, 12(%rdi,%rax,4)
	movl	16(%rsi,%rax,4), %ebx
	subl	%ebx, 16(%rdi,%rax,4)
	movl	20(%rsi,%rax,4), %ebx
	subl	%ebx, 20(%rdi,%rax,4)
	movl	24(%rsi,%rax,4), %ebx
	subl	%ebx, 24(%rdi,%rax,4)
	movl	28(%rsi,%rax,4), %ebx
	subl	%ebx, 28(%rdi,%rax,4)
	movl	32(%rsi,%rax,4), %ebx
	subl	%ebx, 32(%rdi,%rax,4)
	movl	36(%rsi,%rax,4), %ebx
	subl	%ebx, 36(%rdi,%rax,4)
	movl	40(%rsi,%rax,4), %ebx
	subl	%ebx, 40(%rdi,%rax,4)
	movl	44(%rsi,%rax,4), %ebx
	subl	%ebx, 44(%rdi,%rax,4)
	movl	48(%rsi,%rax,4), %ebx
	subl	%ebx, 48(%rdi,%rax,4)
	movl	52(%rsi,%rax,4), %ebx
	subl	%ebx, 52(%rdi,%rax,4)
	movl	56(%rsi,%rax,4), %ebx
	subl	%ebx, 56(%rdi,%rax,4)
	movl	60(%rsi,%rax,4), %ebx
	subl	%ebx, 60(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-1, %rcx
	jne	 .L3
.L2:
	cmpq	%rdx, %rax
	jae	 .L0
	movq	%rdx, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%rdx,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L5
	leaq	(%rdi,%rdx,4), %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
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
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L7:
	movdqu	-48(%r14,%rcx,4), %xmm0
	movdqu	-32(%r14,%rcx,4), %xmm1
	movdqu	-48(%rbx,%rcx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rcx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rcx,4), %xmm1
	movdqu	(%rbx,%rcx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rcx,4)
	movdqu	%xmm0, -32(%rbx,%rcx,4)
	movdqu	-16(%r14,%rcx,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r14,%rcx,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbx,%rcx,4)
	movdqu	%xmm3, (%rbx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r11
	jne	 .L7
	testb	$1, %r10b
	je	 .L8
.L12:
	addq	%rax, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
.L8:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L4:
	movl	%edx, %ebx
	subl	%eax, %ebx
	movq	%rax, %r8
	notq	%r8
	addq	%rdx, %r8
	andq	$3, %rbx
	je	 .L9
.L10:
	movl	(%rsi,%rax,4), %ecx
	subl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L10
.L9:
	cmpq	$3, %r8
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L11:
	movl	(%rsi,%rax,4), %ecx
	subl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	subl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	subl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	subl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r14
	retq
.L6:
	xorl	%ecx, %ecx
	testb	$1, %r10b
	jne	 .L12
	jmp	 .L8