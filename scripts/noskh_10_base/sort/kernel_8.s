sort:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	cmpl	$2, %esi
	jl	 .L0
	jne	 .L1
	movl	(%rdi), %eax
	movl	4(%rdi), %ecx
	cmpl	%eax, %ecx
	jge	 .L0
	movl	%ecx, (%rdi)
	movl	%eax, 4(%rdi)
	jmp	 .L0
.L1:
	leal	-2(%rsi), %ecx
	movl	%ecx, %r8d
	shrl	%r8d
	addl	$1, %r8d
	movl	$1, %eax
	cmpl	$2, %ecx
	jae	 .L2
.L9:
	testb	$1, %r8b
	je	 .L3
	movl	%eax, %edx
	leaq	(%rdi,%rdx,4), %rcx
	movl	(%rdi,%rdx,4), %edx
	addl	$1, %eax
nopw	%cs:(%rax,%rax)
	nop
.L4:
	leal	-2(%rax), %ebx
	movl	(%rdi,%rbx,4), %ebp
	cmpl	%edx, %ebp
	jle	 .L3
	movl	%ebp, (%rcx)
	movl	%edx, (%rdi,%rbx,4)
	addl	$-1, %eax
	addq	$-4, %rcx
	cmpl	$1, %eax
	jg	 .L4
.L3:
	cmpl	$3, %esi
	jl	 .L0
	movl	$2, %r9d
	movl	$4, %r8d
	jmp	 .L5
	nop
.L6:
	addl	$2, %r9d
	addl	$2, %r8d
	cmpl	%esi, %r9d
	jge	 .L0
.L5:
	movl	%r9d, %eax
	movl	(%rdi,%rax,4), %r10d
	movl	%r8d, %ecx
	nopw	(%rax,%rax)
.L7:
	leal	-3(%rcx), %ebx
	movl	(%rdi,%rbx,4), %edx
	cmpl	%r10d, %edx
	jle	 .L6
	leal	-2(%rcx), %eax
	movl	%eax, %ebp
	movl	%edx, (%rdi,%rbp,4)
	movl	%r10d, (%rdi,%rbx,4)
	addl	$-4, %ecx
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	jle	 .L6
	movl	%edx, (%rdi,%rbx,4)
	movl	%r10d, (%rdi,%rcx,4)
	movl	%eax, %ecx
	cmpl	$2, %eax
	jg	 .L7
	jmp	 .L6
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L2:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%r10d, %r10d
	movl	$1, %eax
	movl	$3, %r14d
	xorl	%r15d, %r15d
	jmp	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L12:
	addl	$4, %eax
	addl	$2, %r15d
	addq	$4, %r10
	addq	$4, %r14
	cmpl	%r9d, %r15d
	je	 .L9
.L8:
	movl	%eax, %r11d
	movl	(%rdi,%r11,4), %ebx
	movq	%r10, %rdx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L11:
	movl	%edx, %ecx
	movl	(%rdi,%rcx,4), %ebp
	cmpl	%ebx, %ebp
	jle	 .L10
	movl	%ebp, 4(%rdi,%rdx,4)
	movl	%ebx, (%rdi,%rcx,4)
	addq	$-1, %rdx
	leal	2(%rdx), %ecx
	cmpl	$1, %ecx
	jg	 .L11
.L10:
	movl	8(%rdi,%r11,4), %ebx
	movq	%r14, %rdx
nopw	%cs:(%rax,%rax)
	nop
.L13:
	leal	-1(%rdx), %ecx
	movl	(%rdi,%rcx,4), %ebp
	cmpl	%ebx, %ebp
	jle	 .L12
	movl	%ebp, (%rdi,%rdx,4)
	movl	%ebx, (%rdi,%rcx,4)
	addq	$-1, %rdx
	leal	1(%rdx), %ecx
	cmpl	$1, %ecx
	jg	 .L13
	jmp	 .L12