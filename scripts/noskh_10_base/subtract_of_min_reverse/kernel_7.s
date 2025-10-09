subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movq	%rdi, %r15
	movl	%ecx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %eax
	addq	$8, %rax
	movq	%rcx, -8(%rsp)
	andl	$-8, %ecx
	shlq	$32, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movq	%rcx, -56(%rsp)
	movabsq	$-4294967296, %rbp
	leaq	(%rcx,%rbp), %r11
	sarq	$30, %r11
	movl	(%r15,%r11), %ecx
	movl	-64(%r15,%rax,4), %r12d
	movl	-60(%r15,%rax,4), %r8d
	cmpl	%r12d, %ecx
	cmovgel	%r12d, %ecx
	movl	%ecx, -24(%rsp)
	movl	(%rsi,%r11), %ecx
	movl	-64(%rsi,%rax,4), %edi
	movl	-60(%rsi,%rax,4), %ebx
	cmpl	%edi, %ecx
	cmovll	%ecx, %edi
	movl	%edi, -48(%rsp)
	movq	-56(%rsp), %rcx
	movabsq	$-8589934592, %rbp
	leaq	(%rcx,%rbp), %rdi
	sarq	$30, %rdi
	movl	(%r15,%rdi), %ecx
	cmpl	%r8d, %ecx
	cmovll	%ecx, %r8d
	movl	%r8d, -28(%rsp)
	movl	(%rsi,%rdi), %ecx
	cmpl	%ebx, %ecx
	cmovll	%ecx, %ebx
	movl	%ebx, -44(%rsp)
	movl	-56(%r15,%rax,4), %ebx
	movq	-56(%rsp), %rcx
	movabsq	$-12884901888, %rbp
	addq	%rbp, %rcx
	sarq	$30, %rcx
	movl	(%r15,%rcx), %ebp
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	%ebx, -40(%rsp)
	movl	-56(%rsi,%rax,4), %r9d
	movl	(%rsi,%rcx), %r8d
	cmpl	%r9d, %r8d
	cmovll	%r8d, %r9d
	movl	-52(%r15,%rax,4), %r13d
	movq	-56(%rsp), %rbp
	movabsq	$-17179869184, %rbx
	leaq	(%rbx,%rbp), %r8
	sarq	$30, %r8
	movl	(%r15,%r8), %r14d
	cmpl	%r13d, %r14d
	cmovll	%r14d, %r13d
	movl	-52(%rsi,%rax,4), %r14d
	movl	(%rsi,%r8), %r10d
	cmpl	%r14d, %r10d
	cmovll	%r10d, %r14d
	movl	-48(%r15,%rax,4), %ebp
	movl	%ebp, -36(%rsp)
	movl	-44(%r15,%rax,4), %ebp
	movl	%ebp, -20(%rsp)
	subl	-48(%rsp), %r12d
	movl	-40(%r15,%rax,4), %ebp
	movl	%ebp, -12(%rsp)
	movl	-36(%r15,%rax,4), %r10d
	movl	-48(%rsi,%rax,4), %ebx
	movl	-44(%rsi,%rax,4), %ebp
	movl	%ebp, -32(%rsp)
	movl	-40(%rsi,%rax,4), %ebp
	movl	%ebp, -16(%rsp)
	movl	-36(%rsi,%rax,4), %ebp
	movl	%ebp, -48(%rsp)
	movl	%r12d, -64(%rdx,%rax,4)
	movl	(%rsi,%r11), %ebp
	subl	-24(%rsp), %ebp
	movl	%ebp, (%rdx,%r11)
	movl	-60(%r15,%rax,4), %ebp
	subl	-44(%rsp), %ebp
	movl	%ebp, -60(%rdx,%rax,4)
	movl	(%rsi,%rdi), %ebp
	subl	-28(%rsp), %ebp
	movl	%ebp, (%rdx,%rdi)
	movl	-56(%r15,%rax,4), %ebp
	subl	%r9d, %ebp
	movl	%ebp, -56(%rdx,%rax,4)
	movl	(%rsi,%rcx), %ebp
	subl	-40(%rsp), %ebp
	movl	%ebp, (%rdx,%rcx)
	movl	-52(%r15,%rax,4), %ecx
	subl	%r14d, %ecx
	movl	%ecx, -52(%rdx,%rax,4)
	movl	(%rsi,%r8), %ecx
	subl	%r13d, %ecx
	movl	%ecx, (%rdx,%r8)
	movl	-48(%r15,%rax,4), %ecx
	subl	%ebx, %ecx
	movl	%ecx, -48(%rdx,%rax,4)
	movq	-56(%rsp), %rcx
	movabsq	$-21474836480, %rdi
	addq	%rdi, %rcx
	sarq	$30, %rcx
	movl	(%rsi,%rcx), %ebp
	subl	-36(%rsp), %ebp
	movl	%ebp, (%rdx,%rcx)
	movl	-44(%r15,%rax,4), %ecx
	subl	-32(%rsp), %ecx
	movl	%ecx, -44(%rdx,%rax,4)
	movq	-56(%rsp), %rcx
	movabsq	$-25769803776, %rdi
	addq	%rdi, %rcx
	sarq	$30, %rcx
	movl	(%rsi,%rcx), %ebp
	subl	-20(%rsp), %ebp
	movl	%ebp, (%rdx,%rcx)
	movl	-40(%r15,%rax,4), %ecx
	subl	-16(%rsp), %ecx
	movl	%ecx, -40(%rdx,%rax,4)
	movq	-56(%rsp), %rcx
	movabsq	$-30064771072, %rdi
	addq	%rdi, %rcx
	sarq	$30, %rcx
	movl	(%rsi,%rcx), %ebp
	subl	-12(%rsp), %ebp
	movl	%ebp, (%rdx,%rcx)
	movl	-36(%r15,%rax,4), %ecx
	subl	-48(%rsp), %ecx
	movl	%ecx, -36(%rdx,%rax,4)
	movl	-64(%rsi,%rax,4), %ecx
	subl	%r10d, %ecx
	movl	%ecx, -64(%rdx,%rax,4)
	movq	-56(%rsp), %rcx
	addq	$-8, %rax
	movabsq	$-34359738368, %rdi
	addq	%rdi, %rcx
	cmpq	$8, %rax
	ja	 .L2
	addl	$-8, %eax
	movq	-8(%rsp), %rcx
	cmpl	%ecx, %eax
	jl	 .L3
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	jge	 .L0
.L3:
	movslq	%eax, %rbp
	movslq	%ecx, %r8
	notl	%eax
	addl	%ecx, %eax
	nopl	(%rax,%rax)
.L4:
	cltq
	movl	(%r15,%rax,4), %ebx
	movl	(%rsi,%rbp,4), %r9d
	movl	(%rsi,%rax,4), %ecx
	cmpl	%r9d, %ecx
	cmovll	%ecx, %r9d
	movl	(%r15,%rbp,4), %ecx
	cmpl	%ebx, %ecx
	cmovgel	%ebx, %ecx
	subl	%r9d, %ebx
	movl	%ebx, (%rdx,%rax,4)
	movl	(%rsi,%rbp,4), %ebx
	subl	%ecx, %ebx
	movl	%ebx, (%rdx,%rbp,4)
	addq	$1, %rbp
	addl	$-1, %eax
	cmpq	%rbp, %r8
	jne	 .L4
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq