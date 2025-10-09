sum_abs:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r10d
	leaq	-1(%r10), %r8
	cmpq	$24, %r8
	jae	 .L2
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	jmp	 .L3
.L0:
	xorl	%eax, %eax
	jmp	 .L4
.L1:
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	jmp	 .L5
.L2:
	shrq	$3, %r8
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-4, %r9
	leaq	(,%r9,8), %r11
	leaq	124(%rdi), %rax
	pxor	%xmm0, %xmm0
	movq	%r9, %rdx
	nopl	(%rax)
.L6:
	movd	-28(%rax), %xmm1
	movd	-60(%rax), %xmm2
	punpckldq	%xmm1, %xmm2
	movd	-92(%rax), %xmm3
	movd	-124(%rax), %xmm1
	punpckldq	%xmm3, %xmm1
	punpcklqdq	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	paddd	%xmm0, %xmm1
	movd	-24(%rax), %xmm0
	movd	-56(%rax), %xmm2
	punpckldq	%xmm0, %xmm2
	movd	-88(%rax), %xmm0
	movd	-120(%rax), %xmm3
	punpckldq	%xmm0, %xmm3
	punpcklqdq	%xmm2, %xmm3
	movdqa	%xmm3, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm3
	pxor	%xmm0, %xmm3
	movd	-20(%rax), %xmm0
	movd	-52(%rax), %xmm2
	punpckldq	%xmm0, %xmm2
	movd	-84(%rax), %xmm4
	movd	-116(%rax), %xmm0
	punpckldq	%xmm4, %xmm0
	punpcklqdq	%xmm2, %xmm0
	movdqa	%xmm0, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm0
	pxor	%xmm2, %xmm0
	paddd	%xmm3, %xmm0
	paddd	%xmm1, %xmm0
	movd	-16(%rax), %xmm1
	movd	-48(%rax), %xmm2
	punpckldq	%xmm1, %xmm2
	movd	-80(%rax), %xmm1
	movd	-112(%rax), %xmm3
	punpckldq	%xmm1, %xmm3
	punpcklqdq	%xmm2, %xmm3
	movdqa	%xmm3, %xmm1
	psrad	$31, %xmm1
	paddd	%xmm1, %xmm3
	pxor	%xmm1, %xmm3
	movd	-12(%rax), %xmm1
	movd	-44(%rax), %xmm2
	punpckldq	%xmm1, %xmm2
	movd	-76(%rax), %xmm1
	movd	-108(%rax), %xmm4
	punpckldq	%xmm1, %xmm4
	punpcklqdq	%xmm2, %xmm4
	movdqa	%xmm4, %xmm1
	psrad	$31, %xmm1
	paddd	%xmm1, %xmm4
	pxor	%xmm1, %xmm4
	paddd	%xmm3, %xmm4
	movd	-8(%rax), %xmm1
	movd	-40(%rax), %xmm2
	punpckldq	%xmm1, %xmm2
	movd	-72(%rax), %xmm3
	movd	-104(%rax), %xmm1
	punpckldq	%xmm3, %xmm1
	punpcklqdq	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	paddd	%xmm4, %xmm1
	paddd	%xmm0, %xmm1
	movd	-4(%rax), %xmm0
	movd	-36(%rax), %xmm2
	punpckldq	%xmm0, %xmm2
	movd	-68(%rax), %xmm0
	movd	-100(%rax), %xmm3
	punpckldq	%xmm0, %xmm3
	punpcklqdq	%xmm2, %xmm3
	movdqa	%xmm3, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm3
	pxor	%xmm0, %xmm3
	movd	(%rax), %xmm0
	movd	-32(%rax), %xmm2
	punpckldq	%xmm0, %xmm2
	movd	-64(%rax), %xmm4
	movd	-96(%rax), %xmm0
	punpckldq	%xmm4, %xmm0
	punpcklqdq	%xmm2, %xmm0
	movdqa	%xmm0, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm0
	pxor	%xmm2, %xmm0
	paddd	%xmm3, %xmm0
	paddd	%xmm1, %xmm0
	subq	$-128, %rax
	addq	$-4, %rdx
	jne	 .L6
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r9, %r8
	je	 .L5
.L3:
	movl	%eax, %r8d
	nopw	(%rax,%rax)
.L7:
	movl	(%rdi,%r11,4), %ecx
	movl	4(%rdi,%r11,4), %edx
	movl	%ecx, %eax
	negl	%eax
	cmovsl	%ecx, %eax
	movl	%edx, %r9d
	negl	%r9d
	cmovsl	%edx, %r9d
	movl	8(%rdi,%r11,4), %ecx
	movl	%ecx, %r14d
	negl	%r14d
	cmovsl	%ecx, %r14d
	movl	12(%rdi,%r11,4), %ebx
	movl	%ebx, %r12d
	negl	%r12d
	cmovsl	%ebx, %r12d
	movl	16(%rdi,%r11,4), %ebx
	movl	%ebx, %ebp
	negl	%ebp
	cmovsl	%ebx, %ebp
	movl	20(%rdi,%r11,4), %edx
	movl	%edx, %ebx
	negl	%ebx
	cmovsl	%edx, %ebx
	movl	24(%rdi,%r11,4), %r15d
	movl	%r15d, %edx
	negl	%edx
	cmovsl	%r15d, %edx
	movl	28(%rdi,%r11,4), %r15d
	movl	%r15d, %ecx
	negl	%ecx
	cmovsl	%r15d, %ecx
	addl	%r8d, %eax
	addl	%r9d, %eax
	addl	%r14d, %eax
	addl	%r12d, %eax
	addl	%ebp, %eax
	addl	%ebx, %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	addq	$8, %r11
	movl	%eax, %r8d
	cmpq	%r10, %r11
	jb	 .L7
.L5:
	cmpl	%esi, %r11d
	jge	 .L4
	movl	%r11d, %ecx
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L8
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L9
	movabsq	$4611686018427387900, %rsi
	orq	$2, %rsi
	andq	%r9, %rsi
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	pxor	%xmm2, %xmm2
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm4
nopw	%cs:(%rax,%rax)
	nop
.L10:
	movdqu	-48(%rdx,%rax,4), %xmm5
	movdqu	-32(%rdx,%rax,4), %xmm3
	movdqu	-16(%rdx,%rax,4), %xmm0
	movdqu	(%rdx,%rax,4), %xmm1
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
	addq	$-2, %rsi
	jne	 .L10
	testb	$1, %r9b
	je	 .L11
.L12:
	addq	%rcx, %rax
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
.L11:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L4
	addq	%r8, %rcx
	nopl	(%rax)
.L8:
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, %esi
	negl	%esi
	cmovsl	%edx, %esi
	addl	%esi, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L8
.L4:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L9:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L12
	jmp	 .L11