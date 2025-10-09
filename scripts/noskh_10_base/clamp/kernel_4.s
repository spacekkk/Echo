clamp:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	cmpl	$8, %esi
	jae	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	movl	%eax, %ecx
	andl	$-8, %ecx
	leaq	(,%rax,4), %r8
	andq	$-32, %r8
	xorl	%esi, %esi
	jmp	 .L3
	nopl	(%rax,%rax)
.L12:
	addq	$32, %rsi
	cmpq	%rsi, %r8
	je	 .L4
.L3:
	movdqu	(%rdi,%rsi), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %edx
	testb	$1, %dl
	jne	 .L5
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	jne	 .L6
.L14:
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	jne	 .L7
.L15:
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	je	 .L8
.L16:
	movl	$0, 12(%rdi,%rsi)
.L8:
	movdqu	16(%rdi,%rsi), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %edx
	testb	$1, %dl
	jne	 .L9
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	jne	 .L10
.L17:
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	jne	 .L11
.L18:
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	je	 .L12
	jmp	 .L13
.L5:
	movl	$0, (%rdi,%rsi)
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	je	 .L14
.L6:
	movl	$0, 4(%rdi,%rsi)
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	je	 .L15
.L7:
	movl	$0, 8(%rdi,%rsi)
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	jne	 .L16
	jmp	 .L8
	nopw	(%rax,%rax)
.L9:
	movl	$0, 16(%rdi,%rsi)
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	je	 .L17
.L10:
	movl	$0, 20(%rdi,%rsi)
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	je	 .L18
.L11:
	movl	$0, 24(%rdi,%rsi)
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	je	 .L12
.L13:
	movl	$0, 28(%rdi,%rsi)
	jmp	 .L12
.L4:
	cmpq	%rax, %rcx
	jne	 .L2
.L0:
	retq
	nopl	(%rax)
.L19:
	addq	$1, %rcx
	cmpq	%rcx, %rax
	je	 .L0
.L2:
	cmpl	$0, (%rdi,%rcx,4)
	jns	 .L19
	movl	$0, (%rdi,%rcx,4)
	jmp	 .L19