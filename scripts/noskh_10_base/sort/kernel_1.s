sort:
	.cfi_startproc
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	cmpl	$2, %esi
	jl	 .L0
	movslq	%esi, %r9
	movl	%esi, %ecx
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nop
.L3:
	cmpl	$4, %r8d
	jl	 .L2
.L1:
	movl	%ecx, %r8d
	shrl	$31, %ecx
	addl	%r8d, %ecx
	sarl	%ecx
	cmpl	%esi, %ecx
	jge	 .L3
	movslq	%ecx, %r10
	xorl	%r11d, %r11d
	movq	%r10, %r14
	jmp	 .L4
.L5:
	movslq	%ebp, %rdx
	movl	%eax, (%rdi,%rdx,4)
	addq	$1, %r14
	addl	$1, %r11d
	cmpq	%r9, %r14
	je	 .L3
.L4:
	movl	(%rdi,%r14,4), %eax
	movl	%r14d, %ebp
	cmpq	%r10, %r14
	jl	 .L5
	movl	%r11d, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	leal	(%rcx,%rbx), %ebp
	movslq	%ebx, %rdx
	movl	(%rdi,%rdx,4), %edx
	cmpl	%eax, %edx
	jle	 .L5
	movslq	%ebp, %rbp
	movl	%edx, (%rdi,%rbp,4)
	subl	%ecx, %ebx
	jge	 .L6
	addl	%ecx, %ebx
	movl	%ebx, %ebp
	jmp	 .L5
.L2:
	testb	$1, %sil
	je	 .L0
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %eax
	movl	$1, %ebp
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L8:
	movslq	%ecx, %rcx
	movl	%edx, (%rdi,%rcx,4)
	addq	$1, %rbp
	cmpq	%rax, %rbp
	je	 .L0
.L7:
	movl	(%rdi,%rbp,4), %edx
	movq	%rbp, %rcx
nopw	%cs:(%rax,%rax)
	nop
.L9:
	leaq	-1(%rcx), %rsi
	movl	%esi, %ebx
	movl	(%rdi,%rbx,4), %ebx
	cmpl	%edx, %ebx
	jle	 .L8
	movl	%ebx, (%rdi,%rcx,4)
	leaq	1(%rsi), %rbx
	movq	%rsi, %rcx
	cmpq	$1, %rbx
	jg	 .L9
	xorl	%ecx, %ecx
	jmp	 .L8
.L0:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq