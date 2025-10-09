sort:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %r8d
	movl	$1, %r9d
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movl	%r9d, %ecx
.L6:
	movslq	%ecx, %rax
	movl	%r10d, (%rdi,%rax,4)
	addq	$2, %r9
	cmpq	%r8, %r9
	jae	 .L2
.L1:
	movl	(%rdi,%r9,4), %r10d
	cmpq	$2, %r9
	jb	 .L3
	movl	%r9d, %eax
.L5:
	leal	-2(%rax), %ecx
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	jle	 .L4
	movl	%eax, %eax
	movl	%edx, (%rdi,%rax,4)
	leal	2(%rcx), %edx
	movl	%ecx, %eax
	cmpl	$3, %edx
	jg	 .L5
	jmp	 .L6
	nopl	(%rax)
.L4:
	movl	%eax, %ecx
	jmp	 .L6
.L2:
	cmpl	$3, %esi
	jl	 .L0
	movl	$2, %r9d
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
	addq	$-1, %rsi
.L8:
	movslq	%esi, %rax
	movl	%edx, (%rdi,%rax,4)
	addq	$2, %r9
	cmpq	%r8, %r9
	jae	 .L0
.L7:
	movl	(%rdi,%r9,4), %edx
	movq	%r9, %rsi
	nopw	(%rax,%rax)
.L10:
	leal	-1(%rsi), %eax
	movl	(%rdi,%rax,4), %eax
	cmpl	%edx, %eax
	jle	 .L8
	movl	%eax, (%rdi,%rsi,4)
	leaq	-2(%rsi), %rax
	movl	%eax, %ecx
	andl	$-2, %ecx
	movl	(%rdi,%rcx,4), %ecx
	cmpl	%edx, %ecx
	jle	 .L9
	movl	%ecx, -4(%rdi,%rsi,4)
	leaq	2(%rax), %rcx
	movq	%rax, %rsi
	cmpq	$2, %rcx
	jg	 .L10
	xorl	%esi, %esi
	jmp	 .L8
.L0:
	retq