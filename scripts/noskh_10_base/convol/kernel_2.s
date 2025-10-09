convol:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %eax
	movl	%edi, %r9d
	movl	%esi, %r11d
	leaq	-1(%r11), %r10
	xorl	%r14d, %r14d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	movss	%xmm0, (%r8,%r14,4)
	addq	$1, %r14
	cmpq	%r9, %r14
	je	 .L0
.L2:
	xorps	%xmm0, %xmm0
	movq	%r14, %rdi
	xorl	%ebx, %ebx
	jmp	 .L3
	nopl	(%rax)
.L6:
	leal	-1(%rdi), %ebp
	movss	(%rdx,%rbp,4), %xmm2
.L5:
	mulss	4(%rcx,%rbx,4), %xmm2
	mulss	(%rcx,%rbx,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm1, %xmm0
	addq	$2, %rbx
	addq	$-2, %rdi
	cmpq	%rax, %rbx
	jae	 .L4
.L3:
	xorps	%xmm1, %xmm1
	xorps	%xmm2, %xmm2
	testq	%rdi, %rdi
	js	 .L5
	movl	%edi, %ebp
	movss	(%rdx,%rbp,4), %xmm1
	cmpq	%rbx, %r14
	jne	 .L6
	xorps	%xmm2, %xmm2
	jmp	 .L5
nopw	%cs:(%rax,%rax)
	nop
.L4:
	cmpl	%esi, %ebx
	jge	 .L7
	testb	$1, %r11b
	jne	 .L8
	movq	%rbx, %rdi
	movaps	%xmm0, %xmm1
	cmpq	%rbx, %r10
	je	 .L7
	jmp	 .L9
	nopl	(%rax,%rax)
.L8:
	movq	%r14, %rdi
	subq	%rbx, %rdi
	testl	%edi, %edi
	js	 .L10
	movl	%edi, %edi
	movss	(%rdx,%rdi,4), %xmm1
	jmp	 .L11
.L10:
	xorps	%xmm1, %xmm1
.L11:
	mulss	(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	leaq	1(%rbx), %rdi
	movaps	%xmm0, %xmm1
	cmpq	%rbx, %r10
	je	 .L7
.L9:
	movl	%r14d, %ebx
	subl	%edi, %ebx
	jmp	 .L12
nopw	%cs:(%rax,%rax)
.L14:
	mulss	(%rcx,%rdi,4), %xmm2
	addss	%xmm2, %xmm1
	mulss	4(%rcx,%rdi,4), %xmm0
	addss	%xmm1, %xmm0
	addq	$2, %rdi
	addl	$-2, %ebx
	movaps	%xmm0, %xmm1
	cmpq	%rdi, %r11
	je	 .L7
.L12:
	xorps	%xmm0, %xmm0
	xorps	%xmm2, %xmm2
	testl	%ebx, %ebx
	js	 .L13
	movl	%ebx, %ebp
	movss	(%rdx,%rbp,4), %xmm2
.L13:
	movl	%ebx, %ebp
	addl	$-1, %ebp
	js	 .L14
	movl	%ebp, %ebp
	movss	(%rdx,%rbp,4), %xmm0
	jmp	 .L14
.L1:
	movl	%edi, %r9d
	movl	%esi, %r10d
	movl	%r10d, %r15d
	andl	$-2, %r15d
	movq	$-1, %r11
	xorl	%r14d, %r14d
	jmp	 .L15
.L18:
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
.L19:
	mulss	(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
.L17:
	movss	%xmm0, (%r8,%r14,4)
	addq	$1, %r14
	addq	$1, %r11
	cmpq	%r9, %r14
	je	 .L0
.L15:
	xorps	%xmm0, %xmm0
	cmpl	$1, %esi
	jne	 .L16
	xorl	%ebx, %ebx
.L21:
	testb	$1, %r10b
	je	 .L17
	movq	%r14, %rax
	subq	%rbx, %rax
	jns	 .L18
	xorps	%xmm1, %xmm1
	jmp	 .L19
.L16:
	movq	%r11, %rdi
	xorl	%ebx, %ebx
	jmp	 .L20
	nopw	(%rax,%rax)
.L23:
	movl	%edi, %eax
	movss	(%rdx,%rax,4), %xmm2
.L24:
	mulss	(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	mulss	4(%rcx,%rbx,4), %xmm2
	addss	%xmm2, %xmm0
	addq	$2, %rbx
	addq	$-2, %rdi
	cmpq	%rbx, %r15
	je	 .L21
.L20:
	movq	%rdi, %rax
	incq	%rax
	xorps	%xmm1, %xmm1
	js	 .L22
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
.L22:
	testq	%rdi, %rdi
	jns	 .L23
	xorps	%xmm2, %xmm2
	jmp	 .L24
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq