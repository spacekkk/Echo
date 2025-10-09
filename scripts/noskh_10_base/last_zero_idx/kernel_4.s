last_zero_idx:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%ecx, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	cmpl	$0, 4(%rdi,%rcx,4)
	leal	1(%rcx), %edx
	cmovnel	%eax, %edx
	leal	2(%rcx), %r9d
	cmpl	$0, 8(%rdi,%rcx,4)
	cmovnel	%edx, %r9d
	leal	3(%rcx), %eax
	cmpl	$0, 12(%rdi,%rcx,4)
	cmovnel	%r9d, %eax
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
	andl	$3, %esi
	jne	 .L3
.L4:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	andl	$3, %esi
	je	 .L4
.L3:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	cmpl	$2, %esi
	jb	 .L4
	movq	%rcx, %rdx
	orq	$1, %rdx
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	addl	$-3, %esi
	cmpl	$-3, %esi
	ja	 .L4
	orq	$2, %rcx
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	retq