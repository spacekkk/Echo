reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %r8d
	shrl	%r8d
	movl	%r8d, %eax
	andl	$2147483646, %eax
	je	 .L1
	movl	%eax, %r9d
	leal	-1(%rsi), %edx
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax,4), %r10d
	movslq	%edx, %rdx
	movl	(%rdi,%rdx,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	%r10d, (%rdi,%rdx,4)
	movl	4(%rdi,%rax,4), %r10d
	leal	-1(%rdx), %ecx
	movslq	%ecx, %r11
	movl	(%rdi,%r11,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	%r10d, (%rdi,%r11,4)
	addq	$2, %rax
	addl	$-2, %edx
	cmpq	%r9, %rax
	jb	 .L2
.L1:
	movl	%esi, %eax
	shrl	$31, %eax
	addl	%esi, %eax
	andl	$-2, %eax
	movl	%esi, %ecx
	subl	%eax, %ecx
	cmpl	$1, %ecx
	jne	 .L0
	movl	%r8d, %eax
	movl	(%rdi,%rax,4), %ecx
	notl	%r8d
	addl	%esi, %r8d
	movslq	%r8d, %rdx
	movl	(%rdi,%rdx,4), %esi
	movl	%esi, (%rdi,%rax,4)
	movl	%ecx, (%rdi,%rdx,4)
.L0:
	retq