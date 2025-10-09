sort:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	cmpl	$2, %esi
	jl	 .L0
	leal	-2(%rsi), %ecx
	movl	%ecx, %r8d
	shrl	%r8d
	addl	$1, %r8d
	movl	$1, %eax
	cmpl	$2, %ecx
	jae	 .L1
.L7:
	testb	$1, %r8b
	je	 .L2
	movl	%eax, %edx
	leaq	(%rdi,%rdx,4), %rcx
	movl	(%rdi,%rdx,4), %edx
	addl	$1, %eax
	nopl	(%rax)
.L3:
	leal	-2(%rax), %ebx
	movl	(%rdi,%rbx,4), %ebp
	cmpl	%edx, %ebp
	jle	 .L2
	movl	%ebp, (%rcx)
	movl	%edx, (%rdi,%rbx,4)
	addl	$-1, %eax
	addq	$-4, %rcx
	cmpl	$1, %eax
	jg	 .L3
.L2:
	cmpl	$3, %esi
	jl	 .L0
	addl	$-3, %esi
	movl	%esi, %r8d
	shrl	%r8d
	addl	$1, %r8d
	movl	$2, %eax
	cmpl	$2, %esi
	jae	 .L4
.L13:
	testb	$1, %r8b
	je	 .L0
	movl	%eax, %edx
	leaq	(%rdi,%rdx,4), %rcx
	movl	(%rdi,%rdx,4), %edx
	addl	$1, %eax
	nopl	(%rax)
.L5:
	leal	-2(%rax), %esi
	movl	(%rdi,%rsi,4), %ebp
	cmpl	%edx, %ebp
	jle	 .L0
	movl	%ebp, (%rcx)
	movl	%edx, (%rdi,%rsi,4)
	addl	$-1, %eax
	addq	$-4, %rcx
	cmpl	$2, %eax
	jg	 .L5
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%r10d, %r10d
	movl	$1, %eax
	movl	$3, %r14d
	xorl	%r15d, %r15d
	jmp	 .L6
	nopl	(%rax)
.L10:
	addl	$4, %eax
	addl	$2, %r15d
	addq	$4, %r10
	addq	$4, %r14
	cmpl	%r9d, %r15d
	je	 .L7
.L6:
	movl	%eax, %r11d
	movl	(%rdi,%r11,4), %ebx
	movq	%r10, %rdx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	movl	%edx, %ecx
	movl	(%rdi,%rcx,4), %ebp
	cmpl	%ebx, %ebp
	jle	 .L8
	movl	%ebp, 4(%rdi,%rdx,4)
	movl	%ebx, (%rdi,%rcx,4)
	addq	$-1, %rdx
	leal	2(%rdx), %ecx
	cmpl	$1, %ecx
	jg	 .L9
.L8:
	movl	8(%rdi,%r11,4), %ebx
	movq	%r14, %rdx
nopw	%cs:(%rax,%rax)
	nop
.L11:
	leal	-1(%rdx), %ecx
	movl	(%rdi,%rcx,4), %ebp
	cmpl	%ebx, %ebp
	jle	 .L10
	movl	%ebp, (%rdi,%rdx,4)
	movl	%ebx, (%rdi,%rcx,4)
	addq	$-1, %rdx
	leal	1(%rdx), %ecx
	cmpl	$1, %ecx
	jg	 .L11
	jmp	 .L10
.L4:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%r11d, %r11d
	movl	$2, %eax
	movl	$4, %r14d
	xorl	%edx, %edx
	jmp	 .L12
	nopw	(%rax,%rax)
.L16:
	addl	$4, %eax
	addl	$2, %edx
	addq	$4, %r11
	addq	$4, %r14
	cmpl	%r9d, %edx
	je	 .L13
.L12:
	movl	%eax, %r10d
	movl	(%rdi,%r10,4), %ebx
	movq	%r11, %rsi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L15:
	leal	1(%rsi), %ebp
	movl	(%rdi,%rbp,4), %ecx
	cmpl	%ebx, %ecx
	jle	 .L14
	movl	%ecx, 8(%rdi,%rsi,4)
	movl	%ebx, (%rdi,%rbp,4)
	addq	$-1, %rsi
	leal	3(%rsi), %ecx
	cmpl	$2, %ecx
	jg	 .L15
.L14:
	movl	8(%rdi,%r10,4), %ebx
	movq	%r14, %rsi
nopw	%cs:(%rax,%rax)
	nop
.L17:
	leal	-1(%rsi), %ebp
	movl	(%rdi,%rbp,4), %ecx
	cmpl	%ebx, %ecx
	jle	 .L16
	movl	%ecx, (%rdi,%rsi,4)
	movl	%ebx, (%rdi,%rbp,4)
	addq	$-1, %rsi
	leal	1(%rsi), %ecx
	cmpl	$2, %ecx
	jg	 .L17
	jmp	 .L16