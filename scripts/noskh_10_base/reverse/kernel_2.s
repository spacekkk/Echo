reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %r8d
	shrl	%r8d
	cmpl	$1, %r8d
	jne	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	leal	-2(%rsi), %eax
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L3:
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
	jne	 .L3
.L2:
	testb	$1, %r8b
	je	 .L4
	movl	(%rdi,%rcx,4), %r9d
	movl	%ecx, %edx
	notl	%edx
	addl	%esi, %edx
	movslq	%edx, %rdx
	movl	(%rdi,%rdx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	movl	%r9d, (%rdi,%rdx,4)
.L4:
	movl	%esi, %eax
	shrl	$31, %eax
	addl	%esi, %eax
	andl	$-2, %eax
	movl	%esi, %ecx
	subl	%eax, %ecx
	cmpl	$1, %ecx
	jne	 .L0
	movl	(%rdi,%r8,4), %eax
	movl	%r8d, %ecx
	notl	%ecx
	addl	%esi, %ecx
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, (%rdi,%r8,4)
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq