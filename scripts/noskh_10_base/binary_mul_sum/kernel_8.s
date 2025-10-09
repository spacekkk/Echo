binary_mul_sum:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	xorl	%eax, %eax
	cmpq	$8, %rdx
	jb	 .L0
	movq	%rdx, %r8
	andq	$-8, %r8
	je	 .L1
	xorl	%r9d, %r9d
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L2:
	movl	(%rdi,%rax,4), %ebx
	addl	(%rsi,%rax,4), %ebx
	movl	4(%rdi,%rax,4), %r10d
	movl	%ebx, (%rdi,%rax,4)
	addl	4(%rsi,%rax,4), %r10d
	movl	%r10d, 4(%rdi,%rax,4)
	movl	8(%rdi,%rax,4), %ebp
	addl	8(%rsi,%rax,4), %ebp
	movl	%ebp, 8(%rdi,%rax,4)
	movl	12(%rdi,%rax,4), %r14d
	addl	12(%rsi,%rax,4), %r14d
	movl	%r14d, 12(%rdi,%rax,4)
	movl	16(%rdi,%rax,4), %r15d
	addl	16(%rsi,%rax,4), %r15d
	movl	%r15d, 16(%rdi,%rax,4)
	movl	20(%rdi,%rax,4), %r11d
	addl	20(%rsi,%rax,4), %r11d
	movl	%r11d, 20(%rdi,%rax,4)
	movl	24(%rdi,%rax,4), %r12d
	addl	24(%rsi,%rax,4), %r12d
	movl	%r12d, 24(%rdi,%rax,4)
	movl	28(%rdi,%rax,4), %ecx
	addl	28(%rsi,%rax,4), %ecx
	movl	%ecx, 28(%rdi,%rax,4)
	imull	(%rsi,%rax,4), %ebx
	addl	%r9d, %ebx
	imull	4(%rsi,%rax,4), %r10d
	addl	%ebx, %r10d
	imull	8(%rsi,%rax,4), %ebp
	imull	12(%rsi,%rax,4), %r14d
	addl	%r10d, %ebp
	addl	%ebp, %r14d
	imull	16(%rsi,%rax,4), %r15d
	addl	%r14d, %r15d
	imull	20(%rsi,%rax,4), %r11d
	addl	%r15d, %r11d
	imull	24(%rsi,%rax,4), %r12d
	imull	28(%rsi,%rax,4), %ecx
	addl	%r11d, %r12d
	addl	%r12d, %ecx
	addq	$8, %rax
	movl	%ecx, %r9d
	cmpq	%r8, %rax
	jb	 .L2
	cmpq	%rdx, %rax
	jae	 .L3
.L8:
	movq	%rdx, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	leaq	(%rdi,%rax,4), %rbp
	leaq	(%rsi,%rdx,4), %rbx
	cmpq	%rbx, %rbp
	jae	 .L5
	leaq	(%rdi,%rdx,4), %rbp
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rbp, %rbx
	jae	 .L5
.L4:
	movq	%rax, %r8
.L10:
	movl	%edx, %eax
	subl	%r8d, %eax
	movq	%r8, %rbp
	notq	%rbp
	testb	$1, %al
	jne	 .L6
	addq	%rdx, %rbp
	jne	 .L7
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	cmpq	%rdx, %rax
	jb	 .L8
.L3:
	movl	%ecx, %eax
	jmp	 .L0
.L6:
	movl	(%rdi,%r8,4), %eax
	addl	(%rsi,%r8,4), %eax
	movl	%eax, (%rdi,%r8,4)
	imull	(%rsi,%r8,4), %eax
	addl	%ecx, %eax
	addq	$1, %r8
	movl	%eax, %ecx
	addq	%rdx, %rbp
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movl	(%rdi,%r8,4), %ebp
	movl	4(%rdi,%r8,4), %eax
	addl	(%rsi,%r8,4), %ebp
	movl	%ebp, (%rdi,%r8,4)
	imull	(%rsi,%r8,4), %ebp
	addl	4(%rsi,%r8,4), %eax
	movl	%eax, 4(%rdi,%r8,4)
	imull	4(%rsi,%r8,4), %eax
	addl	%ecx, %ebp
	addl	%ebp, %eax
	addq	$2, %r8
	movl	%eax, %ecx
	cmpq	%r8, %rdx
	jne	 .L7
	jmp	 .L0
.L5:
	movq	%r9, %r10
	andq	$-8, %r10
	leaq	(%rax,%r10), %r8
	movd	%ecx, %xmm0
	leaq	(%rsi,%rax,4), %r11
	addq	$16, %r11
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	pxor	%xmm1, %xmm1
	xorl	%ecx, %ecx
	nop
.L9:
	movdqu	-16(%r11,%rcx,4), %xmm2
	movdqu	(%r11,%rcx,4), %xmm3
	movdqu	-16(%rax,%rcx,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	(%rax,%rcx,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, -16(%rax,%rcx,4)
	movdqu	%xmm2, (%rax,%rcx,4)
	movdqu	-16(%r11,%rcx,4), %xmm3
	movdqu	(%r11,%rcx,4), %xmm5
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
	addq	$8, %rcx
	cmpq	%rcx, %r10
	jne	 .L9
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	movl	%ecx, %eax
	cmpq	%r10, %r9
	jne	 .L10
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq