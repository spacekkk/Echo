min:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	(%rdi), %r10d
	movl	%esi, %r8d
	andl	$-4, %r8d
	je	 .L1
	movl	%r8d, %r9d
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	movl	%r10d, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	cmpl	%ecx, %r10d
	cmovll	%r10d, %ecx
	movl	%eax, %edx
	cmovll	%r11d, %edx
	leal	1(%r11), %eax
	movl	4(%rdi,%r11,4), %r10d
	cmpl	%ecx, %r10d
	cmovll	%r10d, %ecx
	movl	8(%rdi,%r11,4), %r10d
	cmovgel	%edx, %eax
	cmpl	%ecx, %r10d
	jl	 .L2
	movl	%ecx, %r10d
	movl	12(%rdi,%r11,4), %ecx
	cmpl	%r10d, %ecx
	jge	 .L3
.L6:
	leal	3(%r11), %eax
	leaq	4(%r11), %rdx
	cmpq	%r9, %rdx
	jb	 .L4
	jmp	 .L5
nopw	%cs:(%rax,%rax)
.L2:
	leal	2(%r11), %eax
	movl	12(%rdi,%r11,4), %ecx
	cmpl	%r10d, %ecx
	jl	 .L6
.L3:
	movl	%r10d, %ecx
	leaq	4(%r11), %rdx
	cmpq	%r9, %rdx
	jae	 .L5
.L4:
	movl	16(%rdi,%r11,4), %r10d
	movq	%rdx, %r11
	jmp	 .L7
.L5:
	movl	%ecx, %r10d
	cmpl	%esi, %r8d
	jl	 .L8
	jmp	 .L9
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	xorl	%eax, %eax
	cmpl	%esi, %r8d
	jge	 .L9
.L8:
	movslq	%r8d, %rdx
	movslq	%esi, %r9
	movq	%rdx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rsi
	andq	$3, %rsi
	je	 .L10
	nopw	(%rax,%rax)
.L11:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovll	%ecx, %r10d
	cmovll	%edx, %eax
	addq	$1, %rdx
	addq	$-1, %rsi
	jne	 .L11
.L10:
	cmpq	$3, %r8
	jae	 .L12
	jmp	 .L9
	nop
.L15:
	movl	%esi, %r10d
	addq	$4, %rdx
	cmpq	%r9, %rdx
	je	 .L9
.L12:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovll	%ecx, %r10d
	movl	4(%rdi,%rdx,4), %ecx
	cmovll	%edx, %eax
	cmpl	%r10d, %ecx
	jl	 .L13
	movl	%r10d, %ecx
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jge	 .L14
.L17:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%esi, %r10d
	jge	 .L15
	jmp	 .L16
	nopl	(%rax)
.L13:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jl	 .L17
.L14:
	movl	%ecx, %esi
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%esi, %r10d
	jge	 .L15
.L16:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r9, %rdx
	jne	 .L12
.L9:
	retq