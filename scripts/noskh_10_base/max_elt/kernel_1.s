max_elt:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	movq	%rsi, %rax
	andq	$-8, %rax
	xorl	%ebx, %ebx
	cmpq	$8, %rsi
	cmovaeq	%rax, %rbx
	movl	$2147483648, %eax
	testq	%rbx, %rbx
	je	 .L1
	xorl	%edx, %edx
	jmp	 .L2
	nopl	(%rax)
.L10:
	addq	$8, %rdx
	cmpq	%rbx, %rdx
	jae	 .L1
.L2:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jle	 .L3
	movl	4(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jle	 .L4
.L12:
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jle	 .L5
.L13:
	movl	12(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jle	 .L6
.L14:
	movl	16(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jle	 .L7
.L15:
	movl	20(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jle	 .L8
.L16:
	movl	24(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jle	 .L9
.L17:
	movl	28(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jg	 .L10
	jmp	 .L11
	nop
.L3:
	movl	%eax, %ecx
	movl	4(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jg	 .L12
.L4:
	movl	%ecx, %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jg	 .L13
.L5:
	movl	%eax, %ecx
	movl	12(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jg	 .L14
.L6:
	movl	%ecx, %eax
	movl	16(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jg	 .L15
.L7:
	movl	%eax, %ecx
	movl	20(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jg	 .L16
.L8:
	movl	%ecx, %eax
	movl	24(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	jg	 .L17
.L9:
	movl	%eax, %ecx
	movl	28(%rdi,%rdx,4), %eax
	cmpl	%ecx, %eax
	jg	 .L10
.L11:
	movl	%ecx, %eax
	jmp	 .L10
.L1:
	cmpq	%rsi, %rbx
	jae	 .L18
	movq	%rsi, %r9
	subq	%rbx, %r9
	cmpq	$8, %r9
	jb	 .L19
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L20
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rbx,4), %r11
	addq	$48, %r11
	xorl	%edx, %edx
	movdqa	%xmm0, %xmm1
	nopw	(%rax,%rax)
.L21:
	movdqu	-48(%r11,%rdx,4), %xmm2
	movdqu	-32(%r11,%rdx,4), %xmm3
	movdqu	-16(%r11,%rdx,4), %xmm4
	movdqu	(%r11,%rdx,4), %xmm5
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
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L21
	testb	$1, %r10b
	je	 .L22
.L23:
	addq	%rbx, %rdx
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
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
.L22:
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
	cmpq	%r8, %r9
	je	 .L18
	addq	%r8, %rbx
	nopl	(%rax,%rax)
.L19:
	movl	(%rdi,%rbx,4), %ecx
	cmpl	%eax, %ecx
	cmovgl	%ecx, %eax
	addq	$1, %rbx
	cmpq	%rbx, %rsi
	jne	 .L19
.L18:
	popq	%rbx
	retq
.L0:
	movl	$2147483648, %eax
	popq	%rbx
	retq
.L20:
	xorl	%edx, %edx
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	 .L23
	jmp	 .L22