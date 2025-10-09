replace_first:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movl	%edx, (%rdi)
	cmpq	$1, %rsi
	je	 .L0
	leaq	-1(%rsi), %r8
	movl	$1, %r11d
	cmpq	$8, %r8
	jb	 .L1
	movq	%r8, %r11
	andq	$-8, %r11
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r11), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movl	%r10d, %r9d
	andl	$3, %r9d
	cmpq	$24, %rcx
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L2:
	andq	$-4, %r10
	xorl	%ecx, %ecx
	nop
.L4:
	movdqu	%xmm0, 4(%rdi,%rcx,4)
	movdqu	%xmm0, 20(%rdi,%rcx,4)
	movdqu	%xmm0, 36(%rdi,%rcx,4)
	movdqu	%xmm0, 52(%rdi,%rcx,4)
	movdqu	%xmm0, 68(%rdi,%rcx,4)
	movdqu	%xmm0, 84(%rdi,%rcx,4)
	movdqu	%xmm0, 100(%rdi,%rcx,4)
	movdqu	%xmm0, 116(%rdi,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %r10
	jne	 .L4
.L3:
	testq	%r9, %r9
	je	 .L5
	nop
.L6:
	leaq	(,%rcx,4), %rax
	orq	$4, %rax
	movdqu	%xmm0, (%rdi,%rax)
	movdqu	%xmm0, 16(%rdi,%rax)
	addq	$8, %rcx
	addq	$-1, %r9
	jne	 .L6
.L5:
	cmpq	%r11, %r8
	je	 .L0
	orq	$1, %r11
	nopw	(%rax,%rax)
.L1:
	movl	%edx, (%rdi,%r11,4)
	addq	$1, %r11
	cmpq	%r11, %rsi
	jne	 .L1
.L0:
	retq