sum_abs:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r10d
	movl	$0, %r11d
	cmpl	$8, %esi
	jb	 .L1
	leaq	-8(%r10), %r8
	cmpq	$24, %r8
	jae	 .L2
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	shrq	$3, %r8
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-4, %r9
	leaq	(,%r9,8), %r11
	leaq	124(%rdi), %rax
	pxor	%xmm0, %xmm0
	movq	%r9, %rcx
	nopw	(%rax,%rax)
.L4:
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
	addq	$-4, %rcx
	jne	 .L4
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r9, %r8
	je	 .L1
.L3:
	addq	$7, %r11
	nopl	(%rax,%rax)
.L5:
	movl	-28(%rdi,%r11,4), %edx
	movl	-24(%rdi,%r11,4), %r9d
	movl	%edx, %ecx
	negl	%ecx
	cmovsl	%edx, %ecx
	movl	%r9d, %r8d
	negl	%r8d
	cmovsl	%r9d, %r8d
	movl	-20(%rdi,%r11,4), %edx
	movl	%edx, %r9d
	negl	%r9d
	cmovsl	%edx, %r9d
	movl	-16(%rdi,%r11,4), %ebx
	movl	%ebx, %r15d
	negl	%r15d
	cmovsl	%ebx, %r15d
	movl	-12(%rdi,%r11,4), %ebx
	movl	%ebx, %r12d
	negl	%r12d
	cmovsl	%ebx, %r12d
	movl	-8(%rdi,%r11,4), %r14d
	movl	%r14d, %ebx
	negl	%ebx
	cmovsl	%r14d, %ebx
	movl	-4(%rdi,%r11,4), %r14d
	movl	%r14d, %edx
	negl	%edx
	cmovsl	%r14d, %edx
	movl	(%rdi,%r11,4), %r14d
	movl	%r14d, %ebp
	negl	%ebp
	cmovsl	%r14d, %ebp
	addl	%eax, %ecx
	addl	%r8d, %ecx
	addl	%r9d, %ecx
	addl	%r15d, %ecx
	addl	%r12d, %ecx
	addl	%ebx, %ecx
	addl	%edx, %ecx
	movl	%ecx, %eax
	addl	%ebp, %eax
	addq	$8, %r11
	cmpq	%r10, %r11
	jb	 .L5
	addq	$-7, %r11
.L1:
	cmpl	%esi, %r11d
	jge	 .L0
	movl	%r11d, %edx
	movq	%r10, %r11
	subq	%rdx, %r11
	cmpq	$8, %r11
	jb	 .L6
	movq	%r11, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L7
	movabsq	$4611686018427387900, %rax
	orq	$2, %rax
	andq	%r9, %rax
	leaq	(%rdi,%rdx,4), %rcx
	addq	$48, %rcx
	pxor	%xmm2, %xmm2
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm4
	nopw	(%rax,%rax)
.L8:
	movdqu	-48(%rcx,%rsi,4), %xmm5
	movdqu	-32(%rcx,%rsi,4), %xmm3
	movdqu	-16(%rcx,%rsi,4), %xmm0
	movdqu	(%rcx,%rsi,4), %xmm1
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
	addq	$16, %rsi
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm2
	addq	$-2, %rax
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L10:
	addq	%rdx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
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
.L9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r11
	je	 .L0
	addq	%r8, %rdx
	nopl	(%rax)
.L6:
	movl	(%rdi,%rdx,4), %ecx
	movl	%ecx, %esi
	negl	%esi
	cmovsl	%ecx, %esi
	addl	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r10
	jne	 .L6
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L7:
	pxor	%xmm1, %xmm1
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L9