swap:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	leaq	(%rdi,%rcx,4), %rbx
	cmpq	%rsi, %rbx
	jbe	 .L2
	leaq	(%rsi,%rcx,4), %rcx
	cmpq	%rdi, %rcx
	ja	 .L1
.L2:
	movl	%edx, %ecx
	shrl	$3, %ecx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L3:
	cltq
	movl	(%rdi,%rax,4), %r8d
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	%r8d, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %r8d
	movl	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	movl	%r8d, 4(%rsi,%rax,4)
	movl	8(%rdi,%rax,4), %r8d
	movl	8(%rsi,%rax,4), %ebx
	movl	%ebx, 8(%rdi,%rax,4)
	movl	%r8d, 8(%rsi,%rax,4)
	movl	12(%rdi,%rax,4), %r8d
	movl	12(%rsi,%rax,4), %ebx
	movl	%ebx, 12(%rdi,%rax,4)
	movl	%r8d, 12(%rsi,%rax,4)
	movl	16(%rdi,%rax,4), %r8d
	movl	16(%rsi,%rax,4), %ebx
	movl	%ebx, 16(%rdi,%rax,4)
	movl	%r8d, 16(%rsi,%rax,4)
	movl	20(%rdi,%rax,4), %r8d
	movl	20(%rsi,%rax,4), %ebx
	movl	%ebx, 20(%rdi,%rax,4)
	movl	%r8d, 20(%rsi,%rax,4)
	movl	24(%rdi,%rax,4), %r8d
	movl	24(%rsi,%rax,4), %ebx
	movl	%ebx, 24(%rdi,%rax,4)
	movl	%r8d, 24(%rsi,%rax,4)
	movl	28(%rdi,%rax,4), %r8d
	movl	28(%rsi,%rax,4), %ebx
	movl	%ebx, 28(%rdi,%rax,4)
	movl	%r8d, 28(%rsi,%rax,4)
	addq	$8, %rax
	addl	$-1, %ecx
	jne	 .L3
	leal	7(%rdx), %ecx
	testl	%edx, %edx
	cmovnsl	%edx, %ecx
	andl	$-8, %ecx
	subl	%ecx, %edx
.L1:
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
	leaq	(%rsi,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L7:
	movups	-48(%rbx,%rcx,4), %xmm0
	movups	-32(%rbx,%rcx,4), %xmm1
	movups	-48(%r15,%rcx,4), %xmm2
	movups	-32(%r15,%rcx,4), %xmm3
	movups	%xmm2, -48(%rbx,%rcx,4)
	movups	%xmm3, -32(%rbx,%rcx,4)
	movups	%xmm0, -48(%r15,%rcx,4)
	movups	%xmm1, -32(%r15,%rcx,4)
	movups	-16(%rbx,%rcx,4), %xmm0
	movups	(%rbx,%rcx,4), %xmm1
	movups	-16(%r15,%rcx,4), %xmm2
	movups	(%r15,%rcx,4), %xmm3
	movups	%xmm2, -16(%rbx,%rcx,4)
	movups	%xmm3, (%rbx,%rcx,4)
	movups	%xmm0, -16(%r15,%rcx,4)
	movups	%xmm1, (%r15,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r14
	jne	 .L7
	testb	$1, %r11b
	je	 .L8
.L11:
	addq	%rax, %rcx
	movups	(%rdi,%rcx,4), %xmm0
	movups	16(%rdi,%rcx,4), %xmm1
	movups	(%rsi,%rcx,4), %xmm2
	movups	16(%rsi,%rcx,4), %xmm3
	movups	%xmm2, (%rdi,%rcx,4)
	movups	%xmm3, 16(%rdi,%rcx,4)
	movups	%xmm0, (%rsi,%rcx,4)
	movups	%xmm1, 16(%rsi,%rcx,4)
.L8:
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rax
.L4:
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	testb	$1, %dl
	je	 .L9
	movl	(%rdi,%rax,4), %edx
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	%edx, (%rsi,%rax,4)
	addq	$1, %rax
.L9:
	addq	%r10, %rcx
	je	 .L0
nopw	%cs:(%rax,%rax)
	nop
.L10:
	movl	(%rdi,%rax,4), %ecx
	movl	(%rsi,%rax,4), %edx
	movl	%edx, (%rdi,%rax,4)
	movl	%ecx, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %ecx
	movl	4(%rsi,%rax,4), %edx
	movl	%edx, 4(%rdi,%rax,4)
	movl	%ecx, 4(%rsi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r10
	jne	 .L10
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.L6:
	xorl	%ecx, %ecx
	testb	$1, %r11b
	jne	 .L11
	jmp	 .L8