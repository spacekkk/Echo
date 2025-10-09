sum_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	andl	$7, %r8d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	testl	%r8d, %r8d
	jne	 .L2
.L7:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%esi, %ecx
	shrl	$3, %ecx
	cmpl	$1, %ecx
	jne	 .L3
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	jmp	 .L4
.L3:
	andl	$-2, %ecx
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L5:
	movdqu	(%rdi,%r9,4), %xmm0
	movdqu	16(%rdi,%r9,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	32(%rdi,%r9,4), %xmm0
	movdqu	48(%rdi,%r9,4), %xmm2
	paddd	%xmm0, %xmm2
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %edx
	addl	%eax, %edx
	pshufd	$238, %xmm2, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	addl	%edx, %eax
	addq	$16, %r9
	addl	$-2, %ecx
	jne	 .L5
.L4:
	testb	$8, %sil
	je	 .L6
	movdqu	(%rdi,%r9,4), %xmm0
	movdqu	16(%rdi,%r9,4), %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%ecx, %eax
	addq	$8, %r9
.L6:
	andl	$-8, %r9d
	testl	%r8d, %r8d
	je	 .L7
.L2:
	addl	(%rdi,%r9,4), %eax
	cmpl	$1, %r8d
	je	 .L7
	shlq	$2, %r9
	movq	%r9, %rcx
	orq	$4, %rcx
	addl	(%rdi,%rcx), %eax
	cmpl	$2, %r8d
	je	 .L7
	movq	%r9, %rcx
	orq	$8, %rcx
	addl	(%rdi,%rcx), %eax
	cmpl	$3, %r8d
	je	 .L7
	movq	%r9, %rcx
	orq	$12, %rcx
	addl	(%rdi,%rcx), %eax
	cmpl	$4, %r8d
	je	 .L7
	movq	%r9, %rcx
	orq	$16, %rcx
	addl	(%rdi,%rcx), %eax
	cmpl	$5, %r8d
	je	 .L7
	movq	%r9, %rcx
	orq	$20, %rcx
	addl	(%rdi,%rcx), %eax
	cmpl	$6, %r8d
	je	 .L7
	orq	$24, %r9
	addl	(%rdi,%r9), %eax
	retq