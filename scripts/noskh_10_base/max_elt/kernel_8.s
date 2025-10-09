max_elt:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r10d
	andl	$-4, %r10d
	je	 .L1
	leal	-1(%r10), %r8d
	shrl	$2, %r8d
	shlq	$4, %r8
	addq	$16, %r8
	movl	$2147483648, %eax
	xorl	%r11d, %r11d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	movq	%r9, %rsp
	addq	$16, %r11
	cmpq	%r11, %r8
	je	 .L3
.L2:
	movq	%rsp, %r9
	movq	%rsp, %rdx
	leaq	-16(%rdx), %rsp
	movdqu	(%rdi,%r11), %xmm0
	movdqu	%xmm0, -16(%rdx)
	movl	-16(%rdx), %ecx
	cmpl	%eax, %ecx
	jle	 .L4
	movl	-12(%rdx), %eax
	cmpl	%ecx, %eax
	jle	 .L5
.L9:
	movl	-8(%rdx), %ecx
	cmpl	%eax, %ecx
	jle	 .L6
.L10:
	movl	-4(%rdx), %eax
	cmpl	%ecx, %eax
	jg	 .L7
	jmp	 .L8
	nop
.L4:
	movl	%eax, %ecx
	movl	-12(%rdx), %eax
	cmpl	%ecx, %eax
	jg	 .L9
.L5:
	movl	%ecx, %eax
	movl	-8(%rdx), %ecx
	cmpl	%eax, %ecx
	jg	 .L10
.L6:
	movl	%eax, %ecx
	movl	-4(%rdx), %eax
	cmpl	%ecx, %eax
	jg	 .L7
.L8:
	movl	%ecx, %eax
	jmp	 .L7
.L0:
	movl	$2147483648, %eax
	jmp	 .L11
.L1:
	xorl	%r10d, %r10d
	movl	$2147483648, %eax
.L3:
	cmpl	%esi, %r10d
	jge	 .L11
	movl	%r10d, %edx
	notl	%r10d
	addl	%esi, %r10d
	cmpl	$7, %r10d
	jb	 .L12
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
	je	 .L13
	movq	%r9, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rdx,4), %r11
	addq	$48, %r11
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	nop
.L14:
	movdqu	-48(%r11,%rax,4), %xmm2
	movdqu	-32(%r11,%rax,4), %xmm3
	movdqu	-16(%r11,%rax,4), %xmm4
	movdqu	(%r11,%rax,4), %xmm5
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
	addq	$-2, %rcx
	jne	 .L14
	testb	$1, %r9b
	je	 .L15
.L16:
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
.L15:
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
	cmpq	%r8, %r10
	je	 .L11
	addq	%r8, %rdx
	nopl	(%rax,%rax)
.L12:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%eax, %ecx
	cmovgl	%ecx, %eax
	addq	$1, %rdx
	cmpl	%esi, %edx
	jl	 .L12
.L11:
	movq	%rbp, %rsp
	popq	%rbp
	retq
.L13:
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r9b
	jne	 .L16
	jmp	 .L15