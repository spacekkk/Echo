	.text
	.file	"ref.c"
	.globl	last_zero_idx
	.p2align	4, 0x90
	.type	last_zero_idx,@function
last_zero_idx:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovlel	%eax, %esi
	jle	.LBB0_5
	leaq	-1(%rsi), %rax
	movl	%esi, %r8d
	andl	$3, %r8d
	cmpq	$3, %rax
	jae	.LBB0_6
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.LBB0_3
.LBB0_6:
	andl	$2147483644, %esi
	xorl	%eax, %eax
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_7:
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	cmpl	$0, 4(%rdi,%rdx,4)
	leal	1(%rdx), %ecx
	cmovnel	%eax, %ecx
	leal	2(%rdx), %r9d
	cmpl	$0, 8(%rdi,%rdx,4)
	cmovnel	%ecx, %r9d
	leal	3(%rdx), %eax
	cmpl	$0, 12(%rdi,%rdx,4)
	cmovnel	%r9d, %eax
	addq	$4, %rdx
	cmpq	%rsi, %rdx
	jne	.LBB0_7
.LBB0_3:
	testq	%r8, %r8
	je	.LBB0_5
	.p2align	4, 0x90
.LBB0_4:
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	addq	$1, %rdx
	addq	$-1, %r8
	jne	.LBB0_4
.LBB0_5:
	retq
.Lfunc_end0:
	.size	last_zero_idx, .Lfunc_end0-last_zero_idx

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
