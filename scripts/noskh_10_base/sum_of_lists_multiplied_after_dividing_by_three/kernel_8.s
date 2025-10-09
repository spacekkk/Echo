sum_of_lists_multiplied_after_dividing_by_three:
	.cfi_startproc
	pushq	%rbx
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	xorl	%ecx, %ecx
	andq	$-8, %r8
	je	 .L1
	nopl	(%rax)
.L2:
	movslq	(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	(%rdi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	movslq	4(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	4(%rdi,%rcx,4), %eax
	movl	%eax, 4(%rdi,%rcx,4)
	movslq	8(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	8(%rdi,%rcx,4), %eax
	movl	%eax, 8(%rdi,%rcx,4)
	movslq	12(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	12(%rdi,%rcx,4), %eax
	movl	%eax, 12(%rdi,%rcx,4)
	movslq	16(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	16(%rdi,%rcx,4), %eax
	movl	%eax, 16(%rdi,%rcx,4)
	movslq	20(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	20(%rdi,%rcx,4), %eax
	movl	%eax, 20(%rdi,%rcx,4)
	movslq	24(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	24(%rdi,%rcx,4), %eax
	movl	%eax, 24(%rdi,%rcx,4)
	movslq	28(%rsi,%rcx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %r9
	shrq	$63, %r9
	shrq	$32, %rax
	addl	%r9d, %eax
	imull	28(%rdi,%rcx,4), %eax
	movl	%eax, 28(%rdi,%rcx,4)
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L1:
	cmpq	%rdx, %rcx
	jae	 .L0
	movq	%rdx, %r8
	subq	%rcx, %r8
	cmpq	$8, %r8
	jb	 .L3
	leaq	(%rdi,%rcx,4), %r9
	leaq	(%rsi,%rdx,4), %rax
	cmpq	%rax, %r9
	jae	 .L4
	leaq	(%rdi,%rdx,4), %r9
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%r9, %rax
	jae	 .L4
.L3:
	movq	%rcx, %rbx
.L8:
	movl	%edx, %ecx
	subl	%ebx, %ecx
	movq	%rbx, %r8
	notq	%r8
	testb	$1, %cl
	je	 .L5
	movslq	(%rsi,%rbx,4), %rcx
	imulq	$1431655766, %rcx, %rcx
	movq	%rcx, %r9
	shrq	$63, %r9
	shrq	$32, %rcx
	addl	%r9d, %ecx
	imull	(%rdi,%rbx,4), %ecx
	movl	%ecx, (%rdi,%rbx,4)
	addq	$1, %rbx
.L5:
	addq	%rdx, %r8
	je	 .L0
	nopl	(%rax,%rax)
.L6:
	movslq	(%rsi,%rbx,4), %rcx
	imulq	$1431655766, %rcx, %rcx
	movq	%rcx, %rax
	shrq	$63, %rax
	shrq	$32, %rcx
	addl	%eax, %ecx
	imull	(%rdi,%rbx,4), %ecx
	movl	%ecx, (%rdi,%rbx,4)
	movslq	4(%rsi,%rbx,4), %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %rcx
	shrq	$63, %rcx
	shrq	$32, %rax
	addl	%ecx, %eax
	imull	4(%rdi,%rbx,4), %eax
	movl	%eax, 4(%rdi,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %rdx
	jne	 .L6
	jmp	 .L0
.L4:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	(%rcx,%r9), %rbx
	leaq	(%rsi,%rcx,4), %r10
	addq	$16, %r10
	leaq	(%rdi,%rcx,4), %r11
	addq	$16, %r11
	xorl	%ecx, %ecx
	movdqa	, %xmm0 <sum_of_lists_multiplied_after_dividing_by_three+0x234>
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movdqu	-16(%r10,%rcx,4), %xmm1
	movdqu	(%r10,%rcx,4), %xmm2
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
	pshufd	$245, %xmm2, %xmm1
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm2
	movdqa	%xmm2, %xmm1
	psrld	$31, %xmm1
	paddd	%xmm2, %xmm1
	movdqu	-16(%r11,%rcx,4), %xmm2
	movdqu	(%r11,%rcx,4), %xmm4
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm4, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm3, -16(%r11,%rcx,4)
	movdqu	%xmm1, (%r11,%rcx,4)
	addq	$8, %rcx
	cmpq	%rcx, %r9
	jne	 .L7
	cmpq	%r9, %r8
	jne	 .L8
.L0:
	popq	%rbx
	retq