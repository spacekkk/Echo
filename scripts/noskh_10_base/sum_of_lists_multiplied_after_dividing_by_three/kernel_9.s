sum_of_lists_multiplied_after_dividing_by_three:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$4, %edx
	jb	 .L1
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
.L1:
	xorl	%r11d, %r11d
	nopl	(%rax)
.L3:
	movslq	(%rdi,%r11,4), %rcx
	imulq	$1431655766, %rcx, %rcx
	movq	%rcx, %rax
	shrq	$63, %rax
	shrq	$32, %rcx
	addl	%eax, %ecx
	movslq	(%rsi,%r11,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	%ecx, %eax
	movl	%eax, (%rdi,%r11,4)
	addq	$1, %r11
	cmpq	%r11, %r8
	jne	 .L3
.L11:
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jae	 .L4
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	 .L5
.L0:
	xorl	%eax, %eax
	retq
.L4:
	movl	%r8d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rdx
	movq	%rdx, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movl	%esi, %eax
	andl	$3, %eax
	cmpq	$24, %rdx
	jae	 .L6
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	jmp	 .L7
.L2:
	movl	%r8d, %r11d
	andl	$-4, %r11d
	leaq	-4(%r11), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L8
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%ecx, %ecx
	movdqa	, %xmm0 <sum_of_lists_multiplied_after_dividing_by_three+0xe9>
	nopl	(%rax)
.L9:
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm1
	pshufd	$245, %xmm2, %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm2
	movdqa	%xmm2, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm2, %xmm3
	movdqu	(%rsi,%rcx,4), %xmm2
	pshufd	$245, %xmm2, %xmm4
	pxor	%xmm5, %xmm5
	pcmpgtd	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm4
	pshufd	$237, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pand	%xmm0, %xmm5
	psubd	%xmm5, %xmm2
	movdqa	%xmm2, %xmm4
	psrld	$31, %xmm4
	paddd	%xmm2, %xmm4
	pshufd	$245, %xmm4, %xmm2
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm4
	movdqu	%xmm4, (%rdi,%rcx,4)
	pshufd	$245, %xmm1, %xmm2
	pxor	%xmm3, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pand	%xmm0, %xmm3
	psubd	%xmm3, %xmm1
	movdqa	%xmm1, %xmm2
	psrld	$31, %xmm2
	paddd	%xmm1, %xmm2
	movdqu	16(%rsi,%rcx,4), %xmm1
	pshufd	$245, %xmm1, %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	movdqa	%xmm1, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm1, %xmm3
	pshufd	$245, %xmm3, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm3
	movdqu	%xmm3, 16(%rdi,%rcx,4)
	addq	$8, %rcx
	addq	$-2, %r10
	jne	 .L9
	testb	$1, %r9b
	je	 .L10
.L16:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqa	, %xmm0 <sum_of_lists_multiplied_after_dividing_by_three+0x256>
	pshufd	$245, %xmm1, %xmm2
	pxor	%xmm3, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pxor	%xmm2, %xmm2
	pand	%xmm0, %xmm3
	psubd	%xmm3, %xmm1
	movdqa	%xmm1, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm1, %xmm3
	movdqu	(%rsi,%rcx,4), %xmm1
	pshufd	$245, %xmm1, %xmm4
	pcmpgtd	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm4
	pshufd	$237, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm1
	pand	%xmm0, %xmm2
	psubd	%xmm2, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx,4)
.L10:
	cmpq	%r8, %r11
	jne	 .L3
	jmp	 .L11
.L6:
	andq	$-4, %rsi
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	nopl	(%rax)
.L12:
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rdi,%rdx,4), %xmm1
	movdqu	48(%rdi,%rdx,4), %xmm3
	movdqu	64(%rdi,%rdx,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	80(%rdi,%rdx,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	96(%rdi,%rdx,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	112(%rdi,%rdx,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	addq	$-4, %rsi
	jne	 .L12
.L7:
	testq	%rax, %rax
	je	 .L13
	leaq	(%rdi,%rdx,4), %rdx
	addq	$16, %rdx
	shlq	$5, %rax
	xorl	%esi, %esi
	nopl	(%rax)
.L14:
	movdqu	-16(%rdx,%rsi), %xmm2
	paddd	%xmm2, %xmm0
	movdqu	(%rdx,%rsi), %xmm2
	paddd	%xmm2, %xmm1
	addq	$32, %rsi
	cmpq	%rsi, %rax
	jne	 .L14
.L13:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %rcx
	je	 .L15
	nopl	(%rax,%rax)
.L5:
	addl	(%rdi,%rcx,4), %eax
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	 .L5
.L15:
	retq
.L8:
	xorl	%ecx, %ecx
	testb	$1, %r9b
	jne	 .L16
	jmp	 .L10