subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	movq	%rdx, %r8
	movq	%rcx, %r10
	andq	$-2, %r10
	je	 .L1
	leaq	-1(%r10), %rbx
	xorl	%r11d, %r11d
	cmpq	$1, %rbx
	jne	 .L2
	xorl	%edx, %edx
.L4:
	movq	%rcx, %rax
	subq	%rdx, %rax
	leaq	(%rsi,%rax,4), %rax
	addq	$-4, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movl	(%rdi,%rdx,4), %ebp
	subl	(%rax), %ebp
	cmovll	%r11d, %ebp
	movl	%ebp, (%r8,%rdx,4)
	movl	4(%rdi,%rdx,4), %ebp
	subl	-4(%rax), %ebp
	cmovll	%r11d, %ebp
	movl	%ebp, 4(%r8,%rdx,4)
	addq	$2, %rdx
	addq	$-8, %rax
	cmpq	%r10, %rdx
	jb	 .L3
.L6:
	testb	$1, %cl
	je	 .L0
.L1:
	movl	(%rdi,%r10,4), %eax
	xorl	%ecx, %ecx
	subl	(%rsi), %eax
	cmovll	%ecx, %eax
	movl	%eax, (%r8,%r10,4)
.L0:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.L2:
	movq	%rbx, %r9
	shrq	%r9
	movl	$8, %edx
	movq	%r9, %rax
	mulq	%rdx
	seto	%r14b
	leaq	(%r8,%rax), %rbp
	xorl	%edx, %edx
	cmpq	%r8, %rbp
	jb	 .L4
	testb	%r14b, %r14b
	jne	 .L4
	leaq	4(%r8), %rbp
	addq	%r8, %rax
	addq	$4, %rax
	cmpq	%rbp, %rax
	jb	 .L4
	testb	%r14b, %r14b
	jne	 .L4
	andq	$-2, %rbx
	leaq	(%r8,%rbx,4), %rdx
	addq	$8, %rdx
	leaq	(%rdi,%rbx,4), %rax
	addq	$8, %rax
	movq	%rcx, %rbp
	subq	%rbx, %rbp
	cmpq	%r8, %rax
	seta	%r14b
	leaq	(%rsi,%rbp,4), %rbp
	addq	$-8, %rbp
	cmpq	%rdi, %rdx
	seta	%bl
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%r8, %rax
	seta	%al
	cmpq	%rdx, %rbp
	setb	%bpl
	xorl	%edx, %edx
	testb	%bl, %r14b
	jne	 .L4
	andb	%bpl, %al
	jne	 .L4
	addq	$1, %r9
	movq	%r9, %r14
	andq	$-2, %r14
	leaq	(%r14,%r14), %rdx
	leaq	(%rsi,%rcx,4), %rbx
	addq	$-16, %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L5:
	movdqu	(%rdi,%rax,8), %xmm0
	pshufd	$232, %xmm0, %xmm1
	pshufd	$237, %xmm0, %xmm0
	movdqu	(%rbx), %xmm2
	pshufd	$226, %xmm2, %xmm3
	pshufd	$231, %xmm2, %xmm2
	movdqa	%xmm1, %xmm4
	psubd	%xmm2, %xmm4
	pcmpgtd	%xmm1, %xmm2
	pandn	%xmm4, %xmm2
	movdqa	%xmm0, %xmm1
	psubd	%xmm3, %xmm1
	pcmpgtd	%xmm0, %xmm3
	pandn	%xmm1, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, (%r8,%rax,8)
	addq	$2, %rax
	addq	$-16, %rbx
	cmpq	%rax, %r14
	jne	 .L5
	cmpq	%r14, %r9
	jne	 .L4
	jmp	 .L6