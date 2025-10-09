matscal:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdi, -64(%rsp)
	testl	%esi, %esi
	jle	 .L0
	testl	%edx, %edx
	jle	 .L0
	movl	%esi, %edi
	andl	$-8, %edi
	je	 .L1
	movabsq	$4611686018427387902, %rbx
	movl	%edi, %r9d
	movl	%esi, %eax
	movl	%edx, %r8d
	cmpl	%esi, %edi
	jae	 .L2
	movq	%rax, %r10
	subq	%r9, %r10
	leaq	-1(%r9), %r11
	movq	%r11, -48(%rsp)
	shrq	$3, %r11
	addq	$1, %r11
	leaq	-8(%r10), %rdx
	movq	%rdx, -56(%rsp)
	shrq	$3, %rdx
	addq	$1, %rdx
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%r11, %rsi
	andq	%rbx, %rsi
	movq	%rsi, -16(%rsp)
	movq	%r10, %rsi
	andq	$-8, %rsi
	movq	%rsi, -24(%rsp)
	addq	%r9, %rsi
	movq	%rsi, -32(%rsp)
	movq	%rdx, %rsi
	movq	%rdx, -8(%rsp)
	andq	%rdx, %rbx
	movq	%rbx, -40(%rsp)
	movq	-64(%rsp), %rdi
	leaq	48(%rdi), %rbp
	leaq	(,%rax,4), %r13
	leaq	(%rdi,%r9,4), %r14
	addq	$48, %r14
	xorl	%r15d, %r15d
	pshufd	$245, %xmm0, %xmm1
	jmp	 .L3
	nopw	(%rax,%rax)
.L13:
	addq	$1, %r15
	addq	%r13, %rbp
	addq	%r13, %r14
	addq	%r13, %rdi
	cmpq	%r8, %r15
	je	 .L0
.L3:
	movq	%r15, %rdx
	imulq	%rax, %rdx
	cmpq	$7, -48(%rsp)
	jne	 .L4
	xorl	%ebx, %ebx
	jmp	 .L5
	nopl	(%rax)
.L4:
	movq	-16(%rsp), %rsi
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L6:
	movdqu	-48(%rbp,%rbx,4), %xmm3
	movdqu	-32(%rbp,%rbx,4), %xmm4
	movdqu	-16(%rbp,%rbx,4), %xmm5
	movdqu	(%rbp,%rbx,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	movdqu	%xmm3, -48(%rbp,%rbx,4)
	pshufd	$245, %xmm4, %xmm3
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, -32(%rbp,%rbx,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, -16(%rbp,%rbx,4)
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, (%rbp,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rsi
	jne	 .L6
.L5:
	movq	-64(%rsp), %rsi
	leaq	(%rsi,%rdx,4), %r12
	testb	$1, %r11b
	je	 .L7
	leaq	(,%rbx,4), %rdx
	movdqu	(%r12,%rbx,4), %xmm2
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, (%r12,%rbx,4)
	orq	$16, %rdx
	movdqu	(%r12,%rdx), %xmm2
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, (%r12,%rdx)
.L7:
	movq	%r9, %rdx
	cmpq	$8, %r10
	jb	 .L8
	cmpq	$8, -56(%rsp)
	jae	 .L9
	xorl	%ebx, %ebx
	jmp	 .L10
	nop
.L9:
	movq	-40(%rsp), %rdx
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L11:
	movdqu	-48(%r14,%rbx,4), %xmm3
	movdqu	-32(%r14,%rbx,4), %xmm4
	movdqu	-16(%r14,%rbx,4), %xmm5
	movdqu	(%r14,%rbx,4), %xmm2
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
	movdqu	%xmm3, -48(%r14,%rbx,4)
	movdqu	%xmm4, -32(%r14,%rbx,4)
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
	movdqu	%xmm4, -16(%r14,%rbx,4)
	movdqu	%xmm2, (%r14,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rdx
	jne	 .L11
.L10:
	testb	$1, -8(%rsp)
	je	 .L12
	addq	%r9, %rbx
	movdqu	(%r12,%rbx,4), %xmm2
	movdqu	16(%r12,%rbx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%r12,%rbx,4)
	movdqu	%xmm3, 16(%r12,%rbx,4)
.L12:
	movq	-32(%rsp), %rdx
	cmpq	-24(%rsp), %r10
	je	 .L13
	nopw	(%rax,%rax)
.L8:
	movl	(%rdi,%rdx,4), %esi
	imull	%ecx, %esi
	movl	%esi, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	 .L8
	jmp	 .L13
.L1:
	cmpl	%esi, %edi
	jae	 .L0
	movl	%edi, %r13d
	movl	%esi, %esi
	movl	%edx, %r12d
	movq	%rsi, %r8
	subq	%r13, %r8
	leaq	-8(%r8), %r9
	movq	%r9, %r15
	shrq	$3, %r15
	addq	$1, %r15
	movq	%r8, %r14
	andq	$-8, %r14
	leaq	(%r14,%r13), %rax
	movq	%rax, -48(%rsp)
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%r15, %rax
	andq	$-2, %rax
	movq	%rax, -56(%rsp)
	movq	-64(%rsp), %rax
	leaq	(%rax,%r13,4), %rbx
	addq	$48, %rbx
	leaq	(,%rsi,4), %r10
	xorl	%edx, %edx
	pshufd	$245, %xmm0, %xmm1
	jmp	 .L14
	nop
.L20:
	addq	$1, %rdx
	addq	%r10, %rbx
	addq	%r10, %rax
	cmpq	%r12, %rdx
	je	 .L0
.L14:
	movq	%r13, %rdi
	cmpq	$8, %r8
	jb	 .L15
	cmpq	$8, %r9
	jae	 .L16
	xorl	%r11d, %r11d
	jmp	 .L17
	nop
.L16:
	movq	-56(%rsp), %rdi
	xorl	%r11d, %r11d
	nopl	(%rax,%rax)
.L18:
	movdqu	-48(%rbx,%r11,4), %xmm3
	movdqu	-32(%rbx,%r11,4), %xmm4
	movdqu	-16(%rbx,%r11,4), %xmm5
	movdqu	(%rbx,%r11,4), %xmm2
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
	movdqu	%xmm3, -48(%rbx,%r11,4)
	movdqu	%xmm4, -32(%rbx,%r11,4)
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
	movdqu	%xmm4, -16(%rbx,%r11,4)
	movdqu	%xmm2, (%rbx,%r11,4)
	addq	$16, %r11
	addq	$-2, %rdi
	jne	 .L18
.L17:
	testb	$1, %r15b
	je	 .L19
	movq	%rdx, %rdi
	imulq	%rsi, %rdi
	movq	-64(%rsp), %rbp
	leaq	(,%rdi,4), %rdi
	addq	%rbp, %rdi
	addq	%r13, %r11
	movdqu	(%rdi,%r11,4), %xmm2
	movdqu	16(%rdi,%r11,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdi,%r11,4)
	movdqu	%xmm3, 16(%rdi,%r11,4)
.L19:
	movq	-48(%rsp), %rdi
	cmpq	%r14, %r8
	je	 .L20
	nop
.L15:
	movl	(%rax,%rdi,4), %ebp
	imull	%ecx, %ebp
	movl	%ebp, (%rax,%rdi,4)
	addq	$1, %rdi
	cmpq	%rdi, %rsi
	jne	 .L15
	jmp	 .L20
.L2:
	addq	$-1, %r9
	movq	%r9, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	andq	%rsi, %rbx
	movq	%rbx, %r11
	movq	-64(%rsp), %rcx
	addq	$48, %rcx
	leaq	(,%rax,4), %r10
	xorl	%ebp, %ebp
	pshufd	$245, %xmm0, %xmm1
	jmp	 .L21
	nop
.L25:
	addq	$1, %rbp
	addq	%r10, %rcx
	cmpq	%r8, %rbp
	je	 .L0
.L21:
	cmpq	$7, %r9
	jne	 .L22
	xorl	%ebx, %ebx
	jmp	 .L23
	nopl	(%rax)
.L22:
	movq	%r11, %rdx
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nop
.L24:
	movdqu	-48(%rcx,%rbx,4), %xmm3
	movdqu	-32(%rcx,%rbx,4), %xmm4
	movdqu	-16(%rcx,%rbx,4), %xmm5
	movdqu	(%rcx,%rbx,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	movdqu	%xmm3, -48(%rcx,%rbx,4)
	pshufd	$245, %xmm4, %xmm3
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, -32(%rcx,%rbx,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, -16(%rcx,%rbx,4)
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, (%rcx,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rdx
	jne	 .L24
.L23:
	testb	$1, %sil
	je	 .L25
	movq	%rbp, %rdx
	imulq	%rax, %rdx
	movq	-64(%rsp), %rdi
	leaq	(%rdi,%rdx,4), %rdx
	leaq	(,%rbx,4), %rdi
	movdqu	(%rdx,%rbx,4), %xmm2
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, (%rdx,%rbx,4)
	orq	$16, %rdi
	movdqu	(%rdx,%rdi), %xmm2
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, (%rdx,%rdi)
	jmp	 .L25
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq