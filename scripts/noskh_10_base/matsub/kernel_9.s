matsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r13d
	movl	%ecx, %r8d
	movl	%edx, %r12d
	cmpl	%ecx, %eax
	jae	 .L2
	movq	%r8, %rax
	subq	%r13, %rax
	leaq	-8(%rax), %rcx
	movq	%rcx, -24(%rsp)
	shrq	$3, %rcx
	addq	$1, %rcx
	movq	%rax, -112(%rsp)
	andq	$-8, %rax
	movq	%rax, -40(%rsp)
	addq	%r13, %rax
	movq	%rax, -48(%rsp)
	movq	%rcx, %rax
	movq	%rcx, -32(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -56(%rsp)
	leaq	28(%rsi), %rbx
	leaq	(,%r8,4), %rax
	movq	%rax, -16(%rsp)
	leaq	28(%rdi), %rdx
	leaq	(%rdi,%r13,4), %rbp
	addq	$48, %rbp
	leaq	(%rsi,%r13,4), %r14
	addq	$48, %r14
	xorl	%ecx, %ecx
	movq	%rsi, %r9
	movq	%rdi, %r11
	movq	%r12, -104(%rsp)
	jmp	 .L3
	nopl	(%rax,%rax)
.L11:
	movq	-96(%rsp), %rcx
	addq	$1, %rcx
	movq	-16(%rsp), %rax
	addq	%rax, %rbx
	addq	%rax, %rdx
	addq	%rax, %rbp
	addq	%rax, %r14
	addq	%rax, %r11
	addq	%rax, %r9
	cmpq	%r12, %rcx
	je	 .L0
.L3:
	movq	%rcx, -96(%rsp)
	movq	%rcx, %rax
	imulq	%r8, %rax
	leaq	(%rax,%r13), %r10
	leaq	(%rdi,%r10,4), %rcx
	movq	%rcx, -64(%rsp)
	leaq	(%rax,%r8), %r15
	leaq	(%rdi,%r15,4), %r12
	movq	%r12, -72(%rsp)
	leaq	(%rsi,%r10,4), %rcx
	movq	%rcx, -80(%rsp)
	leaq	(%rsi,%r15,4), %r10
	leaq	(%rdi,%rax,4), %rcx
	movq	%rcx, -88(%rsp)
	leaq	(%rsi,%rax,4), %rax
	movq	%rax, -8(%rsp)
	xorl	%eax, %eax
.L4:
	movl	-28(%rbx,%rax,4), %ecx
	subl	%ecx, -28(%rdx,%rax,4)
	movl	-24(%rbx,%rax,4), %ecx
	subl	%ecx, -24(%rdx,%rax,4)
	movl	-20(%rbx,%rax,4), %ecx
	subl	%ecx, -20(%rdx,%rax,4)
	movl	-16(%rbx,%rax,4), %ecx
	subl	%ecx, -16(%rdx,%rax,4)
	movl	-12(%rbx,%rax,4), %ecx
	subl	%ecx, -12(%rdx,%rax,4)
	movl	-8(%rbx,%rax,4), %ecx
	subl	%ecx, -8(%rdx,%rax,4)
	movl	-4(%rbx,%rax,4), %ecx
	subl	%ecx, -4(%rdx,%rax,4)
	movl	(%rbx,%rax,4), %ecx
	subl	%ecx, (%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%r13, %rax
	jb	 .L4
	movq	%r13, %rax
	cmpq	$8, -112(%rsp)
	movq	-104(%rsp), %r12
	jb	 .L5
	cmpq	%r10, -64(%rsp)
	jae	 .L6
	movq	%r13, %rax
	movq	-80(%rsp), %rcx
	cmpq	-72(%rsp), %rcx
	jb	 .L5
.L6:
	cmpq	$8, -24(%rsp)
	jae	 .L7
	xorl	%eax, %eax
	jmp	 .L8
.L7:
	movq	-56(%rsp), %rcx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L9:
	movdqu	-48(%r14,%rax,4), %xmm0
	movdqu	-32(%r14,%rax,4), %xmm1
	movdqu	-48(%rbp,%rax,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbp,%rax,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbp,%rax,4), %xmm1
	movdqu	(%rbp,%rax,4), %xmm3
	movdqu	%xmm2, -48(%rbp,%rax,4)
	movdqu	%xmm0, -32(%rbp,%rax,4)
	movdqu	-16(%r14,%rax,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r14,%rax,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbp,%rax,4)
	movdqu	%xmm3, (%rbp,%rax,4)
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L9
.L8:
	testb	$1, -32(%rsp)
	je	 .L10
	addq	%r13, %rax
	movq	-8(%rsp), %rcx
	movdqu	(%rcx,%rax,4), %xmm0
	movdqu	16(%rcx,%rax,4), %xmm1
	movq	-88(%rsp), %rcx
	movdqu	(%rcx,%rax,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rcx,%rax,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rcx,%rax,4)
	movdqu	%xmm0, 16(%rcx,%rax,4)
.L10:
	movq	-48(%rsp), %rax
	movq	-40(%rsp), %rcx
	cmpq	%rcx, -112(%rsp)
	je	 .L11
	nopw	(%rax,%rax)
.L5:
	movl	%r8d, %ecx
	subl	%eax, %ecx
	movq	%rax, %r10
	notq	%r10
	addq	%r8, %r10
	andq	$3, %rcx
	je	 .L12
nopw	%cs:(%rax,%rax)
	nop
.L13:
	movl	(%r9,%rax,4), %r12d
	subl	%r12d, (%r11,%rax,4)
	addq	$1, %rax
	addq	$-1, %rcx
	jne	 .L13
.L12:
	cmpq	$3, %r10
	movq	-104(%rsp), %r12
	jb	 .L11
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L14:
	movl	(%r9,%rax,4), %ecx
	subl	%ecx, (%r11,%rax,4)
	movl	4(%r9,%rax,4), %ecx
	subl	%ecx, 4(%r11,%rax,4)
	movl	8(%r9,%rax,4), %ecx
	subl	%ecx, 8(%r11,%rax,4)
	movl	12(%r9,%rax,4), %ecx
	subl	%ecx, 12(%r11,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r8
	jne	 .L14
	jmp	 .L11
.L1:
	cmpl	%ecx, %eax
	jae	 .L0
	movl	%eax, %r12d
	movl	%ecx, %r9d
	movl	%edx, %eax
	movq	%rax, -104(%rsp)
	movq	%r9, %rax
	subq	%r12, %rax
	leaq	-8(%rax), %rcx
	movq	%rcx, -64(%rsp)
	shrq	$3, %rcx
	addq	$1, %rcx
	movq	%rax, -96(%rsp)
	andq	$-8, %rax
	movq	%rax, -80(%rsp)
	addq	%r12, %rax
	movq	%rax, -112(%rsp)
	movq	%rcx, %rax
	movq	%rcx, -72(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -88(%rsp)
	leaq	(%rdi,%r12,4), %rbx
	addq	$48, %rbx
	leaq	(,%r9,4), %r14
	leaq	(%rsi,%r12,4), %rbp
	addq	$48, %rbp
	xorl	%r8d, %r8d
	movq	%rsi, %r11
	movq	%rdi, %r10
	jmp	 .L15
	nopw	(%rax,%rax)
.L22:
	addq	$1, %r8
	addq	%r14, %rbx
	addq	%r14, %rbp
	addq	%r14, %r10
	addq	%r14, %r11
	cmpq	-104(%rsp), %r8
	je	 .L0
.L15:
	movq	%r12, %r13
	cmpq	$8, -96(%rsp)
	jb	 .L16
	movq	%r8, %r15
	imulq	%r9, %r15
	leaq	(%r15,%r12), %rax
	leaq	(%r15,%r9), %rdx
	leaq	(%rsi,%rdx,4), %r13
	movq	%r12, %rcx
	leaq	(%rdi,%rax,4), %r12
	cmpq	%r13, %r12
	movq	%rcx, %r12
	jae	 .L17
	leaq	(%rsi,%rax,4), %rax
	leaq	(%rdi,%rdx,4), %rdx
	movq	%r12, %r13
	cmpq	%rdx, %rax
	jb	 .L16
.L17:
	cmpq	$8, -64(%rsp)
	jae	 .L18
	xorl	%edx, %edx
	jmp	 .L19
.L18:
	movq	-88(%rsp), %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L20:
	movdqu	-48(%rbp,%rdx,4), %xmm0
	movdqu	-32(%rbp,%rdx,4), %xmm1
	movdqu	-48(%rbx,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rdx,4), %xmm1
	movdqu	(%rbx,%rdx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rdx,4)
	movdqu	%xmm0, -32(%rbx,%rdx,4)
	movdqu	-16(%rbp,%rdx,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%rbp,%rdx,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbx,%rdx,4)
	movdqu	%xmm3, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L20
.L19:
	testb	$1, -72(%rsp)
	je	 .L21
	leaq	(%rdi,%r15,4), %rax
	leaq	(%rsi,%r15,4), %r15
	addq	%r12, %rdx
	movdqu	(%r15,%rdx,4), %xmm0
	movdqu	16(%r15,%rdx,4), %xmm1
	movdqu	(%rax,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rax,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rax,%rdx,4)
	movdqu	%xmm0, 16(%rax,%rdx,4)
.L21:
	movq	-112(%rsp), %r13
	movq	-80(%rsp), %rax
	cmpq	%rax, -96(%rsp)
	je	 .L22
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movl	%r9d, %edx
	subl	%r13d, %edx
	movq	%r13, %rax
	notq	%rax
	addq	%r9, %rax
	andq	$3, %rdx
	je	 .L23
nopw	%cs:(%rax,%rax)
	nop
.L24:
	movl	(%r11,%r13,4), %ecx
	subl	%ecx, (%r10,%r13,4)
	addq	$1, %r13
	addq	$-1, %rdx
	jne	 .L24
.L23:
	cmpq	$3, %rax
	jb	 .L22
	nopl	(%rax)
.L25:
	movl	(%r11,%r13,4), %eax
	subl	%eax, (%r10,%r13,4)
	movl	4(%r11,%r13,4), %eax
	subl	%eax, 4(%r10,%r13,4)
	movl	8(%r11,%r13,4), %eax
	subl	%eax, 8(%r10,%r13,4)
	movl	12(%r11,%r13,4), %eax
	subl	%eax, 12(%r10,%r13,4)
	addq	$4, %r13
	cmpq	%r13, %r9
	jne	 .L25
	jmp	 .L22
.L2:
	addq	$28, %rsi
	shlq	$2, %r8
	addq	$28, %rdi
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L27:
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L26:
	movl	-28(%rsi,%rcx,4), %edx
	subl	%edx, -28(%rdi,%rcx,4)
	movl	-24(%rsi,%rcx,4), %edx
	subl	%edx, -24(%rdi,%rcx,4)
	movl	-20(%rsi,%rcx,4), %edx
	subl	%edx, -20(%rdi,%rcx,4)
	movl	-16(%rsi,%rcx,4), %edx
	subl	%edx, -16(%rdi,%rcx,4)
	movl	-12(%rsi,%rcx,4), %edx
	subl	%edx, -12(%rdi,%rcx,4)
	movl	-8(%rsi,%rcx,4), %edx
	subl	%edx, -8(%rdi,%rcx,4)
	movl	-4(%rsi,%rcx,4), %edx
	subl	%edx, -4(%rdi,%rcx,4)
	movl	(%rsi,%rcx,4), %edx
	subl	%edx, (%rdi,%rcx,4)
	addq	$8, %rcx
	cmpq	%r13, %rcx
	jb	 .L26
	addq	$1, %rax
	addq	%r8, %rsi
	addq	%r8, %rdi
	cmpq	%r12, %rax
	jne	 .L27
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq