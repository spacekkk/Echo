sum_and_multiply:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$8, %edx
	jae	 .L1
	xorl	%r11d, %r11d
	jmp	 .L2
.L1:
	movl	%r8d, %r11d
	andl	$-8, %r11d
	leaq	-8(%r11), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L3
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%ecx, %ecx
	movdqa	, %xmm0 <sum_and_multiply+0x48>
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rcx,4), %xmm3
	movdqu	16(%rdi,%rcx,4), %xmm4
	movdqu	32(%rdi,%rcx,4), %xmm2
	movdqu	48(%rdi,%rcx,4), %xmm1
	pshufd	$245, %xmm3, %xmm5
	pxor	%xmm6, %xmm6
	pcmpgtd	%xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$237, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm3
	pand	%xmm0, %xmm6
	psubd	%xmm6, %xmm3
	movdqa	%xmm3, %xmm5
	psrld	$31, %xmm5
	paddd	%xmm3, %xmm5
	pshufd	$245, %xmm4, %xmm3
	pxor	%xmm6, %xmm6
	pcmpgtd	%xmm4, %xmm6
	pmuludq	%xmm0, %xmm4
	pshufd	$237, %xmm4, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	pand	%xmm0, %xmm6
	psubd	%xmm6, %xmm4
	movdqa	%xmm4, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm4, %xmm3
	movdqu	%xmm5, (%rdi,%rcx,4)
	movdqu	%xmm3, 16(%rdi,%rcx,4)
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
	pshufd	$245, %xmm1, %xmm2
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	movdqa	%xmm1, %xmm2
	psrld	$31, %xmm2
	paddd	%xmm1, %xmm2
	movdqu	%xmm3, 32(%rdi,%rcx,4)
	movdqu	%xmm2, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r10
	jne	 .L4
	testb	$1, %r9b
	je	 .L5
.L13:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	movdqa	, %xmm0 <sum_and_multiply+0x189>
	pshufd	$245, %xmm1, %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pxor	%xmm3, %xmm3
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	movdqa	%xmm1, %xmm4
	psrld	$31, %xmm4
	paddd	%xmm1, %xmm4
	pshufd	$245, %xmm2, %xmm1
	pcmpgtd	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	pand	%xmm0, %xmm3
	psubd	%xmm3, %xmm2
	movdqa	%xmm2, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	%xmm4, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
.L5:
	cmpq	%r8, %r11
	je	 .L6
	nopl	(%rax)
.L2:
	movslq	(%rdi,%r11,4), %rcx
	imulq	$1431655766, %rcx, %rcx
	movq	%rcx, %rax
	shrq	$63, %rax
	shrq	$32, %rcx
	addl	%eax, %ecx
	movl	%ecx, (%rdi,%r11,4)
	addq	$1, %r11
	cmpq	%r11, %r8
	jne	 .L2
.L6:
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L7
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L8
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L8
.L7:
	xorl	%r11d, %r11d
.L17:
	movq	%r11, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %rcx
	andq	$3, %rcx
	je	 .L9
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	movl	(%rdi,%r11,4), %eax
	imull	(%rsi,%r11,4), %eax
	movl	%eax, (%rdi,%r11,4)
	addq	$1, %r11
	addq	$-1, %rcx
	jne	 .L10
.L9:
	cmpq	$3, %r9
	jb	 .L11
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L12:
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
	jne	 .L12
	jmp	 .L11
.L3:
	xorl	%ecx, %ecx
	testb	$1, %r9b
	jne	 .L13
	jmp	 .L5
.L8:
	movl	%r8d, %r11d
	andl	$-8, %r11d
	leaq	-8(%r11), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L14
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L15:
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
	jne	 .L15
	testb	$1, %r9b
	je	 .L16
.L25:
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
.L16:
	cmpq	%r8, %r11
	jne	 .L17
.L11:
	testl	%edx, %edx
	jle	 .L0
	cmpl	$4, %edx
	jae	 .L18
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	 .L19
.L0:
	xorl	%eax, %eax
	retq
.L18:
	movl	%r8d, %ecx
	andl	$-4, %ecx
	leaq	-4(%rcx), %rdx
	movq	%rdx, %rax
	shrq	$2, %rax
	addq	$1, %rax
	testq	%rdx, %rdx
	je	 .L20
	movq	%rax, %rsi
	andq	$-2, %rsi
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	nopw	(%rax,%rax)
.L21:
	movq	(%rdi,%rdx,4), %xmm2
	movq	8(%rdi,%rdx,4), %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm2, %xmm4
	punpckldq	%xmm4, %xmm2
	paddq	%xmm0, %xmm2
	pxor	%xmm0, %xmm0
	pcmpgtd	%xmm3, %xmm0
	punpckldq	%xmm0, %xmm3
	paddq	%xmm1, %xmm3
	movq	16(%rdi,%rdx,4), %xmm0
	movq	24(%rdi,%rdx,4), %xmm1
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm0, %xmm4
	punpckldq	%xmm4, %xmm0
	paddq	%xmm2, %xmm0
	pxor	%xmm2, %xmm2
	pcmpgtd	%xmm1, %xmm2
	punpckldq	%xmm2, %xmm1
	paddq	%xmm3, %xmm1
	addq	$8, %rdx
	addq	$-2, %rsi
	jne	 .L21
	testb	$1, %al
	je	 .L22
.L24:
	movq	(%rdi,%rdx,4), %xmm2
	movq	8(%rdi,%rdx,4), %xmm3
	pxor	%xmm4, %xmm4
	pxor	%xmm5, %xmm5
	pcmpgtd	%xmm2, %xmm5
	punpckldq	%xmm5, %xmm2
	paddq	%xmm2, %xmm0
	pcmpgtd	%xmm3, %xmm4
	punpckldq	%xmm4, %xmm3
	paddq	%xmm3, %xmm1
.L22:
	paddq	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddq	%xmm0, %xmm1
	movq	%xmm1, %rax
	cmpq	%r8, %rcx
	je	 .L23
	nopw	(%rax,%rax)
.L19:
	movslq	(%rdi,%rcx,4), %rdx
	addq	%rdx, %rax
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	 .L19
.L23:
	retq
.L20:
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	testb	$1, %al
	jne	 .L24
	jmp	 .L22
.L14:
	xorl	%ecx, %ecx
	testb	$1, %r9b
	jne	 .L25
	jmp	 .L16