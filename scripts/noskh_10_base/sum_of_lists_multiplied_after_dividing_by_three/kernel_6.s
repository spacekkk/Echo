sum_of_lists_multiplied_after_dividing_by_three:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$4, %edx
	jae	 .L1
	xorl	%r10d, %r10d
	jmp	 .L2
.L1:
	movl	%r8d, %r10d
	andl	$-4, %r10d
	leaq	(,%r8,4), %r9
	andq	$-16, %r9
	xorl	%ecx, %ecx
	movdqa	, %xmm0 <sum_of_lists_multiplied_after_dividing_by_three+0x35>
	pxor	%xmm1, %xmm1
	pcmpeqd	%xmm2, %xmm2
	nopl	(%rax)
.L3:
	movdqu	(%rdi,%rcx), %xmm3
	movdqa	%xmm3, %xmm4
	pmuludq	%xmm0, %xmm4
	pshufd	$237, %xmm4, %xmm4
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm0, %xmm5
	pshufd	$237, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm4
	pxor	%xmm5, %xmm5
	pcmpgtd	%xmm3, %xmm5
	pand	%xmm0, %xmm5
	psubd	%xmm5, %xmm4
	movdqa	%xmm4, %xmm5
	psrld	$31, %xmm5
	paddd	%xmm4, %xmm5
	movdqa	%xmm5, %xmm4
	paddd	%xmm5, %xmm4
	paddd	%xmm5, %xmm4
	psubd	%xmm4, %xmm3
	pcmpeqd	%xmm1, %xmm3
	paddd	%xmm5, %xmm3
	psubd	%xmm2, %xmm3
	movdqu	%xmm3, (%rdi,%rcx)
	addq	$16, %rcx
	cmpq	%rcx, %r9
	jne	 .L3
	cmpq	%r8, %r10
	je	 .L4
.L2:
	movslq	(%rdi,%r10,4), %r9
	imulq	$1431655766, %r9, %rax
	movq	%rax, %rcx
	shrq	$63, %rcx
	shrq	$32, %rax
	addl	%ecx, %eax
	imull	$2863311531, %r9d, %ecx
	addl	$715827882, %ecx
	cmpl	$1431655765, %ecx
	sbbl	$-1, %eax
	movl	%eax, (%rdi,%r10,4)
	addq	$1, %r10
	cmpq	%r10, %r8
	jne	 .L2
.L4:
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L5
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L6
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L6
.L5:
	xorl	%r11d, %r11d
.L14:
	movq	%r11, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %rcx
	andq	$3, %rcx
	je	 .L7
	nopw	(%rax,%rax)
.L8:
	movl	(%rdi,%r11,4), %eax
	imull	(%rsi,%r11,4), %eax
	movl	%eax, (%rdi,%r11,4)
	addq	$1, %r11
	addq	$-1, %rcx
	jne	 .L8
.L7:
	cmpq	$3, %r9
	jb	 .L9
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	movl	(%rdi,%r11,4), %eax
	imull	(%rsi,%r11,4), %eax
	movl	4(%rdi,%r11,4), %ecx
	movl	%eax, (%rdi,%r11,4)
	imull	4(%rsi,%r11,4), %ecx
	movl	%ecx, 4(%rdi,%r11,4)
	movl	8(%rdi,%r11,4), %eax
	imull	8(%rsi,%r11,4), %eax
	movl	%eax, 8(%rdi,%r11,4)
	movl	12(%rdi,%r11,4), %eax
	imull	12(%rsi,%r11,4), %eax
	movl	%eax, 12(%rdi,%r11,4)
	addq	$4, %r11
	cmpq	%r11, %r8
	jne	 .L10
	jmp	 .L9
.L6:
	movl	%r8d, %r11d
	andl	$-8, %r11d
	leaq	-8(%r11), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L11
	movabsq	$4611686018427387900, %r10
	orq	$2, %r10
	andq	%r9, %r10
	xorl	%ecx, %ecx
	nopl	(%rax)
.L12:
	movdqu	(%rsi,%rcx,4), %xmm1
	movdqu	16(%rsi,%rcx,4), %xmm2
	movdqu	(%rdi,%rcx,4), %xmm3
	movdqu	16(%rdi,%rcx,4), %xmm4
	movdqu	32(%rdi,%rcx,4), %xmm5
	movdqu	48(%rdi,%rcx,4), %xmm0
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	pshufd	$245, %xmm4, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm4
	movdqu	%xmm3, (%rdi,%rcx,4)
	movdqu	%xmm4, 16(%rdi,%rcx,4)
	movdqu	32(%rsi,%rcx,4), %xmm1
	movdqu	48(%rsi,%rcx,4), %xmm2
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm4, 32(%rdi,%rcx,4)
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r10
	jne	 .L12
	testb	$1, %r9b
	je	 .L13
.L23:
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm3, 16(%rdi,%rcx,4)
.L13:
	cmpq	%r8, %r11
	jne	 .L14
.L9:
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jae	 .L15
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L16
.L0:
	xorl	%eax, %eax
	retq
.L15:
	movl	%r8d, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rcx
	movq	%rcx, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movl	%esi, %eax
	andl	$3, %eax
	cmpq	$24, %rcx
	jae	 .L17
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	jmp	 .L18
.L17:
	andq	$-4, %rsi
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L19:
	movdqu	(%rdi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rdi,%rcx,4), %xmm1
	movdqu	48(%rdi,%rcx,4), %xmm3
	movdqu	64(%rdi,%rcx,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	80(%rdi,%rcx,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	96(%rdi,%rcx,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	112(%rdi,%rcx,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rcx
	addq	$-4, %rsi
	jne	 .L19
.L18:
	testq	%rax, %rax
	je	 .L20
	leaq	(%rdi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %rax
	xorl	%esi, %esi
	nopl	(%rax)
.L21:
	movdqu	-16(%rcx,%rsi), %xmm2
	paddd	%xmm2, %xmm0
	movdqu	(%rcx,%rsi), %xmm2
	paddd	%xmm2, %xmm1
	addq	$32, %rsi
	cmpq	%rsi, %rax
	jne	 .L21
.L20:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %rdx
	je	 .L22
	nopl	(%rax,%rax)
.L16:
	addl	(%rdi,%rdx,4), %eax
	addq	$1, %rdx
	cmpq	%rdx, %r8
	jne	 .L16
.L22:
	retq
.L11:
	xorl	%ecx, %ecx
	testb	$1, %r9b
	jne	 .L23
	jmp	 .L13