square_root:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r14d
	movq	%rdi, %r15
	movl	%esi, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %r12d
	xorl	%ebx, %ebx
	xorps	%xmm2, %xmm2
	jmp	 .L2
	nopl	(%rax)
.L16:
	movaps	%xmm1, %xmm0
	callq	 .L3
.L3:
	xorps	%xmm2, %xmm2
.L15:
	movss	%xmm0, 12(%r15,%rbx,4)
	addq	$4, %rbx
	cmpq	%r12, %rbx
	jae	 .L4
.L2:
	movss	(%r15,%rbx,4), %xmm0
	ucomiss	%xmm0, %xmm2
	xorps	%xmm1, %xmm1
	ja	 .L5
	ucomiss	%xmm2, %xmm0
	jb	 .L6
	xorps	%xmm1, %xmm1
	sqrtss	%xmm0, %xmm1
	jmp	 .L5
	nopl	(%rax,%rax)
.L6:
	callq	 .L7
.L7:
	xorps	%xmm2, %xmm2
	movaps	%xmm0, %xmm1
.L5:
	movss	%xmm1, (%r15,%rbx,4)
	movss	4(%r15,%rbx,4), %xmm0
	xorps	%xmm3, %xmm3
	ucomiss	%xmm0, %xmm3
	xorps	%xmm1, %xmm1
	ja	 .L8
	ucomiss	%xmm2, %xmm0
	jb	 .L9
	xorps	%xmm1, %xmm1
	sqrtss	%xmm0, %xmm1
.L8:
	movss	%xmm1, 4(%r15,%rbx,4)
	movss	8(%r15,%rbx,4), %xmm0
	ucomiss	%xmm0, %xmm3
	jbe	 .L10
	jmp	 .L11
nopw	%cs:(%rax,%rax)
	nop
.L9:
	callq	 .L12
.L12:
	xorps	%xmm3, %xmm3
	xorps	%xmm2, %xmm2
	movaps	%xmm0, %xmm1
	movss	%xmm1, 4(%r15,%rbx,4)
	movss	8(%r15,%rbx,4), %xmm0
	ucomiss	%xmm0, %xmm3
	ja	 .L11
.L10:
	ucomiss	%xmm2, %xmm0
	jb	 .L13
	xorps	%xmm3, %xmm3
	sqrtss	%xmm0, %xmm3
	jmp	 .L11
	nop
.L13:
	callq	 .L14
.L14:
	xorps	%xmm2, %xmm2
	movaps	%xmm0, %xmm3
.L11:
	movss	%xmm3, 8(%r15,%rbx,4)
	movss	12(%r15,%rbx,4), %xmm1
	xorps	%xmm0, %xmm0
	ucomiss	%xmm1, %xmm0
	ja	 .L15
	ucomiss	%xmm2, %xmm1
	jb	 .L16
	xorps	%xmm0, %xmm0
	sqrtss	%xmm1, %xmm0
	jmp	 .L15
.L1:
	xorl	%ebx, %ebx
.L4:
	cmpl	%r14d, %ebx
	jge	 .L0
	movl	%ebx, %r12d
	movl	%r14d, %r13d
	subl	%ebx, %r14d
	movq	%r12, %rbx
	notq	%rbx
	testb	$1, %r14b
	je	 .L17
	movss	(%r15,%r12,4), %xmm0
	xorps	%xmm1, %xmm1
	ucomiss	%xmm0, %xmm1
	ja	 .L18
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jb	 .L19
	xorps	%xmm1, %xmm1
	sqrtss	%xmm0, %xmm1
	jmp	 .L18
.L19:
	callq	 .L20
.L20:
	movaps	%xmm0, %xmm1
.L18:
	movss	%xmm1, (%r15,%r12,4)
	addq	$1, %r12
.L17:
	addq	%r13, %rbx
	jne	 .L21
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.L21:
	xorps	%xmm2, %xmm2
	jmp	 .L22
	nopl	(%rax,%rax)
.L28:
	movaps	%xmm1, %xmm0
	callq	 .L23
.L23:
	xorps	%xmm2, %xmm2
.L27:
	movss	%xmm0, 4(%r15,%r12,4)
	addq	$2, %r12
	cmpq	%r12, %r13
	je	 .L0
.L22:
	movss	(%r15,%r12,4), %xmm0
	ucomiss	%xmm0, %xmm2
	xorps	%xmm1, %xmm1
	ja	 .L24
	ucomiss	%xmm2, %xmm0
	jb	 .L25
	xorps	%xmm1, %xmm1
	sqrtss	%xmm0, %xmm1
	jmp	 .L24
	nopw	(%rax,%rax)
.L25:
	callq	 .L26
.L26:
	xorps	%xmm2, %xmm2
	movaps	%xmm0, %xmm1
.L24:
	movss	%xmm1, (%r15,%r12,4)
	movss	4(%r15,%r12,4), %xmm1
	xorps	%xmm0, %xmm0
	ucomiss	%xmm1, %xmm0
	ja	 .L27
	ucomiss	%xmm2, %xmm1
	jb	 .L28
	xorps	%xmm0, %xmm0
	sqrtss	%xmm1, %xmm0
	jmp	 .L27