min_elt:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r8d
	movl	$2147483647, %eax
	xorl	%ecx, %ecx
	jmp	 .L2
	nop
.L11:
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jae	 .L3
.L2:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	jge	 .L4
	movl	4(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jge	 .L5
.L13:
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	jge	 .L6
.L14:
	movl	12(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jge	 .L7
.L15:
	movl	16(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	jge	 .L8
.L16:
	movl	20(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jge	 .L9
.L17:
	movl	24(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	jge	 .L10
.L18:
	movl	28(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jl	 .L11
	jmp	 .L12
	nop
.L4:
	movl	%eax, %edx
	movl	4(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jl	 .L13
.L5:
	movl	%edx, %eax
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	jl	 .L14
.L6:
	movl	%eax, %edx
	movl	12(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jl	 .L15
.L7:
	movl	%edx, %eax
	movl	16(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	jl	 .L16
.L8:
	movl	%eax, %edx
	movl	20(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jl	 .L17
.L9:
	movl	%edx, %eax
	movl	24(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	jl	 .L18
.L10:
	movl	%eax, %edx
	movl	28(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jl	 .L11
.L12:
	movl	%edx, %eax
	jmp	 .L11
.L0:
	movl	$2147483647, %eax
	retq
.L1:
	xorl	%ecx, %ecx
	movl	$2147483647, %eax
.L3:
	cmpl	%esi, %ecx
	jge	 .L19
	movl	%ecx, %ecx
	movl	%esi, %r11d
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L20
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L21
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	nopl	(%rax,%rax)
.L22:
	movdqu	-48(%rdx,%rsi,4), %xmm2
	movdqu	-32(%rdx,%rsi,4), %xmm3
	movdqu	-16(%rdx,%rsi,4), %xmm4
	movdqu	(%rdx,%rsi,4), %xmm5
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm2, %xmm6
	pand	%xmm6, %xmm2
	pandn	%xmm0, %xmm6
	por	%xmm2, %xmm6
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm6, %xmm0
	pcmpgtd	%xmm4, %xmm0
	pand	%xmm0, %xmm4
	pandn	%xmm6, %xmm0
	por	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm5, %xmm1
	pand	%xmm1, %xmm5
	pandn	%xmm2, %xmm1
	por	%xmm5, %xmm1
	addq	$16, %rsi
	addq	$-2, %rax
	jne	 .L22
	testb	$1, %r10b
	je	 .L23
.L24:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm0, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L23:
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpq	%r8, %r9
	je	 .L19
	addq	%r8, %rcx
	nopw	(%rax,%rax)
.L20:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	cmovll	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L20
.L19:
	retq
.L21:
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	 .L24
	jmp	 .L23