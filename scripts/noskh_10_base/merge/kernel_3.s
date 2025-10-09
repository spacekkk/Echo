merge:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, -16(%rsp)
	leal	(%r8,%rcx), %edx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	movq	-16(%rsp), %rax
	leaq	48(%rax), %r11
	leal	(%r8,%rcx), %eax
	addl	$-1, %eax
	xorl	%r10d, %r10d
	movq	%rax, -8(%rsp)
	movl	%eax, %ebp
	xorl	%r12d, %r12d
	xorl	%r13d, %r13d
	nop
.L3:
	cmpl	%ecx, %r12d
	jge	 .L1
	cmpl	%r8d, %r13d
	jge	 .L2
	movl	%r12d, %eax
	movl	(%rdi,%rax,4), %eax
	movl	%r13d, %ebx
	movl	(%rsi,%rbx,4), %ebx
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
	cmpl	%ebx, %eax
	setle	%r14b
	cmovgl	%ebx, %eax
	setg	%r15b
	addl	%r15d, %r13d
	addl	%r14d, %r12d
	movq	-16(%rsp), %rbx
	movl	%eax, (%rbx,%r10,4)
	addq	$1, %r10
	addq	$4, %r11
	addl	$-1, %ebp
	cmpq	%r10, %r9
	jne	 .L3
	jmp	 .L0
.L1:
	cmpl	%r10d, %edx
	jle	 .L0
	movq	-8(%rsp), %rdx
	movl	%edx, %edi
	movl	%r13d, %ebx
	movq	%rdi, %rcx
	subq	%r10, %rcx
	cmpl	$7, %ecx
	jb	 .L4
	leaq	-48(%r11), %rax
	subl	%r10d, %edx
	movl	%ebp, %r12d
	addq	%rbx, %rdx
	leaq	(%rsi,%rdx,4), %rbp
	addq	$4, %rbp
	cmpq	%rbp, %rax
	jae	 .L5
	leaq	(%r12,%r10), %rax
	movq	-16(%rsp), %rdx
	leaq	(%rdx,%rax,4), %rax
	addq	$4, %rax
	leaq	(%rsi,%rbx,4), %rbp
	cmpq	%rax, %rbp
	jae	 .L5
.L4:
	movq	%r10, %r12
.L17:
	leaq	(%rsi,%rbx,4), %rcx
	subl	%ebx, %r13d
	addl	%r13d, %r9d
	subl	%r10d, %r9d
	movq	-16(%rsp), %rax
	leaq	(%rax,%r12,4), %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L6:
	movl	(%rcx,%rdx,4), %esi
	movl	%esi, (%rax,%rdx,4)
	addq	$1, %rdx
	cmpl	%edx, %r9d
	jne	 .L6
	jmp	 .L0
.L2:
	cmpl	%r10d, %edx
	jle	 .L0
	movq	-8(%rsp), %rdx
	movl	%edx, %ebx
	movl	%r12d, %r13d
	movq	%rbx, %rsi
	subq	%r10, %rsi
	cmpl	$7, %esi
	jb	 .L7
	leaq	-48(%r11), %rcx
	subl	%r10d, %edx
	movl	%ebp, %eax
	addq	%r13, %rdx
	leaq	(%rdi,%rdx,4), %rbp
	addq	$4, %rbp
	cmpq	%rbp, %rcx
	jae	 .L8
	leaq	(%rax,%r10), %rcx
	movq	-16(%rsp), %rdx
	leaq	(%rdx,%rcx,4), %rcx
	addq	$4, %rcx
	leaq	(%rdi,%r13,4), %rbp
	cmpq	%rcx, %rbp
	jae	 .L8
.L7:
	movq	%r10, %rax
.L19:
	leaq	(%rdi,%r13,4), %rsi
	subl	%r13d, %r12d
	addl	%r12d, %r9d
	subl	%r10d, %r9d
	movq	-16(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rax
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L9:
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rax,%rcx,4)
	addq	$1, %rcx
	cmpl	%ecx, %r9d
	jne	 .L9
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L5:
	movl	%ecx, %r8d
	addq	$1, %r8
	movq	%r8, %r14
	andq	$-8, %r14
	leaq	-8(%r14), %rax
	movq	%rax, %r15
	shrq	$3, %r15
	addq	$1, %r15
	testq	%rax, %rax
	je	 .L10
	subq	%r10, %rdi
	leaq	(%rsi,%rbx,4), %rbp
	addq	$48, %rbp
	movl	%edi, %ecx
	addq	$1, %rcx
	andq	$-8, %rcx
	addq	$-8, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	andq	$-2, %rcx
	xorl	%edi, %edi
	nopw	(%rax,%rax)
.L11:
	movups	-48(%rbp,%rdi,4), %xmm0
	movups	-32(%rbp,%rdi,4), %xmm1
	movups	%xmm0, -48(%r11,%rdi,4)
	movups	%xmm1, -32(%r11,%rdi,4)
	movups	-16(%rbp,%rdi,4), %xmm0
	movups	(%rbp,%rdi,4), %xmm1
	movups	%xmm0, -16(%r11,%rdi,4)
	movups	%xmm1, (%r11,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rcx
	jne	 .L11
	jmp	 .L12
.L8:
	movl	%esi, %r8d
	addq	$1, %r8
	movq	%r8, %r14
	andq	$-8, %r14
	leaq	-8(%r14), %rcx
	movq	%rcx, %r15
	shrq	$3, %r15
	addq	$1, %r15
	testq	%rcx, %rcx
	je	 .L13
	subq	%r10, %rbx
	leaq	(%rdi,%r13,4), %rbp
	addq	$48, %rbp
	movl	%ebx, %esi
	addq	$1, %rsi
	andq	$-8, %rsi
	addq	$-8, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	andq	$-2, %rsi
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L14:
	movups	-48(%rbp,%rbx,4), %xmm0
	movups	-32(%rbp,%rbx,4), %xmm1
	movups	%xmm0, -48(%r11)
	movups	%xmm1, -32(%r11)
	movups	-16(%rbp,%rbx,4), %xmm0
	movups	(%rbp,%rbx,4), %xmm1
	movups	%xmm0, -16(%r11)
	movups	%xmm1, (%r11)
	addq	$16, %rbx
	addq	$64, %r11
	addq	$-2, %rsi
	jne	 .L14
	jmp	 .L15
.L10:
	xorl	%edi, %edi
.L12:
	testb	$1, %r15b
	je	 .L16
	leaq	(%rdi,%rbx), %rax
	addq	%r10, %rdi
	movups	(%rsi,%rax,4), %xmm0
	movups	16(%rsi,%rax,4), %xmm1
	movq	-16(%rsp), %rax
	movups	%xmm0, (%rax,%rdi,4)
	movups	%xmm1, 16(%rax,%rdi,4)
.L16:
	cmpq	%r14, %r8
	je	 .L0
	addq	$1, %r12
	andq	$-8, %r12
	addq	%r14, %rbx
	addq	%r10, %r12
	jmp	 .L17
.L13:
	xorl	%ebx, %ebx
.L15:
	testb	$1, %r15b
	je	 .L18
	leaq	(%rbx,%r13), %rcx
	addq	%r10, %rbx
	movups	(%rdi,%rcx,4), %xmm0
	movups	16(%rdi,%rcx,4), %xmm1
	movq	-16(%rsp), %rcx
	movups	%xmm0, (%rcx,%rbx,4)
	movups	%xmm1, 16(%rcx,%rbx,4)
.L18:
	cmpq	%r14, %r8
	je	 .L0
	addq	$1, %rax
	andq	$-8, %rax
	addq	%r14, %r13
	addq	%r10, %rax
	jmp	 .L19