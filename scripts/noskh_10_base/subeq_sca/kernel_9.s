subeq_sca:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	shrl	$3, %ecx
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addl	$1, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L2:
	cltq
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rax,4)
	addq	$8, %rax
	addl	$-1, %ecx
	cmpl	$1, %ecx
	ja	 .L2
	movl	%edx, %ecx
	andl	$-8, %ecx
	testb	$1, %dl
	je	 .L3
	cltq
	subl	%esi, (%rdi,%rax,4)
.L3:
	cmpl	%edx, %ecx
	jge	 .L0
	movslq	%ecx, %rax
	movslq	%edx, %r11
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
	nopl	(%rax)
.L6:
	movdqu	-48(%rbx,%rdx,4), %xmm1
	movdqu	-32(%rbx,%rdx,4), %xmm2
	movdqu	-16(%rbx,%rdx,4), %xmm3
	movdqu	(%rbx,%rdx,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rdx,4)
	movdqu	%xmm2, -32(%rbx,%rdx,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rdx,4)
	movdqu	%xmm4, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L8:
	addq	%rax, %rdx
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L4:
	subl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L4
.L0:
	popq	%rbx
	retq
.L1:
	subl	%esi, (%rdi)
	cmpl	$1, %edx
	je	 .L0
	subl	%esi, 4(%rdi)
	cmpl	$2, %edx
	je	 .L0
	subl	%esi, 8(%rdi)
	cmpl	$3, %edx
	je	 .L0
	subl	%esi, 12(%rdi)
	cmpl	$4, %edx
	je	 .L0
	subl	%esi, 16(%rdi)
	cmpl	$5, %edx
	je	 .L0
	subl	%esi, 20(%rdi)
	cmpl	$6, %edx
	je	 .L0
	subl	%esi, 24(%rdi)
	popq	%rbx
	retq
.L5:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L8
	jmp	 .L7