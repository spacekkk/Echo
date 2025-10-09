triangle_prod:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movl	$1, %eax
	cmpl	$2, %edi
	jae	 .L0
.L2:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L0:
	movl	$1, %edx
	xorl	%r13d, %r13d
	movl	$2, %r11d
	movl	$3, %r10d
	movl	$4294967290, %r8d
	movl	$4294967291, %r9d
	movaps	, %xmm7 <triangle_prod+0x46>
	movdqa	, %xmm15 <triangle_prod+0x4f>
	movdqa	, %xmm11 <triangle_prod+0x58>
	movdqa	, %xmm14 <triangle_prod+0x61>
	movdqa	, %xmm6 <triangle_prod+0x69>
	movdqa	, %xmm2 <triangle_prod+0x71>
	movdqa	, %xmm3 <triangle_prod+0x79>
	movdqa	, %xmm9 <triangle_prod+0x82>
	movdqa	, %xmm10 <triangle_prod+0x8b>
	movdqa	, %xmm13 <triangle_prod+0x94>
	movdqa	, %xmm1 <triangle_prod+0x9c>
	movl	$3, %ebp
	movl	$2, %ebx
	movl	$1, %eax
	movdqa	, %xmm4 <triangle_prod+0xb3>
	movdqa	, %xmm5 <triangle_prod+0xbb>
	jmp	 .L1
.L15:
	movdqa	, %xmm2 <triangle_prod+0xc5>
	movdqa	, %xmm3 <triangle_prod+0xcd>
	movdqa	, %xmm1 <triangle_prod+0xd5>
	movdqa	, %xmm5 <triangle_prod+0xdd>
	movaps	, %xmm7 <triangle_prod+0xe4>
nopw	%cs:(%rax,%rax)
	nop
.L4:
	leal	1(%rbx), %ecx
	addl	$1, %r13d
	addl	%r12d, %ebp
	addl	%r12d, %r11d
	addl	%r10d, %r8d
	addl	%r10d, %r9d
	leal	1(%r10), %esi
	movl	%esi, %r10d
	cmpl	%edi, %ebx
	movl	%ecx, %ebx
	je	 .L2
.L1:
	leal	3(%r13), %r12d
	addl	%ebx, %edx
	cmpl	$9, %ebx
	jae	 .L3
	testl	%edx, %edx
	je	 .L4
	movl	$1, %esi
	cmpl	$8, %ebp
	jb	 .L5
	movl	%r9d, %r14d
	shrl	$3, %r14d
	leal	-8(%rbp), %ecx
	movl	%ecx, %r15d
	shrl	$3, %r15d
	addl	$1, %r15d
	movd	%eax, %xmm1
	movaps	%xmm7, %xmm0
	movss	%xmm1, %xmm0
	cmpl	$24, %ecx
	jae	 .L6
	movdqa	, %xmm7 <triangle_prod+0x162>
	movdqa	, %xmm5 <triangle_prod+0x16a>
	jmp	 .L7
	nop
.L3:
	cmpl	$2, %edx
	jb	 .L4
	cmpl	$8, %r11d
	jae	 .L8
	movl	%edx, %ecx
	jmp	 .L9
.L8:
	movl	%r8d, %r14d
	shrl	$3, %r14d
	leal	-8(%r11), %ecx
	movl	%ecx, %r15d
	shrl	$3, %r15d
	addl	$1, %r15d
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm14
	paddd	, %xmm14 <triangle_prod+0x1af>
	movd	%eax, %xmm0
	movss	%xmm0, %xmm7
	cmpl	$24, %ecx
	jae	 .L10
	movdqa	, %xmm2 <triangle_prod+0x1c8>
	movdqa	%xmm13, %xmm15
	movdqa	%xmm10, %xmm13
	jmp	 .L11
.L6:
	leal	1(%r14), %eax
	andl	$-4, %eax
	movdqa	, %xmm7 <triangle_prod+0x1e6>
	movdqa	, %xmm5 <triangle_prod+0x1ee>
	movdqa	%xmm2, %xmm12
	movdqa	%xmm3, %xmm8
	nopl	(%rax,%rax)
.L12:
	movdqa	%xmm7, %xmm2
	paddd	%xmm15, %xmm2
	pshufd	$245, %xmm0, %xmm1
	pshufd	$245, %xmm7, %xmm3
	pmuludq	%xmm1, %xmm3
	pmuludq	%xmm7, %xmm0
	pshufd	$245, %xmm5, %xmm1
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm5, %xmm2
	movdqa	%xmm7, %xmm1
	paddd	%xmm11, %xmm1
	movdqa	%xmm7, %xmm5
	paddd	%xmm14, %xmm5
	pmuludq	%xmm1, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm5, %xmm2
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm4, %xmm3
	movdqa	%xmm7, %xmm4
	paddd	%xmm6, %xmm4
	movdqa	%xmm7, %xmm5
	paddd	%xmm12, %xmm5
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm1, %xmm6
	pmuludq	%xmm0, %xmm4
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm5
	movdqa	%xmm7, %xmm2
	paddd	%xmm8, %xmm2
	movdqa	%xmm7, %xmm3
	paddd	%xmm9, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm6, %xmm2
	movdqa	, %xmm6 <triangle_prod+0x2b0>
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm5
	paddd	, %xmm7 <triangle_prod+0x2dc>
	addl	$-4, %eax
	jne	 .L12
.L7:
	movl	%ebp, %esi
	andl	$-8, %esi
	movdqa	%xmm0, %xmm2
	movdqa	%xmm5, %xmm1
	testb	$3, %r15b
	je	 .L13
	addb	$1, %r14b
	movzbl	%r14b, %eax
	andl	$3, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L14:
	movdqa	%xmm7, %xmm1
	paddd	%xmm15, %xmm1
	movdqa	%xmm7, %xmm2
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pshufd	$245, %xmm7, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm0
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	punpckldq	%xmm0, %xmm1
	paddd	%xmm11, %xmm7
	movdqa	%xmm2, %xmm0
	movdqa	%xmm1, %xmm5
	addl	$-1, %eax
	jne	 .L14
.L13:
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$170, %xmm3, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%esi, %ebp
	movdqa	, %xmm4 <triangle_prod+0x3a5>
	je	 .L15
	orl	$1, %esi
	movdqa	, %xmm2 <triangle_prod+0x3b6>
	movdqa	, %xmm3 <triangle_prod+0x3be>
	movdqa	, %xmm1 <triangle_prod+0x3c6>
	movdqa	, %xmm5 <triangle_prod+0x3ce>
	movaps	, %xmm7 <triangle_prod+0x3d5>
nopw	%cs:(%rax,%rax)
	nop
.L5:
	imull	%esi, %eax
	leal	1(%rsi), %ecx
	cmpl	%edx, %esi
	movl	%ecx, %esi
	jb	 .L5
	jmp	 .L4
.L10:
	leal	1(%r14), %eax
	andl	$-4, %eax
	movdqa	, %xmm2 <triangle_prod+0x400>
	movdqa	%xmm13, %xmm15
	movdqa	%xmm10, %xmm13
	movdqa	%xmm1, %xmm10
	movdqa	%xmm4, %xmm11
	movdqa	%xmm5, %xmm8
	movdqa	, %xmm9 <triangle_prod+0x422>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movdqa	%xmm14, %xmm0
	paddd	%xmm13, %xmm0
	pshufd	$245, %xmm7, %xmm1
	pshufd	$245, %xmm14, %xmm5
	pmuludq	%xmm1, %xmm5
	pmuludq	%xmm14, %xmm7
	pshufd	$245, %xmm2, %xmm1
	pshufd	$245, %xmm0, %xmm12
	pmuludq	%xmm1, %xmm12
	pmuludq	%xmm2, %xmm0
	movdqa	%xmm14, %xmm1
	paddd	%xmm15, %xmm1
	movdqa	%xmm14, %xmm2
	paddd	%xmm9, %xmm2
	pmuludq	%xmm1, %xmm7
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm5, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm12, %xmm2
	movdqa	%xmm14, %xmm5
	paddd	%xmm10, %xmm5
	movdqa	%xmm14, %xmm6
	paddd	%xmm11, %xmm6
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm1, %xmm3
	pmuludq	%xmm7, %xmm5
	pshufd	$245, %xmm6, %xmm1
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm6
	movdqa	%xmm14, %xmm0
	paddd	%xmm8, %xmm0
	movdqa	%xmm14, %xmm4
	paddd	, %xmm4 <triangle_prod+0x4d6>
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm7
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm7
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm2
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	, %xmm14 <triangle_prod+0x515>
	addl	$-4, %eax
	jne	 .L16
.L11:
	movl	%r11d, %esi
	andl	$-8, %esi
	movdqa	%xmm7, %xmm1
	movdqa	%xmm2, %xmm0
	testb	$3, %r15b
	movdqa	%xmm13, %xmm10
	movdqa	%xmm15, %xmm13
	je	 .L17
	addb	$1, %r14b
	movzbl	%r14b, %eax
	andl	$3, %eax
	nopw	(%rax,%rax)
.L18:
	movdqa	%xmm14, %xmm0
	paddd	%xmm10, %xmm0
	movdqa	%xmm14, %xmm1
	pmuludq	%xmm7, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm7, %xmm3
	pshufd	$245, %xmm14, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm3
	punpckldq	%xmm3, %xmm1
	pshufd	$245, %xmm0, %xmm3
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	paddd	%xmm13, %xmm14
	movdqa	%xmm1, %xmm7
	movdqa	%xmm0, %xmm2
	addl	$-1, %eax
	jne	 .L18
.L17:
	pshufd	$245, %xmm1, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$170, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pmuludq	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpl	%esi, %r11d
	movdqa	, %xmm6 <triangle_prod+0x5e9>
	movdqa	, %xmm15 <triangle_prod+0x5f2>
	movdqa	, %xmm11 <triangle_prod+0x5fb>
	movdqa	, %xmm5 <triangle_prod+0x603>
	movdqa	, %xmm9 <triangle_prod+0x60c>
	jne	 .L19
	movaps	, %xmm7 <triangle_prod+0x615>
	movdqa	, %xmm14 <triangle_prod+0x61e>
	movdqa	, %xmm2 <triangle_prod+0x626>
	movdqa	, %xmm3 <triangle_prod+0x62e>
	movdqa	, %xmm1 <triangle_prod+0x636>
	movdqa	, %xmm4 <triangle_prod+0x63e>
	jmp	 .L4
.L19:
	movl	%edx, %ecx
	subl	%esi, %ecx
	movaps	, %xmm7 <triangle_prod+0x64e>
	movdqa	, %xmm14 <triangle_prod+0x657>
	movdqa	, %xmm2 <triangle_prod+0x65f>
	movdqa	, %xmm3 <triangle_prod+0x667>
	movdqa	, %xmm1 <triangle_prod+0x66f>
	movdqa	, %xmm4 <triangle_prod+0x677>
	nopw	(%rax,%rax)
.L9:
	imull	%ecx, %eax
	addl	$-1, %ecx
	cmpl	$1, %ecx
	ja	 .L9
	jmp	 .L4