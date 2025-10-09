mirror_image:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	pushq	%rbx
	movl	%edx, %r9d
	movb	$1, %al
	cmpl	$8, %edx
	jae	 .L1
	xorl	%r8d, %r8d
	jmp	 .L2
.L0:
	movb	$1, %al
	retq
.L1:
	leaq	-1(%r9), %r10
	leal	-1(%rdx), %ecx
	movl	%ecx, %r11d
	subl	%r10d, %r11d
	xorl	%r8d, %r8d
	cmpl	%ecx, %r11d
	jg	 .L2
	shrq	$32, %r10
	jne	 .L2
	movl	%r9d, %r8d
	andl	$-8, %r8d
	leaq	(,%r9,4), %r10
	andq	$-32, %r10
	movdqa	, %xmm0 <mirror_image+0x58>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	nop
.L3:
	movdqu	(%rdi,%rax), %xmm2
	movdqu	16(%rdi,%rax), %xmm3
	movslq	%ecx, %rcx
	movdqu	-28(%rsi,%rcx,4), %xmm4
	movdqu	-12(%rsi,%rcx,4), %xmm5
	pshufd	$27, %xmm5, %xmm5
	pcmpeqd	%xmm2, %xmm5
	packssdw	%xmm5, %xmm5
	pshufd	$27, %xmm4, %xmm2
	pcmpeqd	%xmm3, %xmm2
	packssdw	%xmm2, %xmm2
	packsswb	%xmm5, %xmm5
	pand	%xmm5, %xmm0
	packsswb	%xmm2, %xmm2
	pand	%xmm2, %xmm1
	addq	$32, %rax
	addl	$-8, %ecx
	cmpq	%rax, %r10
	jne	 .L3
	movdqa	, %xmm2 <mirror_image+0xb8>
	pcmpeqb	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpl	$16843009, %eax
	sete	%al
	cmpq	%r9, %r8
	je	 .L4
.L2:
	movq	%r8, %r11
	notq	%r11
	testb	$1, %r9b
	je	 .L5
	movl	(%rdi,%r8,4), %r10d
	movl	%r8d, %ecx
	notl	%ecx
	addl	%edx, %ecx
	movslq	%ecx, %rcx
	xorl	%ebx, %ebx
	cmpl	(%rsi,%rcx,4), %r10d
	movzbl	%al, %eax
	cmovnel	%ebx, %eax
	orq	$1, %r8
.L5:
	addq	%r9, %r11
	je	 .L4
	subq	%r8, %r9
	movl	%r8d, %ecx
	notl	%ecx
	addl	%edx, %ecx
	leaq	(%rdi,%r8,4), %r10
	addq	$4, %r10
	xorl	%r8d, %r8d
	xorl	%edi, %edi
	nop
.L6:
	movslq	%ecx, %rcx
	movl	-4(%r10,%rdi,4), %r11d
	movl	(%r10,%rdi,4), %edx
	xorl	(%rsi,%rcx,4), %r11d
	leal	-1(%rcx), %ebx
	movslq	%ebx, %rbx
	xorl	(%rsi,%rbx,4), %edx
	movzbl	%al, %eax
	orl	%r11d, %edx
	cmovnel	%r8d, %eax
	addq	$2, %rdi
	addl	$-2, %ecx
	cmpq	%rdi, %r9
	jne	 .L6
.L4:
	andb	$1, %al
	popq	%rbx
	retq