multiply_min_diff:
	.cfi_startproc
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jae	 .L1
	movl	$10000, %r11d
	xorl	%r8d, %r8d
	jmp	 .L2
.L1:
	movq	%rcx, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L3
	movq	%r9, %r10
	andq	$-2, %r10
	movdqa	, %xmm0 <multiply_min_diff+0x4b>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rsi,%rax,4), %xmm4
	movdqu	16(%rsi,%rax,4), %xmm5
	movdqu	32(%rsi,%rax,4), %xmm3
	movdqu	48(%rsi,%rax,4), %xmm2
	movdqu	(%rdx,%rax,4), %xmm6
	psubd	%xmm6, %xmm4
	movdqu	16(%rdx,%rax,4), %xmm6
	psubd	%xmm6, %xmm5
	movdqu	32(%rdx,%rax,4), %xmm6
	psubd	%xmm6, %xmm3
	movdqu	48(%rdx,%rax,4), %xmm6
	psubd	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm4, %xmm6
	pand	%xmm6, %xmm4
	pandn	%xmm0, %xmm6
	por	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	pcmpgtd	%xmm5, %xmm4
	pand	%xmm4, %xmm5
	pandn	%xmm1, %xmm4
	por	%xmm5, %xmm4
	movdqa	%xmm6, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm3
	pandn	%xmm6, %xmm0
	por	%xmm3, %xmm0
	movdqa	%xmm4, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L4
	testb	$1, %r9b
	je	 .L5
.L17:
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	movdqu	(%rdx,%rax,4), %xmm4
	psubd	%xmm4, %xmm2
	movdqu	16(%rdx,%rax,4), %xmm4
	psubd	%xmm4, %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm0, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L5:
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %r11d
	cmpq	%rcx, %r8
	je	 .L6
.L2:
	movl	%r11d, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	movl	(%rsi,%r8,4), %r11d
	subl	(%rdx,%r8,4), %r11d
	cmpl	%eax, %r11d
	cmovgel	%eax, %r11d
	addq	$1, %r8
	movl	%r11d, %eax
	cmpq	%r8, %rcx
	jne	 .L7
.L6:
	cmpq	$2, %rcx
	movl	$1, %r8d
	cmovaeq	%rcx, %r8
	cmpq	$8, %r8
	jb	 .L8
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L9
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L9
.L8:
	xorl	%ecx, %ecx
.L16:
	movq	%rcx, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %rdx
	andq	$3, %rdx
	je	 .L10
	nopl	(%rax)
.L11:
	movl	(%rsi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L11
.L10:
	cmpq	$3, %r9
	jb	 .L0
	nopl	(%rax)
.L12:
	movl	(%rsi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r8
	jne	 .L12
	jmp	 .L0
.L9:
	movq	%r8, %rcx
	andq	$-8, %rcx
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L13
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L14:
	movdqu	(%rsi,%rdx,4), %xmm1
	movdqu	16(%rsi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
	movdqu	32(%rsi,%rdx,4), %xmm1
	movdqu	48(%rsi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, 32(%rdi,%rdx,4)
	movdqu	%xmm2, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %r10
	jne	 .L14
	testb	$1, %r9b
	je	 .L15
.L18:
	movdqu	(%rsi,%rdx,4), %xmm1
	movdqu	16(%rsi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L15:
	cmpq	%rcx, %r8
	jne	 .L16
.L0:
	retq
.L3:
	movdqa	, %xmm0 <multiply_min_diff+0x31e>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r9b
	jne	 .L17
	jmp	 .L5
.L13:
	xorl	%edx, %edx
	testb	$1, %r9b
	jne	 .L18
	jmp	 .L15