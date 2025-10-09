vcopy:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rdi,%r8,4), %r10
	cmpq	%rsi, %r10
	jbe	 .L1
	leaq	(%rsi,%r8,4), %r11
	cmpq	%rdi, %r11
	jbe	 .L1
	movl	$14, %eax
	xorl	%ebx, %ebx
	movq	%r8, %r9
	xorl	%r15d, %r15d
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movq	%r15, %rcx
	movl	(%rsi,%r15,4), %ebp
	movl	%ebp, (%rdi,%r15,4)
	movl	4(%rsi,%r15,4), %ebp
	movl	%ebp, 4(%rdi,%r15,4)
	movl	8(%rsi,%r15,4), %ebp
	movl	%ebp, 8(%rdi,%r15,4)
	movl	12(%rsi,%r15,4), %ebp
	movl	%ebp, 12(%rdi,%r15,4)
	movl	16(%rsi,%r15,4), %ebp
	movl	%ebp, 16(%rdi,%r15,4)
	movl	20(%rsi,%r15,4), %ebp
	movl	%ebp, 20(%rdi,%r15,4)
	movl	24(%rsi,%r15,4), %ebp
	movl	%ebp, 24(%rdi,%r15,4)
	movl	28(%rsi,%r15,4), %ebp
	addq	$8, %r15
	addq	$4, %rax
	movl	%ebp, 28(%rdi,%rcx,4)
	addq	$-8, %r9
	addq	$-32, %rbx
	addq	$15, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
	cmpl	%edx, %r15d
	jge	 .L0
	movq	%r8, %r14
	subq	%r15, %r14
	cmpq	$8, %r14
	jb	 .L3
	movq	%rdi, %rdx
	subq	%rbx, %rdx
	cmpq	%r11, %rdx
	jae	 .L4
	movq	%rsi, %rdx
	subq	%rbx, %rdx
	cmpq	%r10, %rdx
	jb	 .L3
.L4:
	movq	%r14, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rdx
	movq	%rdx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	cmpq	$24, %rdx
	jae	 .L5
	xorl	%ebx, %ebx
	jmp	 .L6
.L1:
	cmpl	$8, %edx
	jb	 .L7
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L8
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L8
.L7:
	xorl	%eax, %eax
.L17:
	movq	%rax, %rcx
	notq	%rcx
	addq	%r8, %rcx
	movq	%r8, %rdx
	andq	$3, %rdx
	je	 .L9
	nop
.L10:
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L10
.L9:
	cmpq	$3, %rcx
	jb	 .L0
	nopw	(%rax,%rax)
.L11:
	movl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r8
	jne	 .L11
	jmp	 .L0
.L8:
	movl	%r8d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r9d
	andl	$3, %r9d
	cmpq	$24, %rcx
	jae	 .L12
	xorl	%ebx, %ebx
	jmp	 .L13
.L12:
	andq	$-4, %rdx
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L14:
	movups	(%rsi,%rbx,4), %xmm0
	movups	16(%rsi,%rbx,4), %xmm1
	movups	%xmm0, (%rdi,%rbx,4)
	movups	%xmm1, 16(%rdi,%rbx,4)
	movups	32(%rsi,%rbx,4), %xmm0
	movups	48(%rsi,%rbx,4), %xmm1
	movups	%xmm0, 32(%rdi,%rbx,4)
	movups	%xmm1, 48(%rdi,%rbx,4)
	movups	64(%rsi,%rbx,4), %xmm0
	movups	80(%rsi,%rbx,4), %xmm1
	movups	%xmm0, 64(%rdi,%rbx,4)
	movups	%xmm1, 80(%rdi,%rbx,4)
	movups	96(%rsi,%rbx,4), %xmm0
	movups	112(%rsi,%rbx,4), %xmm1
	movups	%xmm0, 96(%rdi,%rbx,4)
	movups	%xmm1, 112(%rdi,%rbx,4)
	addq	$32, %rbx
	addq	$-4, %rdx
	jne	 .L14
.L13:
	testq	%r9, %r9
	je	 .L15
	leaq	(%rdi,%rbx,4), %rdx
	addq	$16, %rdx
	leaq	(%rsi,%rbx,4), %rbx
	addq	$16, %rbx
	shlq	$5, %r9
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movups	-16(%rbx,%rcx), %xmm0
	movups	(%rbx,%rcx), %xmm1
	movups	%xmm0, -16(%rdx,%rcx)
	movups	%xmm1, (%rdx,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r9
	jne	 .L16
.L15:
	cmpq	%r8, %rax
	je	 .L0
	jmp	 .L17
.L5:
	movq	%r11, %rdx
	andq	$-4, %rdx
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L18:
	movups	-112(%rsi,%rax,8), %xmm0
	movups	-96(%rsi,%rax,8), %xmm1
	movups	%xmm0, -112(%rdi,%rax,8)
	movups	%xmm1, -96(%rdi,%rax,8)
	movups	-80(%rsi,%rax,8), %xmm0
	movups	-64(%rsi,%rax,8), %xmm1
	movups	%xmm0, -80(%rdi,%rax,8)
	movups	%xmm1, -64(%rdi,%rax,8)
	movups	-48(%rsi,%rax,8), %xmm0
	movups	-32(%rsi,%rax,8), %xmm1
	movups	%xmm0, -48(%rdi,%rax,8)
	movups	%xmm1, -32(%rdi,%rax,8)
	movups	-16(%rsi,%rax,8), %xmm0
	movups	(%rsi,%rax,8), %xmm1
	movups	%xmm0, -16(%rdi,%rax,8)
	movups	%xmm1, (%rdi,%rax,8)
	addq	$32, %rbx
	addq	$16, %rax
	addq	$-4, %rdx
	jne	 .L18
.L6:
	testb	$3, %r11b
	je	 .L19
	addq	%r15, %rbx
	leaq	16(,%rbx,4), %rax
	movl	%r8d, %edx
	subl	%r15d, %edx
	andb	$24, %dl
	addb	$-8, %dl
	shrb	$3, %dl
	addb	$1, %dl
	movzbl	%dl, %edx
	andl	$3, %edx
nopw	%cs:(%rax,%rax)
	nop
.L20:
	movups	-16(%rsi,%rax), %xmm0
	movups	(%rsi,%rax), %xmm1
	movups	%xmm0, -16(%rdi,%rax)
	movups	%xmm1, (%rdi,%rax)
	addq	$32, %rax
	addq	$-1, %rdx
	jne	 .L20
.L19:
	cmpq	%r10, %r14
	je	 .L0
	andq	$-8, %r9
	addq	%r9, %r15
.L3:
	movl	%r8d, %edx
	subl	%r15d, %edx
	movq	%r15, %rax
	notq	%rax
	addq	%r8, %rax
	andq	$3, %rdx
	je	 .L21
	nopl	(%rax)
.L22:
	movl	(%rsi,%r15,4), %ebx
	movl	%ebx, (%rdi,%r15,4)
	addq	$1, %r15
	addq	$-1, %rdx
	jne	 .L22
.L21:
	cmpq	$3, %rax
	jb	 .L0
	nopl	(%rax,%rax)
.L23:
	movl	(%rsi,%r15,4), %eax
	movl	%eax, (%rdi,%r15,4)
	movl	4(%rsi,%r15,4), %eax
	movl	%eax, 4(%rdi,%r15,4)
	movl	8(%rsi,%r15,4), %eax
	movl	%eax, 8(%rdi,%r15,4)
	movl	12(%rsi,%r15,4), %eax
	movl	%eax, 12(%rdi,%r15,4)
	addq	$4, %r15
	cmpq	%r15, %r8
	jne	 .L23
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq