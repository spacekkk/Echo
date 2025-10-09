binary_mul_sum:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testq	%rdx, %rdx
	je	 .L0
	cmpq	$8, %rdx
	jae	 .L1
	xorl	%eax, %eax
	xorl	%r11d, %r11d
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movl	(%rsi,%rcx,4), %r8d
	addl	(%rdi,%rcx,4), %r8d
	movl	%r8d, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %ebx
	addl	4(%rdi,%rcx,4), %ebx
	addl	%r8d, %eax
	addl	%ebx, %eax
	movl	%ebx, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %ebx
	addl	8(%rdi,%rcx,4), %ebx
	addl	%ebx, %eax
	movl	%ebx, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %ebx
	addl	12(%rdi,%rcx,4), %ebx
	addl	%ebx, %eax
	movl	%ebx, 12(%rdi,%rcx,4)
	movl	16(%rsi,%rcx,4), %r8d
	addl	16(%rdi,%rcx,4), %r8d
	movl	%r8d, 16(%rdi,%rcx,4)
	movl	20(%rsi,%rcx,4), %ebx
	addl	20(%rdi,%rcx,4), %ebx
	addl	%r8d, %eax
	addl	%ebx, %eax
	movl	%ebx, 20(%rdi,%rcx,4)
	movl	24(%rsi,%rcx,4), %ebx
	addl	24(%rdi,%rcx,4), %ebx
	addl	%ebx, %eax
	movl	%ebx, 24(%rdi,%rcx,4)
	movl	28(%rsi,%rcx,4), %ebx
	addl	28(%rdi,%rcx,4), %ebx
	addl	%ebx, %eax
	movl	%ebx, 28(%rdi,%rcx,4)
	leaq	8(%rcx), %r11
	addq	$16, %rcx
	cmpq	%rdx, %rcx
	movq	%r11, %rcx
	jbe	 .L4
.L2:
	cmpq	%rdx, %r11
	jae	 .L3
	movq	%rdx, %r8
	subq	%r11, %r8
	cmpq	$8, %r8
	jb	 .L5
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rdx,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L6
	leaq	(%rdi,%rdx,4), %rcx
	leaq	(%rsi,%r11,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L5
.L6:
	movq	%r8, %r9
	andq	$-8, %r9
	movd	%eax, %xmm0
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L7
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rsi,%r11,4), %r14
	addq	$48, %r14
	leaq	(%rdi,%r11,4), %rbx
	addq	$48, %rbx
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
.L8:
	movdqu	-48(%r14,%rax,4), %xmm2
	movdqu	-32(%r14,%rax,4), %xmm3
	movdqu	-48(%rbx,%rax,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	-32(%rbx,%rax,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	-16(%rbx,%rax,4), %xmm3
	movdqu	(%rbx,%rax,4), %xmm5
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm1
	movdqu	%xmm4, -48(%rbx,%rax,4)
	movdqu	%xmm2, -32(%rbx,%rax,4)
	movdqu	-16(%r14,%rax,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	(%r14,%rax,4), %xmm3
	paddd	%xmm5, %xmm3
	paddd	%xmm2, %xmm0
	paddd	%xmm3, %xmm1
	movdqu	%xmm2, -16(%rbx,%rax,4)
	movdqu	%xmm3, (%rbx,%rax,4)
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L8
	testb	$1, %r10b
	je	 .L9
.L12:
	addq	%r11, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm4, %xmm0
	paddd	%xmm2, %xmm1
	movdqu	%xmm4, (%rdi,%rax,4)
	movdqu	%xmm2, 16(%rdi,%rax,4)
.L9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r9, %r8
	je	 .L3
	addq	%r9, %r11
.L5:
	movl	%edx, %ebx
	subl	%r11d, %ebx
	movq	%r11, %rcx
	notq	%rcx
	testb	$1, %bl
	je	 .L10
	movl	(%rsi,%r11,4), %ebx
	addl	(%rdi,%r11,4), %ebx
	addl	%ebx, %eax
	movl	%ebx, (%rdi,%r11,4)
	addq	$1, %r11
.L10:
	addq	%rdx, %rcx
	je	 .L3
nopw	%cs:(%rax,%rax)
.L11:
	movl	(%rsi,%r11,4), %ecx
	addl	(%rdi,%r11,4), %ecx
	addl	%ecx, %eax
	movl	%ecx, (%rdi,%r11,4)
	movl	4(%rsi,%r11,4), %ecx
	addl	4(%rdi,%r11,4), %ecx
	addl	%ecx, %eax
	movl	%ecx, 4(%rdi,%r11,4)
	addq	$2, %r11
	cmpq	%r11, %rdx
	jne	 .L11
.L3:
	popq	%rbx
	popq	%r14
	retq
.L7:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	 .L12
	jmp	 .L9