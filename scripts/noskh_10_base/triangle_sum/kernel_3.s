triangle_sum:
	.cfi_startproc
	pushq	%rbx
	xorl	%ecx, %ecx
	cmpl	$2, %edi
	jb	 .L0
	leal	-3(%rdi), %ebx
	cmpl	$-1, %ebx
	je	 .L0
	leal	-2(%rdi), %r8d
	xorl	%ecx, %ecx
	cmpl	$8, %r8d
	jb	 .L1
	movl	%r8d, %edx
	andl	$-8, %edx
	je	 .L1
	leal	(%rdx,%rdx), %esi
	addl	$1, %esi
	leal	-8(%rdx), %r9d
	xorl	%ecx, %ecx
	cmpl	$56, %r9d
	jb	 .L2
	shrl	$3, %r9d
	addl	$1, %r9d
	movl	%r9d, %r10d
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm1
	paddd	, %xmm1 <triangle_sum+0x66>
	andl	$-8, %r10d
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leal	-8(%r10), %ecx
	movl	%ecx, %r11d
	shrl	$3, %r11d
	addl	$1, %r11d
	pshufd	$245, %xmm0, %xmm2
	testl	%ecx, %ecx
	je	 .L3
	movl	%r11d, %ecx
	andl	$-2, %ecx
	pxor	%xmm3, %xmm3
	movdqa	, %xmm8 <triangle_sum+0xa2>
	movdqa	, %xmm9 <triangle_sum+0xab>
	movdqa	, %xmm10 <triangle_sum+0xb4>
	movdqa	, %xmm11 <triangle_sum+0xbd>
	pxor	%xmm4, %xmm4
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movdqa	%xmm1, %xmm7
	paddd	%xmm8, %xmm7
	movdqa	%xmm1, %xmm6
	psrld	$1, %xmm6
	psrld	$1, %xmm7
	pshufd	$245, %xmm6, %xmm5
	pmuludq	%xmm0, %xmm6
	pshufd	$232, %xmm6, %xmm6
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm6
	pshufd	$245, %xmm7, %xmm5
	pmuludq	%xmm0, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm7
	psrld	$1, %xmm6
	paddd	%xmm3, %xmm6
	psrld	$1, %xmm7
	paddd	%xmm4, %xmm7
	movdqa	%xmm1, %xmm3
	paddd	%xmm9, %xmm3
	movdqa	%xmm1, %xmm4
	paddd	%xmm10, %xmm4
	psrld	$1, %xmm3
	psrld	$1, %xmm4
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm3
	pshufd	$245, %xmm4, %xmm5
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm4
	psrld	$1, %xmm3
	paddd	%xmm6, %xmm3
	psrld	$1, %xmm4
	paddd	%xmm7, %xmm4
	paddd	%xmm11, %xmm1
	addl	$-2, %ecx
	jne	 .L4
	testb	$1, %r11b
	je	 .L5
.L9:
	movdqa	, %xmm5 <triangle_sum+0x1af>
	paddd	%xmm1, %xmm5
	psrld	$1, %xmm1
	psrld	$1, %xmm5
	pshufd	$245, %xmm1, %xmm6
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm1
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm2
	punpckldq	%xmm2, %xmm0
	psrld	$1, %xmm1
	paddd	%xmm1, %xmm3
	psrld	$1, %xmm0
	paddd	%xmm0, %xmm4
.L5:
	paddd	%xmm4, %xmm3
	pshufd	$238, %xmm3, %xmm0
	paddd	%xmm3, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	cmpl	%r10d, %r9d
	je	 .L1
	shll	$3, %r10d
	subl	%r10d, %edx
	nopl	(%rax,%rax)
.L2:
	movl	%edx, %eax
	shrl	%eax
	imull	%esi, %eax
	shrl	%eax
	addl	%eax, %ecx
	addl	$-8, %edx
	jne	 .L2
.L1:
	testl	%ebx, %ebx
	js	 .L0
	je	 .L6
	andl	$-2, %r8d
	movl	$1, %r9d
	xorl	%r10d, %r10d
	movl	$3, %r11d
	movl	%edi, %esi
	nopl	(%rax,%rax)
.L7:
	leal	-2(%rsi), %eax
	imull	%r10d, %eax
	xorl	%edx, %edx
	divl	%ecx
	addl	%r9d, %ecx
	addl	%eax, %ecx
	leal	1(%r10), %eax
	imull	%esi, %eax
	xorl	%edx, %edx
	divl	%ecx
	addl	%r11d, %ecx
	addl	%eax, %ecx
	addl	$4, %r9d
	addl	$2, %r10d
	addl	$4, %esi
	addl	$4, %r11d
	cmpl	%r10d, %r8d
	jne	 .L7
	addl	$-2, %esi
	movl	%esi, %r8d
	testb	$1, %dil
	je	 .L0
.L8:
	imull	%r8d, %r10d
	movl	%r10d, %eax
	xorl	%edx, %edx
	divl	%ecx
	addl	%ecx, %r9d
	addl	%eax, %r9d
	movl	%r9d, %ecx
.L0:
	movl	%ecx, %eax
	popq	%rbx
	retq
.L6:
	movl	$1, %r9d
	xorl	%r10d, %r10d
	testb	$1, %dil
	jne	 .L8
	jmp	 .L0
.L3:
	pxor	%xmm3, %xmm3
	pxor	%xmm4, %xmm4
	testb	$1, %r11b
	jne	 .L9
	jmp	 .L5