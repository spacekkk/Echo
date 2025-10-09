sort:
	.cfi_startproc
	pushq	%rbx
	cmpl	$2, %esi
	jl	 .L0
	leal	-1(%rsi), %r8d
	movl	$1, %r10d
	cmpl	$2, %esi
	jne	 .L1
.L4:
	testb	$1, %r8b
	je	 .L0
	movl	%r10d, %eax
	leaq	(%rdi,%rax,4), %rcx
	movl	(%rdi,%rax,4), %edx
	addl	$1, %r10d
	nopl	(%rax)
.L2:
	leal	-2(%r10), %eax
	movl	(%rdi,%rax,4), %esi
	cmpl	%edx, %esi
	jle	 .L0
	movl	%esi, (%rcx)
	movl	%edx, (%rdi,%rax,4)
	addl	$-1, %r10d
	addq	$-4, %rcx
	cmpl	$1, %r10d
	jg	 .L2
.L0:
	popq	%rbx
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	movl	$1, %r10d
	xorl	%eax, %eax
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	addl	$2, %r10d
	addq	$2, %rax
	cmpl	%r9d, %eax
	je	 .L4
.L3:
	movl	%r10d, %r11d
	movl	(%rdi,%r11,4), %edx
	movq	%rax, %rsi
	nopw	(%rax,%rax)
.L6:
	movl	%esi, %ecx
	movl	(%rdi,%rcx,4), %ebx
	cmpl	%edx, %ebx
	jle	 .L5
	movl	%ebx, 4(%rdi,%rsi,4)
	movl	%edx, (%rdi,%rcx,4)
	addq	$-1, %rsi
	leal	2(%rsi), %ecx
	cmpl	$1, %ecx
	jg	 .L6
.L5:
	movl	4(%rdi,%r11,4), %ecx
	movq	%rax, %rdx
nopw	%cs:(%rax,%rax)
	nop
.L8:
	leal	1(%rdx), %esi
	movl	(%rdi,%rsi,4), %ebx
	cmpl	%ecx, %ebx
	jle	 .L7
	movl	%ebx, 8(%rdi,%rdx,4)
	movl	%ecx, (%rdi,%rsi,4)
	addq	$-1, %rdx
	leal	3(%rdx), %esi
	cmpl	$1, %esi
	jg	 .L8
	jmp	 .L7