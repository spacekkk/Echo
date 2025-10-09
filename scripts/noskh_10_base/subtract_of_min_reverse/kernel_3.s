subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rdi, %rdi
	je	 .L0
	cmpq	$8, %rdi
	jb	 .L1
	movq	%rdi, %r8
	shrq	$3, %r8
	leaq	-1(%rdi), %r9
	xorl	%r11d, %r11d
	movabsq	$4611686018427387900, %r14
	movabsq	$4611686018427387899, %r15
	movabsq	$4611686018427387898, %r12
	movabsq	$4611686018427387897, %r13
	movabsq	$4611686018427387896, %rbx
	nopl	(%rax)
.L2:
	movl	(%rsi,%r9,4), %ebp
	movl	(%rdx,%r11,4), %r10d
	cmpl	%r10d, %ebp
	cmovll	%ebp, %r10d
	movl	(%rsi,%r11,4), %ebp
	subl	%r10d, %ebp
	movl	%ebp, (%rcx,%r11,4)
	movq	%r11, %rax
	movabsq	$4611686018427387902, %rbp
	xorq	%rbp, %rax
	addq	%rdi, %rax
	movl	(%rsi,%rax,4), %eax
	movl	4(%rdx,%r11,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	4(%rsi,%r11,4), %eax
	subl	%ebp, %eax
	movl	%eax, 4(%rcx,%r11,4)
	movq	%r11, %rax
	movabsq	$4611686018427387901, %rbp
	xorq	%rbp, %rax
	addq	%rdi, %rax
	movl	(%rsi,%rax,4), %eax
	movl	8(%rdx,%r11,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	8(%rsi,%r11,4), %eax
	subl	%ebp, %eax
	movl	%eax, 8(%rcx,%r11,4)
	movq	%r11, %rax
	xorq	%r14, %rax
	addq	%rdi, %rax
	movl	(%rsi,%rax,4), %eax
	movl	12(%rdx,%r11,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	12(%rsi,%r11,4), %eax
	subl	%ebp, %eax
	movl	%eax, 12(%rcx,%r11,4)
	movq	%r11, %rax
	xorq	%r15, %rax
	addq	%rdi, %rax
	movl	(%rsi,%rax,4), %eax
	movl	16(%rdx,%r11,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	16(%rsi,%r11,4), %eax
	subl	%ebp, %eax
	movl	%eax, 16(%rcx,%r11,4)
	movq	%r11, %rax
	xorq	%r12, %rax
	addq	%rdi, %rax
	movl	(%rsi,%rax,4), %eax
	movl	20(%rdx,%r11,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	20(%rsi,%r11,4), %eax
	subl	%ebp, %eax
	movl	%eax, 20(%rcx,%r11,4)
	movq	%r11, %rax
	xorq	%r13, %rax
	addq	%rdi, %rax
	movl	(%rsi,%rax,4), %eax
	movl	24(%rdx,%r11,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	24(%rsi,%r11,4), %eax
	subl	%ebp, %eax
	movl	%eax, 24(%rcx,%r11,4)
	movq	%r11, %rax
	xorq	%rbx, %rax
	addq	%rdi, %rax
	movl	(%rsi,%rax,4), %eax
	movl	28(%rdx,%r11,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	28(%rsi,%r11,4), %eax
	subl	%ebp, %eax
	movl	%eax, 28(%rcx,%r11,4)
	addq	$8, %r11
	addq	$-8, %r9
	addq	$-1, %r8
	jne	 .L2
.L1:
	movq	%rdi, %rax
	andq	$-8, %rax
	cmpq	%rdi, %rax
	jae	 .L0
	movq	%rax, %rbx
	notq	%rbx
	testb	$1, %dil
	je	 .L3
	leaq	(%rbx,%rdi), %rbp
	movl	(%rsi,%rbp,4), %r8d
	movl	(%rdx,%rax,4), %r9d
	cmpl	%r9d, %r8d
	cmovll	%r8d, %r9d
	movl	(%rsi,%rax,4), %ebp
	subl	%r9d, %ebp
	movl	%ebp, (%rcx,%rax,4)
	orq	$1, %rax
.L3:
	addq	%rdi, %rbx
	je	 .L0
	subq	%rax, %rdi
	leaq	(%rsi,%rdi,4), %rbx
	addq	$-4, %rbx
	leaq	(%rcx,%rax,4), %r8
	addq	$4, %r8
	leaq	(%rsi,%rax,4), %rsi
	addq	$4, %rsi
	leaq	(%rdx,%rax,4), %rax
	addq	$4, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movl	(%rbx), %ebp
	movl	-4(%rax,%rdx,4), %ecx
	cmpl	%ecx, %ebp
	cmovll	%ebp, %ecx
	movl	-4(%rsi,%rdx,4), %ebp
	subl	%ecx, %ebp
	movl	%ebp, -4(%r8,%rdx,4)
	movl	-4(%rbx), %ecx
	movl	(%rax,%rdx,4), %ebp
	cmpl	%ebp, %ecx
	cmovll	%ecx, %ebp
	movl	(%rsi,%rdx,4), %ecx
	subl	%ebp, %ecx
	movl	%ecx, (%r8,%rdx,4)
	addq	$2, %rdx
	addq	$-8, %rbx
	cmpq	%rdx, %rdi
	jne	 .L4
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq