min_so_far_subtracted:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	movq	%rcx, %r9
	andq	$-8, %r9
	je	 .L0
	leaq	-1(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movl	%r10d, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	andq	$-4, %r10
	xorl	%eax, %eax
	movaps	, %xmm0 <min_so_far_subtracted+0x3f>
	nop
.L4:
	movups	%xmm0, (%rdi,%rax,4)
	movups	%xmm0, 16(%rdi,%rax,4)
	movups	%xmm0, 32(%rdi,%rax,4)
	movups	%xmm0, 48(%rdi,%rax,4)
	movups	%xmm0, 64(%rdi,%rax,4)
	movups	%xmm0, 80(%rdi,%rax,4)
	movups	%xmm0, 96(%rdi,%rax,4)
	movups	%xmm0, 112(%rdi,%rax,4)
	addq	$32, %rax
	addq	$-4, %r10
	jne	 .L4
.L2:
	testq	%r8, %r8
	je	 .L3
	movaps	, %xmm0 <min_so_far_subtracted+0x7d>
	nopl	(%rax)
.L5:
	leaq	(,%rax,4), %rbx
	movups	%xmm0, (%rdi,%rax,4)
	orq	$16, %rbx
	movups	%xmm0, (%rdi,%rbx)
	addq	$8, %rax
	addq	$-1, %r8
	jne	 .L5
.L3:
	cmpq	%rcx, %rax
	jae	 .L6
	movq	%rcx, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jb	 .L7
	movq	%r8, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rbx
	movq	%rbx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	movl	%r14d, %r11d
	andl	$3, %r11d
	cmpq	$24, %rbx
	jae	 .L8
	xorl	%ebx, %ebx
	jmp	 .L9
.L8:
	andq	$-4, %r14
	leaq	(%rdi,%rax,4), %r15
	addq	$112, %r15
	xorl	%ebx, %ebx
	movaps	, %xmm0 <min_so_far_subtracted+0xf3>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movups	%xmm0, -112(%r15,%rbx,4)
	movups	%xmm0, -96(%r15,%rbx,4)
	movups	%xmm0, -80(%r15,%rbx,4)
	movups	%xmm0, -64(%r15,%rbx,4)
	movups	%xmm0, -48(%r15,%rbx,4)
	movups	%xmm0, -32(%r15,%rbx,4)
	movups	%xmm0, -16(%r15,%rbx,4)
	movups	%xmm0, (%r15,%rbx,4)
	addq	$32, %rbx
	addq	$-4, %r14
	jne	 .L10
.L9:
	testq	%r11, %r11
	je	 .L11
	addq	%rax, %rbx
	leaq	(%rdi,%rbx,4), %r14
	addq	$16, %r14
	shlq	$5, %r11
	xorl	%ebx, %ebx
	movaps	, %xmm0 <min_so_far_subtracted+0x156>
nopw	%cs:(%rax,%rax)
.L12:
	movups	%xmm0, -16(%r14,%rbx)
	movups	%xmm0, (%r14,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r11
	jne	 .L12
.L11:
	cmpq	%r10, %r8
	je	 .L6
	addq	%r10, %rax
	nopl	(%rax)
.L7:
	movl	$1, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rcx
	jne	 .L7
.L6:
	cmpq	$8, %rcx
	jb	 .L13
	testq	%r9, %r9
	je	 .L14
	movl	$15, %eax
	jmp	 .L15
	nopw	(%rax,%rax)
.L16:
	leaq	16(%rax), %rbx
	addq	$1, %rax
	cmpq	%r9, %rax
	movq	%rbx, %rax
	jae	 .L14
.L15:
	leaq	-15(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-60(%rdi,%rax,4), %ebx
	movl	-60(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -60(%rdi,%rax,4)
	leaq	-14(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-56(%rdi,%rax,4), %ebx
	movl	-56(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -56(%rdi,%rax,4)
	leaq	-13(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-52(%rdi,%rax,4), %ebx
	movl	-52(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -52(%rdi,%rax,4)
	leaq	-12(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-48(%rdi,%rax,4), %ebx
	movl	-48(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -48(%rdi,%rax,4)
	leaq	-11(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-44(%rdi,%rax,4), %ebx
	movl	-44(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -44(%rdi,%rax,4)
	leaq	-10(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-40(%rdi,%rax,4), %ebx
	movl	-40(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -40(%rdi,%rax,4)
	leaq	-9(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-36(%rdi,%rax,4), %ebx
	movl	-36(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -36(%rdi,%rax,4)
	leaq	-8(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-32(%rdi,%rax,4), %ebx
	movl	-32(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -32(%rdi,%rax,4)
	leaq	-7(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-28(%rdi,%rax,4), %ebx
	movl	-28(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -28(%rdi,%rax,4)
	leaq	-6(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-24(%rdi,%rax,4), %ebx
	movl	-24(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -24(%rdi,%rax,4)
	leaq	-5(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-20(%rdi,%rax,4), %ebx
	movl	-20(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -20(%rdi,%rax,4)
	leaq	-4(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-16(%rdi,%rax,4), %ebx
	movl	-16(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -16(%rdi,%rax,4)
	leaq	-3(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-12(%rdi,%rax,4), %ebx
	movl	-12(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -12(%rdi,%rax,4)
	leaq	-2(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-8(%rdi,%rax,4), %ebx
	movl	-8(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -8(%rdi,%rax,4)
	leaq	-1(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L16
	movl	-4(%rdi,%rax,4), %ebx
	movl	-4(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, -4(%rdi,%rax,4)
	cmpq	%rcx, %rax
	jae	 .L16
	movl	(%rdi,%rax,4), %ebx
	movl	(%rsi,%rax,4), %r8d
	cmpl	%r8d, %ebx
	cmovgl	%r8d, %ebx
	movl	%ebx, (%rdi,%rax,4)
	jmp	 .L16
.L14:
	movq	%r9, %r8
	notq	%r8
	cmpq	%rcx, %r9
	jae	 .L17
	movq	%r9, %rax
	testb	$1, %cl
	je	 .L18
	movl	(%rdi,%r9,4), %eax
	movl	(%rsi,%r9,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%ebx, %eax
	movl	%eax, (%rdi,%r9,4)
	movq	%r9, %rax
	orq	$1, %rax
.L18:
	movq	%r8, %rbx
	addq	%rcx, %rbx
	je	 .L17
nopw	%cs:(%rax,%rax)
	nop
.L19:
	movl	(%rsi,%rax,4), %r10d
	movl	(%rdi,%rax,4), %ebx
	movl	4(%rdi,%rax,4), %r11d
	cmpl	%r10d, %ebx
	cmovgl	%r10d, %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r11d
	cmovgl	%ebx, %r11d
	movl	%r11d, 4(%rdi,%rax,4)
	addq	$2, %rax
	cmpq	%rcx, %rax
	jb	 .L19
.L17:
	testq	%r9, %r9
	je	 .L20
	movl	$15, %eax
	jmp	 .L21
	nop
.L22:
	leaq	16(%rax), %rbx
	addq	$1, %rax
	cmpq	%r9, %rax
	movq	%rbx, %rax
	jae	 .L20
.L21:
	leaq	-15(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-60(%rdi,%rax,4), %ebx
	subl	-60(%rsi,%rax,4), %ebx
	movl	%ebx, -60(%rdx,%rax,4)
	leaq	-14(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-56(%rdi,%rax,4), %ebx
	subl	-56(%rsi,%rax,4), %ebx
	movl	%ebx, -56(%rdx,%rax,4)
	leaq	-13(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-52(%rdi,%rax,4), %ebx
	subl	-52(%rsi,%rax,4), %ebx
	movl	%ebx, -52(%rdx,%rax,4)
	leaq	-12(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-48(%rdi,%rax,4), %ebx
	subl	-48(%rsi,%rax,4), %ebx
	movl	%ebx, -48(%rdx,%rax,4)
	leaq	-11(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-44(%rdi,%rax,4), %ebx
	subl	-44(%rsi,%rax,4), %ebx
	movl	%ebx, -44(%rdx,%rax,4)
	leaq	-10(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-40(%rdi,%rax,4), %ebx
	subl	-40(%rsi,%rax,4), %ebx
	movl	%ebx, -40(%rdx,%rax,4)
	leaq	-9(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-36(%rdi,%rax,4), %ebx
	subl	-36(%rsi,%rax,4), %ebx
	movl	%ebx, -36(%rdx,%rax,4)
	leaq	-8(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-32(%rdi,%rax,4), %ebx
	subl	-32(%rsi,%rax,4), %ebx
	movl	%ebx, -32(%rdx,%rax,4)
	leaq	-7(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-28(%rdi,%rax,4), %ebx
	subl	-28(%rsi,%rax,4), %ebx
	movl	%ebx, -28(%rdx,%rax,4)
	leaq	-6(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-24(%rdi,%rax,4), %ebx
	subl	-24(%rsi,%rax,4), %ebx
	movl	%ebx, -24(%rdx,%rax,4)
	leaq	-5(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-20(%rdi,%rax,4), %ebx
	subl	-20(%rsi,%rax,4), %ebx
	movl	%ebx, -20(%rdx,%rax,4)
	leaq	-4(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-16(%rdi,%rax,4), %ebx
	subl	-16(%rsi,%rax,4), %ebx
	movl	%ebx, -16(%rdx,%rax,4)
	leaq	-3(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-12(%rdi,%rax,4), %ebx
	subl	-12(%rsi,%rax,4), %ebx
	movl	%ebx, -12(%rdx,%rax,4)
	leaq	-2(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-8(%rdi,%rax,4), %ebx
	subl	-8(%rsi,%rax,4), %ebx
	movl	%ebx, -8(%rdx,%rax,4)
	leaq	-1(%rax), %rbx
	cmpq	%rcx, %rbx
	jae	 .L22
	movl	-4(%rdi,%rax,4), %ebx
	subl	-4(%rsi,%rax,4), %ebx
	movl	%ebx, -4(%rdx,%rax,4)
	cmpq	%rcx, %rax
	jae	 .L22
	movl	(%rdi,%rax,4), %ebx
	subl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdx,%rax,4)
	jmp	 .L22
.L20:
	cmpq	%rcx, %r9
	jae	 .L13
	addq	%rcx, %r8
	movq	%rcx, %rax
	andq	$3, %rax
	je	 .L23
	nop
.L24:
	movl	(%rdi,%r9,4), %ebx
	subl	(%rsi,%r9,4), %ebx
	movl	%ebx, (%rdx,%r9,4)
	addq	$1, %r9
	addq	$-1, %rax
	jne	 .L24
.L23:
	cmpq	$3, %r8
	jb	 .L13
	nopl	(%rax)
.L25:
	movl	(%rdi,%r9,4), %eax
	subl	(%rsi,%r9,4), %eax
	movl	%eax, (%rdx,%r9,4)
	movl	4(%rdi,%r9,4), %eax
	subl	4(%rsi,%r9,4), %eax
	movl	%eax, 4(%rdx,%r9,4)
	movl	8(%rdi,%r9,4), %eax
	subl	8(%rsi,%r9,4), %eax
	movl	%eax, 8(%rdx,%r9,4)
	movl	12(%rdi,%r9,4), %eax
	subl	12(%rsi,%r9,4), %eax
	movl	%eax, 12(%rdx,%r9,4)
	addq	$4, %r9
	cmpq	%rcx, %r9
	jb	 .L25
.L13:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq