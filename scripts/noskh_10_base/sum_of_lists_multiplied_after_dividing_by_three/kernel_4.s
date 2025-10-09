sum_of_lists_multiplied_after_dividing_by_three:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testq	%rdx, %rdx
	je	 .L0
	cmpq	$4, %rdx
	jb	 .L1
	leaq	(%rsi,%rdx,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
	leaq	(%rdi,%rdx,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
.L1:
	xorl	%r8d, %r8d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movslq	(%rdi,%r8,4), %rcx
	imulq	$1431655766, %rcx, %rcx
	movq	%rcx, %rbx
	shrq	$63, %rbx
	shrq	$32, %rcx
	addl	%ebx, %ecx
	movslq	(%rsi,%r8,4), %rbx
	imulq	$1431655766, %rbx, %rbx
	movq	%rbx, %rax
	shrq	$63, %rax
	shrq	$32, %rbx
	addl	%eax, %ebx
	addl	%ecx, %ebx
	imull	%ecx, %ebx
	movl	%ebx, (%rdi,%r8,4)
	addq	$1, %r8
	cmpq	%r8, %rdx
	jne	 .L3
.L12:
	cmpq	$8, %rdx
	jae	 .L4
	movl	(%rdi), %ecx
	imull	(%rsi), %ecx
	movl	$1, %eax
	movl	%ecx, (%rdi)
	cmpq	$2, %rdx
	cmovaeq	%rdx, %rax
	jb	 .L0
	movl	4(%rdi), %ecx
	imull	4(%rsi), %ecx
	movl	%ecx, 4(%rdi)
	cmpq	$2, %rax
	je	 .L0
	movl	8(%rdi), %ecx
	imull	8(%rsi), %ecx
	movl	%ecx, 8(%rdi)
	cmpq	$3, %rax
	je	 .L0
	movl	12(%rdi), %ecx
	imull	12(%rsi), %ecx
	movl	%ecx, 12(%rdi)
	cmpq	$4, %rax
	je	 .L0
	movl	16(%rdi), %ecx
	imull	16(%rsi), %ecx
	movl	%ecx, 16(%rdi)
	cmpq	$5, %rax
	je	 .L0
	movl	20(%rdi), %ecx
	imull	20(%rsi), %ecx
	movl	%ecx, 20(%rdi)
	cmpq	$6, %rax
	je	 .L0
	movl	24(%rdi), %eax
	imull	24(%rsi), %eax
	movl	%eax, 24(%rdi)
	jmp	 .L0
.L4:
	movl	$6, %r12d
	xorl	%r11d, %r11d
	movq	%rdx, %r8
	xorl	%r15d, %r15d
	nopl	(%rax,%rax)
.L5:
	movq	%r15, %rax
	movl	(%rdi,%r15,4), %ecx
	imull	(%rsi,%r15,4), %ecx
	movl	4(%rdi,%r15,4), %ebx
	movl	%ecx, (%rdi,%r15,4)
	imull	4(%rsi,%r15,4), %ebx
	movl	%ebx, 4(%rdi,%r15,4)
	movl	8(%rdi,%r15,4), %ecx
	imull	8(%rsi,%r15,4), %ecx
	movl	%ecx, 8(%rdi,%r15,4)
	movl	12(%rdi,%r15,4), %ecx
	imull	12(%rsi,%r15,4), %ecx
	movl	%ecx, 12(%rdi,%r15,4)
	addq	$4, %r15
	addq	$2, %r12
	addq	$-16, %r11
	addq	$-4, %r8
	addq	$7, %rax
	cmpq	%rdx, %rax
	jb	 .L5
	cmpq	%rdx, %r15
	jae	 .L0
	movq	%rdx, %r9
	subq	%r15, %r9
	cmpq	$8, %r9
	jb	 .L6
	movq	%rdi, %r10
	subq	%r11, %r10
	leaq	(%rsi,%rdx,4), %rax
	cmpq	%rax, %r10
	jae	 .L7
	leaq	(%rdi,%rdx,4), %r10
	movq	%rsi, %rax
	subq	%r11, %rax
	cmpq	%r10, %rax
	jb	 .L6
.L7:
	movq	%r9, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rax
	movq	%rax, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rax, %rax
	je	 .L8
	movq	%r14, %rbx
	andq	$-2, %rbx
	xorl	%r11d, %r11d
	nopl	(%rax)
.L9:
	movdqu	-48(%rsi,%r12,8), %xmm1
	movdqu	-32(%rsi,%r12,8), %xmm2
	movdqu	-48(%rdi,%r12,8), %xmm3
	movdqu	-32(%rdi,%r12,8), %xmm4
	movdqu	-16(%rdi,%r12,8), %xmm5
	movdqu	(%rdi,%r12,8), %xmm0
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
	movdqu	%xmm3, -48(%rdi,%r12,8)
	movdqu	%xmm4, -32(%rdi,%r12,8)
	movdqu	-16(%rsi,%r12,8), %xmm1
	movdqu	(%rsi,%r12,8), %xmm2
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
	movdqu	%xmm4, -16(%rdi,%r12,8)
	movdqu	%xmm0, (%rdi,%r12,8)
	addq	$16, %r11
	addq	$8, %r12
	addq	$-2, %rbx
	jne	 .L9
	jmp	 .L10
.L2:
	movq	%rdx, %r8
	andq	$-4, %r8
	xorl	%ecx, %ecx
	movdqa	, %xmm0 <sum_of_lists_multiplied_after_dividing_by_three+0x2e9>
	nopl	(%rax)
.L11:
	movdqu	(%rdi,%rcx,4), %xmm1
	pshufd	$245, %xmm1, %xmm2
	pxor	%xmm3, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pand	%xmm0, %xmm3
	psubd	%xmm3, %xmm1
	movdqa	%xmm1, %xmm2
	psrld	$31, %xmm2
	paddd	%xmm1, %xmm2
	movdqu	(%rsi,%rcx,4), %xmm1
	pshufd	$245, %xmm1, %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	movdqa	%xmm1, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm1, %xmm3
	paddd	%xmm2, %xmm3
	pshufd	$245, %xmm3, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm3
	movdqu	%xmm3, (%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r8
	jne	 .L11
	cmpq	%rdx, %r8
	jne	 .L3
	jmp	 .L12
.L8:
	xorl	%r11d, %r11d
.L10:
	testb	$1, %r14b
	je	 .L13
	addq	%r15, %r11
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
.L13:
	cmpq	%r10, %r9
	je	 .L0
	andq	$-8, %r8
	addq	%r8, %r15
.L6:
	movl	%edx, %ebx
	subl	%r15d, %ebx
	movq	%r15, %rcx
	notq	%rcx
	addq	%rdx, %rcx
	andq	$3, %rbx
	je	 .L14
nopw	%cs:(%rax,%rax)
	nop
.L15:
	movl	(%rdi,%r15,4), %eax
	imull	(%rsi,%r15,4), %eax
	movl	%eax, (%rdi,%r15,4)
	addq	$1, %r15
	addq	$-1, %rbx
	jne	 .L15
.L14:
	cmpq	$3, %rcx
	jb	 .L0
	nopl	(%rax)
.L16:
	movl	(%rdi,%r15,4), %eax
	imull	(%rsi,%r15,4), %eax
	movl	4(%rdi,%r15,4), %ecx
	movl	%eax, (%rdi,%r15,4)
	imull	4(%rsi,%r15,4), %ecx
	movl	%ecx, 4(%rdi,%r15,4)
	movl	8(%rdi,%r15,4), %eax
	imull	8(%rsi,%r15,4), %eax
	movl	%eax, 8(%rdi,%r15,4)
	movl	12(%rdi,%r15,4), %eax
	imull	12(%rsi,%r15,4), %eax
	movl	%eax, 12(%rdi,%r15,4)
	addq	$4, %r15
	cmpq	%r15, %rdx
	jne	 .L16
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq