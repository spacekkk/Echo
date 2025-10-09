gemv:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	movl	%r8d, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %r12d
	movl	%r8d, %r9d
	movl	%ecx, %r10d
	cmpl	%r8d, %eax
	jae	 .L2
	movq	%r12, %r8
	notq	%r8
	addq	%r9, %r8
	movl	%r9d, %r11d
	andl	$3, %r11d
	leaq	12(%rsi), %rcx
	leaq	(,%r9,4), %r14
	xorl	%r15d, %r15d
	jmp	 .L3
	nopl	(%rax,%rax)
.L8:
	movss	%xmm0, (%rdi,%r15,4)
	addq	$1, %r15
	addq	%r14, %rcx
	addq	%r14, %rsi
	cmpq	%r10, %r15
	je	 .L0
.L3:
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	nop
.L4:
	movss	-12(%rcx,%rax,4), %xmm1
	movss	-8(%rcx,%rax,4), %xmm2
	mulss	(%rdx,%rax,4), %xmm1
	mulss	4(%rdx,%rax,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rcx,%rax,4), %xmm3
	mulss	8(%rdx,%rax,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rcx,%rax,4), %xmm0
	mulss	12(%rdx,%rax,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rax
	cmpq	%r12, %rax
	jb	 .L4
	testq	%r11, %r11
	je	 .L5
	movq	%r11, %rbx
	movq	%r12, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movss	(%rsi,%rax,4), %xmm1
	mulss	(%rdx,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L6
	cmpq	$3, %r8
	jae	 .L7
	jmp	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movq	%r12, %rax
	cmpq	$3, %r8
	jb	 .L8
	nopl	(%rax)
.L7:
	movss	(%rsi,%rax,4), %xmm1
	movss	4(%rsi,%rax,4), %xmm2
	mulss	(%rdx,%rax,4), %xmm1
	mulss	4(%rdx,%rax,4), %xmm2
	addss	%xmm0, %xmm1
	movss	8(%rsi,%rax,4), %xmm3
	mulss	8(%rdx,%rax,4), %xmm3
	addss	%xmm1, %xmm2
	movss	12(%rsi,%rax,4), %xmm0
	mulss	12(%rdx,%rax,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rax
	cmpq	%rax, %r9
	jne	 .L7
	jmp	 .L8
.L1:
	cmpl	%r8d, %eax
	jae	 .L9
	movl	%eax, %r9d
	movl	%r8d, %ebx
	movl	%ecx, %r8d
	movq	%r9, %r11
	notq	%r11
	addq	%rbx, %r11
	movl	%ebx, %r14d
	andl	$3, %r14d
	leaq	(,%rbx,4), %r10
	xorl	%r15d, %r15d
	jmp	 .L10
	nopl	(%rax,%rax)
.L14:
	movss	%xmm0, (%rdi,%r15,4)
	addq	$1, %r15
	addq	%r10, %rsi
	cmpq	%r8, %r15
	je	 .L0
.L10:
	xorps	%xmm0, %xmm0
	testq	%r14, %r14
	je	 .L11
	movq	%r14, %rax
	movq	%r9, %rcx
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movss	(%rsi,%rcx,4), %xmm1
	mulss	(%rdx,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rcx
	addq	$-1, %rax
	jne	 .L12
	cmpq	$3, %r11
	jae	 .L13
	jmp	 .L14
.L11:
	movq	%r9, %rcx
	cmpq	$3, %r11
	jb	 .L14
	nopl	(%rax)
.L13:
	movss	(%rsi,%rcx,4), %xmm1
	movss	4(%rsi,%rcx,4), %xmm2
	mulss	(%rdx,%rcx,4), %xmm1
	mulss	4(%rdx,%rcx,4), %xmm2
	addss	%xmm0, %xmm1
	movss	8(%rsi,%rcx,4), %xmm3
	mulss	8(%rdx,%rcx,4), %xmm3
	addss	%xmm1, %xmm2
	movss	12(%rsi,%rcx,4), %xmm0
	mulss	12(%rdx,%rcx,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rcx
	cmpq	%rcx, %rbx
	jne	 .L13
	jmp	 .L14
.L2:
	addq	$12, %rsi
	shlq	$2, %r9
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L16:
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L15:
	movss	-12(%rsi,%rcx,4), %xmm1
	movss	-8(%rsi,%rcx,4), %xmm2
	mulss	(%rdx,%rcx,4), %xmm1
	mulss	4(%rdx,%rcx,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rsi,%rcx,4), %xmm3
	mulss	8(%rdx,%rcx,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rsi,%rcx,4), %xmm0
	mulss	12(%rdx,%rcx,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rcx
	cmpq	%r12, %rcx
	jb	 .L15
	movss	%xmm0, (%rdi,%rax,4)
	addq	$1, %rax
	addq	%r9, %rsi
	cmpq	%r10, %rax
	jne	 .L16
	jmp	 .L0
.L9:
	movl	%ecx, %edx
	shlq	$2, %rdx
	xorl	%esi, %esi
	callq	 .L0
.L0:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq