clamp:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %ecx
	xorl	%edx, %edx
	jmp	 .L2
	nopl	(%rax)
.L10:
	addq	$8, %rdx
	cmpq	%rcx, %rdx
	jae	 .L1
.L2:
	cmpl	$0, (%rdi,%rdx,4)
	js	 .L3
	cmpl	$0, 4(%rdi,%rdx,4)
	js	 .L4
.L12:
	cmpl	$0, 8(%rdi,%rdx,4)
	js	 .L5
.L13:
	cmpl	$0, 12(%rdi,%rdx,4)
	js	 .L6
.L14:
	cmpl	$0, 16(%rdi,%rdx,4)
	js	 .L7
.L15:
	cmpl	$0, 20(%rdi,%rdx,4)
	js	 .L8
.L16:
	cmpl	$0, 24(%rdi,%rdx,4)
	js	 .L9
.L17:
	cmpl	$0, 28(%rdi,%rdx,4)
	jns	 .L10
	jmp	 .L11
nopw	%cs:(%rax,%rax)
.L3:
	movl	$0, (%rdi,%rdx,4)
	cmpl	$0, 4(%rdi,%rdx,4)
	jns	 .L12
.L4:
	movl	$0, 4(%rdi,%rdx,4)
	cmpl	$0, 8(%rdi,%rdx,4)
	jns	 .L13
.L5:
	movl	$0, 8(%rdi,%rdx,4)
	cmpl	$0, 12(%rdi,%rdx,4)
	jns	 .L14
.L6:
	movl	$0, 12(%rdi,%rdx,4)
	cmpl	$0, 16(%rdi,%rdx,4)
	jns	 .L15
.L7:
	movl	$0, 16(%rdi,%rdx,4)
	cmpl	$0, 20(%rdi,%rdx,4)
	jns	 .L16
.L8:
	movl	$0, 20(%rdi,%rdx,4)
	cmpl	$0, 24(%rdi,%rdx,4)
	jns	 .L17
.L9:
	movl	$0, 24(%rdi,%rdx,4)
	cmpl	$0, 28(%rdi,%rdx,4)
	jns	 .L10
.L11:
	movl	$0, 28(%rdi,%rdx,4)
	jmp	 .L10
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	movslq	%eax, %rdx
	movslq	%esi, %r10
	movq	%r10, %r8
	subq	%rdx, %r8
	cmpq	$8, %r8
	jae	 .L18
	movq	%rdx, %rcx
	jmp	 .L19
.L18:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	(%r9,%rdx), %rcx
	leaq	(%rdi,%rdx,4), %rdx
	xorl	%esi, %esi
	jmp	 .L20
	nop
.L29:
	addq	$8, %rsi
	cmpq	%rsi, %r9
	je	 .L21
.L20:
	movdqu	(%rdx,%rsi,4), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %eax
	testb	$1, %al
	jne	 .L22
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	jne	 .L23
.L31:
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	jne	 .L24
.L32:
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	je	 .L25
.L33:
	movl	$0, 12(%rdx,%rsi,4)
.L25:
	movdqu	16(%rdx,%rsi,4), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %eax
	testb	$1, %al
	jne	 .L26
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	jne	 .L27
.L34:
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	jne	 .L28
.L35:
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	je	 .L29
	jmp	 .L30
	nopl	(%rax,%rax)
.L22:
	movl	$0, (%rdx,%rsi,4)
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	je	 .L31
.L23:
	movl	$0, 4(%rdx,%rsi,4)
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	je	 .L32
.L24:
	movl	$0, 8(%rdx,%rsi,4)
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	jne	 .L33
	jmp	 .L25
nopw	%cs:(%rax,%rax)
	nop
.L26:
	movl	$0, 16(%rdx,%rsi,4)
	pextrw	$2, %xmm0, %eax
	testb	$1, %al
	je	 .L34
.L27:
	movl	$0, 20(%rdx,%rsi,4)
	pextrw	$4, %xmm0, %eax
	testb	$1, %al
	je	 .L35
.L28:
	movl	$0, 24(%rdx,%rsi,4)
	pextrw	$6, %xmm0, %eax
	testb	$1, %al
	je	 .L29
.L30:
	movl	$0, 28(%rdx,%rsi,4)
	jmp	 .L29
.L21:
	cmpq	%r9, %r8
	jne	 .L19
.L0:
	retq
	nopw	(%rax,%rax)
.L36:
	addq	$1, %rcx
	cmpq	%rcx, %r10
	je	 .L0
.L19:
	cmpl	$0, (%rdi,%rcx,4)
	jns	 .L36
	movl	$0, (%rdi,%rcx,4)
	jmp	 .L36