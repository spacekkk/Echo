square_root:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r14d
	movq	%rdi, %r15
	xorl	%ebx, %ebx
	cmpl	$4, %esi
	jae	 .L1
.L20:
	cmpl	%r14d, %ebx
	jge	 .L0
	movl	%ebx, %r12d
	movl	%r14d, %ebp
	subl	%ebx, %ebp
	notl	%ebx
	addl	%r14d, %ebx
	andl	$3, %ebp
	je	 .L2
	xorps	%xmm1, %xmm1
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	callq	 .L4
.L4:
	xorps	%xmm1, %xmm1
	movss	%xmm0, (%r15,%r12,4)
	addq	$1, %r12
	addl	$-1, %ebp
	je	 .L2
.L3:
	movss	(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L5
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, (%r15,%r12,4)
	addq	$1, %r12
	addl	$-1, %ebp
	jne	 .L3
.L2:
	cmpl	$3, %ebx
	jb	 .L0
	xorps	%xmm1, %xmm1
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L13:
	callq	 .L7
.L7:
	xorps	%xmm1, %xmm1
	movss	%xmm0, 12(%r15,%r12,4)
	addq	$4, %r12
	cmpl	%r14d, %r12d
	jge	 .L0
.L6:
	movss	(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L8
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, (%r15,%r12,4)
	movss	4(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	 .L9
.L16:
	callq	 .L10
.L10:
	xorps	%xmm1, %xmm1
	movss	%xmm0, 4(%r15,%r12,4)
	movss	8(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	 .L11
.L17:
	callq	 .L12
.L12:
	xorps	%xmm1, %xmm1
	movss	%xmm0, 8(%r15,%r12,4)
	movss	12(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L13
	jmp	 .L14
nopw	%cs:(%rax,%rax)
	nop
.L8:
	callq	 .L15
.L15:
	xorps	%xmm1, %xmm1
	movss	%xmm0, (%r15,%r12,4)
	movss	4(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L16
.L9:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 4(%r15,%r12,4)
	movss	8(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L17
.L11:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 8(%r15,%r12,4)
	movss	12(%r15,%r12,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L13
.L14:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 12(%r15,%r12,4)
	addq	$4, %r12
	cmpl	%r14d, %r12d
	jl	 .L6
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L1:
	leal	-4(%r14), %r12d
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	jmp	 .L18
	nopl	(%rax,%rax)
.L26:
	callq	 .L19
.L19:
	xorps	%xmm1, %xmm1
.L31:
	movss	%xmm0, 12(%r15,%rbx,4)
	addq	$4, %rbx
	cmpq	%r12, %rbx
	ja	 .L20
.L18:
	movss	(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L21
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, (%r15,%rbx,4)
	movss	4(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	 .L22
.L29:
	callq	 .L23
.L23:
	xorps	%xmm1, %xmm1
	movss	%xmm0, 4(%r15,%rbx,4)
	movss	8(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jae	 .L24
.L30:
	callq	 .L25
.L25:
	xorps	%xmm1, %xmm1
	movss	%xmm0, 8(%r15,%rbx,4)
	movss	12(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L26
	jmp	 .L27
nopw	%cs:(%rax,%rax)
	nop
.L21:
	callq	 .L28
.L28:
	xorps	%xmm1, %xmm1
	movss	%xmm0, (%r15,%rbx,4)
	movss	4(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L29
.L22:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 4(%r15,%rbx,4)
	movss	8(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L30
.L24:
	sqrtss	%xmm0, %xmm0
	movss	%xmm0, 8(%r15,%rbx,4)
	movss	12(%r15,%rbx,4), %xmm0
	ucomiss	%xmm1, %xmm0
	jb	 .L26
.L27:
	sqrtss	%xmm0, %xmm0
	jmp	 .L31