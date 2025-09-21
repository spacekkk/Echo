	.text
	.file	"ref.c"
	.globl	sum_of_positives
	.p2align	4, 0x90
	.type	sum_of_positives,@function
sum_of_positives:
	xorl	%r8d, %r8d
	testl	%ecx, %ecx
	cmovlel	%r8d, %ecx
	jle	.LBB0_6
	cmpl	$1, %ecx
	jne	.LBB0_7
	xorl	%r10d, %r10d
.LBB0_3:
	testb	$1, %cl
	je	.LBB0_6
	movl	(%rdi,%r10,4), %ecx
	testl	%ecx, %ecx
	jle	.LBB0_6
	movl	(%rsi,%r10,4), %eax
	cmpl	%eax, %ecx
	cmovgl	%ecx, %eax
	addl	%ecx, %eax
	movslq	%r8d, %rcx
	movl	%eax, (%rdx,%rcx,4)
.LBB0_6:
	retq
.LBB0_7:
	movl	%ecx, %r9d
	andl	$2147483646, %r9d
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_12:
	addq	$2, %r10
	cmpq	%r10, %r9
	je	.LBB0_3
.LBB0_8:
	movl	(%rdi,%r10,4), %r11d
	testl	%r11d, %r11d
	jle	.LBB0_10
	movl	(%rsi,%r10,4), %eax
	cmpl	%eax, %r11d
	cmovgl	%r11d, %eax
	addl	%r11d, %eax
	movslq	%r8d, %r8
	movl	%eax, (%rdx,%r8,4)
	addl	$1, %r8d
.LBB0_10:
	movl	4(%rdi,%r10,4), %r11d
	testl	%r11d, %r11d
	jle	.LBB0_12
	movl	4(%rsi,%r10,4), %eax
	cmpl	%eax, %r11d
	cmovgl	%r11d, %eax
	addl	%r11d, %eax
	movslq	%r8d, %r8
	movl	%eax, (%rdx,%r8,4)
	addl	$1, %r8d
	jmp	.LBB0_12
.Lfunc_end0:
	.size	sum_of_positives, .Lfunc_end0-sum_of_positives

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
