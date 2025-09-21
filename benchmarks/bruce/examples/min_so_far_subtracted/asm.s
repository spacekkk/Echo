	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	1
	.long	1
	.long	1
	.long	1
	.text
	.globl	min_so_far_subtracted
	.p2align	4, 0x90
	.type	min_so_far_subtracted,@function
min_so_far_subtracted:
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%rax
	movl	%ecx, %eax
	movq	%rsp, %r11
	leaq	15(,%rax,4), %r10
	andq	$-16, %r10
	subq	%r10, %r11
	movq	%r11, %rsp
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r8d
	jle	.LBB0_34
	cmpl	$8, %r8d
	jae	.LBB0_4
	xorl	%edi, %edi
	jmp	.LBB0_3
.LBB0_4:
	movl	%r8d, %edi
	andl	$2147483640, %edi
	leaq	-8(%rdi), %rbx
	movq	%rbx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r9d
	andl	$7, %r9d
	cmpq	$56, %rbx
	jae	.LBB0_6
	xorl	%ebx, %ebx
	jmp	.LBB0_8
.LBB0_6:
	movabsq	$4611686018427387902, %rbx
	addq	$-6, %rbx
	andq	%rbx, %rax
	xorl	%ebx, %ebx
	movdqa	.LCPI0_0(%rip), %xmm0
	.p2align	4, 0x90
.LBB0_7:
	movdqa	%xmm0, (%r11,%rbx,4)
	movdqa	%xmm0, 16(%r11,%rbx,4)
	movdqa	%xmm0, 32(%r11,%rbx,4)
	movdqa	%xmm0, 48(%r11,%rbx,4)
	movdqa	%xmm0, 64(%r11,%rbx,4)
	movdqa	%xmm0, 80(%r11,%rbx,4)
	movdqa	%xmm0, 96(%r11,%rbx,4)
	movdqa	%xmm0, 112(%r11,%rbx,4)
	movdqa	%xmm0, 128(%r11,%rbx,4)
	movdqa	%xmm0, 144(%r11,%rbx,4)
	movdqa	%xmm0, 160(%r11,%rbx,4)
	movdqa	%xmm0, 176(%r11,%rbx,4)
	movdqa	%xmm0, 192(%r11,%rbx,4)
	movdqa	%xmm0, 208(%r11,%rbx,4)
	movdqa	%xmm0, 224(%r11,%rbx,4)
	movdqa	%xmm0, 240(%r11,%rbx,4)
	addq	$64, %rbx
	addq	$-8, %rax
	jne	.LBB0_7
.LBB0_8:
	testq	%r9, %r9
	je	.LBB0_11
	leaq	(%r11,%rbx,4), %rax
	addq	$16, %rax
	shlq	$5, %r9
	xorl	%ebx, %ebx
	movdqa	.LCPI0_0(%rip), %xmm0
	.p2align	4, 0x90
.LBB0_10:
	movdqa	%xmm0, -16(%rax,%rbx)
	movdqa	%xmm0, (%rax,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r9
	jne	.LBB0_10
.LBB0_11:
	cmpq	%r8, %rdi
	je	.LBB0_12
	.p2align	4, 0x90
.LBB0_3:
	movl	$1, (%r11,%rdi,4)
	addq	$1, %rdi
	cmpq	%rdi, %r8
	jne	.LBB0_3
.LBB0_12:
	movq	%rsp, %r9
	subq	%r10, %r9
	movq	%r9, %rsp
	testl	%ecx, %ecx
	jle	.LBB0_34
	cmpl	$8, %r8d
	jae	.LBB0_16
	xorl	%edi, %edi
	jmp	.LBB0_15
.LBB0_16:
	movl	%r8d, %edi
	andl	$2147483640, %edi
	leaq	-8(%rdi), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	.LBB0_17
	movq	%r10, %rbx
	andq	$-2, %rbx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_19:
	movdqa	(%r11,%rax,4), %xmm0
	movdqa	16(%r11,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm4, (%r9,%rax,4)
	movdqa	%xmm0, 16(%r9,%rax,4)
	movdqa	32(%r11,%rax,4), %xmm0
	movdqa	48(%r11,%rax,4), %xmm1
	movdqu	32(%rsi,%rax,4), %xmm2
	movdqu	48(%rsi,%rax,4), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm4, 32(%r9,%rax,4)
	movdqa	%xmm0, 48(%r9,%rax,4)
	addq	$16, %rax
	addq	$-2, %rbx
	jne	.LBB0_19
	testb	$1, %r10b
	je	.LBB0_22
.LBB0_21:
	movdqa	(%r11,%rax,4), %xmm0
	movdqa	16(%r11,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm4, (%r9,%rax,4)
	movdqa	%xmm0, 16(%r9,%rax,4)
.LBB0_22:
	cmpq	%r8, %rdi
	je	.LBB0_23
	.p2align	4, 0x90
.LBB0_15:
	movl	(%r11,%rdi,4), %eax
	movl	(%rsi,%rdi,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	movl	%ebx, (%r9,%rdi,4)
	addq	$1, %rdi
	cmpq	%rdi, %r8
	jne	.LBB0_15
.LBB0_23:
	testl	%ecx, %ecx
	jle	.LBB0_34
	cmpl	$8, %r8d
	jae	.LBB0_26
	xorl	%eax, %eax
	jmp	.LBB0_33
.LBB0_26:
	movl	%r8d, %eax
	andl	$2147483640, %eax
	leaq	-8(%rax), %rcx
	movq	%rcx, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	testq	%rcx, %rcx
	je	.LBB0_27
	movq	%rsi, %rdi
	andq	$-2, %rdi
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_29:
	movdqa	(%r11,%rcx,4), %xmm0
	movdqa	16(%r11,%rcx,4), %xmm1
	psubd	(%r9,%rcx,4), %xmm0
	psubd	16(%r9,%rcx,4), %xmm1
	movdqu	%xmm0, (%rdx,%rcx,4)
	movdqu	%xmm1, 16(%rdx,%rcx,4)
	movdqa	32(%r11,%rcx,4), %xmm0
	movdqa	48(%r11,%rcx,4), %xmm1
	psubd	32(%r9,%rcx,4), %xmm0
	psubd	48(%r9,%rcx,4), %xmm1
	movdqu	%xmm0, 32(%rdx,%rcx,4)
	movdqu	%xmm1, 48(%rdx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rdi
	jne	.LBB0_29
	testb	$1, %sil
	je	.LBB0_32
.LBB0_31:
	movdqa	(%r11,%rcx,4), %xmm0
	movdqa	16(%r11,%rcx,4), %xmm1
	psubd	(%r9,%rcx,4), %xmm0
	psubd	16(%r9,%rcx,4), %xmm1
	movdqu	%xmm0, (%rdx,%rcx,4)
	movdqu	%xmm1, 16(%rdx,%rcx,4)
.LBB0_32:
	cmpq	%r8, %rax
	je	.LBB0_34
	.p2align	4, 0x90
.LBB0_33:
	movl	(%r11,%rax,4), %ecx
	subl	(%r9,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r8
	jne	.LBB0_33
.LBB0_34:
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.LBB0_17:
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	.LBB0_21
	jmp	.LBB0_22
.LBB0_27:
	xorl	%ecx, %ecx
	testb	$1, %sil
	jne	.LBB0_31
	jmp	.LBB0_32
.Lfunc_end0:
	.size	min_so_far_subtracted, .Lfunc_end0-min_so_far_subtracted

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
