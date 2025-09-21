	.text
	.file	"ref.c"
	.globl	reverse
	.p2align	4, 0x90
	.type	reverse,@function
reverse:
	movl	%esi, %eax
	shrl	$31, %eax
	addl	%esi, %eax
	sarl	%eax
	xorl	%r8d, %r8d
	testl	%eax, %eax
	cmovgl	%eax, %r8d
	cmpl	$2, %esi
	jl	.LBB0_5
	cmpl	$1, %r8d
	jne	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_6:
	movl	%r8d, %r9d
	andl	$2147483646, %r9d
	leal	-2(%rsi), %eax
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_7:
	movl	(%rdi,%rcx,4), %r10d
	leal	1(%rax), %edx
	movslq	%edx, %r11
	movl	(%rdi,%r11,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%r10d, (%rdi,%r11,4)
	movl	4(%rdi,%rcx,4), %r10d
	cltq
	movl	(%rdi,%rax,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	%r10d, (%rdi,%rax,4)
	addq	$2, %rcx
	addl	$-2, %eax
	cmpq	%rcx, %r9
	jne	.LBB0_7
.LBB0_3:
	testb	$1, %r8b
	je	.LBB0_5
	movl	(%rdi,%rcx,4), %eax
	movl	%ecx, %edx
	notl	%edx
	addl	%esi, %edx
	movslq	%edx, %rdx
	movl	(%rdi,%rdx,4), %esi
	movl	%esi, (%rdi,%rcx,4)
	movl	%eax, (%rdi,%rdx,4)
.LBB0_5:
	retq
.Lfunc_end0:
	.size	reverse, .Lfunc_end0-reverse

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
