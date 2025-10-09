array_sum:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	movq	%rsi, %rax
	andq	$-8, %rax
	je	 .L1
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L2
	xorl	%ebx, %ebx
	xorl	%eax, %eax
	jmp	 .L3
.L0:
	xorl	%eax, %eax
	popq	%rbx
	retq
.L1:
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	jmp	 .L4
.L2:
	movabsq	$4611686018427387900, %rdx
	orq	$2, %rdx
	andq	%r8, %rdx
	xorl	%ebx, %ebx
	xorl	%eax, %eax
	nopl	(%rax)
.L5:
	movdqu	(%rdi,%rbx,4), %xmm0
	movdqu	16(%rdi,%rbx,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	32(%rdi,%rbx,4), %xmm0
	movdqu	48(%rdi,%rbx,4), %xmm2
	paddd	%xmm0, %xmm2
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%eax, %ecx
	pshufd	$238, %xmm2, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	addl	%ecx, %eax
	addq	$16, %rbx
	addq	$-2, %rdx
	jne	 .L5
.L3:
	testb	$1, %r8b
	je	 .L4
	movdqu	(%rdi,%rbx,4), %xmm0
	movdqu	16(%rdi,%rbx,4), %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %edx
	addl	%eax, %edx
	addq	$8, %rbx
	movl	%edx, %eax
.L4:
	cmpq	%rsi, %rbx
	jae	 .L6
	movq	%rsi, %r9
	subq	%rbx, %r9
	cmpq	$8, %r9
	jb	 .L7
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r11
	shrq	$3, %r11
	addq	$1, %r11
	movl	%r11d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rax
	jae	 .L8
	pxor	%xmm1, %xmm1
	xorl	%edx, %edx
	jmp	 .L9
.L8:
	andq	$-4, %r11
	leaq	(%rdi,%rbx,4), %rax
	addq	$112, %rax
	pxor	%xmm1, %xmm1
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L10:
	movdqu	-112(%rax,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-96(%rax,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-80(%rax,%rdx,4), %xmm1
	movdqu	-64(%rax,%rdx,4), %xmm3
	movdqu	-48(%rax,%rdx,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	-32(%rax,%rdx,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-16(%rax,%rdx,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	(%rax,%rdx,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	addq	$-4, %r11
	jne	 .L10
.L9:
	testq	%r10, %r10
	je	 .L11
	addq	%rbx, %rdx
	leaq	(%rdi,%rdx,4), %rax
	addq	$16, %rax
	shlq	$5, %r10
	xorl	%edx, %edx
	nop
.L12:
	movdqu	-16(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm0
	movdqu	(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	cmpq	%rdx, %r10
	jne	 .L12
.L11:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r9
	je	 .L6
	addq	%r8, %rbx
	nop
.L7:
	addl	(%rdi,%rbx,4), %eax
	addq	$1, %rbx
	cmpq	%rbx, %rsi
	jne	 .L7
.L6:
	popq	%rbx
	retq