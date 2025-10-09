binary_mul_sum:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%r11d, %r11d
	movl	$0, %eax
	cmpl	$8, %edx
	jb	 .L1
	leal	-8(%rdx), %r8d
	xorl	%eax, %eax
	xorl	%r11d, %r11d
	nopl	(%rax,%rax)
.L2:
	movl	(%rdi,%rax,4), %r10d
	movl	4(%rdi,%rax,4), %r9d
	addl	(%rsi,%rax,4), %r10d
	movl	%r10d, (%rdi,%rax,4)
	imull	(%rsi,%rax,4), %r10d
	addl	4(%rsi,%rax,4), %r9d
	movl	%r9d, 4(%rdi,%rax,4)
	imull	4(%rsi,%rax,4), %r9d
	movl	8(%rdi,%rax,4), %r14d
	addl	8(%rsi,%rax,4), %r14d
	movl	%r14d, 8(%rdi,%rax,4)
	imull	8(%rsi,%rax,4), %r14d
	movl	12(%rdi,%rax,4), %r15d
	addl	12(%rsi,%rax,4), %r15d
	movl	%r15d, 12(%rdi,%rax,4)
	imull	12(%rsi,%rax,4), %r15d
	movl	16(%rdi,%rax,4), %ebp
	addl	16(%rsi,%rax,4), %ebp
	movl	%ebp, 16(%rdi,%rax,4)
	imull	16(%rsi,%rax,4), %ebp
	addl	%r11d, %r10d
	movl	20(%rdi,%rax,4), %ecx
	addl	20(%rsi,%rax,4), %ecx
	addl	%r10d, %r9d
	movl	%ecx, 20(%rdi,%rax,4)
	imull	20(%rsi,%rax,4), %ecx
	addl	%r9d, %r14d
	movl	24(%rdi,%rax,4), %ebx
	addl	24(%rsi,%rax,4), %ebx
	addl	%r14d, %r15d
	movl	%ebx, 24(%rdi,%rax,4)
	imull	24(%rsi,%rax,4), %ebx
	addl	%r15d, %ebp
	movl	28(%rdi,%rax,4), %r11d
	addl	28(%rsi,%rax,4), %r11d
	addl	%ebp, %ecx
	movl	%r11d, 28(%rdi,%rax,4)
	imull	28(%rsi,%rax,4), %r11d
	addl	%ecx, %ebx
	addl	%ebx, %r11d
	addq	$8, %rax
	cmpq	%r8, %rax
	jbe	 .L2
.L1:
	cmpl	%edx, %eax
	jge	 .L3
	movl	%eax, %eax
	movl	%edx, %r8d
	movq	%r8, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r8,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L5
	leaq	(%rdi,%r8,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jae	 .L5
.L4:
	movq	%rax, %rdx
.L10:
	movl	%r8d, %eax
	subl	%edx, %eax
	movq	%rdx, %rcx
	notq	%rcx
	testb	$1, %al
	jne	 .L6
	addq	%r8, %rcx
	jne	 .L7
	jmp	 .L8
.L0:
	xorl	%eax, %eax
	jmp	 .L8
.L3:
	movl	%r11d, %eax
	jmp	 .L8
.L6:
	movl	(%rdi,%rdx,4), %eax
	addl	(%rsi,%rdx,4), %eax
	movl	%eax, (%rdi,%rdx,4)
	imull	(%rsi,%rdx,4), %eax
	addl	%r11d, %eax
	addq	$1, %rdx
	movl	%eax, %r11d
	addq	%r8, %rcx
	je	 .L8
	nopl	(%rax)
.L7:
	movl	(%rdi,%rdx,4), %ecx
	movl	4(%rdi,%rdx,4), %eax
	addl	(%rsi,%rdx,4), %ecx
	movl	%ecx, (%rdi,%rdx,4)
	imull	(%rsi,%rdx,4), %ecx
	addl	4(%rsi,%rdx,4), %eax
	movl	%eax, 4(%rdi,%rdx,4)
	imull	4(%rsi,%rdx,4), %eax
	addl	%r11d, %ecx
	addl	%ecx, %eax
	addq	$2, %rdx
	movl	%eax, %r11d
	cmpq	%rdx, %r8
	jne	 .L7
	jmp	 .L8
.L5:
	movq	%r9, %r10
	andq	$-8, %r10
	leaq	(%r10,%rax), %rdx
	movd	%r11d, %xmm0
	leaq	(%rsi,%rax,4), %r11
	addq	$16, %r11
	leaq	(%rdi,%rax,4), %rcx
	addq	$16, %rcx
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L9:
	movdqu	-16(%r11,%rax,4), %xmm2
	movdqu	(%r11,%rax,4), %xmm3
	movdqu	-16(%rcx,%rax,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	(%rcx,%rax,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, -16(%rcx,%rax,4)
	movdqu	%xmm2, (%rcx,%rax,4)
	movdqu	-16(%r11,%rax,4), %xmm3
	movdqu	(%r11,%rax,4), %xmm5
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm4, %xmm1
	addq	$8, %rax
	cmpq	%rax, %r10
	jne	 .L9
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %r11d
	movl	%r11d, %eax
	cmpq	%r10, %r9
	jne	 .L10
.L8:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq