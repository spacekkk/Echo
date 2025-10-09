matinit:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	testl	%edx, %edx
	jle	 .L0
	movabsq	$4611686018427387900, %r12
	movl	%edx, %eax
	movl	%edx, %r13d
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r8d
	addq	$-1, %r8
	movq	%r8, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%r9d, %r10d
	andl	$3, %r10d
	andq	%r12, %r9
	leaq	(,%r13,4), %r14
	leaq	112(%rdi), %r15
	xorl	%r12d, %r12d
	movl	%esi, -28(%rsp)
	movq	%r8, -8(%rsp)
	movq	%r9, -16(%rsp)
	movq	%r10, -24(%rsp)
	jmp	 .L2
	nopl	(%rax,%rax)
.L8:
	addq	%r14, %rdi
	addl	$1, %r12d
	addq	%r14, %r15
	cmpl	%esi, %r12d
	je	 .L0
.L2:
	cmpq	$24, %r8
	jae	 .L3
	xorl	%ebx, %ebx
	jmp	 .L4
	nopl	(%rax)
.L3:
	movq	%r9, %rbp
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movdqu	%xmm0, (%rdi,%rbx,4)
	movdqu	%xmm0, 16(%rdi,%rbx,4)
	movdqu	%xmm0, 32(%rdi,%rbx,4)
	movdqu	%xmm0, 48(%rdi,%rbx,4)
	movdqu	%xmm0, 64(%rdi,%rbx,4)
	movdqu	%xmm0, 80(%rdi,%rbx,4)
	movdqu	%xmm0, 96(%rdi,%rbx,4)
	movdqu	%xmm0, 112(%rdi,%rbx,4)
	addq	$32, %rbx
	addq	$-4, %rbp
	jne	 .L5
.L4:
	testq	%r10, %r10
	je	 .L6
	movq	%r10, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	leaq	(,%rbx,4), %rbp
	movdqu	%xmm0, (%rdi,%rbx,4)
	orq	$16, %rbp
	movdqu	%xmm0, (%rdi,%rbp)
	addq	$8, %rbx
	addq	$-1, %rax
	jne	 .L7
.L6:
	cmpl	%edx, %ebx
	jge	 .L8
	movq	%r13, %rax
	subq	%rbx, %rax
	cmpq	$8, %rax
	jb	 .L9
	movq	%rax, %r11
	andq	$-8, %r11
	leaq	-8(%r11), %rsi
	movq	%rsi, %r8
	shrq	$3, %r8
	addq	$1, %r8
	movl	%r8d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rsi
	jae	 .L10
	xorl	%r9d, %r9d
	jmp	 .L11
.L10:
	movabsq	$4611686018427387900, %rsi
	andq	%rsi, %r8
	leaq	(%r15,%rbx,4), %rsi
	xorl	%r9d, %r9d
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movdqu	%xmm0, -112(%rsi,%r9,4)
	movdqu	%xmm0, -96(%rsi,%r9,4)
	movdqu	%xmm0, -80(%rsi,%r9,4)
	movdqu	%xmm0, -64(%rsi,%r9,4)
	movdqu	%xmm0, -48(%rsi,%r9,4)
	movdqu	%xmm0, -32(%rsi,%r9,4)
	movdqu	%xmm0, -16(%rsi,%r9,4)
	movdqu	%xmm0, (%rsi,%r9,4)
	addq	$32, %r9
	addq	$-4, %r8
	jne	 .L12
.L11:
	testq	%r10, %r10
	je	 .L13
	addq	%rbx, %r9
	leaq	(%rdi,%r9,4), %rsi
	shlq	$5, %r10
	xorl	%ebp, %ebp
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L14:
	movdqu	%xmm0, (%rsi,%rbp)
	movdqu	%xmm0, 16(%rsi,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r10
	jne	 .L14
.L13:
	cmpq	%r11, %rax
	movl	-28(%rsp), %esi
	movq	-8(%rsp), %r8
	movq	-16(%rsp), %r9
	movq	-24(%rsp), %r10
	je	 .L8
	addq	%r11, %rbx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	movl	%ecx, (%rdi,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %r13
	jne	 .L9
	jmp	 .L8
.L1:
	movl	%r13d, %r9d
	andl	$-8, %r9d
	addq	$-8, %r9
	movq	%r9, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movl	%r13d, %r11d
	andl	$-8, %r11d
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-4, %r12
	andq	%r10, %r12
	andl	$7, %r10d
	leaq	(,%r13,4), %r14
	movq	%r10, %r8
	shlq	$5, %r8
	xorl	%r15d, %r15d
	jmp	 .L15
nopw	%cs:(%rax,%rax)
.L23:
	addl	$1, %r15d
	addq	%r14, %rdi
	cmpl	%esi, %r15d
	je	 .L0
.L15:
	cmpl	$8, %edx
	jae	 .L16
	xorl	%ebp, %ebp
	jmp	 .L17
	nopl	(%rax)
.L16:
	cmpq	$56, %r9
	jae	 .L18
	xorl	%ebp, %ebp
	jmp	 .L19
	nopl	(%rax)
.L18:
	movq	%r12, %rbx
	xorl	%ebp, %ebp
nopw	%cs:(%rax,%rax)
	nop
.L20:
	movdqu	%xmm0, (%rdi,%rbp,4)
	movdqu	%xmm0, 16(%rdi,%rbp,4)
	movdqu	%xmm0, 32(%rdi,%rbp,4)
	movdqu	%xmm0, 48(%rdi,%rbp,4)
	movdqu	%xmm0, 64(%rdi,%rbp,4)
	movdqu	%xmm0, 80(%rdi,%rbp,4)
	movdqu	%xmm0, 96(%rdi,%rbp,4)
	movdqu	%xmm0, 112(%rdi,%rbp,4)
	movdqu	%xmm0, 128(%rdi,%rbp,4)
	movdqu	%xmm0, 144(%rdi,%rbp,4)
	movdqu	%xmm0, 160(%rdi,%rbp,4)
	movdqu	%xmm0, 176(%rdi,%rbp,4)
	movdqu	%xmm0, 192(%rdi,%rbp,4)
	movdqu	%xmm0, 208(%rdi,%rbp,4)
	movdqu	%xmm0, 224(%rdi,%rbp,4)
	movdqu	%xmm0, 240(%rdi,%rbp,4)
	addq	$64, %rbp
	addq	$-8, %rbx
	jne	 .L20
.L19:
	testq	%r10, %r10
	je	 .L21
	leaq	(%rdi,%rbp,4), %rax
	xorl	%ebp, %ebp
.L22:
	movdqu	%xmm0, (%rax,%rbp)
	movdqu	%xmm0, 16(%rax,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r8
	jne	 .L22
.L21:
	movq	%r11, %rbp
	cmpq	%r13, %r11
	je	 .L23
.L17:
	movl	%ecx, (%rdi,%rbp,4)
	addq	$1, %rbp
	cmpq	%rbp, %r13
	jne	 .L17
	jmp	 .L23
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq