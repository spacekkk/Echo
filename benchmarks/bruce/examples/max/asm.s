	.text
	.file	"ref.c"
	.globl	max
	.p2align	4, 0x90
	.type	max,@function
max:
	xorl	%r8d, %r8d
	testl	%esi, %esi
	cmovgl	%esi, %r8d
	jle	.LBB0_1
	leaq	-1(%r8), %rax
	movl	%r8d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	.LBB0_7
	movl	$-1, %eax
	movl	$-2147483648, %esi
	xorl	%edx, %edx
	jmp	.LBB0_4
.LBB0_1:
	movl	$-1, %eax
	retq
.LBB0_7:
	andl	$2147483644, %r8d
	movl	$-1, %eax
	movl	$-2147483648, %esi
	xorl	%edx, %edx
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_16:
	movl	%ecx, %esi
	addq	$4, %rdx
	cmpq	%r8, %rdx
	je	.LBB0_4
.LBB0_8:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%esi, %ecx
	cmovgl	%edx, %eax
	movl	4(%rdi,%rdx,4), %r10d
	cmovgl	%ecx, %esi
	cmpl	%esi, %r10d
	jg	.LBB0_9
	movl	%esi, %r10d
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	jle	.LBB0_13
.LBB0_12:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jle	.LBB0_16
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_9:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	jg	.LBB0_12
.LBB0_13:
	movl	%r10d, %ecx
	movl	12(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jle	.LBB0_16
.LBB0_15:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jne	.LBB0_8
.LBB0_4:
	testq	%r9, %r9
	je	.LBB0_6
	.p2align	4, 0x90
.LBB0_5:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%esi, %ecx
	cmovgl	%edx, %eax
	cmovgl	%ecx, %esi
	addq	$1, %rdx
	addq	$-1, %r9
	jne	.LBB0_5
.LBB0_6:
	retq
.Lfunc_end0:
	.size	max, .Lfunc_end0-max

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
