	.text
	.file	"ref.c"
	.globl	mem_set
	.p2align	4, 0x90
	.type	mem_set,@function
mem_set:
	testl	%edx, %edx
	jle	.LBB0_2
	pushq	%rax
	movl	%edx, %edx
	movzbl	%sil, %esi
	callq	memset@PLT
	addq	$8, %rsp
.LBB0_2:
	retq
.Lfunc_end0:
	.size	mem_set, .Lfunc_end0-mem_set

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
