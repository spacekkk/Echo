	.text
	.file	"ref.c"
	.globl	fir
	.p2align	4, 0x90
	.type	fir,@function
fir:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rdx, %r8
	xorl	%edx, %edx
	movl	$-1, %r14d
	testl	%ecx, %ecx
	cmovnsl	%ecx, %r14d
	cmovgl	%ecx, %edx
	jle	.LBB0_6
	leal	1(%r14), %r9d
	testq	%r9, %r9
	je	.LBB0_5
	movslq	%ecx, %r10
	leaq	4(%r8), %r11
	leaq	(%rdi,%r10,4), %r12
	movl	%r9d, %r15d
	andl	$-2, %r15d
	negq	%r15
	xorl	%r13d, %r13d
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_10:
	addq	$1, %r13
	cmpq	%rdx, %r13
	je	.LBB0_6
.LBB0_3:
	movl	$0, (%rsi,%r13,4)
	xorl	%ebx, %ebx
	testl	%r14d, %r14d
	je	.LBB0_4
	movq	%r11, %rcx
	xorl	%ebp, %ebp
	.p2align	4, 0x90
.LBB0_12:
	movl	(%r12,%rbx,4), %eax
	imull	-4(%rcx), %eax
	addl	%ebp, %eax
	movl	%eax, (%rsi,%r13,4)
	movl	-4(%r12,%rbx,4), %ebp
	imull	(%rcx), %ebp
	addl	%eax, %ebp
	movl	%ebp, (%rsi,%r13,4)
	addq	$8, %rcx
	addq	$-2, %rbx
	cmpq	%rbx, %r15
	jne	.LBB0_12
	negq	%rbx
	testb	$1, %r9b
	je	.LBB0_10
	jmp	.LBB0_9
	.p2align	4, 0x90
.LBB0_4:
	xorl	%ebp, %ebp
	testb	$1, %r9b
	je	.LBB0_10
.LBB0_9:
	movq	%r10, %rcx
	subq	%rbx, %rcx
	movl	(%rdi,%rcx,4), %ecx
	imull	(%r8,%rbx,4), %ecx
	addl	%ebp, %ecx
	movl	%ecx, (%rsi,%r13,4)
	jmp	.LBB0_10
.LBB0_5:
	shlq	$2, %rdx
	movq	%rsi, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB0_6:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	fir, .Lfunc_end0-fir

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
