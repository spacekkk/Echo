sum_abs:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jb	 .L1
	leaq	-8(%rsi), %r8
	cmpq	$56, %r8
	jae	 .L2
	xorl	%ebx, %ebx
	movl	$7, %r11d
	xorl	%eax, %eax
	jmp	 .L3
.L0:
	xorl	%eax, %eax
	popq	%rbx
	retq
.L1:
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	jmp	 .L4
.L2:
	shrq	$3, %r8
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	(,%r9,8), %rbx
	leaq	7(,%r9,8), %r11
	leaq	252(%rdi), %rax
	pxor	%xmm0, %xmm0
	movq	%r9, %r10
	pxor	%xmm1, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movd	-156(%rax), %xmm2
	movd	-188(%rax), %xmm3
	punpckldq	%xmm2, %xmm3
	movd	-220(%rax), %xmm4
	movd	-252(%rax), %xmm2
	punpckldq	%xmm4, %xmm2
	punpcklqdq	%xmm3, %xmm2
	movd	-28(%rax), %xmm3
	movd	-60(%rax), %xmm4
	punpckldq	%xmm3, %xmm4
	movd	-92(%rax), %xmm5
	movd	-124(%rax), %xmm3
	punpckldq	%xmm5, %xmm3
	punpcklqdq	%xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	paddd	%xmm0, %xmm2
	movdqa	%xmm3, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm3
	pxor	%xmm0, %xmm3
	paddd	%xmm1, %xmm3
	movd	-152(%rax), %xmm0
	movd	-184(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-216(%rax), %xmm0
	movd	-248(%rax), %xmm4
	punpckldq	%xmm0, %xmm4
	punpcklqdq	%xmm1, %xmm4
	movd	-24(%rax), %xmm0
	movd	-56(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-88(%rax), %xmm0
	movd	-120(%rax), %xmm5
	punpckldq	%xmm0, %xmm5
	punpcklqdq	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm4
	pxor	%xmm0, %xmm4
	movdqa	%xmm5, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm5
	pxor	%xmm0, %xmm5
	movd	-148(%rax), %xmm0
	movd	-180(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-212(%rax), %xmm6
	movd	-244(%rax), %xmm0
	punpckldq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movd	-20(%rax), %xmm1
	movd	-52(%rax), %xmm6
	punpckldq	%xmm1, %xmm6
	movd	-84(%rax), %xmm7
	movd	-116(%rax), %xmm1
	punpckldq	%xmm7, %xmm1
	punpcklqdq	%xmm6, %xmm1
	movdqa	%xmm0, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm0
	pxor	%xmm6, %xmm0
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	paddd	%xmm5, %xmm1
	paddd	%xmm3, %xmm1
	movd	-144(%rax), %xmm2
	movd	-176(%rax), %xmm3
	punpckldq	%xmm2, %xmm3
	movd	-208(%rax), %xmm4
	movd	-240(%rax), %xmm2
	punpckldq	%xmm4, %xmm2
	punpcklqdq	%xmm3, %xmm2
	movd	-16(%rax), %xmm3
	movd	-48(%rax), %xmm4
	punpckldq	%xmm3, %xmm4
	movd	-80(%rax), %xmm5
	movd	-112(%rax), %xmm3
	punpckldq	%xmm5, %xmm3
	punpcklqdq	%xmm4, %xmm3
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	movdqa	%xmm3, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm3
	pxor	%xmm4, %xmm3
	movd	-140(%rax), %xmm4
	movd	-172(%rax), %xmm5
	punpckldq	%xmm4, %xmm5
	movd	-204(%rax), %xmm6
	movd	-236(%rax), %xmm4
	punpckldq	%xmm6, %xmm4
	punpcklqdq	%xmm5, %xmm4
	movd	-12(%rax), %xmm5
	movd	-44(%rax), %xmm6
	punpckldq	%xmm5, %xmm6
	movd	-76(%rax), %xmm7
	movd	-108(%rax), %xmm5
	punpckldq	%xmm7, %xmm5
	punpcklqdq	%xmm6, %xmm5
	movdqa	%xmm4, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm4
	pxor	%xmm6, %xmm4
	paddd	%xmm2, %xmm4
	movdqa	%xmm5, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm5
	pxor	%xmm2, %xmm5
	paddd	%xmm3, %xmm5
	movd	-136(%rax), %xmm2
	movd	-168(%rax), %xmm3
	punpckldq	%xmm2, %xmm3
	movd	-200(%rax), %xmm6
	movd	-232(%rax), %xmm2
	punpckldq	%xmm6, %xmm2
	punpcklqdq	%xmm3, %xmm2
	movd	-8(%rax), %xmm3
	movd	-40(%rax), %xmm6
	punpckldq	%xmm3, %xmm6
	movd	-72(%rax), %xmm7
	movd	-104(%rax), %xmm3
	punpckldq	%xmm7, %xmm3
	punpcklqdq	%xmm6, %xmm3
	movdqa	%xmm2, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm2
	pxor	%xmm6, %xmm2
	paddd	%xmm4, %xmm2
	paddd	%xmm0, %xmm2
	movdqa	%xmm3, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm3
	pxor	%xmm0, %xmm3
	paddd	%xmm5, %xmm3
	paddd	%xmm1, %xmm3
	movd	-132(%rax), %xmm0
	movd	-164(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-196(%rax), %xmm0
	movd	-228(%rax), %xmm4
	punpckldq	%xmm0, %xmm4
	punpcklqdq	%xmm1, %xmm4
	movd	-4(%rax), %xmm0
	movd	-36(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-68(%rax), %xmm0
	movd	-100(%rax), %xmm5
	punpckldq	%xmm0, %xmm5
	punpcklqdq	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm4
	pxor	%xmm0, %xmm4
	movdqa	%xmm5, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm5
	pxor	%xmm0, %xmm5
	movd	-128(%rax), %xmm0
	movd	-160(%rax), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	-192(%rax), %xmm6
	movd	-224(%rax), %xmm0
	punpckldq	%xmm6, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movd	(%rax), %xmm1
	movd	-32(%rax), %xmm6
	punpckldq	%xmm1, %xmm6
	movd	-64(%rax), %xmm7
	movd	-96(%rax), %xmm1
	punpckldq	%xmm7, %xmm1
	punpcklqdq	%xmm6, %xmm1
	movdqa	%xmm0, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm0
	pxor	%xmm6, %xmm0
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	paddd	%xmm5, %xmm1
	paddd	%xmm3, %xmm1
	addq	$256, %rax
	addq	$-8, %r10
	jne	 .L5
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r9, %r8
	je	 .L4
.L3:
	movq	%rbx, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	(%rdi,%rcx,4), %r9d
	movl	4(%rdi,%rcx,4), %r8d
	movl	%r9d, %edx
	negl	%edx
	cmovsl	%r9d, %edx
	addl	%eax, %edx
	movl	%r8d, %eax
	negl	%eax
	cmovsl	%r8d, %eax
	addl	%edx, %eax
	movl	8(%rdi,%rcx,4), %r8d
	movl	%r8d, %edx
	negl	%edx
	cmovsl	%r8d, %edx
	addl	%eax, %edx
	movl	12(%rdi,%rcx,4), %r8d
	movl	%r8d, %eax
	negl	%eax
	cmovsl	%r8d, %eax
	addl	%edx, %eax
	movl	16(%rdi,%rcx,4), %r8d
	movl	%r8d, %edx
	negl	%edx
	cmovsl	%r8d, %edx
	addl	%eax, %edx
	movl	20(%rdi,%rcx,4), %r8d
	movl	%r8d, %eax
	negl	%eax
	cmovsl	%r8d, %eax
	addl	%edx, %eax
	movl	24(%rdi,%rcx,4), %r8d
	movl	%r8d, %edx
	negl	%edx
	cmovsl	%r8d, %edx
	addl	%eax, %edx
	movl	(%rdi,%r11,4), %r8d
	movl	%r8d, %eax
	negl	%eax
	cmovsl	%r8d, %eax
	addl	%edx, %eax
	leaq	8(%rcx), %rbx
	movq	%rbx, %r11
	orq	$7, %r11
	addq	$15, %rcx
	cmpq	%rsi, %rcx
	movq	%rbx, %rcx
	jb	 .L6
.L4:
	cmpq	%rsi, %rbx
	jae	 .L7
	movq	%rsi, %r10
	subq	%rbx, %r10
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
	movabsq	$4611686018427387896, %rcx
	orq	$6, %rcx
	andq	%r9, %rcx
	leaq	(%rdi,%rbx,4), %r11
	addq	$48, %r11
	pxor	%xmm2, %xmm2
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm4
	nopl	(%rax,%rax)
.L10:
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
	addq	$-2, %rcx
	jne	 .L10
	testb	$1, %r9b
	je	 .L11
.L12:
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
.L11:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L7
	addq	%r8, %rbx
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movl	(%rdi,%rbx,4), %edx
	movl	%edx, %ecx
	negl	%ecx
	cmovsl	%edx, %ecx
	addl	%ecx, %eax
	addq	$1, %rbx
	cmpq	%rbx, %rsi
	jne	 .L8
.L7:
	popq	%rbx
	retq
.L9:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L12
	jmp	 .L11