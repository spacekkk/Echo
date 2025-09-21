	.text
	.file	"ref.c"
	.globl	fib_n
	.p2align	4, 0x90
	.type	fib_n,@function
fib_n:
	movl	$1, %eax
	cmpl	$2, %edi
	jl	.LBB0_3
	addl	$1, %edi
	movl	$1, %eax
	movl	$1, %ecx
	.p2align	4, 0x90
.LBB0_2:
	movl	%eax, %edx
	subl	%ecx, %edx
	addl	%edx, %eax
	addl	$-1, %edi
	movl	%edx, %ecx
	cmpl	$2, %edi
	ja	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	fib_n, .Lfunc_end0-fib_n

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
