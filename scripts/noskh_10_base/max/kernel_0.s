max:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jae	 .L1
	movl	$4294967295, %eax
	movl	$2147483648, %r11d
	xorl	%r9d, %r9d
	jmp	 .L2
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	leal	-4(%rsi), %r8d
	movl	$2147483648, %r11d
	movl	$4294967295, %eax
	xorl	%edx, %edx
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movl	%ecx, %r11d
	addq	$4, %rdx
	cmpq	%r8, %rdx
	ja	 .L4
.L3:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r11d, %ecx
	cmovgl	%ecx, %r11d
	movl	4(%rdi,%rdx,4), %r9d
	cmovgl	%edx, %eax
	cmpl	%r11d, %r9d
	jg	 .L5
	movl	%r11d, %r9d
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	jle	 .L6
.L9:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r11d
	cmpl	%ecx, %r11d
	jle	 .L7
	jmp	 .L8
	nop
.L5:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	jg	 .L9
.L6:
	movl	%r9d, %ecx
	movl	12(%rdi,%rdx,4), %r11d
	cmpl	%ecx, %r11d
	jle	 .L7
.L8:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jbe	 .L3
.L4:
	movl	%esi, %r9d
	andl	$-4, %r9d
.L2:
	leal	3(%rsi), %ecx
	testl	%esi, %esi
	cmovnsl	%esi, %ecx
	andl	$-4, %ecx
	subl	%ecx, %esi
	testl	%esi, %esi
	jle	 .L10
	leal	-1(%rsi), %r8d
	testb	$3, %sil
	je	 .L11
	movl	%esi, %r10d
	andl	$3, %r10d
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movl	(%rdi,%r9,4), %ecx
	cmpl	%r11d, %ecx
	cmovgl	%ecx, %r11d
	cmovgl	%r9d, %eax
	addq	$1, %r9
	addq	$1, %rdx
	cmpl	%edx, %r10d
	jne	 .L12
	subl	%edx, %esi
.L11:
	cmpl	$3, %r8d
	jb	 .L10
	addl	$-1, %esi
	jmp	 .L13
	nopl	(%rax)
.L16:
	movl	%edx, %r11d
	addl	$-4, %esi
	addq	$4, %r9
	cmpl	$-2, %esi
	jae	 .L10
.L13:
	movl	(%rdi,%r9,4), %ecx
	cmpl	%r11d, %ecx
	cmovgl	%ecx, %r11d
	movl	4(%rdi,%r9,4), %ecx
	cmovgl	%r9d, %eax
	cmpl	%r11d, %ecx
	jg	 .L14
	movl	%r11d, %ecx
	movl	8(%rdi,%r9,4), %edx
	cmpl	%ecx, %edx
	jle	 .L15
.L18:
	leal	2(%r9), %eax
	movl	12(%rdi,%r9,4), %r11d
	cmpl	%edx, %r11d
	jle	 .L16
	jmp	 .L17
nopw	%cs:(%rax,%rax)
	nop
.L14:
	leal	1(%r9), %eax
	movl	8(%rdi,%r9,4), %edx
	cmpl	%ecx, %edx
	jg	 .L18
.L15:
	movl	%ecx, %edx
	movl	12(%rdi,%r9,4), %r11d
	cmpl	%edx, %r11d
	jle	 .L16
.L17:
	leal	3(%r9), %eax
	addl	$-4, %esi
	addq	$4, %r9
	cmpl	$-2, %esi
	jb	 .L13
.L10:
	retq