sum_of_squares:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	xorl	%r10d, %r10d
	movl	$0, %eax
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %r8d
	xorl	%edx, %edx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L2:
	movl	16(%rdi,%rdx,4), %r9d
	movl	(%rdi,%rdx,4), %ecx
	movl	4(%rdi,%rdx,4), %ebx
	imull	%ecx, %ecx
	imull	%r9d, %r9d
	movl	20(%rdi,%rdx,4), %r10d
	imull	%ebx, %ebx
	addl	%ecx, %ebx
	imull	%r10d, %r10d
	leal	(%r10,%r9), %r14d
	movl	8(%rdi,%rdx,4), %ebp
	movl	24(%rdi,%rdx,4), %r11d
	imull	%ebp, %ebp
	addl	%ebx, %ebp
	imull	%r11d, %r11d
	addl	%r11d, %r14d
	movl	12(%rdi,%rdx,4), %ecx
	movl	28(%rdi,%rdx,4), %r15d
	imull	%ecx, %ecx
	addl	%ebp, %ecx
	imull	%r15d, %r15d
	addl	%r15d, %r14d
	movl	32(%rdi,%rdx,4), %ebp
	addl	%r9d, %ecx
	imull	%ebp, %ebp
	addl	%r14d, %ebp
	movl	36(%rdi,%rdx,4), %ebx
	addl	%r10d, %ecx
	imull	%ebx, %ebx
	addl	%ebp, %ebx
	movl	40(%rdi,%rdx,4), %ebp
	addl	%r11d, %ecx
	imull	%ebp, %ebp
	addl	%ebx, %ebp
	movl	44(%rdi,%rdx,4), %ebx
	addl	%r15d, %ecx
	imull	%ebx, %ebx
	addl	%ebp, %ebx
	addl	%ecx, %ebx
	addl	%ebx, %eax
	addq	$8, %rdx
	cmpq	%r8, %rdx
	jbe	 .L2
	movl	%esi, %r10d
	andl	$-8, %r10d
.L1:
	cmpl	%esi, %r10d
	jge	 .L3
	movl	%r10d, %ecx
	notl	%r10d
	addl	%esi, %r10d
	cmpl	$7, %r10d
	jb	 .L4
	addq	$1, %r10
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L5
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %r11
	addq	$48, %r11
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
.L6:
	movdqu	-48(%r11,%rax,4), %xmm3
	movdqu	-32(%r11,%rax,4), %xmm4
	movdqu	-16(%r11,%rax,4), %xmm5
	movdqu	(%r11,%rax,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm6, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	paddd	%xmm0, %xmm3
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm1, %xmm4
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	paddd	%xmm4, %xmm1
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L6
	testb	$1, %r9b
	je	 .L7
.L8:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	paddd	%xmm3, %xmm1
.L7:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L3
	addq	%r8, %rcx
	nopl	(%rax)
.L4:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpl	%esi, %ecx
	jl	 .L4
	jmp	 .L3
.L0:
	xorl	%eax, %eax
.L3:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L5:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L8
	jmp	 .L7