matscal:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	je	 .L0
	testl	%edx, %edx
	je	 .L0
	movl	%edx, %r14d
	leaq	-1(%r14), %r8
	movl	%r14d, %eax
	andl	$-8, %eax
	movq	%rax, -8(%rsp)
	addq	$-8, %rax
	movq	%rax, -16(%rsp)
	movq	%rax, %rbp
	shrq	$3, %rbp
	addq	$1, %rbp
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rbp, %rax
	movq	%rbp, -24(%rsp)
	andq	$-2, %rbp
	movq	%rbp, -32(%rsp)
	movl	%r14d, %r15d
	andl	$3, %r15d
	xorl	%r11d, %r11d
	movl	$8, %r12d
	pshufd	$245, %xmm0, %xmm1
	xorl	%r10d, %r10d
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nop
.L5:
	addl	$1, %r10d
	addl	%edx, %r12d
	addq	%r14, %r11
	cmpl	%esi, %r10d
	je	 .L0
.L1:
	cmpl	$8, %edx
	jae	 .L2
.L7:
	xorl	%r9d, %r9d
.L8:
	movq	%r9, %r13
	notq	%r13
	addq	%r14, %r13
	testq	%r15, %r15
	je	 .L3
	movq	%r15, %rbx
.L4:
	leal	(%r11,%r9), %ebp
	movl	(%rdi,%rbp,4), %eax
	imull	%ecx, %eax
	movl	%eax, (%rdi,%rbp,4)
	addq	$1, %r9
	addq	$-1, %rbx
	jne	 .L4
.L3:
	cmpq	$3, %r13
	jb	 .L5
	nopl	(%rax)
.L6:
	leaq	(%r11,%r9), %rax
	movl	%eax, %ebx
	movl	(%rdi,%rbx,4), %ebp
	imull	%ecx, %ebp
	movl	%ebp, (%rdi,%rbx,4)
	leal	1(%rax), %ebx
	movl	(%rdi,%rbx,4), %ebp
	imull	%ecx, %ebp
	movl	%ebp, (%rdi,%rbx,4)
	leal	2(%rax), %ebx
	movl	(%rdi,%rbx,4), %ebp
	imull	%ecx, %ebp
	movl	%ebp, (%rdi,%rbx,4)
	addl	$3, %eax
	movl	(%rdi,%rax,4), %ebx
	imull	%ecx, %ebx
	movl	%ebx, (%rdi,%rax,4)
	addq	$4, %r9
	cmpq	%r9, %r14
	jne	 .L6
	jmp	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movl	%r10d, %r13d
	imull	%edx, %r13d
	movl	%r13d, %eax
	addl	%r8d, %eax
	jb	 .L7
	movq	%r8, %rax
	shrq	$32, %rax
	movl	$0, %r9d
	jne	 .L8
	cmpq	$0, -16(%rsp)
	je	 .L9
	movq	-32(%rsp), %rax
	movl	%r12d, %ebx
	xorl	%r9d, %r9d
	nopl	(%rax)
.L10:
	leal	-8(%rbx), %ebp
	movdqu	(%rdi,%rbp,4), %xmm2
	movdqu	16(%rdi,%rbp,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdi,%rbp,4)
	movdqu	%xmm3, 16(%rdi,%rbp,4)
	movl	%ebx, %ebp
	movdqu	(%rdi,%rbp,4), %xmm2
	movdqu	16(%rdi,%rbp,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdi,%rbp,4)
	movdqu	%xmm3, 16(%rdi,%rbp,4)
	addq	$16, %r9
	addl	$16, %ebx
	addq	$-2, %rax
	jne	 .L10
	testb	$1, -24(%rsp)
	je	 .L11
.L12:
	addl	%r9d, %r13d
	movdqu	(%rdi,%r13,4), %xmm2
	movdqu	16(%rdi,%r13,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdi,%r13,4)
	movdqu	%xmm3, 16(%rdi,%r13,4)
.L11:
	movq	-8(%rsp), %rax
	movq	%rax, %r9
	cmpq	%r14, %rax
	je	 .L5
	jmp	 .L8
.L9:
	xorl	%r9d, %r9d
	testb	$1, -24(%rsp)
	jne	 .L12
	jmp	 .L11
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq