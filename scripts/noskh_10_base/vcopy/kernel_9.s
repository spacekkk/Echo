vcopy:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	leaq	(%rdi,%rcx,4), %rbx
	cmpq	%rsi, %rbx
	jbe	 .L2
	leaq	(%rsi,%rcx,4), %rcx
	cmpq	%rdi, %rcx
	jbe	 .L2
	movl	%edx, %r8d
	andl	$-32, %r8d
	cmpl	$32, %edx
	jb	 .L3
	movl	%r8d, %r9d
	leaq	124(%rdi), %r10
	leaq	124(%rsi), %rcx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movl	-124(%r10,%rax,4), %ebx
	movl	%ebx, -124(%rcx,%rax,4)
	movl	-120(%r10,%rax,4), %ebx
	movl	%ebx, -120(%rcx,%rax,4)
	movl	-116(%r10,%rax,4), %ebx
	movl	%ebx, -116(%rcx,%rax,4)
	movl	-112(%r10,%rax,4), %ebx
	movl	%ebx, -112(%rcx,%rax,4)
	movl	-108(%r10,%rax,4), %ebx
	movl	%ebx, -108(%rcx,%rax,4)
	movl	-104(%r10,%rax,4), %ebx
	movl	%ebx, -104(%rcx,%rax,4)
	movl	-100(%r10,%rax,4), %ebx
	movl	%ebx, -100(%rcx,%rax,4)
	movl	-96(%r10,%rax,4), %ebx
	movl	%ebx, -96(%rcx,%rax,4)
	movl	-92(%r10,%rax,4), %ebx
	movl	%ebx, -92(%rcx,%rax,4)
	movl	-88(%r10,%rax,4), %ebx
	movl	%ebx, -88(%rcx,%rax,4)
	movl	-84(%r10,%rax,4), %ebx
	movl	%ebx, -84(%rcx,%rax,4)
	movl	-80(%r10,%rax,4), %ebx
	movl	%ebx, -80(%rcx,%rax,4)
	movl	-76(%r10,%rax,4), %ebx
	movl	%ebx, -76(%rcx,%rax,4)
	movl	-72(%r10,%rax,4), %ebx
	movl	%ebx, -72(%rcx,%rax,4)
	movl	-68(%r10,%rax,4), %ebx
	movl	%ebx, -68(%rcx,%rax,4)
	movl	-64(%r10,%rax,4), %ebx
	movl	%ebx, -64(%rcx,%rax,4)
	movl	-60(%r10,%rax,4), %ebx
	movl	%ebx, -60(%rcx,%rax,4)
	movl	-56(%r10,%rax,4), %ebx
	movl	%ebx, -56(%rcx,%rax,4)
	movl	-52(%r10,%rax,4), %ebx
	movl	%ebx, -52(%rcx,%rax,4)
	movl	-48(%r10,%rax,4), %ebx
	movl	%ebx, -48(%rcx,%rax,4)
	movl	-44(%r10,%rax,4), %ebx
	movl	%ebx, -44(%rcx,%rax,4)
	movl	-40(%r10,%rax,4), %ebx
	movl	%ebx, -40(%rcx,%rax,4)
	movl	-36(%r10,%rax,4), %ebx
	movl	%ebx, -36(%rcx,%rax,4)
	movl	-32(%r10,%rax,4), %ebx
	movl	%ebx, -32(%rcx,%rax,4)
	movl	-28(%r10,%rax,4), %ebx
	movl	%ebx, -28(%rcx,%rax,4)
	movl	-24(%r10,%rax,4), %ebx
	movl	%ebx, -24(%rcx,%rax,4)
	movl	-20(%r10,%rax,4), %ebx
	movl	%ebx, -20(%rcx,%rax,4)
	movl	-16(%r10,%rax,4), %ebx
	movl	%ebx, -16(%rcx,%rax,4)
	movl	-12(%r10,%rax,4), %ebx
	movl	%ebx, -12(%rcx,%rax,4)
	movl	-8(%r10,%rax,4), %ebx
	movl	%ebx, -8(%rcx,%rax,4)
	movl	-4(%r10,%rax,4), %ebx
	movl	%ebx, -4(%rcx,%rax,4)
	movl	(%r10,%rax,4), %ebx
	movl	%ebx, (%rcx,%rax,4)
	addq	$32, %rax
	cmpq	%r9, %rax
	jb	 .L4
.L3:
	testl	$2147483679, %edx
	jle	 .L0
	cmpl	%edx, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%edx, %r11
	movq	%r11, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jb	 .L5
	leaq	(%rsi,%rax,4), %rcx
	leaq	(%rdi,%r11,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L6
	leaq	(%rsi,%r11,4), %rcx
	leaq	(%rdi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L5
.L6:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	movl	%r14d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rcx
	jae	 .L7
	xorl	%ebx, %ebx
	jmp	 .L8
.L2:
	movl	%edx, %ecx
	andl	$-8, %ecx
	je	 .L1
	movl	%ecx, %ecx
	xorl	%eax, %eax
	nopl	(%rax)
.L9:
	movl	(%rdi,%rax,4), %ebx
	movl	%ebx, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %ebx
	movl	%ebx, 4(%rsi,%rax,4)
	movl	8(%rdi,%rax,4), %ebx
	movl	%ebx, 8(%rsi,%rax,4)
	movl	12(%rdi,%rax,4), %ebx
	movl	%ebx, 12(%rsi,%rax,4)
	movl	16(%rdi,%rax,4), %ebx
	movl	%ebx, 16(%rsi,%rax,4)
	movl	20(%rdi,%rax,4), %ebx
	movl	%ebx, 20(%rsi,%rax,4)
	movl	24(%rdi,%rax,4), %ebx
	movl	%ebx, 24(%rsi,%rax,4)
	movl	28(%rdi,%rax,4), %ebx
	movl	%ebx, 28(%rsi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L9
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L10
	leaq	(%rsi,%rax,4), %rcx
	leaq	(%rdi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L11
	leaq	(%rsi,%r11,4), %rcx
	leaq	(%rdi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L10
.L11:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	movl	%r14d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rcx
	jae	 .L12
	xorl	%ebx, %ebx
	jmp	 .L13
.L12:
	andq	$-4, %r14
	leaq	(%rsi,%rax,4), %rcx
	addq	$112, %rcx
	leaq	(%rdi,%rax,4), %rdx
	addq	$112, %rdx
	xorl	%ebx, %ebx
	nop
.L14:
	movups	-112(%rdx,%rbx,4), %xmm0
	movups	-96(%rdx,%rbx,4), %xmm1
	movups	%xmm0, -112(%rcx,%rbx,4)
	movups	%xmm1, -96(%rcx,%rbx,4)
	movups	-80(%rdx,%rbx,4), %xmm0
	movups	-64(%rdx,%rbx,4), %xmm1
	movups	%xmm0, -80(%rcx,%rbx,4)
	movups	%xmm1, -64(%rcx,%rbx,4)
	movups	-48(%rdx,%rbx,4), %xmm0
	movups	-32(%rdx,%rbx,4), %xmm1
	movups	%xmm0, -48(%rcx,%rbx,4)
	movups	%xmm1, -32(%rcx,%rbx,4)
	movups	-16(%rdx,%rbx,4), %xmm0
	movups	(%rdx,%rbx,4), %xmm1
	movups	%xmm0, -16(%rcx,%rbx,4)
	movups	%xmm1, (%rcx,%rbx,4)
	addq	$32, %rbx
	addq	$-4, %r14
	jne	 .L14
.L13:
	testq	%r10, %r10
	je	 .L15
	addq	%rax, %rbx
	leaq	(%rsi,%rbx,4), %rcx
	addq	$16, %rcx
	leaq	(%rdi,%rbx,4), %rdx
	addq	$16, %rdx
	shlq	$5, %r10
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
.L16:
	movups	-16(%rdx,%rbx), %xmm0
	movups	(%rdx,%rbx), %xmm1
	movups	%xmm0, -16(%rcx,%rbx)
	movups	%xmm1, (%rcx,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	 .L16
.L15:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L10:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L17
	nopl	(%rax,%rax)
.L18:
	movl	(%rdi,%rax,4), %ebx
	movl	%ebx, (%rsi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L18
.L17:
	cmpq	$3, %rcx
	jb	 .L0
	nopw	(%rax,%rax)
.L19:
	movl	(%rdi,%rax,4), %ecx
	movl	%ecx, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %ecx
	movl	%ecx, 4(%rsi,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	movl	%ecx, 8(%rsi,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	movl	%ecx, 12(%rsi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	 .L19
	jmp	 .L0
.L7:
	andq	$-4, %r14
	leaq	(%rsi,%rax,4), %r15
	addq	$112, %r15
	leaq	(%rdi,%rax,4), %rcx
	addq	$112, %rcx
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L20:
	movups	-112(%rcx,%rbx,4), %xmm0
	movups	-96(%rcx,%rbx,4), %xmm1
	movups	%xmm0, -112(%r15,%rbx,4)
	movups	%xmm1, -96(%r15,%rbx,4)
	movups	-80(%rcx,%rbx,4), %xmm0
	movups	-64(%rcx,%rbx,4), %xmm1
	movups	%xmm0, -80(%r15,%rbx,4)
	movups	%xmm1, -64(%r15,%rbx,4)
	movups	-48(%rcx,%rbx,4), %xmm0
	movups	-32(%rcx,%rbx,4), %xmm1
	movups	%xmm0, -48(%r15,%rbx,4)
	movups	%xmm1, -32(%r15,%rbx,4)
	movups	-16(%rcx,%rbx,4), %xmm0
	movups	(%rcx,%rbx,4), %xmm1
	movups	%xmm0, -16(%r15,%rbx,4)
	movups	%xmm1, (%r15,%rbx,4)
	addq	$32, %rbx
	addq	$-4, %r14
	jne	 .L20
.L8:
	testq	%r10, %r10
	je	 .L21
	addq	%rax, %rbx
	leaq	(%rsi,%rbx,4), %r14
	addq	$16, %r14
	leaq	(%rdi,%rbx,4), %rbx
	addq	$16, %rbx
	shlq	$5, %r10
	xorl	%ecx, %ecx
	nop
.L22:
	movups	-16(%rbx,%rcx), %xmm0
	movups	(%rbx,%rcx), %xmm1
	movups	%xmm0, -16(%r14,%rcx)
	movups	%xmm1, (%r14,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r10
	jne	 .L22
.L21:
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rax
.L5:
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L23
nopw	%cs:(%rax,%rax)
.L24:
	movl	(%rdi,%rax,4), %ebx
	movl	%ebx, (%rsi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L24
.L23:
	cmpq	$3, %rcx
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L25:
	movl	(%rdi,%rax,4), %ecx
	movl	%ecx, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %ecx
	movl	%ecx, 4(%rsi,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	movl	%ecx, 8(%rsi,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	movl	%ecx, 12(%rsi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	 .L25
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq