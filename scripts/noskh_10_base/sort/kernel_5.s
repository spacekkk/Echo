sort:
	.cfi_startproc
	cmpl	$3, %esi
	jge	 .L0
.L8:
	retq
.L0:
	testb	$1, %sil
	jne	 .L1
	nopl	(%rax)
.L6:
	movl	$1, %r8d
.L4:
	movslq	%r8d, %rcx
	movl	(%rdi,%rcx,4), %r9d
	movl	%r8d, %eax
	cmpl	$2, %ecx
	jl	 .L2
	leal	-1(%r8), %eax
	leaq	(%rdi,%rax,4), %r10
	movl	%r8d, %ecx
.L3:
	movl	%ecx, %eax
	leal	-2(%rax), %ecx
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	jle	 .L2
	movl	%edx, (%r10)
	leal	2(%rcx), %edx
	addq	$-8, %r10
	movl	%ecx, %eax
	cmpl	$3, %edx
	ja	 .L3
.L2:
	cltq
	movl	%r9d, -4(%rdi,%rax,4)
	addl	$1, %r8d
	cmpl	%esi, %r8d
	jne	 .L4
	movl	4(%rdi), %eax
	movl	12(%rdi), %ecx
	movl	$1, %r8d
	cmpl	%eax, %ecx
	jge	 .L4
	nop
.L5:
	movl	%eax, %edx
	movl	%ecx, %eax
	movl	%edx, %ecx
	cmpl	%eax, %edx
	jl	 .L5
	movl	%edx, 12(%rdi)
	movl	%eax, 4(%rdi)
	jmp	 .L6
.L1:
	movl	%esi, %r8d
	movl	$1, %r9d
	jmp	 .L7
	nopl	(%rax)
.L9:
	movl	%r9d, %ecx
.L12:
	movslq	%ecx, %rax
	movl	%edx, -4(%rdi,%rax,4)
	addq	$1, %r9
	cmpq	%r8, %r9
	je	 .L8
.L7:
	movl	(%rdi,%r9,4), %edx
	cmpq	$2, %r9
	jb	 .L9
	movl	%r9d, %esi
nopw	%cs:(%rax,%rax)
	nop
.L11:
	leal	-2(%rsi), %ecx
	movl	(%rdi,%rcx,4), %eax
	cmpl	%edx, %eax
	jle	 .L10
	addl	$-1, %esi
	movl	%eax, (%rdi,%rsi,4)
	leal	2(%rcx), %eax
	movl	%ecx, %esi
	cmpl	$3, %eax
	jg	 .L11
	jmp	 .L12
	nopl	(%rax)
.L10:
	movl	%esi, %ecx
	jmp	 .L12