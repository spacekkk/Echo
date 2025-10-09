min_elt:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r11d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%ecx, %ecx
	movl	$2147483647, %eax
.L8:
	cmpl	%esi, %ecx
	jge	 .L2
	movl	%ecx, %edx
	movq	%r11, %r9
	subq	%rdx, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L4
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rdx,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movdqu	-48(%rcx,%rsi,4), %xmm2
	movdqu	-32(%rcx,%rsi,4), %xmm3
	movdqu	-16(%rcx,%rsi,4), %xmm4
	movdqu	(%rcx,%rsi,4), %xmm5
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
	jne	 .L5
	testb	$1, %r10b
	je	 .L6
.L24:
	addq	%rdx, %rsi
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
.L6:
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
	je	 .L2
	addq	%r8, %rdx
	nopw	(%rax,%rax)
.L3:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	cmovll	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r11
	jne	 .L3
.L2:
	retq
.L0:
	movl	$2147483647, %eax
	retq
.L1:
	movl	$2147483647, %eax
	xorl	%edx, %edx
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L16:
	leaq	8(%rdx), %rcx
	addq	$16, %rdx
	cmpq	%r11, %rdx
	movq	%rcx, %rdx
	ja	 .L8
.L7:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L9
	movl	4(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L10
.L18:
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L11
.L19:
	movl	12(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L12
.L20:
	movl	16(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L13
.L21:
	movl	20(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L14
.L22:
	movl	24(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L15
.L23:
	movl	28(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L16
	jmp	 .L17
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movl	%eax, %ecx
	movl	4(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L18
.L10:
	movl	%ecx, %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L19
.L11:
	movl	%eax, %ecx
	movl	12(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L20
.L12:
	movl	%ecx, %eax
	movl	16(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L21
.L13:
	movl	%eax, %ecx
	movl	20(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L22
.L14:
	movl	%ecx, %eax
	movl	24(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L23
.L15:
	movl	%eax, %ecx
	movl	28(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L16
.L17:
	movl	%ecx, %eax
	jmp	 .L16
.L4:
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	 .L24
	jmp	 .L6