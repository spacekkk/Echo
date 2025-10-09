merge:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	xorl	%ebx, %ebx
	testl	%ecx, %ecx
	jle	 .L0
	movl	$0, %r15d
	movl	$0, %r9d
	testl	%r8d, %r8d
	jle	 .L1
	xorl	%r9d, %r9d
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
	nopl	(%rax)
.L2:
	movl	%ebx, %r11d
	movl	%r15d, %r10d
	movl	%ebx, %ebx
	movl	(%rdi,%rbx,4), %eax
	movl	%r15d, %ebx
	movl	(%rsi,%rbx,4), %ebp
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
	cmpl	%ebp, %eax
	setg	%r15b
	setle	%bl
	cmovgl	%ebp, %eax
	addl	%r11d, %ebx
	addl	%r10d, %r15d
	movl	%eax, (%rdx,%r9,4)
	addq	$1, %r9
	cmpl	%ecx, %ebx
	jge	 .L1
	cmpl	%r8d, %r15d
	jl	 .L2
.L1:
	cmpl	%ecx, %ebx
	jge	 .L3
.L12:
	movl	%r9d, %r9d
	movslq	%ebx, %r11
	movslq	%ecx, %r10
	movq	%r10, %r12
	subq	%r11, %r12
	cmpq	$8, %r12
	jb	 .L4
	leaq	(%rdx,%r9,4), %rbx
	leaq	(%rdi,%r10,4), %rbp
	cmpq	%rbp, %rbx
	jae	 .L5
	leaq	(%r10,%r9), %rbx
	subq	%r11, %rbx
	leaq	(%rdx,%rbx,4), %rbx
	leaq	(%rdi,%r11,4), %rbp
	cmpq	%rbx, %rbp
	jb	 .L4
.L5:
	movq	%r12, %rbp
	andq	$-8, %rbp
	leaq	-8(%rbp), %rbx
	movq	%rbx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	testq	%rbx, %rbx
	movq	%rbp, -8(%rsp)
	je	 .L6
	movq	%rax, %r13
	andq	$-2, %r13
	leaq	(%rdi,%r11,4), %rbp
	addq	$48, %rbp
	leaq	(%rdx,%r9,4), %r14
	addq	$48, %r14
	xorl	%ebx, %ebx
	nopl	(%rax)
.L7:
	movups	-48(%rbp,%rbx,4), %xmm0
	movups	-32(%rbp,%rbx,4), %xmm1
	movups	%xmm0, -48(%r14,%rbx,4)
	movups	%xmm1, -32(%r14,%rbx,4)
	movups	-16(%rbp,%rbx,4), %xmm0
	movups	(%rbp,%rbx,4), %xmm1
	movups	%xmm0, -16(%r14,%rbx,4)
	movups	%xmm1, (%r14,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %r13
	jne	 .L7
	testb	$1, %al
	je	 .L8
.L22:
	leaq	(%rbx,%r11), %rbp
	addq	%r9, %rbx
	movups	(%rdi,%rbp,4), %xmm0
	movups	16(%rdi,%rbp,4), %xmm1
	movups	%xmm0, (%rdx,%rbx,4)
	movups	%xmm1, 16(%rdx,%rbx,4)
.L8:
	movq	-8(%rsp), %rax
	addq	%rax, %r9
	cmpq	%rax, %r12
	je	 .L3
	addq	%rax, %r11
.L4:
	subl	%r11d, %ecx
	movq	%r11, %rbx
	notq	%rbx
	addq	%r10, %rbx
	andq	$3, %rcx
	je	 .L9
	nopl	(%rax,%rax)
.L10:
	movl	(%rdi,%r11,4), %ebp
	addq	$1, %r11
	movl	%ebp, (%rdx,%r9,4)
	addq	$1, %r9
	addq	$-1, %rcx
	jne	 .L10
.L9:
	cmpq	$3, %rbx
	jb	 .L3
	subq	%r11, %r10
	leaq	(%rdi,%r11,4), %rdi
	addq	$12, %rdi
	leaq	(%rdx,%r9,4), %rbp
	addq	$12, %rbp
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L11:
	movl	-12(%rdi,%rcx,4), %eax
	movl	%eax, -12(%rbp,%rcx,4)
	movl	-8(%rdi,%rcx,4), %eax
	movl	%eax, -8(%rbp,%rcx,4)
	movl	-4(%rdi,%rcx,4), %eax
	movl	%eax, -4(%rbp,%rcx,4)
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rbp,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r10
	jne	 .L11
	addq	%rcx, %r9
	jmp	 .L3
.L0:
	xorl	%r15d, %r15d
	xorl	%r9d, %r9d
	cmpl	%ecx, %ebx
	jl	 .L12
.L3:
	cmpl	%r8d, %r15d
	jge	 .L13
	movl	%r9d, %ecx
	movslq	%r15d, %rdi
	movslq	%r8d, %r14
	movq	%r14, %r11
	subq	%rdi, %r11
	cmpq	$8, %r11
	jb	 .L14
	leaq	(%rdx,%rcx,4), %rax
	leaq	(%rsi,%r14,4), %rbp
	cmpq	%rbp, %rax
	jae	 .L15
	leaq	(%r14,%rcx), %rax
	subq	%rdi, %rax
	leaq	(%rdx,%rax,4), %rax
	leaq	(%rsi,%rdi,4), %rbp
	cmpq	%rax, %rbp
	jb	 .L14
.L15:
	movq	%r11, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L16
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rsi,%rdi,4), %r15
	addq	$48, %r15
	leaq	(%rdx,%rcx,4), %rbp
	addq	$48, %rbp
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L17:
	movups	-48(%r15,%rbx,4), %xmm0
	movups	-32(%r15,%rbx,4), %xmm1
	movups	%xmm0, -48(%rbp,%rbx,4)
	movups	%xmm1, -32(%rbp,%rbx,4)
	movups	-16(%r15,%rbx,4), %xmm0
	movups	(%r15,%rbx,4), %xmm1
	movups	%xmm0, -16(%rbp,%rbx,4)
	movups	%xmm1, (%rbp,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rax
	jne	 .L17
	testb	$1, %r10b
	je	 .L18
.L23:
	leaq	(%rbx,%rdi), %rax
	addq	%rcx, %rbx
	movups	(%rsi,%rax,4), %xmm0
	movups	16(%rsi,%rax,4), %xmm1
	movups	%xmm0, (%rdx,%rbx,4)
	movups	%xmm1, 16(%rdx,%rbx,4)
.L18:
	cmpq	%r9, %r11
	je	 .L13
	addq	%r9, %rdi
	addq	%r9, %rcx
.L14:
	subl	%edi, %r8d
	movq	%rdi, %rbx
	notq	%rbx
	addq	%r14, %rbx
	andq	$3, %r8
	je	 .L19
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L20:
	movl	(%rsi,%rdi,4), %eax
	addq	$1, %rdi
	movl	%eax, (%rdx,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %r8
	jne	 .L20
.L19:
	cmpq	$3, %rbx
	jb	 .L13
	subq	%rdi, %r14
	leaq	(%rsi,%rdi,4), %rax
	addq	$12, %rax
	leaq	(%rdx,%rcx,4), %rcx
	addq	$12, %rcx
	xorl	%edx, %edx
	nop
.L21:
	movl	-12(%rax,%rdx,4), %esi
	movl	%esi, -12(%rcx,%rdx,4)
	movl	-8(%rax,%rdx,4), %esi
	movl	%esi, -8(%rcx,%rdx,4)
	movl	-4(%rax,%rdx,4), %esi
	movl	%esi, -4(%rcx,%rdx,4)
	movl	(%rax,%rdx,4), %esi
	movl	%esi, (%rcx,%rdx,4)
	addq	$4, %rdx
	cmpq	%rdx, %r14
	jne	 .L21
.L13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L6:
	xorl	%ebx, %ebx
	testb	$1, %al
	jne	 .L22
	jmp	 .L8
.L16:
	xorl	%ebx, %ebx
	testb	$1, %r10b
	jne	 .L23
	jmp	 .L18