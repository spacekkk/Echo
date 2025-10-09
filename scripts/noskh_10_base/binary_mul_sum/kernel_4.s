binary_mul_sum:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%r11d, %r11d
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %r8d
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
	leaq	(%rsi,%r8,4), %rcx
	movl	$0, %eax
	cmpq	%rdi, %rcx
	jbe	 .L2
	cmpl	%edx, %eax
	jge	 .L3
.L9:
	movl	%eax, %eax
	movl	%edx, %r8d
	movq	%r8, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	leaq	(%rsi,%rax,4), %rcx
	leaq	(%rdi,%r8,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L5
	leaq	(%rsi,%r8,4), %rcx
	leaq	(%rdi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jae	 .L5
.L4:
	movq	%rax, %rdx
.L12:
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
.L1:
	xorl	%eax, %eax
	cmpl	%edx, %eax
	jl	 .L9
.L3:
	movl	%r11d, %eax
	jmp	 .L8
.L2:
	xorl	%r11d, %r11d
	movl	$7, %eax
nopw	%cs:(%rax,%rax)
.L10:
	movl	-28(%rsi,%rax,4), %ecx
	addl	-28(%rdi,%rax,4), %ecx
	movl	-24(%rsi,%rax,4), %r9d
	movl	%ecx, -28(%rsi,%rax,4)
	addl	-24(%rdi,%rax,4), %r9d
	movl	%r9d, -24(%rsi,%rax,4)
	movl	-20(%rsi,%rax,4), %ebx
	addl	-20(%rdi,%rax,4), %ebx
	movl	%ebx, -20(%rsi,%rax,4)
	movl	-16(%rsi,%rax,4), %ebp
	addl	-16(%rdi,%rax,4), %ebp
	movl	%ebp, -16(%rsi,%rax,4)
	movl	-12(%rsi,%rax,4), %r14d
	addl	-12(%rdi,%rax,4), %r14d
	movl	%r14d, -12(%rsi,%rax,4)
	movl	-8(%rsi,%rax,4), %r10d
	addl	-8(%rdi,%rax,4), %r10d
	movl	%r10d, -8(%rsi,%rax,4)
	movl	-4(%rsi,%rax,4), %r15d
	addl	-4(%rdi,%rax,4), %r15d
	movl	%r15d, -4(%rsi,%rax,4)
	movl	(%rsi,%rax,4), %r12d
	addl	(%rdi,%rax,4), %r12d
	movl	%r12d, (%rsi,%rax,4)
	imull	-28(%rdi,%rax,4), %ecx
	addl	%r11d, %ecx
	imull	-24(%rdi,%rax,4), %r9d
	addl	%ecx, %r9d
	imull	-20(%rdi,%rax,4), %ebx
	imull	-16(%rdi,%rax,4), %ebp
	addl	%r9d, %ebx
	addl	%ebx, %ebp
	imull	-12(%rdi,%rax,4), %r14d
	addl	%ebp, %r14d
	imull	-8(%rdi,%rax,4), %r10d
	addl	%r14d, %r10d
	imull	-4(%rdi,%rax,4), %r15d
	imull	(%rdi,%rax,4), %r12d
	addl	%r10d, %r15d
	movl	%r12d, %r11d
	addl	%r15d, %r11d
	addq	$8, %rax
	cmpq	%r8, %rax
	jb	 .L10
	addl	$-7, %eax
	cmpl	%edx, %eax
	jge	 .L3
	jmp	 .L9
.L6:
	movl	(%rsi,%rdx,4), %eax
	addl	(%rdi,%rdx,4), %eax
	movl	%eax, (%rsi,%rdx,4)
	imull	(%rdi,%rdx,4), %eax
	addl	%r11d, %eax
	addq	$1, %rdx
	movl	%eax, %r11d
	addq	%r8, %rcx
	je	 .L8
	nop
.L7:
	movl	(%rsi,%rdx,4), %ecx
	movl	4(%rsi,%rdx,4), %eax
	addl	(%rdi,%rdx,4), %ecx
	movl	%ecx, (%rsi,%rdx,4)
	imull	(%rdi,%rdx,4), %ecx
	addl	4(%rdi,%rdx,4), %eax
	movl	%eax, 4(%rsi,%rdx,4)
	imull	4(%rdi,%rdx,4), %eax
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
	leaq	(%rdi,%rax,4), %r11
	addq	$16, %r11
	leaq	(%rsi,%rax,4), %rcx
	addq	$16, %rcx
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L11:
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
	jne	 .L11
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %r11d
	movl	%r11d, %eax
	cmpq	%r10, %r9
	jne	 .L12
.L8:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq