max_elt:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	pushq	%rbp
	pushq	%rbx
	movq	%rsi, %r8
	movl	$2147483648, %eax
	andq	$-8, %r8
	je	 .L1
	movl	$2147483648, %ebp
	xorl	%edx, %edx
	nopl	(%rax)
.L2:
	movl	(%rdi,%rdx,4), %ebx
	movl	4(%rdi,%rdx,4), %ecx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	movl	12(%rdi,%rdx,4), %ecx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	movl	16(%rdi,%rdx,4), %ecx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	movl	20(%rdi,%rdx,4), %ecx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	movl	24(%rdi,%rdx,4), %ecx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	movl	28(%rdi,%rdx,4), %ecx
	cmpl	%ebx, %ecx
	cmovgl	%ecx, %ebx
	cmpl	%ebp, %ebx
	cmovgl	%ebx, %ebp
	addq	$8, %rdx
	cmpq	%r8, %rdx
	jb	 .L2
	cmpq	%rsi, %rdx
	jb	 .L3
	jmp	 .L4
.L0:
	movl	$2147483648, %eax
	retq
.L1:
	xorl	%edx, %edx
	movl	$2147483648, %ebp
	cmpq	%rsi, %rdx
	jae	 .L4
.L3:
	movq	%rsi, %r8
	subq	%rdx, %r8
	movl	$2147483648, %eax
	cmpq	$8, %r8
	jb	 .L5
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L6
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rdx,4), %rbx
	addq	$48, %rbx
	movdqa	, %xmm0 <max_elt+0xdb>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movdqu	-48(%rbx,%rax,4), %xmm2
	movdqu	-32(%rbx,%rax,4), %xmm3
	movdqu	-16(%rbx,%rax,4), %xmm4
	movdqu	(%rbx,%rax,4), %xmm5
	movdqa	%xmm2, %xmm6
	pcmpgtd	%xmm0, %xmm6
	pand	%xmm6, %xmm2
	pandn	%xmm0, %xmm6
	por	%xmm2, %xmm6
	movdqa	%xmm3, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	pcmpgtd	%xmm6, %xmm0
	pand	%xmm0, %xmm4
	pandn	%xmm6, %xmm0
	por	%xmm4, %xmm0
	movdqa	%xmm5, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm5
	pandn	%xmm2, %xmm1
	por	%xmm5, %xmm1
	addq	$16, %rax
	addq	$-2, %r11
	jne	 .L7
	testb	$1, %r10b
	je	 .L8
.L9:
	addq	%rdx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	%xmm2, %xmm4
	pcmpgtd	%xmm0, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm0, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L8:
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm0, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpq	%r9, %r8
	je	 .L4
	addq	%r9, %rdx
	nopw	(%rax,%rax)
.L5:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	cmovgl	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdx, %rsi
	jne	 .L5
.L4:
	cmpl	%eax, %ebp
	cmovgl	%ebp, %eax
	popq	%rbx
	popq	%rbp
	retq
.L6:
	movdqa	, %xmm0 <max_elt+0x221>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	 .L9
	jmp	 .L8