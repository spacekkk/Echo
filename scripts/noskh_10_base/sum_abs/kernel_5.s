sum_abs:
	.cfi_startproc
	pushq	%rbx
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	$0, %r10d
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %r10d
	cmpl	$56, %r10d
	jae	 .L2
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movq	%r10, %r8
	shrq	$3, %r8
	addq	$1, %r8
	movl	%r8d, %r9d
	andl	$-8, %r9d
	leaq	(,%r9,8), %r11
	leaq	252(%rdi), %rax
	pxor	%xmm0, %xmm0
	movq	%r9, %rcx
	pxor	%xmm1, %xmm1
	nopw	(%rax,%rax)
.L4:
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
	addq	$-8, %rcx
	jne	 .L4
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r9, %r8
	je	 .L5
	nop
.L3:
	movl	(%rdi,%r11,4), %edx
	movl	4(%rdi,%r11,4), %r8d
	movl	%edx, %ecx
	negl	%ecx
	cmovsl	%edx, %ecx
	addl	%eax, %ecx
	movl	%r8d, %eax
	negl	%eax
	cmovsl	%r8d, %eax
	addl	%ecx, %eax
	movl	8(%rdi,%r11,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%eax, %edx
	movl	12(%rdi,%r11,4), %eax
	movl	%eax, %ecx
	negl	%ecx
	cmovsl	%eax, %ecx
	addl	%edx, %ecx
	movl	16(%rdi,%r11,4), %eax
	movl	%eax, %edx
	negl	%edx
	cmovsl	%eax, %edx
	addl	%ecx, %edx
	movl	20(%rdi,%r11,4), %eax
	movl	%eax, %ecx
	negl	%ecx
	cmovsl	%eax, %ecx
	addl	%edx, %ecx
	movl	24(%rdi,%r11,4), %eax
	movl	%eax, %edx
	negl	%edx
	cmovsl	%eax, %edx
	addl	%ecx, %edx
	movl	28(%rdi,%r11,4), %ecx
	movl	%ecx, %eax
	negl	%eax
	cmovsl	%ecx, %eax
	addl	%edx, %eax
	addq	$8, %r11
	cmpq	%r10, %r11
	jbe	 .L3
.L5:
	movl	%esi, %r10d
	andl	$-8, %r10d
.L1:
	cmpl	%esi, %r10d
	jge	 .L0
	movl	%r10d, %ebx
	notl	%r10d
	addl	%esi, %r10d
	cmpl	$7, %r10d
	jb	 .L6
	addq	$1, %r10
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L7
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rbx,4), %r11
	addq	$48, %r11
	pxor	%xmm2, %xmm2
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm4
	nopl	(%rax)
.L8:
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
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L10:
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
.L9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rbx
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movl	(%rdi,%rbx,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	addq	$1, %rbx
	cmpl	%esi, %ebx
	jl	 .L6
.L0:
	popq	%rbx
	retq
.L7:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L9