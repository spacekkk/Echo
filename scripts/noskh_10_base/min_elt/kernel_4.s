min_elt:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %r8d
	movl	$2147483647, %eax
	xorl	%edx, %edx
	jmp	 .L2
	nop
.L11:
	addq	$8, %rdx
	cmpq	%r8, %rdx
	ja	 .L3
.L2:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L4
	movl	4(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L5
.L13:
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L6
.L14:
	movl	12(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L7
.L15:
	movl	16(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L8
.L16:
	movl	20(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jge	 .L9
.L17:
	movl	24(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jge	 .L10
.L18:
	movl	28(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L11
	jmp	 .L12
	nop
.L4:
	movl	%eax, %ecx
	movl	4(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L13
.L5:
	movl	%ecx, %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L14
.L6:
	movl	%eax, %ecx
	movl	12(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L15
.L7:
	movl	%ecx, %eax
	movl	16(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L16
.L8:
	movl	%eax, %ecx
	movl	20(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L17
.L9:
	movl	%ecx, %eax
	movl	24(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jl	 .L18
.L10:
	movl	%eax, %ecx
	movl	28(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jl	 .L11
.L12:
	movl	%ecx, %eax
	jmp	 .L11
.L0:
	movl	$2147483647, %eax
	retq
.L1:
	xorl	%r10d, %r10d
	movl	$2147483647, %eax
	cmpl	%esi, %r10d
	jl	 .L19
	jmp	 .L20
.L3:
	movl	%esi, %r10d
	andl	$-8, %r10d
	cmpl	%esi, %r10d
	jge	 .L20
.L19:
	movl	%r10d, %ecx
	notl	%r10d
	addl	%esi, %r10d
	cmpl	$7, %r10d
	jb	 .L21
	addq	$1, %r10
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L22
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %r11
	addq	$48, %r11
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	nopl	(%rax)
.L23:
	movdqu	-48(%r11,%rax,4), %xmm2
	movdqu	-32(%r11,%rax,4), %xmm3
	movdqu	-16(%r11,%rax,4), %xmm4
	movdqu	(%r11,%rax,4), %xmm5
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
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L23
	testb	$1, %r9b
	je	 .L24
.L25:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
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
	cmpq	%r8, %r10
	je	 .L20
	addq	%r8, %rcx
	nopl	(%rax,%rax)
.L21:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%eax, %edx
	cmovll	%edx, %eax
	addq	$1, %rcx
	cmpl	%esi, %ecx
	jl	 .L21
.L20:
	retq
.L22:
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r9b
	jne	 .L25
	jmp	 .L24