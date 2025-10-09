vcopy:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	leaq	(%rdi,%rdx,4), %rax
	leaq	(%rsi,%rdx,4), %rcx
	cmpq	$8, %rdx
	jb	 .L1
	cmpq	%rsi, %rax
	jbe	 .L1
	cmpq	%rdi, %rcx
	jbe	 .L1
	movq	%rdx, %r8
	andq	$-8, %r8
	movq	%rdx, %r9
	andq	$-32, %r9
	je	 .L2
	leaq	124(%rdi), %r10
	leaq	124(%rsi), %r11
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L3:
	movl	-124(%r11,%rax,4), %ecx
	movl	%ecx, -124(%r10,%rax,4)
	movl	-120(%r11,%rax,4), %ecx
	movl	%ecx, -120(%r10,%rax,4)
	movl	-116(%r11,%rax,4), %ecx
	movl	%ecx, -116(%r10,%rax,4)
	movl	-112(%r11,%rax,4), %ecx
	movl	%ecx, -112(%r10,%rax,4)
	movl	-108(%r11,%rax,4), %ecx
	movl	%ecx, -108(%r10,%rax,4)
	movl	-104(%r11,%rax,4), %ecx
	movl	%ecx, -104(%r10,%rax,4)
	movl	-100(%r11,%rax,4), %ecx
	movl	%ecx, -100(%r10,%rax,4)
	movl	-96(%r11,%rax,4), %ecx
	movl	%ecx, -96(%r10,%rax,4)
	movl	-92(%r11,%rax,4), %ecx
	movl	%ecx, -92(%r10,%rax,4)
	movl	-88(%r11,%rax,4), %ecx
	movl	%ecx, -88(%r10,%rax,4)
	movl	-84(%r11,%rax,4), %ecx
	movl	%ecx, -84(%r10,%rax,4)
	movl	-80(%r11,%rax,4), %ecx
	movl	%ecx, -80(%r10,%rax,4)
	movl	-76(%r11,%rax,4), %ecx
	movl	%ecx, -76(%r10,%rax,4)
	movl	-72(%r11,%rax,4), %ecx
	movl	%ecx, -72(%r10,%rax,4)
	movl	-68(%r11,%rax,4), %ecx
	movl	%ecx, -68(%r10,%rax,4)
	movl	-64(%r11,%rax,4), %ecx
	movl	%ecx, -64(%r10,%rax,4)
	movl	-60(%r11,%rax,4), %ecx
	movl	%ecx, -60(%r10,%rax,4)
	movl	-56(%r11,%rax,4), %ecx
	movl	%ecx, -56(%r10,%rax,4)
	movl	-52(%r11,%rax,4), %ecx
	movl	%ecx, -52(%r10,%rax,4)
	movl	-48(%r11,%rax,4), %ecx
	movl	%ecx, -48(%r10,%rax,4)
	movl	-44(%r11,%rax,4), %ecx
	movl	%ecx, -44(%r10,%rax,4)
	movl	-40(%r11,%rax,4), %ecx
	movl	%ecx, -40(%r10,%rax,4)
	movl	-36(%r11,%rax,4), %ecx
	movl	%ecx, -36(%r10,%rax,4)
	movl	-32(%r11,%rax,4), %ecx
	movl	%ecx, -32(%r10,%rax,4)
	movl	-28(%r11,%rax,4), %ecx
	movl	%ecx, -28(%r10,%rax,4)
	movl	-24(%r11,%rax,4), %ecx
	movl	%ecx, -24(%r10,%rax,4)
	movl	-20(%r11,%rax,4), %ecx
	movl	%ecx, -20(%r10,%rax,4)
	movl	-16(%r11,%rax,4), %ecx
	movl	%ecx, -16(%r10,%rax,4)
	movl	-12(%r11,%rax,4), %ecx
	movl	%ecx, -12(%r10,%rax,4)
	movl	-8(%r11,%rax,4), %ecx
	movl	%ecx, -8(%r10,%rax,4)
	movl	-4(%r11,%rax,4), %ecx
	movl	%ecx, -4(%r10,%rax,4)
	movl	(%r11,%rax,4), %ecx
	movl	%ecx, (%r10,%rax,4)
	addq	$32, %rax
	cmpq	%r9, %rax
	jb	 .L3
	jmp	 .L2
	nopl	(%rax)
.L4:
	movl	(%rsi,%r9,4), %eax
	movl	%eax, (%rdi,%r9,4)
	movl	4(%rsi,%r9,4), %eax
	movl	%eax, 4(%rdi,%r9,4)
	movl	8(%rsi,%r9,4), %eax
	movl	%eax, 8(%rdi,%r9,4)
	movl	12(%rsi,%r9,4), %eax
	movl	%eax, 12(%rdi,%r9,4)
	movl	16(%rsi,%r9,4), %eax
	movl	%eax, 16(%rdi,%r9,4)
	movl	20(%rsi,%r9,4), %eax
	movl	%eax, 20(%rdi,%r9,4)
	movl	24(%rsi,%r9,4), %eax
	movl	%eax, 24(%rdi,%r9,4)
	movl	28(%rsi,%r9,4), %eax
	movl	%eax, 28(%rdi,%r9,4)
	addq	$8, %r9
.L2:
	cmpq	%r8, %r9
	jb	 .L4
	cmpq	%rdx, %r8
	jae	 .L0
	movq	%r8, %r9
	notq	%r9
	addq	%rdx, %r9
	movq	%rdx, %rcx
	andq	$3, %rcx
	je	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	(%rsi,%r8,4), %eax
	movl	%eax, (%rdi,%r8,4)
	addq	$1, %r8
	addq	$-1, %rcx
	jne	 .L6
.L5:
	cmpq	$3, %r9
	jb	 .L0
	nopl	(%rax)
.L7:
	movl	(%rsi,%r8,4), %eax
	movl	%eax, (%rdi,%r8,4)
	movl	4(%rsi,%r8,4), %eax
	movl	%eax, 4(%rdi,%r8,4)
	movl	8(%rsi,%r8,4), %eax
	movl	%eax, 8(%rdi,%r8,4)
	movl	12(%rsi,%r8,4), %eax
	movl	%eax, 12(%rdi,%r8,4)
	addq	$4, %r8
	cmpq	%rdx, %r8
	jb	 .L7
	jmp	 .L0
.L1:
	cmpq	$8, %rdx
	jb	 .L8
	cmpq	%rdi, %rcx
	jbe	 .L9
	cmpq	%rsi, %rax
	jbe	 .L9
.L8:
	xorl	%r11d, %r11d
.L18:
	movq	%r11, %r8
	notq	%r8
	addq	%rdx, %r8
	movq	%rdx, %rcx
	andq	$3, %rcx
	je	 .L10
	nopl	(%rax)
.L11:
	movl	(%rsi,%r11,4), %eax
	movl	%eax, (%rdi,%r11,4)
	addq	$1, %r11
	addq	$-1, %rcx
	jne	 .L11
.L10:
	cmpq	$3, %r8
	jb	 .L0
	nopl	(%rax)
.L12:
	movl	(%rsi,%r11,4), %eax
	movl	%eax, (%rdi,%r11,4)
	movl	4(%rsi,%r11,4), %eax
	movl	%eax, 4(%rdi,%r11,4)
	movl	8(%rsi,%r11,4), %eax
	movl	%eax, 8(%rdi,%r11,4)
	movl	12(%rsi,%r11,4), %eax
	movl	%eax, 12(%rdi,%r11,4)
	addq	$4, %r11
	cmpq	%r11, %rdx
	jne	 .L12
	jmp	 .L0
.L9:
	movq	%rdx, %r11
	andq	$-8, %r11
	leaq	-8(%r11), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$3, %r8d
	cmpq	$24, %rcx
	jae	 .L13
	xorl	%ecx, %ecx
	jmp	 .L14
.L13:
	andq	$-4, %r9
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L15:
	movups	(%rsi,%rcx,4), %xmm0
	movups	16(%rsi,%rcx,4), %xmm1
	movups	%xmm0, (%rdi,%rcx,4)
	movups	%xmm1, 16(%rdi,%rcx,4)
	movups	32(%rsi,%rcx,4), %xmm0
	movups	48(%rsi,%rcx,4), %xmm1
	movups	%xmm0, 32(%rdi,%rcx,4)
	movups	%xmm1, 48(%rdi,%rcx,4)
	movups	64(%rsi,%rcx,4), %xmm0
	movups	80(%rsi,%rcx,4), %xmm1
	movups	%xmm0, 64(%rdi,%rcx,4)
	movups	%xmm1, 80(%rdi,%rcx,4)
	movups	96(%rsi,%rcx,4), %xmm0
	movups	112(%rsi,%rcx,4), %xmm1
	movups	%xmm0, 96(%rdi,%rcx,4)
	movups	%xmm1, 112(%rdi,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %r9
	jne	 .L15
.L14:
	testq	%r8, %r8
	je	 .L16
	leaq	(%rdi,%rcx,4), %r9
	addq	$16, %r9
	leaq	(%rsi,%rcx,4), %r10
	addq	$16, %r10
	shlq	$5, %r8
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L17:
	movups	-16(%r10,%rcx), %xmm0
	movups	(%r10,%rcx), %xmm1
	movups	%xmm0, -16(%r9,%rcx)
	movups	%xmm1, (%r9,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r8
	jne	 .L17
.L16:
	cmpq	%rdx, %r11
	jne	 .L18
.L0:
	retq