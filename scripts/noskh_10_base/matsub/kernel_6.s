matsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	testl	%ecx, %ecx
	jle	 .L0
	leal	7(%rcx), %r11d
	andl	$-8, %r11d
	movl	%r11d, %eax
	subl	$1, %eax
	movl	%eax, -20(%rsp)
	jae	 .L1
	testb	$1, %cl
	je	 .L0
	movl	%edx, %eax
	xorl	%r9d, %r9d
	cmpl	$8, %edx
	jae	 .L2
.L16:
	movq	%r9, %rdx
	notq	%rdx
	testb	$1, %al
	je	 .L3
	movl	%r9d, %ebp
	imull	%ecx, %ebp
	movl	-20(%rsp), %ebx
	addl	%ebp, %ebx
	movslq	%ebx, %rbp
	movl	(%rsi,%rbp,4), %ebx
	subl	%ebx, (%rdi,%rbp,4)
	orq	$1, %r9
.L3:
	addq	%rax, %rdx
	je	 .L0
	leal	1(%r9), %edx
	imull	%ecx, %edx
	addl	%r11d, %edx
	addl	$-1, %edx
	leal	(%rcx,%rcx), %ebp
	subq	%r9, %rax
	imull	%r9d, %ecx
	addl	%r11d, %ecx
	addl	$-1, %ecx
	nopw	(%rax,%rax)
.L4:
	movslq	%ecx, %rcx
	movl	(%rsi,%rcx,4), %ebx
	subl	%ebx, (%rdi,%rcx,4)
	movslq	%edx, %rdx
	movl	(%rsi,%rdx,4), %ebx
	subl	%ebx, (%rdi,%rdx,4)
	addl	%ebp, %edx
	addl	%ebp, %ecx
	addq	$-2, %rax
	jne	 .L4
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L1:
	movl	%r11d, %r10d
	leaq	-1(%r10), %rax
	shrq	%rax
	leaq	1(%rax), %r9
	movabsq	$9223372036854775806, %rbp
	movl	%ecx, %r15d
	movl	%edx, %r14d
	addq	$-1, %rax
	shrq	%rax
	addq	$1, %rax
	testb	$1, %cl
	jne	 .L5
	movq	%rax, %rcx
	movq	%rax, -8(%rsp)
	andq	%rax, %rbp
	movq	%rbp, -16(%rsp)
	leaq	(,%r15,4), %r8
	xorl	%r12d, %r12d
	movq	%rsi, %rbx
	movq	%rdi, %rcx
	jmp	 .L6
	nopl	(%rax)
.L9:
	addq	$1, %r12
	addq	%r8, %rcx
	addq	%r8, %rbx
	cmpq	%r14, %r12
	je	 .L0
.L6:
	movq	%r12, %rdx
	imulq	%r15, %rdx
	leaq	(%rdx,%r10), %r13
	leaq	(%rsi,%r13,4), %r11
	leaq	(%rdi,%rdx,4), %rbp
	cmpq	%r11, %rbp
	jae	 .L7
	leaq	(%rsi,%rdx,4), %rdx
	leaq	(%rdi,%r13,4), %rbp
	cmpq	%rbp, %rdx
	jae	 .L7
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L8:
	movl	(%rbx,%rdx,8), %ebp
	movl	4(%rbx,%rdx,8), %eax
	subl	%ebp, (%rcx,%rdx,8)
	subl	%eax, 4(%rcx,%rdx,8)
	movl	8(%rbx,%rdx,8), %eax
	movl	12(%rbx,%rdx,8), %ebp
	subl	%eax, 8(%rcx,%rdx,8)
	subl	%ebp, 12(%rcx,%rdx,8)
	addq	$2, %rdx
	cmpq	%rdx, %r9
	jne	 .L8
	jmp	 .L9
	nopl	(%rax)
.L7:
	movq	-16(%rsp), %rdx
	xorl	%ebp, %ebp
	nopw	(%rax,%rax)
.L10:
	movdqu	(%rbx,%rbp), %xmm0
	movdqu	(%rcx,%rbp), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	16(%rcx,%rbp), %xmm0
	movdqu	%xmm1, (%rcx,%rbp)
	movdqu	16(%rbx,%rbp), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rcx,%rbp)
	addq	$32, %rbp
	addq	$-2, %rdx
	jne	 .L10
	testb	$1, -8(%rsp)
	je	 .L9
	movdqu	(%rbx,%rbp), %xmm0
	movdqu	(%rcx,%rbp), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rcx,%rbp)
	jmp	 .L9
.L5:
	movq	%rax, %rcx
	movq	%rax, -8(%rsp)
	andq	%rax, %rbp
	movq	%rbp, -16(%rsp)
	leaq	(,%r15,4), %r12
	xorl	%r8d, %r8d
	movq	%rsi, %rbx
	movq	%rdi, %rcx
	jmp	 .L11
	nopl	(%rax)
.L14:
	addl	-20(%rsp), %r13d
	movslq	%r13d, %rax
	movl	(%rsi,%rax,4), %edx
	subl	%edx, (%rdi,%rax,4)
	addq	$1, %r8
	addq	%r12, %rcx
	addq	%r12, %rbx
	cmpq	%r14, %r8
	je	 .L0
.L11:
	movq	%r8, %r13
	imulq	%r15, %r13
	leaq	(%r10,%r13), %rbp
	leaq	(%rsi,%rbp,4), %r11
	leaq	(%rdi,%r13,4), %rax
	cmpq	%r11, %rax
	jae	 .L12
	leaq	(%rsi,%r13,4), %rax
	leaq	(%rdi,%rbp,4), %rbp
	cmpq	%rbp, %rax
	jae	 .L12
	xorl	%ebp, %ebp
	nopl	(%rax,%rax)
.L13:
	movl	(%rbx,%rbp,8), %eax
	movl	4(%rbx,%rbp,8), %edx
	subl	%eax, (%rcx,%rbp,8)
	subl	%edx, 4(%rcx,%rbp,8)
	movl	8(%rbx,%rbp,8), %eax
	movl	12(%rbx,%rbp,8), %edx
	subl	%eax, 8(%rcx,%rbp,8)
	subl	%edx, 12(%rcx,%rbp,8)
	addq	$2, %rbp
	cmpq	%rbp, %r9
	jne	 .L13
	jmp	 .L14
	nopl	(%rax)
.L12:
	movq	-16(%rsp), %r11
	xorl	%ebp, %ebp
	nopw	(%rax,%rax)
.L15:
	movdqu	(%rbx,%rbp), %xmm0
	movdqu	(%rcx,%rbp), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	16(%rcx,%rbp), %xmm0
	movdqu	%xmm1, (%rcx,%rbp)
	movdqu	16(%rbx,%rbp), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rcx,%rbp)
	addq	$32, %rbp
	addq	$-2, %r11
	jne	 .L15
	testb	$1, -8(%rsp)
	je	 .L14
	movdqu	(%rbx,%rbp), %xmm0
	movdqu	(%rcx,%rbp), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rcx,%rbp)
	jmp	 .L14
.L2:
	cmpl	$1, %ecx
	jne	 .L16
	leaq	-1(%rax), %rdx
	cmpl	$2147483640, %edx
	ja	 .L16
	shrq	$32, %rdx
	jne	 .L16
	leaq	28(%rdi), %rdx
	leaq	(%rsi,%rax,4), %rbp
	addq	$28, %rbp
	xorl	%r15d, %r15d
	cmpq	%rbp, %rdx
	jae	 .L17
	leaq	(%rdi,%rax,4), %rdx
	addq	$28, %rdx
	leaq	28(%rsi), %rbp
	cmpq	%rdx, %rbp
	jae	 .L17
	xorl	%r9d, %r9d
	jmp	 .L16
.L17:
	movl	%eax, %r9d
	andl	$-8, %r9d
	leaq	-8(%r9), %rdx
	movq	%rdx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rdx, %rdx
	je	 .L18
	movq	%r10, %rbx
	andq	$-2, %rbx
	leal	(,%rcx,8), %r14d
	leal	-1(%r11), %edx
	movl	%ecx, %r8d
	shll	$4, %r8d
	xorl	%r15d, %r15d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L19:
	movslq	%edx, %rdx
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	leal	(%r14,%rdx), %ebp
	movslq	%ebp, %rbp
	movdqu	(%rsi,%rbp,4), %xmm0
	movdqu	16(%rsi,%rbp,4), %xmm1
	movdqu	(%rdi,%rbp,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rbp,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rbp,4)
	movdqu	%xmm0, 16(%rdi,%rbp,4)
	addl	%r8d, %edx
	addl	$16, %r15d
	addq	$-2, %rbx
	jne	 .L19
.L18:
	testb	$1, %r10b
	je	 .L20
	imull	%ecx, %r15d
	addl	-20(%rsp), %r15d
	movslq	%r15d, %rdx
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L20:
	cmpq	%rax, %r9
	jne	 .L16
	jmp	 .L0