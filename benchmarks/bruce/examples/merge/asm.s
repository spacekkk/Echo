	.text
	.file	"ref.c"
	.globl	merge
	.p2align	4, 0x90
	.type	merge,@function
merge:
	pushq	%rbp
	pushq	%rbx
	leal	(%r8,%rcx), %r9d
	xorl	%r10d, %r10d
	testl	%r9d, %r9d
	cmovlel	%r10d, %r9d
	jle	.LBB0_11
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	jmp	.LBB0_2
	.p2align	4, 0x90
.LBB0_9:
	movslq	%r10d, %rbx
	addl	$1, %r10d
	movl	(%rsi,%rbx,4), %ebx
.LBB0_10:
	movl	%ebx, (%rdx,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r9
	je	.LBB0_11
.LBB0_2:
	cmpl	%ecx, %r11d
	jge	.LBB0_7
	cmpl	%r8d, %r10d
	jge	.LBB0_7
	movslq	%r11d, %rbx
	movl	(%rdi,%rbx,4), %ebx
	movslq	%r10d, %rbp
	movl	(%rsi,%rbp,4), %ebp
	cmpl	%ebp, %ebx
	jge	.LBB0_6
	addl	$1, %r11d
	jmp	.LBB0_10
	.p2align	4, 0x90
.LBB0_7:
	cmpl	%ecx, %r11d
	jge	.LBB0_9
	movslq	%r11d, %rbx
	addl	$1, %r11d
	movl	(%rdi,%rbx,4), %ebx
	jmp	.LBB0_10
	.p2align	4, 0x90
.LBB0_6:
	addl	$1, %r10d
	movl	%ebp, %ebx
	jmp	.LBB0_10
.LBB0_11:
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end0:
	.size	merge, .Lfunc_end0-merge

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
