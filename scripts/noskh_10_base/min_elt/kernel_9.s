min_elt:
	.cfi_startproc
	movl	$2147483647, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
.L7:
	movl	%esi, %ecx
	andl	$-8, %ecx
	cmpl	%esi, %ecx
	jge	 .L0
	movslq	%ecx, %rcx
	movslq	%esi, %r11
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L2
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L3
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
.L4:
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
	jne	 .L4
	testb	$1, %r10b
	je	 .L5
.L23:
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
.L5:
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
	je	 .L0
	addq	%r8, %rcx
	nopw	(%rax,%rax)
.L2:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	cmovll	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L2
.L0:
	retq
.L1:
	movl	%esi, %r8d
	shrl	$3, %r8d
	shlq	$5, %r8
	movl	$2147483647, %eax
	xorl	%edx, %edx
	jmp	 .L6
nopw	%cs:(%rax,%rax)
.L15:
	addq	$32, %rdx
	cmpq	%rdx, %r8
	je	 .L7
.L6:
	movl	(%rdi,%rdx), %ecx
	cmpl	%eax, %ecx
	jge	 .L8
	movl	4(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jge	 .L9
.L17:
	movl	8(%rdi,%rdx), %ecx
	cmpl	%eax, %ecx
	jge	 .L10
.L18:
	movl	12(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jge	 .L11
.L19:
	movl	16(%rdi,%rdx), %ecx
	cmpl	%eax, %ecx
	jge	 .L12
.L20:
	movl	20(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jge	 .L13
.L21:
	movl	24(%rdi,%rdx), %ecx
	cmpl	%eax, %ecx
	jge	 .L14
.L22:
	movl	28(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jl	 .L15
	jmp	 .L16
	nop
.L8:
	movl	%eax, %ecx
	movl	4(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jl	 .L17
.L9:
	movl	%ecx, %eax
	movl	8(%rdi,%rdx), %ecx
	cmpl	%eax, %ecx
	jl	 .L18
.L10:
	movl	%eax, %ecx
	movl	12(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jl	 .L19
.L11:
	movl	%ecx, %eax
	movl	16(%rdi,%rdx), %ecx
	cmpl	%eax, %ecx
	jl	 .L20
.L12:
	movl	%eax, %ecx
	movl	20(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jl	 .L21
.L13:
	movl	%ecx, %eax
	movl	24(%rdi,%rdx), %ecx
	cmpl	%eax, %ecx
	jl	 .L22
.L14:
	movl	%eax, %ecx
	movl	28(%rdi,%rdx), %eax
	cmpl	%ecx, %eax
	jl	 .L15
.L16:
	movl	%ecx, %eax
	jmp	 .L15
.L3:
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	 .L23
	jmp	 .L5