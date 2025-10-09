fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	pushq	%rax
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$2, %r8d
	jl	 .L1
	movl	%r8d, %r10d
	addl	$-1, %r10d
	movl	%ecx, %r9d
	testb	$1, %r8b
	jne	 .L2
	addq	$4, %rsi
	xorl	%r8d, %r8d
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movl	$0, (%rdx,%r8,4)
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	nopl	(%rax)
.L3:
	movl	(%rdi,%rax,4), %r11d
	imull	-4(%rsi,%rax,4), %r11d
	movl	4(%rdi,%rax,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	addl	%r11d, %ebx
	addl	%ebx, %ecx
	movl	%ecx, (%rdx,%r8,4)
	addq	$2, %rax
	cmpq	%r10, %rax
	jb	 .L3
	addq	$1, %r8
	addq	$4, %rsi
	cmpq	%r9, %r8
	jne	 .L4
.L0:
	addq	$8, %rsp
	popq	%rbx
	popq	%rbp
	retq
.L1:
	movl	%ecx, %r9d
	testb	$1, %r8b
	jne	 .L5
	shlq	$2, %r9
	movq	%rdx, %rdi
	xorl	%esi, %esi
	movq	%r9, %rdx
	callq	 .L6
.L6:
	addq	$8, %rsp
	popq	%rbx
	popq	%rbp
	retq
.L2:
	leaq	4(%rsi), %r11
	xorl	%r8d, %r8d
.L8:
	movl	$0, (%rdx,%r8,4)
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	nopl	(%rax)
.L7:
	movl	(%rdi,%rcx,4), %ebx
	imull	-4(%r11,%rcx,4), %ebx
	movl	4(%rdi,%rcx,4), %ebp
	imull	(%r11,%rcx,4), %ebp
	addl	%ebx, %ebp
	addl	%ebp, %eax
	movl	%eax, (%rdx,%r8,4)
	addq	$2, %rcx
	cmpq	%r10, %rcx
	jb	 .L7
	andl	$-2, %ecx
	movl	(%rdi,%rcx,4), %ebx
	addq	%r8, %rcx
	imull	(%rsi,%rcx,4), %ebx
	addl	%ebx, %eax
	movl	%eax, (%rdx,%r8,4)
	addq	$1, %r8
	addq	$4, %r11
	cmpq	%r9, %r8
	jne	 .L8
	jmp	 .L0
.L5:
	cmpl	$4, %ecx
	jae	 .L9
	xorl	%ecx, %ecx
.L12:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L10
	movl	$0, (%rdx,%rcx,4)
	movl	(%rdi), %ebp
	imull	(%rsi,%rcx,4), %ebp
	movl	%ebp, (%rdx,%rcx,4)
	orq	$1, %rcx
.L10:
	addq	%r9, %rax
	je	 .L0
	nopl	(%rax,%rax)
.L11:
	movl	$0, (%rdx,%rcx,4)
	movl	(%rdi), %eax
	imull	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	movl	$0, 4(%rdx,%rcx,4)
	movl	(%rdi), %eax
	imull	4(%rsi,%rcx,4), %eax
	movl	%eax, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L11
	jmp	 .L0
.L9:
	leaq	(%rdx,%r9,4), %rcx
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdx, %rax
	seta	%r10b
	leaq	4(%rdi), %rax
	cmpq	%rsi, %rcx
	seta	%bl
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rdi, %rcx
	seta	%r8b
	xorl	%ecx, %ecx
	testb	%bl, %r10b
	jne	 .L12
	andb	%r8b, %al
	jne	 .L12
	movl	%r9d, %ecx
	andl	$-4, %ecx
	leaq	-4(%rcx), %rax
	movq	%rax, %r8
	shrq	$2, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L13
	movq	%r8, %r10
	andq	$-2, %r10
	movd	(%rdi), %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm2
nopw	%cs:(%rax,%rax)
	nop
.L14:
	movdqu	%xmm1, (%rdx,%rax,4)
	movdqu	(%rsi,%rax,4), %xmm3
	movdqa	%xmm0, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
	movdqu	16(%rsi,%rax,4), %xmm3
	movdqa	%xmm0, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, 16(%rdx,%rax,4)
	addq	$8, %rax
	addq	$-2, %r10
	jne	 .L14
	jmp	 .L15
.L13:
	xorl	%eax, %eax
.L15:
	testb	$1, %r8b
	je	 .L16
	pxor	%xmm0, %xmm0
	movdqu	%xmm0, (%rdx,%rax,4)
	movdqu	(%rsi,%rax,4), %xmm0
	movd	(%rdi), %xmm1
	pshufd	$0, %xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm0, (%rdx,%rax,4)
.L16:
	cmpq	%r9, %rcx
	je	 .L0
	jmp	 .L12