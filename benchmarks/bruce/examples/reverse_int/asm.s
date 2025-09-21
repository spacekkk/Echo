	.text
	.file	"ref.c"
	.globl	reverse_int
	.p2align	4, 0x90
	.type	reverse_int,@function
reverse_int:
	xorl	%eax, %eax
	testl	%edi, %edi
	jle	.LBB0_3
	movl	$3435973837, %r8d
	.p2align	4, 0x90
.LBB0_2:
	leal	(%rax,%rax,4), %eax
	movl	%edi, %edx
	imulq	%r8, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx), %esi
	leal	(%rsi,%rsi,4), %esi
	movl	%edi, %ecx
	subl	%esi, %ecx
	leal	(%rcx,%rax,2), %eax
	cmpl	$9, %edi
	movl	%edx, %edi
	ja	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	reverse_int, .Lfunc_end0-reverse_int

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
