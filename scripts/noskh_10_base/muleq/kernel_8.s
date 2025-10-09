muleq:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testq	%rdx, %rdx
	jle	 .L0
	cmpq	$8, %rdx
	jb	 .L1
	leaq	-8(%rdx), %r9
	shrq	%r9
	andq	$-4, %r9
	movq	$-6, %r15
	xorl	%r10d, %r10d
	movq	%rdx, %r8
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	4(%rdi,%rax,4), %ebx
	movl	%ecx, (%rdi,%rax,4)
	imull	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	imull	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	imull	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	movl	16(%rdi,%rax,4), %ecx
	imull	16(%rsi,%rax,4), %ecx
	movl	%ecx, 16(%rdi,%rax,4)
	movl	20(%rdi,%rax,4), %ecx
	imull	20(%rsi,%rax,4), %ecx
	movl	%ecx, 20(%rdi,%rax,4)
	movl	24(%rdi,%rax,4), %ecx
	imull	24(%rsi,%rax,4), %ecx
	movl	%ecx, 24(%rdi,%rax,4)
	movl	28(%rdi,%rax,4), %ecx
	imull	28(%rsi,%rax,4), %ecx
	movl	%ecx, 28(%rdi,%rax,4)
	addq	$8, %rax
	leaq	(%r9,%r15), %rcx
	addq	$-4, %rcx
	addq	$-4, %r15
	addq	$-32, %r10
	addq	$-8, %r8
	cmpq	$-10, %rcx
	jne	 .L2
	cmpq	%rdx, %rax
	jge	 .L0
	movq	%rdx, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%rdi, %rcx
	subq	%r10, %rcx
	leaq	(%rsi,%rdx,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L4
	leaq	(%rdi,%rdx,4), %rcx
	movq	%rsi, %rbx
	subq	%r10, %rbx
	cmpq	%rcx, %rbx
	jb	 .L3
.L4:
	movq	%r9, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rcx
	movq	%rcx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rcx, %rcx
	je	 .L5
	negq	%r15
	movq	%r14, %rbx
	andq	$-2, %rbx
	xorl	%r11d, %r11d
	nop
.L6:
	movdqu	-48(%rsi,%r15,8), %xmm1
	movdqu	-32(%rsi,%r15,8), %xmm2
	movdqu	-48(%rdi,%r15,8), %xmm3
	movdqu	-32(%rdi,%r15,8), %xmm4
	movdqu	-16(%rdi,%r15,8), %xmm5
	movdqu	(%rdi,%r15,8), %xmm0
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	pshufd	$245, %xmm4, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm4
	movdqu	%xmm3, -48(%rdi,%r15,8)
	movdqu	%xmm4, -32(%rdi,%r15,8)
	movdqu	-16(%rsi,%r15,8), %xmm1
	movdqu	(%rsi,%r15,8), %xmm2
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm4, -16(%rdi,%r15,8)
	movdqu	%xmm0, (%rdi,%r15,8)
	addq	$16, %r11
	addq	$8, %r15
	addq	$-2, %rbx
	jne	 .L6
	jmp	 .L7
.L1:
	movl	(%rdi), %eax
	imull	(%rsi), %eax
	movl	%eax, (%rdi)
	cmpq	$1, %rdx
	je	 .L0
	movl	4(%rdi), %eax
	imull	4(%rsi), %eax
	movl	%eax, 4(%rdi)
	cmpq	$2, %rdx
	je	 .L0
	movl	8(%rdi), %eax
	imull	8(%rsi), %eax
	movl	%eax, 8(%rdi)
	cmpq	$3, %rdx
	je	 .L0
	movl	12(%rdi), %eax
	imull	12(%rsi), %eax
	movl	%eax, 12(%rdi)
	cmpq	$4, %rdx
	je	 .L0
	movl	16(%rdi), %eax
	imull	16(%rsi), %eax
	movl	%eax, 16(%rdi)
	cmpq	$5, %rdx
	je	 .L0
	movl	20(%rdi), %eax
	imull	20(%rsi), %eax
	movl	%eax, 20(%rdi)
	cmpq	$6, %rdx
	je	 .L0
	movl	24(%rdi), %eax
	imull	24(%rsi), %eax
	movl	%eax, 24(%rdi)
	jmp	 .L0
.L5:
	xorl	%r11d, %r11d
.L7:
	testb	$1, %r14b
	je	 .L8
	addq	%rax, %r11
	movdqu	(%rsi,%r11,4), %xmm0
	movdqu	16(%rsi,%r11,4), %xmm1
	movdqu	(%rdi,%r11,4), %xmm2
	movdqu	16(%rdi,%r11,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, (%rdi,%r11,4)
	movdqu	%xmm3, 16(%rdi,%r11,4)
.L8:
	cmpq	%r10, %r9
	je	 .L0
	andq	$-8, %r8
	addq	%r8, %rax
.L3:
	movl	%edx, %ebx
	subl	%eax, %ebx
	movq	%rax, %r8
	notq	%r8
	addq	%rdx, %r8
	andq	$3, %rbx
	je	 .L9
	nop
.L10:
	movl	(%rdi,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L10
.L9:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L11:
	movl	(%rdi,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	4(%rdi,%rax,4), %ebx
	movl	%ecx, (%rdi,%rax,4)
	imull	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	imull	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	imull	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq