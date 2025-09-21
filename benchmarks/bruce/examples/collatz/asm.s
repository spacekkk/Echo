	.text
	.file	"ref.c"
	.globl	collatz
	.p2align	4, 0x90
	.type	collatz,@function
collatz:
	xorl	%eax, %eax
	cmpl	$2, %edi
	jl	.LBB0_3
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_2:
	addl	$1, %eax
	movl	%edi, %ecx
	shrl	%ecx
	testb	$1, %dil
	leal	1(%rdi,%rdi,2), %edi
	cmovel	%ecx, %edi
	cmpl	$1, %edi
	jg	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	collatz, .Lfunc_end0-collatz

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
