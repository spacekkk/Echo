	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	10000
	.long	10000
	.long	10000
	.long	10000
	.text
	.globl	multiply_min_diff
	.p2align	4, 0x90
	.type	multiply_min_diff,@function
multiply_min_diff:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_28
	cmpl	$8, %r8d
	jae	.LBB0_3
	movl	$10000, %r11d
	xorl	%r9d, %r9d
	jmp	.LBB0_9
.LBB0_3:
	movl	%r8d, %r9d
	andl	$2147483640, %r9d
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	.LBB0_17
	movq	%r10, %r11
	andq	$-2, %r11
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	.p2align	4, 0x90
.LBB0_5:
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
	jne	.LBB0_5
	testb	$1, %r10b
	je	.LBB0_8
.LBB0_7:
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
.LBB0_8:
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
	je	.LBB0_11
.LBB0_9:
	movl	%r11d, %eax
	.p2align	4, 0x90
.LBB0_10:
	movl	(%rdi,%r9,4), %r11d
	subl	(%rsi,%r9,4), %r11d
	cmpl	%eax, %r11d
	cmovgel	%eax, %r11d
	addq	$1, %r9
	movl	%r11d, %eax
	cmpq	%r9, %r8
	jne	.LBB0_10
.LBB0_11:
	testl	%edx, %edx
	jle	.LBB0_28
	cmpl	$8, %r8d
	jb	.LBB0_13
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rcx, %rax
	jbe	.LBB0_18
	leaq	(%rcx,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	.LBB0_18
.LBB0_13:
	xorl	%edx, %edx
.LBB0_24:
	movq	%rdx, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %rsi
	andq	$3, %rsi
	je	.LBB0_26
	.p2align	4, 0x90
.LBB0_25:
	movl	(%rdi,%rdx,4), %eax
	subl	%r11d, %eax
	movl	%eax, (%rcx,%rdx,4)
	addq	$1, %rdx
	addq	$-1, %rsi
	jne	.LBB0_25
.LBB0_26:
	cmpq	$3, %r9
	jb	.LBB0_28
	.p2align	4, 0x90
.LBB0_27:
	movl	(%rdi,%rdx,4), %eax
	subl	%r11d, %eax
	movl	%eax, (%rcx,%rdx,4)
	movl	4(%rdi,%rdx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 4(%rcx,%rdx,4)
	movl	8(%rdi,%rdx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 8(%rcx,%rdx,4)
	movl	12(%rdi,%rdx,4), %eax
	subl	%r11d, %eax
	movl	%eax, 12(%rcx,%rdx,4)
	addq	$4, %rdx
	cmpq	%rdx, %r8
	jne	.LBB0_27
	jmp	.LBB0_28
.LBB0_17:
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r10b
	jne	.LBB0_7
	jmp	.LBB0_8
.LBB0_18:
	movl	%r8d, %edx
	andl	$2147483640, %edx
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rdx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	.LBB0_29
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB0_20:
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rcx,%rsi,4)
	movdqu	%xmm2, 16(%rcx,%rsi,4)
	movdqu	32(%rdi,%rsi,4), %xmm1
	movdqu	48(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, 32(%rcx,%rsi,4)
	movdqu	%xmm2, 48(%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %r10
	jne	.LBB0_20
	testb	$1, %r9b
	je	.LBB0_23
.LBB0_22:
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rcx,%rsi,4)
	movdqu	%xmm2, 16(%rcx,%rsi,4)
.LBB0_23:
	cmpq	%r8, %rdx
	jne	.LBB0_24
.LBB0_28:
	retq
.LBB0_29:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	.LBB0_22
	jmp	.LBB0_23
.Lfunc_end0:
	.size	multiply_min_diff, .Lfunc_end0-multiply_min_diff

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
