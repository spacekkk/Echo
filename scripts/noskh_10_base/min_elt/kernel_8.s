min_elt:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r11d
	cmpl	$8, %esi
	jb	 .L1
	movl	$2147483647, %eax
	movl	$7, %edx
	jmp	 .L2
.L11:
	addq	$8, %rdx
	cmpq	%r11, %rdx
	jae	 .L3
.L2:
	movl	-28(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L4
	movl	-24(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L5
.L13:
	movl	-20(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L6
.L14:
	movl	-16(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L7
.L15:
	movl	-12(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L8
.L16:
	movl	-8(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L9
.L17:
	movl	-4(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L10
.L18:
	movl	(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L11
	jmp	 .L12
	nop
.L4:
	movl	%eax, %ecx
	movl	-24(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L13
.L5:
	movl	%ecx, %eax
	movl	-20(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L14
.L6:
	movl	%eax, %ecx
	movl	-16(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L15
.L7:
	movl	%ecx, %eax
	movl	-12(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L16
.L8:
	movl	%eax, %ecx
	movl	-8(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L17
.L9:
	movl	%ecx, %eax
	movl	-4(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L18
.L10:
	movl	%eax, %ecx
	movl	(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L11
.L12:
	movl	%ecx, %eax
	jmp	 .L11
.L0:
	movl	$2147483647, %eax
	retq
.L1:
	xorl	%edx, %edx
	movl	$2147483647, %eax
	cmpl	%esi, %edx
	jl	 .L19
	jmp	 .L20
.L3:
	addl	$-7, %edx
	cmpl	%esi, %edx
	jge	 .L20
.L19:
	movl	%edx, %edx
	movq	%r11, %r9
	subq	%rdx, %r9
	cmpq	$8, %r9
	jb	 .L21
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L22
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rdx,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
.L23:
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
	jne	 .L23
	testb	$1, %r10b
	je	 .L24
.L25:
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
.L24:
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
	je	 .L20
	addq	%r8, %rdx
	nopw	(%rax,%rax)
.L21:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	cmovll	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r11
	jne	 .L21
.L20:
	retq
.L22:
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	 .L25
	jmp	 .L24