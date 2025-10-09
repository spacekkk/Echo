swap:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rdi,%r9,4), %r8
	leaq	(%rsi,%r9,4), %r10
	cmpq	%rsi, %r8
	jbe	 .L2
	cmpq	%rdi, %r10
	jbe	 .L2
.L1:
	cmpl	$8, %edx
	jb	 .L3
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L4
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L4
.L3:
	xorl	%ecx, %ecx
.L16:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L5
	movl	(%rdi,%rcx,4), %edx
	movl	(%rsi,%rcx,4), %ebx
	movl	%ebx, (%rdi,%rcx,4)
	movl	%edx, (%rsi,%rcx,4)
	orq	$1, %rcx
.L5:
	addq	%r9, %rax
	je	 .L0
	nopl	(%rax)
.L6:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	%eax, 4(%rsi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L6
	jmp	 .L0
.L2:
	leal	-8(%rdx), %r11d
	movl	$1, %ebx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movl	%ebx, %eax
	movups	(%rdi,%rcx,4), %xmm0
	movups	16(%rdi,%rcx,4), %xmm1
	movl	(%rsi,%rcx,4), %ebx
	movl	%ebx, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %ebx
	movl	%ebx, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %ebx
	movl	%ebx, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %ebx
	movl	%ebx, 12(%rdi,%rcx,4)
	movl	16(%rsi,%rcx,4), %ebx
	movl	%ebx, 16(%rdi,%rcx,4)
	movl	20(%rsi,%rcx,4), %ebx
	movl	%ebx, 20(%rdi,%rcx,4)
	movl	24(%rsi,%rcx,4), %ebx
	movl	%ebx, 24(%rdi,%rcx,4)
	movl	28(%rsi,%rcx,4), %ebx
	movl	%ebx, 28(%rdi,%rcx,4)
	movups	%xmm0, (%rsi,%rcx,4)
	movups	%xmm1, 16(%rsi,%rcx,4)
	addq	$8, %rcx
	leal	1(%rax), %ebx
	cmpq	%r11, %rcx
	jbe	 .L7
	cmpl	%edx, %ecx
	jge	 .L0
	andl	$-8, %ecx
	movq	%r9, %r11
	subq	%rcx, %r11
	cmpq	$8, %r11
	jb	 .L8
	leaq	(%rdi,%rcx,4), %rdx
	cmpq	%r10, %rdx
	jae	 .L9
	leaq	(%rsi,%rcx,4), %rdx
	cmpq	%r8, %rdx
	jb	 .L8
.L9:
	movq	%r11, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rdx
	movq	%rdx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rdx, %rdx
	je	 .L10
	andl	$536870911, %eax
	shlq	$3, %rax
	movq	%r9, %rdx
	subq	%rax, %rdx
	andq	$-8, %rdx
	addq	$-8, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	andq	$-2, %rdx
	movl	$8, %eax
nopw	%cs:(%rax,%rax)
.L11:
	leaq	(%rcx,%rax), %rbx
	movups	-32(%rdi,%rbx,4), %xmm0
	movups	-16(%rdi,%rbx,4), %xmm1
	movups	-32(%rsi,%rbx,4), %xmm2
	movups	-16(%rsi,%rbx,4), %xmm3
	movups	%xmm2, -32(%rdi,%rbx,4)
	movups	%xmm3, -16(%rdi,%rbx,4)
	movups	%xmm0, -32(%rsi,%rbx,4)
	movups	%xmm1, -16(%rsi,%rbx,4)
	movups	(%rdi,%rbx,4), %xmm0
	movups	16(%rdi,%rbx,4), %xmm1
	movups	(%rsi,%rbx,4), %xmm2
	movups	16(%rsi,%rbx,4), %xmm3
	movups	%xmm2, (%rdi,%rbx,4)
	movups	%xmm3, 16(%rdi,%rbx,4)
	movups	%xmm0, (%rsi,%rbx,4)
	movups	%xmm1, 16(%rsi,%rbx,4)
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L11
	addq	$-8, %rax
	jmp	 .L12
.L4:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L13
	movq	%r8, %rdx
	andq	$-2, %rdx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L14:
	movups	(%rdi,%rax,4), %xmm0
	movups	16(%rdi,%rax,4), %xmm1
	movups	(%rsi,%rax,4), %xmm2
	movups	16(%rsi,%rax,4), %xmm3
	movups	%xmm2, (%rdi,%rax,4)
	movups	%xmm3, 16(%rdi,%rax,4)
	movups	%xmm0, (%rsi,%rax,4)
	movups	%xmm1, 16(%rsi,%rax,4)
	movups	32(%rdi,%rax,4), %xmm0
	movups	48(%rdi,%rax,4), %xmm1
	movups	32(%rsi,%rax,4), %xmm2
	movups	48(%rsi,%rax,4), %xmm3
	movups	%xmm2, 32(%rdi,%rax,4)
	movups	%xmm3, 48(%rdi,%rax,4)
	movups	%xmm0, 32(%rsi,%rax,4)
	movups	%xmm1, 48(%rsi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L14
	testb	$1, %r8b
	je	 .L15
.L17:
	movups	(%rdi,%rax,4), %xmm0
	movups	16(%rdi,%rax,4), %xmm1
	movups	(%rsi,%rax,4), %xmm2
	movups	16(%rsi,%rax,4), %xmm3
	movups	%xmm2, (%rdi,%rax,4)
	movups	%xmm3, 16(%rdi,%rax,4)
	movups	%xmm0, (%rsi,%rax,4)
	movups	%xmm1, 16(%rsi,%rax,4)
.L15:
	cmpq	%r9, %rcx
	je	 .L0
	jmp	 .L16
.L13:
	xorl	%eax, %eax
	testb	$1, %r8b
	jne	 .L17
	jmp	 .L15
.L10:
	xorl	%eax, %eax
.L12:
	testb	$1, %r10b
	je	 .L18
	addq	%rcx, %rax
	movups	(%rdi,%rax,4), %xmm0
	movups	16(%rdi,%rax,4), %xmm1
	movups	(%rsi,%rax,4), %xmm2
	movups	16(%rsi,%rax,4), %xmm3
	movups	%xmm2, (%rdi,%rax,4)
	movups	%xmm3, 16(%rdi,%rax,4)
	movups	%xmm0, (%rsi,%rax,4)
	movups	%xmm1, 16(%rsi,%rax,4)
.L18:
	cmpq	%r8, %r11
	je	 .L0
	addq	%r8, %rcx
.L8:
	movl	%r9d, %edx
	subl	%ecx, %edx
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %dl
	je	 .L19
	movl	(%rdi,%rcx,4), %edx
	movl	(%rsi,%rcx,4), %ebx
	movl	%ebx, (%rdi,%rcx,4)
	movl	%edx, (%rsi,%rcx,4)
	addq	$1, %rcx
.L19:
	addq	%r9, %rax
	je	 .L0
nopw	%cs:(%rax,%rax)
	nop
.L20:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	%eax, 4(%rsi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L20
.L0:
	popq	%rbx
	retq