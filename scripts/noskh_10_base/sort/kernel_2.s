sort:
	.cfi_startproc
	pushq	%rbx
	cmpl	$2, %esi
	jl	 .L0
	movl	$1, %r8d
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	addq	$2, %r8
	cmpl	%esi, %r8d
	jge	 .L2
.L1:
	movq	%r8, %rcx
	nopl	(%rax)
.L4:
	movl	%ecx, %r9d
	movl	(%rdi,%r9,4), %eax
	movl	-8(%rdi,%rcx,4), %edx
	cmpl	%edx, %eax
	jge	 .L3
	movl	%edx, (%rdi,%r9,4)
	movl	%eax, -8(%rdi,%rcx,4)
	addq	$-2, %rcx
	leaq	2(%rcx), %rax
	cmpq	$2, %rax
	jg	 .L4
	jmp	 .L3
.L2:
	cmpl	$3, %esi
	jl	 .L0
	movl	$2, %r9d
	movl	$4, %r8d
	jmp	 .L5
	nopw	(%rax,%rax)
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
	leal	-3(%rcx), %r11d
	movl	(%rdi,%r11,4), %eax
	cmpl	%eax, %r10d
	jge	 .L6
	leal	-2(%rcx), %edx
	movl	%edx, %ebx
	movl	%eax, (%rdi,%rbx,4)
	movl	%r10d, (%rdi,%r11,4)
	addl	$-4, %ecx
	movl	(%rdi,%rcx,4), %eax
	cmpl	%eax, %r10d
	jge	 .L6
	movl	%eax, (%rdi,%r11,4)
	movl	%r10d, (%rdi,%rcx,4)
	movl	%edx, %ecx
	cmpl	$2, %edx
	jg	 .L7
	jmp	 .L6
.L0:
	popq	%rbx
	retq