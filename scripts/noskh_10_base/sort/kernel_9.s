sort:
	.cfi_startproc
	pushq	%rbx
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %ecx
	addq	$-2, %rcx
	movq	%rcx, %r8
	shrq	%r8
	addq	$1, %r8
	movl	$1, %eax
	cmpq	$2, %rcx
	jae	 .L1
.L7:
	testb	$1, %r8b
	je	 .L2
	movl	-4(%rdi,%rax,4), %ecx
	movl	(%rdi,%rax,4), %edx
	cmpl	%edx, %ecx
	jle	 .L2
	movl	%ecx, (%rdi,%rax,4)
	movl	%edx, -4(%rdi,%rax,4)
.L2:
	cmpl	$3, %esi
	jl	 .L0
	movl	$2, %r9d
	movl	$4, %r8d
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L4:
	addl	$2, %r9d
	addl	$2, %r8d
	cmpl	%esi, %r9d
	jge	 .L0
.L3:
	movl	%r9d, %eax
	movl	(%rdi,%rax,4), %r10d
	movl	%r8d, %ecx
	nopw	(%rax,%rax)
.L5:
	leal	-3(%rcx), %r11d
	movl	(%rdi,%r11,4), %eax
	cmpl	%r10d, %eax
	jle	 .L4
	leal	-2(%rcx), %edx
	movl	%edx, %ebx
	movl	%eax, (%rdi,%rbx,4)
	movl	%r10d, (%rdi,%r11,4)
	addl	$-4, %ecx
	movl	(%rdi,%rcx,4), %eax
	cmpl	%r10d, %eax
	jle	 .L4
	movl	%eax, (%rdi,%r11,4)
	movl	%r10d, (%rdi,%rcx,4)
	movl	%edx, %ecx
	cmpl	$2, %edx
	jg	 .L5
	jmp	 .L4
.L0:
	popq	%rbx
	retq
.L1:
	movq	%r8, %rdx
	andq	$-2, %rdx
	movl	$1, %eax
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nop
.L9:
	addq	$4, %rax
	addq	$-2, %rdx
	je	 .L7
.L6:
	movl	-4(%rdi,%rax,4), %ecx
	movl	(%rdi,%rax,4), %r9d
	cmpl	%r9d, %ecx
	jg	 .L8
	movl	4(%rdi,%rax,4), %ecx
	movl	8(%rdi,%rax,4), %r9d
	cmpl	%r9d, %ecx
	jle	 .L9
	jmp	 .L10
	nopl	(%rax,%rax)
.L8:
	movl	%ecx, (%rdi,%rax,4)
	movl	%r9d, -4(%rdi,%rax,4)
	movl	4(%rdi,%rax,4), %ecx
	movl	8(%rdi,%rax,4), %r9d
	cmpl	%r9d, %ecx
	jle	 .L9
.L10:
	movl	%ecx, 8(%rdi,%rax,4)
	movl	%r9d, 4(%rdi,%rax,4)
	jmp	 .L9