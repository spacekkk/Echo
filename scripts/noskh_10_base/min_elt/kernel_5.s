min_elt:
	.cfi_startproc
	movl	$2147483647, %eax
	testl	%esi, %esi
	jle	 .L0
	xorl	%ecx, %ecx
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %edx
	jmp	 .L2
	nopl	(%rax)
.L11:
	addq	$8, %rcx
	leal	-8(%rdx), %esi
	cmpl	$15, %edx
	movl	%esi, %edx
	jbe	 .L3
.L2:
	movl	(%rdi,%rcx,4), %esi
	cmpl	%eax, %esi
	jge	 .L4
	movl	4(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jge	 .L5
.L13:
	movl	8(%rdi,%rcx,4), %esi
	cmpl	%eax, %esi
	jge	 .L6
.L14:
	movl	12(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jge	 .L7
.L15:
	movl	16(%rdi,%rcx,4), %esi
	cmpl	%eax, %esi
	jge	 .L8
.L16:
	movl	20(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jge	 .L9
.L17:
	movl	24(%rdi,%rcx,4), %esi
	cmpl	%eax, %esi
	jge	 .L10
.L18:
	movl	28(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jl	 .L11
	jmp	 .L12
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movl	%eax, %esi
	movl	4(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jl	 .L13
.L5:
	movl	%esi, %eax
	movl	8(%rdi,%rcx,4), %esi
	cmpl	%eax, %esi
	jl	 .L14
.L6:
	movl	%eax, %esi
	movl	12(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jl	 .L15
.L7:
	movl	%esi, %eax
	movl	16(%rdi,%rcx,4), %esi
	cmpl	%eax, %esi
	jl	 .L16
.L8:
	movl	%eax, %esi
	movl	20(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jl	 .L17
.L9:
	movl	%esi, %eax
	movl	24(%rdi,%rcx,4), %esi
	cmpl	%eax, %esi
	jl	 .L18
.L10:
	movl	%eax, %esi
	movl	28(%rdi,%rcx,4), %eax
	cmpl	%esi, %eax
	jl	 .L11
.L12:
	movl	%esi, %eax
	jmp	 .L11
.L3:
	testl	%esi, %esi
	je	 .L0
.L1:
	cmpl	$1, %esi
	movl	%esi, %r10d
	adcl	$-1, %r10d
	cmpl	$7, %r10d
	jb	 .L19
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
	je	 .L20
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %r11
	addq	$48, %r11
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	nop
.L21:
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
	jne	 .L21
	testb	$1, %r9b
	je	 .L22
.L24:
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
.L22:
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
	je	 .L0
	addq	%r8, %rcx
	subl	%r8d, %esi
.L19:
	leaq	(%rdi,%rcx,4), %rcx
	addl	$1, %esi
nopw	%cs:(%rax,%rax)
	nop
.L23:
	movl	(%rcx), %edx
	cmpl	%eax, %edx
	cmovll	%edx, %eax
	addq	$4, %rcx
	addl	$-1, %esi
	cmpl	$1, %esi
	ja	 .L23
.L0:
	retq
.L20:
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r9b
	jne	 .L24
	jmp	 .L22