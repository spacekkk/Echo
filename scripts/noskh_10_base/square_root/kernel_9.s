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
	xorps	%xmm1, %xmm1
	jmp	 .L2
	nopl	(%rax)
.L21:
	callq	 .L3
.L3:
	xorps	%xmm1, %xmm1
.L22:
	movss	%xmm0, 12(%r15,%rbx,4)
.L8:
	addq	$4, %rbx
	cmpq	%r12, %rbx
	jae	 .L4
.L2:
	movss	(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	ja	 .L5
	movss	4(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	ja	 .L6
.L13:
	movss	8(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	ja	 .L7
.L17:
	movss	12(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L8
	jmp	 .L9
.L5:
	jb	 .L10
	sqrtss	%xmm0, %xmm0
	jmp	 .L11
	nopl	(%rax,%rax)
.L10:
	callq	 .L12
.L12:
	xorps	%xmm1, %xmm1
.L11:
	movss	%xmm0, (%r15,%rbx,4)
	movss	4(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L13
.L6:
	jb	 .L14
	sqrtss	%xmm0, %xmm0
	jmp	 .L15
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L14:
	callq	 .L16
.L16:
	xorps	%xmm1, %xmm1
.L15:
	movss	%xmm0, 4(%r15,%rbx,4)
	movss	8(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L17
.L7:
	jb	 .L18
	sqrtss	%xmm0, %xmm0
	jmp	 .L19
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L18:
	callq	 .L20
.L20:
	xorps	%xmm1, %xmm1
.L19:
	movss	%xmm0, 8(%r15,%rbx,4)
	movss	12(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L8
.L9:
	jb	 .L21
	sqrtss	%xmm0, %xmm0
	jmp	 .L22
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
	je	 .L23
	movss	(%r15,%r12,4), %xmm0
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jbe	 .L24
	jb	 .L25
	sqrtss	%xmm0, %xmm0
	jmp	 .L26
.L25:
	callq	 .L26
.L26:
	movss	%xmm0, (%r15,%r12,4)
.L24:
	addq	$1, %r12
.L23:
	addq	%r13, %rbx
	jne	 .L27
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.L27:
	xorps	%xmm1, %xmm1
	jmp	 .L28
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L36:
	callq	 .L29
.L29:
	xorps	%xmm1, %xmm1
.L37:
	movss	%xmm0, 4(%r15,%r12,4)
.L31:
	addq	$2, %r12
	cmpq	%r12, %r13
	je	 .L0
.L28:
	movss	(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	ja	 .L30
	movss	4(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L31
	jmp	 .L32
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L30:
	jb	 .L33
	sqrtss	%xmm0, %xmm0
	jmp	 .L34
	nopl	(%rax,%rax)
.L33:
	callq	 .L35
.L35:
	xorps	%xmm1, %xmm1
.L34:
	movss	%xmm0, (%r15,%r12,4)
	movss	4(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jbe	 .L31
.L32:
	jb	 .L36
	sqrtss	%xmm0, %xmm0
	jmp	 .L37