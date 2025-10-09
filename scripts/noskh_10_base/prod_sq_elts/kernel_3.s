prod_sq_elts:
	.cfi_startproc
	pushq	%rbx
	movl	$1, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %r8d
	shrl	$3, %r8d
	shlq	$5, %r8
	movl	$1, %eax
	xorl	%edx, %edx
	movl	$1, %ecx
	nop
.L2:
	movl	(%rdi,%rdx), %r10d
	movl	4(%rdi,%rdx), %r11d
	imull	%r10d, %eax
	imull	%r11d, %ecx
	movl	8(%rdi,%rdx), %ebx
	movl	12(%rdi,%rdx), %r9d
	imull	%ebx, %r10d
	imull	%eax, %r10d
	imull	%r9d, %r11d
	imull	%ecx, %r11d
	movl	16(%rdi,%rdx), %eax
	movl	20(%rdi,%rdx), %ecx
	imull	%eax, %ebx
	imull	%eax, %ebx
	imull	%r10d, %ebx
	imull	%ecx, %r9d
	imull	%ecx, %r9d
	imull	%r11d, %r9d
	movl	24(%rdi,%rdx), %eax
	movl	28(%rdi,%rdx), %ecx
	imull	%eax, %eax
	imull	%ebx, %eax
	imull	%ecx, %ecx
	imull	%r9d, %ecx
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L2
	imull	%ecx, %eax
.L1:
	movl	%esi, %ecx
	andl	$-8, %ecx
	cmpl	%esi, %ecx
	jge	 .L0
	movslq	%ecx, %rcx
	movslq	%esi, %r11
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm1
	movaps	, %xmm0 <prod_sq_elts+0xce>
	movss	%xmm1, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L4
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	movdqa	, %xmm1 <prod_sq_elts+0x101>
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movdqu	-48(%rdx,%rsi,4), %xmm6
	movdqu	-32(%rdx,%rsi,4), %xmm7
	movdqu	-16(%rdx,%rsi,4), %xmm9
	movdqu	(%rdx,%rsi,4), %xmm8
	pshufd	$245, %xmm6, %xmm2
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm6, %xmm0
	pshufd	$245, %xmm7, %xmm5
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm6, %xmm0
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm5, %xmm3
	pshufd	$245, %xmm9, %xmm2
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm9, %xmm0
	pshufd	$245, %xmm8, %xmm5
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm8, %xmm1
	pmuludq	%xmm9, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm8, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	addq	$16, %rsi
	addq	$-2, %rax
	jne	 .L5
	testb	$1, %r10b
	je	 .L6
.L7:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pshufd	$245, %xmm0, %xmm5
	pmuludq	%xmm4, %xmm5
	pmuludq	%xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm6
	pshufd	$245, %xmm1, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm7
	pshufd	$232, %xmm7, %xmm2
	punpckldq	%xmm2, %xmm1
.L6:
	pshufd	$245, %xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$170, %xmm3, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nop
.L3:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %eax
	imull	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L3
.L0:
	popq	%rbx
	retq
.L4:
	movdqa	, %xmm1 <prod_sq_elts+0x26c>
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	 .L7
	jmp	 .L6