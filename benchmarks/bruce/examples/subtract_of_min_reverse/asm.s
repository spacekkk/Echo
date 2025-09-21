	.text
	.file	"ref.c"
	.globl	subtract_of_min_reverse
	.p2align	4, 0x90
	.type	subtract_of_min_reverse,@function
subtract_of_min_reverse:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovgl	%ecx, %r8d
	jle	.LBB0_16
	cmpl	$8, %r8d
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_11
.LBB0_3:
	leaq	-1(%r8), %r10
	leal	-1(%rcx), %r9d
	movl	%r9d, %ebp
	subl	%r10d, %ebp
	xorl	%r12d, %r12d
	cmpl	%r9d, %ebp
	jg	.LBB0_11
	shrq	$32, %r10
	jne	.LBB0_11
	leaq	(%rdx,%r8,4), %rax
	leal	-1(%rcx), %ebp
	movslq	%ebp, %rbp
	leaq	1(%rbp), %rbx
	subq	%r8, %rbx
	leaq	(%rdi,%rbx,4), %rbx
	leaq	(%rdi,%rbp,4), %rbp
	addq	$4, %rbp
	leaq	(%rdi,%r8,4), %r10
	cmpq	%rdx, %rbp
	seta	%r14b
	cmpq	%rax, %rbx
	setb	%bl
	cmpq	%rdx, %r10
	seta	%r10b
	leaq	(%rsi,%r8,4), %rbp
	cmpq	%rdi, %rax
	seta	%r15b
	cmpq	%rdx, %rbp
	seta	%r11b
	cmpq	%rsi, %rax
	seta	%bpl
	xorl	%r12d, %r12d
	testb	%bl, %r14b
	jne	.LBB0_11
	andb	%r15b, %r10b
	jne	.LBB0_11
	andb	%bpl, %r11b
	jne	.LBB0_11
	movl	%r8d, %r12d
	andl	$2147483640, %r12d
	xorl	%r10d, %r10d
	.p2align	4, 0x90
.LBB0_9:
	movdqu	(%rdi,%r10,4), %xmm0
	movdqu	16(%rdi,%r10,4), %xmm1
	movslq	%r9d, %r9
	movdqu	-28(%rdi,%r9,4), %xmm2
	movdqu	-12(%rdi,%r9,4), %xmm3
	pshufd	$27, %xmm3, %xmm3
	pshufd	$27, %xmm2, %xmm2
	movdqu	(%rsi,%r10,4), %xmm4
	movdqu	16(%rsi,%r10,4), %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm3, %xmm6
	pand	%xmm6, %xmm3
	pandn	%xmm4, %xmm6
	por	%xmm3, %xmm6
	psubd	%xmm6, %xmm0
	movdqa	%xmm5, %xmm3
	pcmpgtd	%xmm2, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm5, %xmm3
	por	%xmm2, %xmm3
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, (%rdx,%r10,4)
	movdqu	%xmm1, 16(%rdx,%r10,4)
	addq	$8, %r10
	addl	$-8, %r9d
	cmpq	%r10, %r12
	jne	.LBB0_9
	cmpq	%r8, %r12
	je	.LBB0_16
.LBB0_11:
	movq	%r12, %r9
	notq	%r9
	testb	$1, %r8b
	je	.LBB0_13
	movl	%r12d, %ebp
	notl	%ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	(%rsi,%r12,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	(%rdi,%r12,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, (%rdx,%r12,4)
	orq	$1, %r12
.LBB0_13:
	addq	%r8, %r9
	je	.LBB0_16
	subl	%r12d, %ecx
	addl	$-2, %ecx
	.p2align	4, 0x90
.LBB0_15:
	movl	(%rdi,%r12,4), %ebp
	leal	1(%rcx), %ebx
	movslq	%ebx, %rbx
	movl	(%rdi,%rbx,4), %ebx
	movl	(%rsi,%r12,4), %eax
	cmpl	%eax, %ebx
	cmovll	%ebx, %eax
	subl	%eax, %ebp
	movl	%ebp, (%rdx,%r12,4)
	movl	4(%rdi,%r12,4), %eax
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %ebp
	movl	4(%rsi,%r12,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	subl	%ebx, %eax
	movl	%eax, 4(%rdx,%r12,4)
	addq	$2, %r12
	addl	$-2, %ecx
	cmpq	%r12, %r8
	jne	.LBB0_15
.LBB0_16:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	subtract_of_min_reverse, .Lfunc_end0-subtract_of_min_reverse

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
