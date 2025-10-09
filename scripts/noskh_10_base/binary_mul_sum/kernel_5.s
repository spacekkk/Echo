binary_mul_sum:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r10d
	movl	%edx, %r8d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rdi,%r8,4), %r9
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rsi, %r9
	jbe	 .L2
	cmpq	%rdi, %rax
	jbe	 .L2
.L1:
	cmpl	$8, %r10d
	jb	 .L3
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L4
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L4
.L3:
	xorl	%ecx, %ecx
	xorl	%edx, %edx
.L15:
	movq	%rcx, %rbp
	notq	%rbp
	testb	$1, %r8b
	jne	 .L5
	addq	%r8, %rbp
	jne	 .L6
	jmp	 .L7
.L0:
	xorl	%eax, %eax
	jmp	 .L7
.L5:
	movl	(%rdi,%rcx,4), %eax
	addl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	imull	(%rsi,%rcx,4), %eax
	addl	%edx, %eax
	orq	$1, %rcx
	movl	%eax, %edx
	addq	%r8, %rbp
	je	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	(%rdi,%rcx,4), %ebp
	movl	4(%rdi,%rcx,4), %eax
	addl	(%rsi,%rcx,4), %ebp
	movl	%ebp, (%rdi,%rcx,4)
	imull	(%rsi,%rcx,4), %ebp
	addl	4(%rsi,%rcx,4), %eax
	movl	%eax, 4(%rdi,%rcx,4)
	imull	4(%rsi,%rcx,4), %eax
	addl	%edx, %ebp
	addl	%ebp, %eax
	addq	$2, %rcx
	movl	%eax, %edx
	cmpq	%rcx, %r8
	jne	 .L6
	jmp	 .L7
.L2:
	movq	%rax, -8(%rsp)
	leal	-8(%r10), %r11d
	xorl	%edx, %edx
	movl	$1, %r14d
	xorl	%r15d, %r15d
nopw	%cs:(%rax,%rax)
.L8:
	movl	(%rdi,%rdx,4), %r13d
	movl	4(%rdi,%rdx,4), %r12d
	addl	(%rsi,%rdx,4), %r13d
	movl	%r13d, (%rdi,%rdx,4)
	imull	(%rsi,%rdx,4), %r13d
	addl	4(%rsi,%rdx,4), %r12d
	movl	%r12d, 4(%rdi,%rdx,4)
	imull	4(%rsi,%rdx,4), %r12d
	movl	8(%rdi,%rdx,4), %ecx
	addl	8(%rsi,%rdx,4), %ecx
	movl	%ecx, 8(%rdi,%rdx,4)
	imull	8(%rsi,%rdx,4), %ecx
	movl	12(%rdi,%rdx,4), %ebx
	addl	12(%rsi,%rdx,4), %ebx
	movl	%ebx, 12(%rdi,%rdx,4)
	imull	12(%rsi,%rdx,4), %ebx
	movl	16(%rdi,%rdx,4), %ebp
	addl	16(%rsi,%rdx,4), %ebp
	addl	%r15d, %r13d
	movl	%ebp, 16(%rdi,%rdx,4)
	imull	16(%rsi,%rdx,4), %ebp
	addl	%r13d, %r12d
	movl	20(%rdi,%rdx,4), %eax
	addl	20(%rsi,%rdx,4), %eax
	addl	%r12d, %ecx
	movl	%eax, 20(%rdi,%rdx,4)
	imull	20(%rsi,%rdx,4), %eax
	addl	%ecx, %ebx
	movl	24(%rdi,%rdx,4), %ecx
	addl	24(%rsi,%rdx,4), %ecx
	addl	%ebx, %ebp
	movl	%r14d, %ebx
	movl	%ecx, 24(%rdi,%rdx,4)
	imull	24(%rsi,%rdx,4), %ecx
	addl	%ebp, %eax
	movl	28(%rdi,%rdx,4), %r15d
	addl	28(%rsi,%rdx,4), %r15d
	addl	%eax, %ecx
	movl	%r15d, 28(%rdi,%rdx,4)
	imull	28(%rsi,%rdx,4), %r15d
	addl	%ecx, %r15d
	addq	$8, %rdx
	leal	1(%rbx), %r14d
	cmpq	%r11, %rdx
	jbe	 .L8
	cmpl	%r10d, %edx
	jge	 .L9
	andl	$-8, %edx
	movq	%r8, %r11
	subq	%rdx, %r11
	cmpq	$8, %r11
	jb	 .L10
	leaq	(%rdi,%rdx,4), %rax
	cmpq	-8(%rsp), %rax
	jae	 .L11
	leaq	(%rsi,%rdx,4), %rax
	cmpq	%r9, %rax
	jae	 .L11
.L10:
	movq	%rdx, %rbp
.L18:
	movl	%r8d, %eax
	subl	%ebp, %eax
	movq	%rbp, %rcx
	notq	%rcx
	testb	$1, %al
	jne	 .L12
	jmp	 .L13
.L4:
	movl	%r8d, %ecx
	andl	$-8, %ecx
	leaq	(,%r8,4), %rax
	andq	$-32, %rax
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L14:
	movdqu	(%rsi,%rdx), %xmm2
	movdqu	16(%rsi,%rdx), %xmm3
	movdqu	(%rdi,%rdx), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	16(%rdi,%rdx), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, (%rdi,%rdx)
	movdqu	%xmm2, 16(%rdi,%rdx)
	movdqu	(%rsi,%rdx), %xmm3
	movdqu	16(%rsi,%rdx), %xmm5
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
	addq	$32, %rdx
	cmpq	%rdx, %rax
	jne	 .L14
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %edx
	movl	%edx, %eax
	cmpq	%r8, %rcx
	jne	 .L15
	jmp	 .L7
.L9:
	movl	%r15d, %eax
	jmp	 .L7
.L12:
	movl	(%rdi,%rbp,4), %eax
	addl	(%rsi,%rbp,4), %eax
	movl	%eax, (%rdi,%rbp,4)
	imull	(%rsi,%rbp,4), %eax
	addl	%r15d, %eax
	addq	$1, %rbp
	movl	%eax, %r15d
.L13:
	addq	%r8, %rcx
	je	 .L7
	nopl	(%rax,%rax)
.L16:
	movl	(%rdi,%rbp,4), %ecx
	movl	4(%rdi,%rbp,4), %eax
	addl	(%rsi,%rbp,4), %ecx
	movl	%ecx, (%rdi,%rbp,4)
	imull	(%rsi,%rbp,4), %ecx
	addl	4(%rsi,%rbp,4), %eax
	movl	%eax, 4(%rdi,%rbp,4)
	imull	4(%rsi,%rbp,4), %eax
	addl	%r15d, %ecx
	addl	%ecx, %eax
	addq	$2, %rbp
	movl	%eax, %r15d
	cmpq	%rbp, %r8
	jne	 .L16
	jmp	 .L7
.L11:
	movq	%r11, %r9
	andq	$-8, %r9
	leaq	(%rdx,%r9), %rbp
	movd	%r15d, %xmm0
	andl	$536870911, %ebx
	shlq	$3, %rbx
	movq	%r8, %rcx
	subq	%rbx, %rcx
	andq	$-8, %rcx
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	nop
.L17:
	leaq	(%rdx,%rax), %rbx
	movdqu	(%rsi,%rbx,4), %xmm2
	movdqu	16(%rsi,%rbx,4), %xmm3
	movdqu	(%rdi,%rbx,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	16(%rdi,%rbx,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, (%rdi,%rbx,4)
	movdqu	%xmm2, 16(%rdi,%rbx,4)
	movdqu	(%rsi,%rbx,4), %xmm3
	movdqu	16(%rsi,%rbx,4), %xmm5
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
	cmpq	%rax, %rcx
	jne	 .L17
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %r15d
	movl	%r15d, %eax
	cmpq	%r9, %r11
	jne	 .L18
.L7:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq