sum_abs:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	movq	%rsi, %r8
	andq	$-8, %r8
	je	 .L1
	xorl	%ebx, %ebx
	xorl	%eax, %eax
	jmp	 .L2
	nopl	(%rax)
.L5:
	movq	%rcx, %rbx
.L4:
	cmpq	%r8, %rbx
	jae	 .L3
.L2:
	cmpq	%r8, %rbx
	jae	 .L4
	movl	(%rdi,%rbx,4), %edx
	movl	%edx, %ecx
	negl	%ecx
	cmovsl	%edx, %ecx
	addl	%ecx, %eax
	leaq	1(%rbx), %rcx
	cmpq	%r8, %rcx
	jae	 .L5
	movl	4(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	leaq	2(%rbx), %rcx
	cmpq	%r8, %rcx
	jae	 .L5
	movl	8(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	leaq	3(%rbx), %rcx
	cmpq	%r8, %rcx
	jae	 .L5
	movl	12(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	leaq	4(%rbx), %rcx
	cmpq	%r8, %rcx
	jae	 .L5
	movl	16(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	leaq	5(%rbx), %rcx
	cmpq	%r8, %rcx
	jae	 .L5
	movl	20(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	leaq	6(%rbx), %rcx
	cmpq	%r8, %rcx
	jae	 .L5
	movl	24(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	leaq	7(%rbx), %rcx
	cmpq	%r8, %rcx
	jae	 .L5
	movl	28(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	addq	$8, %rbx
	jmp	 .L4
.L0:
	xorl	%eax, %eax
	popq	%rbx
	retq
.L1:
	xorl	%eax, %eax
	xorl	%ebx, %ebx
.L3:
	cmpq	%rsi, %rbx
	jae	 .L6
	movq	%rsi, %r10
	subq	%rbx, %r10
	cmpq	$8, %r10
	jb	 .L7
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L8
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rbx,4), %r11
	addq	$48, %r11
	pxor	%xmm2, %xmm2
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm4
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movdqu	-48(%r11,%rax,4), %xmm5
	movdqu	-32(%r11,%rax,4), %xmm3
	movdqu	-16(%r11,%rax,4), %xmm0
	movdqu	(%r11,%rax,4), %xmm1
	movdqa	%xmm5, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm5
	pxor	%xmm6, %xmm5
	paddd	%xmm4, %xmm5
	movdqa	%xmm3, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm3
	pxor	%xmm4, %xmm3
	paddd	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm0
	pxor	%xmm2, %xmm0
	paddd	%xmm5, %xmm0
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	paddd	%xmm3, %xmm1
	addq	$16, %rax
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm2
	addq	$-2, %rdx
	jne	 .L9
	testb	$1, %r9b
	je	 .L10
.L11:
	addq	%rbx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	movdqa	%xmm3, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm3
	pxor	%xmm2, %xmm3
	paddd	%xmm3, %xmm1
.L10:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L6
	addq	%r8, %rbx
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movl	(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	addq	$1, %rbx
	cmpq	%rbx, %rsi
	jne	 .L7
.L6:
	popq	%rbx
	retq
.L8:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L11
	jmp	 .L10