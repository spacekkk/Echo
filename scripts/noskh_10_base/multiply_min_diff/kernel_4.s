multiply_min_diff:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jae	 .L1
	movl	$10000, %r11d
	xorl	%r9d, %r9d
	jmp	 .L2
.L1:
	movl	%r8d, %r9d
	andl	$-8, %r9d
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L3
	movq	%r10, %r11
	andq	$-2, %r11
	movdqa	, %xmm0 <multiply_min_diff+0x4c>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rax,4), %xmm4
	movdqu	16(%rdi,%rax,4), %xmm5
	movdqu	32(%rdi,%rax,4), %xmm3
	movdqu	48(%rdi,%rax,4), %xmm2
	movdqu	(%rsi,%rax,4), %xmm6
	psubd	%xmm6, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm6
	psubd	%xmm6, %xmm5
	movdqu	32(%rsi,%rax,4), %xmm6
	psubd	%xmm6, %xmm3
	movdqu	48(%rsi,%rax,4), %xmm6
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
	addq	$-2, %r11
	jne	 .L4
	testb	$1, %r10b
	je	 .L5
.L13:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	psubd	%xmm4, %xmm2
	movdqu	16(%rsi,%rax,4), %xmm4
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
	cmpq	%r8, %r9
	je	 .L6
.L2:
	movl	%r11d, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	movl	(%rdi,%r9,4), %r11d
	subl	(%rsi,%r9,4), %r11d
	cmpl	%eax, %r11d
	cmovgel	%eax, %r11d
	addq	$1, %r9
	movl	%r11d, %eax
	cmpq	%r9, %r8
	jne	 .L7
.L6:
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jb	 .L8
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rdx, %rax
	jbe	 .L9
	leaq	(%rdx,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L9
.L8:
	xorl	%ecx, %ecx
.L17:
	movq	%rcx, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %rsi
	andq	$3, %rsi
	je	 .L10
nopw	%cs:(%rax,%rax)
.L11:
	movl	(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	imull	%eax, %eax
	movl	%eax, (%rdx,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rsi
	jne	 .L11
.L10:
	cmpq	$3, %r9
	jb	 .L0
.L12:
	movl	(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	imull	%eax, %eax
	movl	%eax, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	imull	%eax, %eax
	movl	%eax, 4(%rdx,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	imull	%eax, %eax
	movl	%eax, 8(%rdx,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	subl	%r11d, %eax
	imull	%eax, %eax
	movl	%eax, 12(%rdx,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r8
	jne	 .L12
	jmp	 .L0
.L3:
	movdqa	, %xmm0 <multiply_min_diff+0x27c>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	 .L13
	jmp	 .L5
.L9:
	movl	%r8d, %ecx
	andl	$-8, %ecx
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L14
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L15:
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm1, (%rdx,%rsi,4)
	movdqu	%xmm2, 16(%rdx,%rsi,4)
	movdqu	32(%rdi,%rsi,4), %xmm1
	movdqu	48(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm1, 32(%rdx,%rsi,4)
	movdqu	%xmm2, 48(%rdx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %r10
	jne	 .L15
	testb	$1, %r9b
	je	 .L16
.L18:
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	pshufd	$245, %xmm2, %xmm0
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	movdqu	%xmm1, (%rdx,%rsi,4)
	movdqu	%xmm2, 16(%rdx,%rsi,4)
.L16:
	cmpq	%r8, %rcx
	jne	 .L17
.L0:
	retq
.L14:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L18
	jmp	 .L16