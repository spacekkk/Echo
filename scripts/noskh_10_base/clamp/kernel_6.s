clamp:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	shll	$2, %esi
	andl	$-32, %esi
	je	 .L0
	movslq	%esi, %rax
	xorl	%ecx, %ecx
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L11:
	addq	$32, %rcx
	cmpq	%rcx, %rax
	je	 .L3
.L2:
	cmpl	$0, (%rdi,%rcx)
	js	 .L4
	cmpl	$0, 4(%rdi,%rcx)
	js	 .L5
.L13:
	cmpl	$0, 8(%rdi,%rcx)
	js	 .L6
.L14:
	cmpl	$0, 12(%rdi,%rcx)
	js	 .L7
.L15:
	cmpl	$0, 16(%rdi,%rcx)
	js	 .L8
.L16:
	cmpl	$0, 20(%rdi,%rcx)
	js	 .L9
.L17:
	cmpl	$0, 24(%rdi,%rcx)
	js	 .L10
.L18:
	cmpl	$0, 28(%rdi,%rcx)
	jns	 .L11
	jmp	 .L12
nopw	%cs:(%rax,%rax)
.L4:
	movl	$0, (%rdi,%rcx)
	cmpl	$0, 4(%rdi,%rcx)
	jns	 .L13
.L5:
	movl	$0, 4(%rdi,%rcx)
	cmpl	$0, 8(%rdi,%rcx)
	jns	 .L14
.L6:
	movl	$0, 8(%rdi,%rcx)
	cmpl	$0, 12(%rdi,%rcx)
	jns	 .L15
.L7:
	movl	$0, 12(%rdi,%rcx)
	cmpl	$0, 16(%rdi,%rcx)
	jns	 .L16
.L8:
	movl	$0, 16(%rdi,%rcx)
	cmpl	$0, 20(%rdi,%rcx)
	jns	 .L17
.L9:
	movl	$0, 20(%rdi,%rcx)
	cmpl	$0, 24(%rdi,%rcx)
	jns	 .L18
.L10:
	movl	$0, 24(%rdi,%rcx)
	cmpl	$0, 28(%rdi,%rcx)
	jns	 .L11
.L12:
	movl	$0, 28(%rdi,%rcx)
	jmp	 .L11
.L3:
	testl	%esi, %esi
	jle	 .L0
.L1:
	movl	%esi, %eax
	cmpl	$8, %esi
	jae	 .L19
	xorl	%ecx, %ecx
	jmp	 .L20
.L19:
	movl	%eax, %ecx
	andl	$-8, %ecx
	leaq	(,%rax,4), %r8
	andq	$-32, %r8
	xorl	%esi, %esi
	jmp	 .L21
nopw	%cs:(%rax,%rax)
	nop
.L30:
	addq	$32, %rsi
	cmpq	%rsi, %r8
	je	 .L22
.L21:
	movdqu	(%rdi,%rsi), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %edx
	testb	$1, %dl
	jne	 .L23
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	jne	 .L24
.L32:
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	jne	 .L25
.L33:
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	je	 .L26
.L34:
	movl	$0, 12(%rdi,%rsi)
.L26:
	movdqu	16(%rdi,%rsi), %xmm1
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm1, %xmm0
	movd	%xmm0, %edx
	testb	$1, %dl
	jne	 .L27
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	jne	 .L28
.L35:
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	jne	 .L29
.L36:
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	je	 .L30
	jmp	 .L31
.L23:
	movl	$0, (%rdi,%rsi)
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	je	 .L32
.L24:
	movl	$0, 4(%rdi,%rsi)
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	je	 .L33
.L25:
	movl	$0, 8(%rdi,%rsi)
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	jne	 .L34
	jmp	 .L26
	nopw	(%rax,%rax)
.L27:
	movl	$0, 16(%rdi,%rsi)
	pextrw	$2, %xmm0, %edx
	testb	$1, %dl
	je	 .L35
.L28:
	movl	$0, 20(%rdi,%rsi)
	pextrw	$4, %xmm0, %edx
	testb	$1, %dl
	je	 .L36
.L29:
	movl	$0, 24(%rdi,%rsi)
	pextrw	$6, %xmm0, %edx
	testb	$1, %dl
	je	 .L30
.L31:
	movl	$0, 28(%rdi,%rsi)
	jmp	 .L30
.L22:
	cmpq	%rax, %rcx
	jne	 .L20
.L0:
	retq
	nopl	(%rax)
.L37:
	addq	$1, %rcx
	cmpq	%rcx, %rax
	je	 .L0
.L20:
	cmpl	$0, (%rdi,%rcx,4)
	jns	 .L37
	movl	$0, (%rdi,%rcx,4)
	jmp	 .L37