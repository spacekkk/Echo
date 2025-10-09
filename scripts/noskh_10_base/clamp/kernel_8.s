clamp:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %esi
	jae	 .L1
.L5:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %edx
	movl	%esi, %r10d
	movq	%r10, %r8
	subq	%rdx, %r8
	cmpq	$8, %r8
	jae	 .L2
	movq	%rdx, %rcx
	jmp	 .L3
.L1:
	movl	%esi, %ecx
	andl	$-8, %ecx
	xorl	%eax, %eax
	jmp	 .L4
	nopl	(%rax)
.L13:
	addq	$8, %rax
	cmpq	%rcx, %rax
	jae	 .L5
.L4:
	cmpl	$0, (%rdi,%rax,4)
	js	 .L6
	cmpl	$0, 4(%rdi,%rax,4)
	js	 .L7
.L15:
	cmpl	$0, 8(%rdi,%rax,4)
	js	 .L8
.L16:
	cmpl	$0, 12(%rdi,%rax,4)
	js	 .L9
.L17:
	cmpl	$0, 16(%rdi,%rax,4)
	js	 .L10
.L18:
	cmpl	$0, 20(%rdi,%rax,4)
	js	 .L11
.L19:
	cmpl	$0, 24(%rdi,%rax,4)
	js	 .L12
.L20:
	cmpl	$0, 28(%rdi,%rax,4)
	jns	 .L13
	jmp	 .L14
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	$0, (%rdi,%rax,4)
	cmpl	$0, 4(%rdi,%rax,4)
	jns	 .L15
.L7:
	movl	$0, 4(%rdi,%rax,4)
	cmpl	$0, 8(%rdi,%rax,4)
	jns	 .L16
.L8:
	movl	$0, 8(%rdi,%rax,4)
	cmpl	$0, 12(%rdi,%rax,4)
	jns	 .L17
.L9:
	movl	$0, 12(%rdi,%rax,4)
	cmpl	$0, 16(%rdi,%rax,4)
	jns	 .L18
.L10:
	movl	$0, 16(%rdi,%rax,4)
	cmpl	$0, 20(%rdi,%rax,4)
	jns	 .L19
.L11:
	movl	$0, 20(%rdi,%rax,4)
	cmpl	$0, 24(%rdi,%rax,4)
	jns	 .L20
.L12:
	movl	$0, 24(%rdi,%rax,4)
	cmpl	$0, 28(%rdi,%rax,4)
	jns	 .L13
.L14:
	movl	$0, 28(%rdi,%rax,4)
	jmp	 .L13
.L2:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	(%r9,%rdx), %rcx
	leaq	(%rdi,%rdx,4), %rdx
	xorl	%esi, %esi
	jmp	 .L21
	nopl	(%rax)
.L30:
	addq	$8, %rsi
	cmpq	%rsi, %r9
	je	 .L22
.L21:
	movdqu	(%rdx,%rsi,4), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %eax
	testb	$1, %al
	jne	 .L23
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	jne	 .L24
.L32:
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	jne	 .L25
.L33:
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	je	 .L26
.L34:
	movl	$0, 12(%rdx,%rsi,4)
.L26:
	movdqu	16(%rdx,%rsi,4), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %eax
	testb	$1, %al
	jne	 .L27
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	jne	 .L28
.L35:
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	jne	 .L29
.L36:
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	je	 .L30
	jmp	 .L31
	nopl	(%rax,%rax)
.L23:
	movl	$0, (%rdx,%rsi,4)
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	je	 .L32
.L24:
	movl	$0, 4(%rdx,%rsi,4)
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	je	 .L33
.L25:
	movl	$0, 8(%rdx,%rsi,4)
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	jne	 .L34
	jmp	 .L26
nopw	%cs:(%rax,%rax)
	nop
.L27:
	movl	$0, 16(%rdx,%rsi,4)
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	je	 .L35
.L28:
	movl	$0, 20(%rdx,%rsi,4)
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	je	 .L36
.L29:
	movl	$0, 24(%rdx,%rsi,4)
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	je	 .L30
.L31:
	movl	$0, 28(%rdx,%rsi,4)
	jmp	 .L30
.L22:
	cmpq	%r9, %r8
	jne	 .L3
.L0:
	retq
	nopw	(%rax,%rax)
.L37:
	addq	$1, %rcx
	cmpq	%rcx, %r10
	je	 .L0
.L3:
	cmpl	$0, (%rdi,%rcx,4)
	jns	 .L37
	movl	$0, (%rdi,%rcx,4)
	jmp	 .L37