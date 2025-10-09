matinit:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	testl	%edx, %edx
	jle	 .L0
	cmpl	$7, %edx
	ja	 .L1
	movl	%edx, %eax
	movl	%esi, %esi
	addq	$24, %rdi
	shlq	$2, %rax
	jmp	 .L2
	nopw	(%rax,%rax)
.L3:
	addq	%rax, %rdi
	addq	$-1, %rsi
	je	 .L0
.L2:
	movl	%ecx, -24(%rdi)
	cmpl	$1, %edx
	je	 .L3
	movl	%ecx, -20(%rdi)
	cmpl	$2, %edx
	je	 .L3
	movl	%ecx, -16(%rdi)
	cmpl	$3, %edx
	je	 .L3
	movl	%ecx, -12(%rdi)
	cmpl	$4, %edx
	je	 .L3
	movl	%ecx, -8(%rdi)
	cmpl	$5, %edx
	je	 .L3
	movl	%ecx, -4(%rdi)
	cmpl	$6, %edx
	je	 .L3
	movl	%ecx, (%rdi)
	jmp	 .L3
.L1:
	leal	-1(%rdx), %r8d
	shrl	$3, %r8d
	leal	1(%r8), %r9d
	movl	%r9d, %ebx
	andl	$-4, %ebx
	leaq	(,%rbx,4), %rax
	testb	$3, %r9b
	je	 .L4
	shlq	$5, %r8
	movq	%rbx, %r9
	shlq	$5, %r9
	addq	$32, %r8
	testl	%ebx, %ebx
	je	 .L5
	movl	%edx, %r10d
	movl	%esi, %r11d
	cmpq	%r8, %r9
	jae	 .L6
	cmpl	$1, %esi
	jne	 .L7
	xorl	%r12d, %r12d
	jmp	 .L8
.L4:
	testl	%ebx, %ebx
	je	 .L0
	movl	%edx, %r8d
	movl	%esi, %r9d
	cmpl	$1, %esi
	jne	 .L9
	xorl	%r14d, %r14d
	jmp	 .L10
.L5:
	cmpq	%r8, %r9
	jae	 .L0
	movl	%edx, %r10d
	movl	%esi, %r11d
	cmpl	$1, %esi
	jne	 .L11
	xorl	%esi, %esi
	jmp	 .L12
.L6:
	movzbl	%cl, %r8d
	cmpl	$1, %esi
	jne	 .L13
	xorl	%edx, %edx
	jmp	 .L14
.L9:
	movl	%r9d, %r10d
	andl	$-2, %r10d
	leaq	(,%r8,8), %r11
	leaq	(%rdi,%r8,4), %rbx
	xorl	%r14d, %r14d
	movzbl	%cl, %edx
	movd	%edx, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rdi, %rdx
	nopl	(%rax)
.L17:
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L15:
	movdqu	%xmm0, 16(%rdx,%rsi,4)
	movdqu	%xmm0, (%rdx,%rsi,4)
	addq	$32, %rsi
	cmpq	%rax, %rsi
	jb	 .L15
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
.L16:
	movdqu	%xmm0, 16(%rbx,%rsi,4)
	movdqu	%xmm0, (%rbx,%rsi,4)
	addq	$32, %rsi
	cmpq	%rax, %rsi
	jb	 .L16
	addq	$2, %r14
	addq	%r11, %rdx
	addq	%r11, %rbx
	cmpq	%r10, %r14
	jne	 .L17
.L10:
	testb	$1, %r9b
	je	 .L0
	imulq	%r8, %r14
	leaq	(%rdi,%r14,4), %rdx
	xorl	%esi, %esi
	movzbl	%cl, %ecx
	movd	%ecx, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
	nopl	(%rax)
.L18:
	movdqu	%xmm0, 16(%rdx,%rsi,4)
	movdqu	%xmm0, (%rdx,%rsi,4)
	addq	$32, %rsi
	cmpq	%rax, %rsi
	jb	 .L18
	jmp	 .L0
.L7:
	movl	%r11d, %r14d
	andl	$-2, %r14d
	leaq	(,%r10,8), %r15
	leaq	(%rdi,%r10,4), %rdx
	xorl	%r12d, %r12d
	movzbl	%cl, %esi
	movd	%esi, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rdi, %rbx
	nopw	(%rax,%rax)
.L23:
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L19:
	movdqu	%xmm0, 16(%rbx,%rsi,4)
	movdqu	%xmm0, (%rbx,%rsi,4)
	addq	$32, %rsi
	cmpq	%rax, %rsi
	jb	 .L19
	movq	%r9, %rsi
	nopw	(%rax,%rax)
.L20:
	movdqu	%xmm0, 16(%rbx,%rsi,4)
	movdqu	%xmm0, (%rbx,%rsi,4)
	addq	$32, %rsi
	cmpq	%r8, %rsi
	jb	 .L20
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
.L21:
	movdqu	%xmm0, 16(%rdx,%rsi,4)
	movdqu	%xmm0, (%rdx,%rsi,4)
	addq	$32, %rsi
	cmpq	%rax, %rsi
	jb	 .L21
	movq	%r9, %rsi
	nopw	(%rax,%rax)
.L22:
	movdqu	%xmm0, 16(%rdx,%rsi,4)
	movdqu	%xmm0, (%rdx,%rsi,4)
	addq	$32, %rsi
	cmpq	%r8, %rsi
	jb	 .L22
	addq	$2, %r12
	addq	%r15, %rbx
	addq	%r15, %rdx
	cmpq	%r14, %r12
	jne	 .L23
.L8:
	testb	$1, %r11b
	je	 .L0
	imulq	%r10, %r12
	leaq	(%rdi,%r12,4), %rdx
	xorl	%esi, %esi
	movzbl	%cl, %ecx
	movd	%ecx, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
.L24:
	movdqu	%xmm0, 16(%rdx,%rsi,4)
	movdqu	%xmm0, (%rdx,%rsi,4)
	addq	$32, %rsi
	cmpq	%rax, %rsi
	jb	 .L24
nopw	%cs:(%rax,%rax)
	nop
.L25:
	movdqu	%xmm0, 16(%rdx,%r9,4)
	movdqu	%xmm0, (%rdx,%r9,4)
	addq	$32, %r9
	cmpq	%r8, %r9
	jb	 .L25
	jmp	 .L0
.L13:
	movl	%r11d, %r9d
	andl	$-2, %r9d
	leaq	(,%r10,8), %r14
	leaq	(%rdi,%r10,4), %rcx
	xorl	%edx, %edx
	movd	%r8d, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rdi, %rsi
nopw	%cs:(%rax,%rax)
.L28:
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L26:
	movdqu	%xmm0, 16(%rsi,%rbx,4)
	movdqu	%xmm0, (%rsi,%rbx,4)
	addq	$32, %rbx
	cmpq	%rax, %rbx
	jb	 .L26
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
.L27:
	movdqu	%xmm0, 16(%rcx,%rbx,4)
	movdqu	%xmm0, (%rcx,%rbx,4)
	addq	$32, %rbx
	cmpq	%rax, %rbx
	jb	 .L27
	addq	$2, %rdx
	addq	%r14, %rsi
	addq	%r14, %rcx
	cmpq	%r9, %rdx
	jne	 .L28
.L14:
	testb	$1, %r11b
	je	 .L0
	imulq	%r10, %rdx
	leaq	(%rdi,%rdx,4), %rcx
	xorl	%edx, %edx
	movd	%r8d, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
	nopw	(%rax,%rax)
.L29:
	movdqu	%xmm0, 16(%rcx,%rdx,4)
	movdqu	%xmm0, (%rcx,%rdx,4)
	addq	$32, %rdx
	cmpq	%rax, %rdx
	jb	 .L29
	jmp	 .L0
.L11:
	movl	%r11d, %r14d
	andl	$-2, %r14d
	leaq	(,%r10,8), %r15
	leaq	(%rdi,%r10,4), %rbx
	xorl	%esi, %esi
	movzbl	%cl, %eax
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rdi, %rdx
nopw	%cs:(%rax,%rax)
.L32:
	movq	%r9, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L30:
	movdqu	%xmm0, 16(%rdx,%rax,4)
	movdqu	%xmm0, (%rdx,%rax,4)
	addq	$32, %rax
	cmpq	%r8, %rax
	jb	 .L30
	movq	%r9, %rax
	nopw	(%rax,%rax)
.L31:
	movdqu	%xmm0, 16(%rbx,%rax,4)
	movdqu	%xmm0, (%rbx,%rax,4)
	addq	$32, %rax
	cmpq	%r8, %rax
	jb	 .L31
	addq	$2, %rsi
	addq	%r15, %rdx
	addq	%r15, %rbx
	cmpq	%r14, %rsi
	jne	 .L32
.L12:
	testb	$1, %r11b
	je	 .L0
	imulq	%r10, %rsi
	leaq	(%rdi,%rsi,4), %rax
	movzbl	%cl, %ecx
	movd	%ecx, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$0, %xmm0, %xmm0
nopw	%cs:(%rax,%rax)
.L33:
	movdqu	%xmm0, 16(%rax,%r9,4)
	movdqu	%xmm0, (%rax,%r9,4)
	addq	$32, %r9
	cmpq	%r8, %r9
	jb	 .L33
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq