subeq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r11d
	cmpl	$8, %edx
	jae	 .L1
.L7:
	cmpl	$8, %edx
	jb	 .L2
	leaq	(%rsi,%r11,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L3
	leaq	(%rdi,%r11,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L3
.L2:
	xorl	%ecx, %ecx
.L19:
	movq	%rcx, %rax
	notq	%rax
	addq	%r11, %rax
	movq	%r11, %rdx
	andq	$3, %rdx
	je	 .L4
	nopw	(%rax,%rax)
.L5:
	movl	(%rsi,%rcx,4), %ebx
	subl	%ebx, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L5
.L4:
	cmpq	$3, %rax
	jb	 .L0
	nopw	(%rax,%rax)
.L6:
	movl	(%rsi,%rcx,4), %eax
	subl	%eax, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %eax
	subl	%eax, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %eax
	subl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %eax
	subl	%eax, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r11
	jne	 .L6
	jmp	 .L0
.L1:
	leaq	(%rdi,%r11,4), %r8
	cmpq	%rsi, %r8
	jbe	 .L7
	leaq	(%rsi,%r11,4), %r9
	cmpq	%rdi, %r9
	jbe	 .L7
	movl	%edi, %ecx
	andl	$3, %ecx
	je	 .L8
	movl	(%rsi), %eax
	subl	%eax, (%rdi)
	cmpl	$1, %ecx
	je	 .L8
	movl	4(%rsi), %eax
	subl	%eax, 4(%rdi)
	cmpl	$2, %ecx
	je	 .L8
	movl	8(%rsi), %eax
	subl	%eax, 8(%rdi)
.L8:
	leal	-4(%rdx), %eax
	cmpl	%eax, %ecx
	jg	 .L9
	movl	%ecx, %ecx
	cltq
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movl	(%rsi,%rcx,4), %ebx
	subl	%ebx, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %ebx
	subl	%ebx, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %ebx
	subl	%ebx, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %ebx
	subl	%ebx, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rax, %rcx
	jle	 .L10
.L9:
	cmpl	%edx, %ecx
	jge	 .L0
	movl	%ecx, %ecx
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L11
	leaq	(%rdi,%rcx,4), %rax
	cmpq	%r9, %rax
	jae	 .L12
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%r8, %rax
	jb	 .L11
.L12:
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L13
	movq	%r9, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rcx,4), %r14
	addq	$48, %r14
	xorl	%edx, %edx
	nop
.L14:
	movdqu	-48(%r14,%rdx,4), %xmm0
	movdqu	-32(%r14,%rdx,4), %xmm1
	movdqu	-48(%rbx,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rdx,4), %xmm1
	movdqu	(%rbx,%rdx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rdx,4)
	movdqu	%xmm0, -32(%rbx,%rdx,4)
	movdqu	-16(%r14,%rdx,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r14,%rdx,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbx,%rdx,4)
	movdqu	%xmm3, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L14
	jmp	 .L15
.L3:
	movl	%r11d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L16
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
	nop
.L17:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	32(%rdi,%rdx,4), %xmm1
	movdqu	48(%rdi,%rdx,4), %xmm3
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	movdqu	32(%rsi,%rdx,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	48(%rsi,%rdx,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, 32(%rdi,%rdx,4)
	movdqu	%xmm3, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L17
	testb	$1, %r8b
	je	 .L18
.L20:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L18:
	cmpq	%r11, %rcx
	je	 .L0
	jmp	 .L19
.L16:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L20
	jmp	 .L18
.L13:
	xorl	%edx, %edx
.L15:
	testb	$1, %r9b
	je	 .L21
	addq	%rcx, %rdx
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L21:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
.L11:
	movl	%r11d, %edx
	subl	%ecx, %edx
	movq	%rcx, %rax
	notq	%rax
	addq	%r11, %rax
	andq	$3, %rdx
	je	 .L22
nopw	%cs:(%rax,%rax)
.L23:
	movl	(%rsi,%rcx,4), %ebx
	subl	%ebx, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L23
.L22:
	cmpq	$3, %rax
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L24:
	movl	(%rsi,%rcx,4), %eax
	subl	%eax, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %eax
	subl	%eax, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %eax
	subl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %eax
	subl	%eax, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r11
	jne	 .L24
.L0:
	popq	%rbx
	popq	%r14
	retq