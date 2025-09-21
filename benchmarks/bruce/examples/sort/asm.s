	.text
	.file	"ref.c"
	.globl	sort
	.p2align	4, 0x90
	.type	sort,@function
sort:
	pushq	%rbx
	cmpl	$2, %esi
	jl	.LBB0_13
	leal	-1(%rsi), %r8d
	movl	$1, %r10d
	cmpl	$2, %esi
	jne	.LBB0_2
.LBB0_9:
	testb	$1, %r8b
	je	.LBB0_13
	movl	%r10d, %eax
	leaq	(%rdi,%rax,4), %rcx
	movl	(%rdi,%rax,4), %edx
	addl	$1, %r10d
	.p2align	4, 0x90
.LBB0_11:
	leal	-2(%r10), %eax
	movl	(%rdi,%rax,4), %esi
	cmpl	%edx, %esi
	jle	.LBB0_13
	movl	%esi, (%rcx)
	movl	%edx, (%rdi,%rax,4)
	addl	$-1, %r10d
	addq	$-4, %rcx
	cmpl	$1, %r10d
	jg	.LBB0_11
.LBB0_13:
	popq	%rbx
	retq
.LBB0_2:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	movl	$1, %r10d
	xorl	%eax, %eax
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_8:
	addl	$2, %r10d
	addq	$2, %rax
	cmpl	%r9d, %eax
	je	.LBB0_9
.LBB0_3:
	movl	%r10d, %r11d
	movl	(%rdi,%r11,4), %edx
	movq	%rax, %rsi
	.p2align	4, 0x90
.LBB0_4:
	movl	%esi, %ecx
	movl	(%rdi,%rcx,4), %ebx
	cmpl	%edx, %ebx
	jle	.LBB0_5
	movl	%ebx, 4(%rdi,%rsi,4)
	movl	%edx, (%rdi,%rcx,4)
	addq	$-1, %rsi
	leal	2(%rsi), %ecx
	cmpl	$1, %ecx
	jg	.LBB0_4
.LBB0_5:
	movl	4(%rdi,%r11,4), %ecx
	movq	%rax, %rdx
	.p2align	4, 0x90
.LBB0_6:
	leal	1(%rdx), %esi
	movl	(%rdi,%rsi,4), %ebx
	cmpl	%ecx, %ebx
	jle	.LBB0_8
	movl	%ebx, 8(%rdi,%rdx,4)
	movl	%ecx, (%rdi,%rsi,4)
	addq	$-1, %rdx
	leal	3(%rdx), %esi
	cmpl	$1, %esi
	jg	.LBB0_6
	jmp	.LBB0_8
.Lfunc_end0:
	.size	sort, .Lfunc_end0-sort

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
