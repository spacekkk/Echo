	.text
	.file	"ref.c"
	.globl	search
	.p2align	4, 0x90
	.type	search,@function
search:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_1
	cmpl	$1, %r8d
	jne	.LBB0_8
	movl	$-1, %eax
	xorl	%edx, %edx
.LBB0_4:
	testb	$1, %r8b
	je	.LBB0_7
	cmpl	$-1, %eax
	je	.LBB0_6
.LBB0_7:
	retq
.LBB0_1:
	movl	$-1, %eax
	retq
.LBB0_8:
	movl	%r8d, %ecx
	andl	$2147483646, %ecx
	movl	$-1, %eax
	xorl	%edx, %edx
	jmp	.LBB0_9
.LBB0_15:
	movl	$-1, %eax
	.p2align	4, 0x90
.LBB0_16:
	addq	$2, %rdx
	cmpq	%rdx, %rcx
	je	.LBB0_4
.LBB0_9:
	cmpl	$-1, %eax
	jne	.LBB0_12
	movl	%edx, %eax
	cmpl	%esi, (%rdi,%rdx,4)
	je	.LBB0_12
	movl	$-1, %eax
	.p2align	4, 0x90
.LBB0_12:
	cmpl	$-1, %eax
	jne	.LBB0_16
	cmpl	%esi, 4(%rdi,%rdx,4)
	jne	.LBB0_15
	leal	1(%rdx), %eax
	jmp	.LBB0_16
.LBB0_6:
	cmpl	%esi, (%rdi,%rdx,4)
	movl	$-1, %eax
	cmovel	%edx, %eax
	retq
.Lfunc_end0:
	.size	search, .Lfunc_end0-search

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
