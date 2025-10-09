muleq_sca:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	andl	$-8, %r9d
	cmpl	$8, %edx
	jb	 .L1
	testl	%r9d, %r9d
	je	 .L2
	movl	%r9d, %eax
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L3
	xorl	%ecx, %ecx
	jmp	 .L4
.L2:
	xorl	%ecx, %ecx
	jmp	 .L5
.L3:
	movq	%r8, %rax
	andq	$-2, %rax
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%ecx, %ecx
	pshufd	$245, %xmm0, %xmm1
	nopl	(%rax,%rax)
.L6:
	movdqu	(%rdi,%rcx,4), %xmm3
	movdqu	16(%rdi,%rcx,4), %xmm4
	movdqu	32(%rdi,%rcx,4), %xmm5
	movdqu	48(%rdi,%rcx,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	movdqu	%xmm3, (%rdi,%rcx,4)
	pshufd	$245, %xmm4, %xmm3
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, 16(%rdi,%rcx,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, 32(%rdi,%rcx,4)
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rax
	jne	 .L6
.L4:
	testb	$1, %r8b
	je	 .L5
	leaq	(,%rcx,4), %rax
	movdqu	(%rdi,%rcx,4), %xmm0
	movd	%esi, %xmm1
	pshufd	$0, %xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm0, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	(%rdi,%rax), %xmm0
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rax)
	addq	$8, %rcx
.L5:
	movl	(%rdi,%rcx,4), %eax
	imull	%esi, %eax
	movl	%eax, (%rdi,%rcx,4)
	testb	$1, %dl
	je	 .L1
	shlq	$2, %rcx
	orq	$4, %rcx
	movl	(%rdi,%rcx), %eax
	imull	%esi, %eax
	movl	%eax, (%rdi,%rcx)
.L1:
	cmpl	%edx, %r9d
	jge	 .L0
	movslq	%r9d, %rax
	movslq	%edx, %r11
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L7
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	pshufd	$245, %xmm0, %xmm1
	testq	%rcx, %rcx
	je	 .L8
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
	nopl	(%rax)
.L9:
	movdqu	-48(%rbx,%rdx,4), %xmm3
	movdqu	-32(%rbx,%rdx,4), %xmm4
	movdqu	-16(%rbx,%rdx,4), %xmm5
	movdqu	(%rbx,%rdx,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm4
	movdqu	%xmm3, -48(%rbx,%rdx,4)
	movdqu	%xmm4, -32(%rbx,%rdx,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm4, -16(%rbx,%rdx,4)
	movdqu	%xmm2, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L9
	testb	$1, %r10b
	je	 .L10
.L11:
	addq	%rax, %rdx
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L10:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movl	(%rdi,%rax,4), %ecx
	imull	%esi, %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L7
.L0:
	popq	%rbx
	retq
.L8:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L11
	jmp	 .L10