	.text
	.file	"kernel_4.c"
	.file	0 "/home/jun/work/super/trusted_lift/scripts" ".tmp/mem_cpy/kernel_4.c" md5 0x00227e7e899ba304d3b886f397893cd3
	.file	1 "/usr/include" "stdint.h" md5 0xa48e64edacc5b19f56c99745232c963c
	.file	2 "/usr/include/x86_64-linux-gnu/bits" "types.h" md5 0xd108b5f93a74c50510d7d9bc0ab36df9
	.file	3 "/usr/include/x86_64-linux-gnu/bits" "stdint-uintn.h" md5 0x2bf2ae53c58c01b1a1b9383b5195125c
	.globl	mem_cpy
	.p2align	4, 0x90
	.type	mem_cpy,@function
mem_cpy:
.Lfunc_begin0:
	.loc	0 4 0
	.cfi_startproc
	.loc	0 5 11 prologue_end
	testq	%rdx, %rdx
.Ltmp0:
	.loc	0 5 9 is_stmt 0
	je	.LBB0_20
.Ltmp1:
	.loc	0 0 9
	leaq	(%rsi,%rdx), %rax
	cmpq	%rdi, %rax
.Ltmp2:
	.loc	0 10 17 is_stmt 1
	jbe	.LBB0_9
.Ltmp3:
	cmpq	$32, %rdx
	jb	.LBB0_9
.Ltmp4:
	.loc	0 0 17 is_stmt 0
	leaq	(%rdi,%rdx), %rax
	.loc	0 10 17
	cmpq	%rsi, %rax
	jbe	.LBB0_9
.Ltmp5:
	.loc	0 11 27 is_stmt 1
	movq	%rdx, %r9
	shrq	$5, %r9
.Ltmp6:
	.loc	0 13 9
	cmpq	$1, %r9
	jne	.LBB0_21
.Ltmp7:
	.loc	0 0 9 is_stmt 0
	xorl	%r8d, %r8d
	jmp	.LBB0_6
.Ltmp8:
.LBB0_21:
	.loc	0 13 9
	andq	$-2, %r9
.Ltmp9:
	.loc	0 0 9
	xorl	%r8d, %r8d
	movq	%rsi, %rax
	movq	%rdi, %rcx
.Ltmp10:
	.p2align	4, 0x90
.LBB0_22:
	.loc	0 14 13 is_stmt 1
	movups	(%rax), %xmm0
	movups	16(%rax), %xmm1
	movups	%xmm1, 16(%rcx)
	movups	%xmm0, (%rcx)
.Ltmp11:
	movups	32(%rax), %xmm0
	movups	48(%rax), %xmm1
	movups	%xmm0, 32(%rcx)
	movups	%xmm1, 48(%rcx)
.Ltmp12:
	.loc	0 13 9
	addq	$64, %rcx
.Ltmp13:
	addq	$64, %rax
	addq	$64, %r8
	addq	$-2, %r9
	jne	.LBB0_22
.Ltmp14:
.LBB0_6:
	testb	$32, %dl
	je	.LBB0_8
.Ltmp15:
	.loc	0 14 13
	movups	(%r8,%rsi), %xmm0
	movups	16(%r8,%rsi), %xmm1
	movups	%xmm1, 16(%r8,%rdi)
	movups	%xmm0, (%r8,%rdi)
.Ltmp16:
.LBB0_8:
	.loc	0 17 28
	movq	%rdx, %rax
	andq	$-32, %rax
	.loc	0 17 18 is_stmt 0
	addq	%rax, %rdi
.Ltmp17:
	.loc	0 18 17 is_stmt 1
	addq	%rax, %rsi
.Ltmp18:
	.loc	0 19 11
	andl	$31, %edx
.Ltmp19:
.LBB0_9:
	.loc	0 0 11 is_stmt 0
	movl	$4294967288, %r10d
.Ltmp20:
	.loc	0 24 26 is_stmt 1
	andq	%rdx, %r10
.Ltmp21:
	.loc	0 24 5 is_stmt 0
	je	.LBB0_15
.Ltmp22:
	leaq	-1(%r10), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	.LBB0_23
.Ltmp23:
	.loc	0 0 5
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.Ltmp24:
.LBB0_23:
	.loc	0 24 5
	andq	$-4, %r9
	xorl	%ecx, %ecx
.Ltmp25:
	.p2align	4, 0x90
.LBB0_24:
	.loc	0 25 39 is_stmt 1
	movq	(%rsi,%rcx), %rax
	.loc	0 25 37 is_stmt 0
	movq	%rax, (%rdi,%rcx)
.Ltmp26:
	.loc	0 25 39
	movq	8(%rsi,%rcx), %rax
	.loc	0 25 37
	movq	%rax, 8(%rdi,%rcx)
.Ltmp27:
	.loc	0 25 39
	movq	16(%rsi,%rcx), %rax
	.loc	0 25 37
	movq	%rax, 16(%rdi,%rcx)
.Ltmp28:
	.loc	0 25 39
	movq	24(%rsi,%rcx), %rax
	.loc	0 25 37
	movq	%rax, 24(%rdi,%rcx)
.Ltmp29:
	.loc	0 24 35 is_stmt 1
	addq	$32, %rcx
.Ltmp30:
	.loc	0 24 5 is_stmt 0
	addq	$-4, %r9
	jne	.LBB0_24
.Ltmp31:
.LBB0_12:
	testq	%r8, %r8
	je	.LBB0_15
.Ltmp32:
	leaq	(%rdi,%rcx), %r9
	addq	%rsi, %rcx
.Ltmp33:
	.p2align	4, 0x90
.LBB0_14:
	.loc	0 25 39 is_stmt 1
	movq	(%rcx), %rax
	.loc	0 25 37 is_stmt 0
	movq	%rax, (%r9)
.Ltmp34:
	.loc	0 24 5 is_stmt 1
	addq	$8, %r9
.Ltmp35:
	addq	$8, %rcx
	addq	$-1, %r8
	jne	.LBB0_14
.Ltmp36:
.LBB0_15:
	.loc	0 28 28
	cmpq	%r10, %rdx
.Ltmp37:
	.loc	0 28 5 is_stmt 0
	jbe	.LBB0_20
.Ltmp38:
	movq	%r10, %r8
	notq	%r8
	addq	%rdx, %r8
	movq	%rdx, %rax
	andq	$3, %rax
	je	.LBB0_18
.Ltmp39:
	.p2align	4, 0x90
.LBB0_17:
	.loc	0 29 38 is_stmt 1
	movzbl	(%rsi,%r10), %ecx
	.loc	0 29 36 is_stmt 0
	movb	%cl, (%rdi,%r10)
.Ltmp40:
	.loc	0 28 33 is_stmt 1
	addq	$1, %r10
.Ltmp41:
	.loc	0 28 5 is_stmt 0
	addq	$-1, %rax
	jne	.LBB0_17
.Ltmp42:
.LBB0_18:
	cmpq	$3, %r8
	jb	.LBB0_20
.Ltmp43:
	.p2align	4, 0x90
.LBB0_19:
	.loc	0 29 38 is_stmt 1
	movzbl	(%rsi,%r10), %eax
	.loc	0 29 36 is_stmt 0
	movb	%al, (%rdi,%r10)
.Ltmp44:
	.loc	0 29 38
	movzbl	1(%rsi,%r10), %eax
	.loc	0 29 36
	movb	%al, 1(%rdi,%r10)
.Ltmp45:
	.loc	0 29 38
	movzbl	2(%rsi,%r10), %eax
	.loc	0 29 36
	movb	%al, 2(%rdi,%r10)
.Ltmp46:
	.loc	0 29 38
	movzbl	3(%rsi,%r10), %eax
	.loc	0 29 36
	movb	%al, 3(%rdi,%r10)
.Ltmp47:
	.loc	0 28 33 is_stmt 1
	addq	$4, %r10
.Ltmp48:
	.loc	0 28 28 is_stmt 0
	cmpq	%rdx, %r10
.Ltmp49:
	.loc	0 28 5
	jb	.LBB0_19
.Ltmp50:
.LBB0_20:
	.loc	0 31 1 is_stmt 1
	retq
.Ltmp51:
.Lfunc_end0:
	.size	mem_cpy, .Lfunc_end0-mem_cpy
	.cfi_endproc

	.file	4 "/usr/lib/llvm-14/lib/clang/14.0.0/include" "stddef.h" md5 0x2499dd2361b915724b073282bea3a7bc
	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_list_header_end0-.Ldebug_list_header_start0
.Ldebug_list_header_start0:
	.short	5
	.byte	8
	.byte	0
	.long	9
.Lloclists_table_base0:
	.long	.Ldebug_loc0-.Lloclists_table_base0
	.long	.Ldebug_loc1-.Lloclists_table_base0
	.long	.Ldebug_loc2-.Lloclists_table_base0
	.long	.Ldebug_loc3-.Lloclists_table_base0
	.long	.Ldebug_loc4-.Lloclists_table_base0
	.long	.Ldebug_loc5-.Lloclists_table_base0
	.long	.Ldebug_loc6-.Lloclists_table_base0
	.long	.Ldebug_loc7-.Lloclists_table_base0
	.long	.Ldebug_loc8-.Lloclists_table_base0
.Ldebug_loc0:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp17-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	4
	.uleb128 .Ltmp17-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	85
	.byte	159
	.byte	0
.Ldebug_loc1:
	.byte	4
	.uleb128 .Lfunc_begin0-.Lfunc_begin0
	.uleb128 .Ltmp18-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	4
	.uleb128 .Ltmp18-.Lfunc_begin0
	.uleb128 .Lfunc_end0-.Lfunc_begin0
	.byte	4
	.byte	163
	.byte	1
	.byte	84
	.byte	159
	.byte	0
.Ldebug_loc2:
	.byte	4
	.uleb128 .Ltmp1-.Lfunc_begin0
	.uleb128 .Ltmp50-.Lfunc_begin0
	.byte	1
	.byte	85
	.byte	0
.Ldebug_loc3:
	.byte	4
	.uleb128 .Ltmp1-.Lfunc_begin0
	.uleb128 .Ltmp50-.Lfunc_begin0
	.byte	1
	.byte	84
	.byte	0
.Ldebug_loc4:
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp6-.Lfunc_begin0
	.byte	5
	.byte	113
	.byte	0
	.byte	53
	.byte	37
	.byte	159
	.byte	4
	.uleb128 .Ltmp6-.Lfunc_begin0
	.uleb128 .Ltmp9-.Lfunc_begin0
	.byte	1
	.byte	89
	.byte	0
.Ldebug_loc5:
	.byte	4
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp10-.Lfunc_begin0
	.byte	2
	.byte	48
	.byte	159
	.byte	4
	.uleb128 .Ltmp10-.Lfunc_begin0
	.uleb128 .Ltmp11-.Lfunc_begin0
	.byte	18
	.byte	114
	.byte	0
	.byte	117
	.byte	0
	.byte	168
	.asciz	"\247\200\200"
	.byte	28
	.byte	17
	.byte	192
	.byte	0
	.byte	27
	.byte	17
	.byte	2
	.byte	30
	.byte	159
	.byte	4
	.uleb128 .Ltmp11-.Lfunc_begin0
	.uleb128 .Ltmp12-.Lfunc_begin0
	.byte	20
	.byte	114
	.byte	0
	.byte	117
	.byte	0
	.byte	168
	.asciz	"\247\200\200"
	.byte	28
	.byte	17
	.byte	192
	.byte	0
	.byte	27
	.byte	17
	.byte	2
	.byte	30
	.byte	49
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp12-.Lfunc_begin0
	.uleb128 .Ltmp13-.Lfunc_begin0
	.byte	21
	.byte	114
	.byte	0
	.byte	117
	.byte	0
	.byte	168
	.asciz	"\247\200\200"
	.byte	28
	.byte	17
	.byte	192
	.byte	0
	.byte	27
	.byte	17
	.byte	2
	.byte	30
	.byte	17
	.byte	2
	.byte	34
	.byte	159
	.byte	0
.Ldebug_loc6:
	.byte	4
	.uleb128 .Ltmp19-.Lfunc_begin0
	.uleb128 .Ltmp25-.Lfunc_begin0
	.byte	2
	.byte	48
	.byte	159
	.byte	4
	.uleb128 .Ltmp25-.Lfunc_begin0
	.uleb128 .Ltmp26-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp26-.Lfunc_begin0
	.uleb128 .Ltmp27-.Lfunc_begin0
	.byte	5
	.byte	114
	.byte	0
	.byte	56
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp27-.Lfunc_begin0
	.uleb128 .Ltmp28-.Lfunc_begin0
	.byte	5
	.byte	114
	.byte	0
	.byte	64
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp28-.Lfunc_begin0
	.uleb128 .Ltmp30-.Lfunc_begin0
	.byte	5
	.byte	114
	.byte	0
	.byte	72
	.byte	33
	.byte	159
	.byte	4
	.uleb128 .Ltmp30-.Lfunc_begin0
	.uleb128 .Ltmp31-.Lfunc_begin0
	.byte	1
	.byte	82
	.byte	4
	.uleb128 .Ltmp33-.Lfunc_begin0
	.uleb128 .Ltmp34-.Lfunc_begin0
	.byte	18
	.byte	121
	.byte	0
	.byte	114
	.byte	0
	.byte	117
	.byte	0
	.byte	34
	.byte	28
	.byte	17
	.byte	8
	.byte	27
	.byte	17
	.byte	8
	.byte	30
	.byte	114
	.byte	0
	.byte	34
	.byte	159
	.byte	4
	.uleb128 .Ltmp34-.Lfunc_begin0
	.uleb128 .Ltmp35-.Lfunc_begin0
	.byte	21
	.byte	121
	.byte	0
	.byte	114
	.byte	0
	.byte	117
	.byte	0
	.byte	34
	.byte	28
	.byte	17
	.byte	8
	.byte	27
	.byte	17
	.byte	8
	.byte	30
	.byte	17
	.byte	8
	.byte	114
	.byte	0
	.byte	34
	.byte	34
	.byte	159
	.byte	0
.Ldebug_loc7:
	.byte	4
	.uleb128 .Ltmp21-.Lfunc_begin0
	.uleb128 .Ltmp39-.Lfunc_begin0
	.byte	1
	.byte	90
	.byte	0
.Ldebug_loc8:
	.byte	4
	.uleb128 .Ltmp36-.Lfunc_begin0
	.uleb128 .Ltmp44-.Lfunc_begin0
	.byte	1
	.byte	90
	.byte	4
	.uleb128 .Ltmp44-.Lfunc_begin0
	.uleb128 .Ltmp45-.Lfunc_begin0
	.byte	3
	.byte	122
	.byte	1
	.byte	159
	.byte	4
	.uleb128 .Ltmp45-.Lfunc_begin0
	.uleb128 .Ltmp46-.Lfunc_begin0
	.byte	3
	.byte	122
	.byte	2
	.byte	159
	.byte	4
	.uleb128 .Ltmp46-.Lfunc_begin0
	.uleb128 .Ltmp48-.Lfunc_begin0
	.byte	3
	.byte	122
	.byte	3
	.byte	159
	.byte	4
	.uleb128 .Ltmp48-.Lfunc_begin0
	.uleb128 .Ltmp50-.Lfunc_begin0
	.byte	1
	.byte	90
	.byte	0
.Ldebug_list_header_end0:
	.section	.debug_abbrev,"",@progbits
	.byte	1
	.byte	17
	.byte	1
	.byte	37
	.byte	37
	.byte	19
	.byte	5
	.byte	3
	.byte	37
	.byte	114
	.byte	23
	.byte	16
	.byte	23
	.byte	27
	.byte	37
	.byte	17
	.byte	27
	.byte	18
	.byte	6
	.byte	115
	.byte	23
	.ascii	"\214\001"
	.byte	23
	.byte	0
	.byte	0
	.byte	2
	.byte	36
	.byte	0
	.byte	3
	.byte	37
	.byte	62
	.byte	11
	.byte	11
	.byte	11
	.byte	0
	.byte	0
	.byte	3
	.byte	22
	.byte	0
	.byte	73
	.byte	19
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	0
	.byte	0
	.byte	4
	.byte	15
	.byte	0
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	5
	.byte	38
	.byte	0
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	6
	.byte	46
	.byte	1
	.byte	17
	.byte	27
	.byte	18
	.byte	6
	.byte	64
	.byte	24
	.byte	122
	.byte	25
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	39
	.byte	25
	.byte	63
	.byte	25
	.byte	0
	.byte	0
	.byte	7
	.byte	5
	.byte	0
	.byte	2
	.byte	34
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	8
	.byte	5
	.byte	0
	.byte	2
	.byte	24
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	9
	.byte	52
	.byte	0
	.byte	2
	.byte	34
	.byte	3
	.byte	37
	.byte	58
	.byte	11
	.byte	59
	.byte	11
	.byte	73
	.byte	19
	.byte	0
	.byte	0
	.byte	10
	.byte	11
	.byte	1
	.byte	17
	.byte	27
	.byte	18
	.byte	6
	.byte	0
	.byte	0
	.byte	11
	.byte	15
	.byte	0
	.byte	0
	.byte	0
	.byte	12
	.byte	38
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0
.Ldebug_info_start0:
	.short	5
	.byte	1
	.byte	8
	.long	.debug_abbrev
	.byte	1
	.byte	0
	.short	12
	.byte	1
	.long	.Lstr_offsets_base0
	.long	.Lline_table_start0
	.byte	2
	.byte	0
	.long	.Lfunc_end0-.Lfunc_begin0
	.long	.Laddr_table_base0
	.long	.Lloclists_table_base0
	.byte	2
	.byte	10
	.byte	7
	.byte	8
	.byte	3
	.long	51
	.byte	4
	.byte	1
	.byte	90
	.byte	2
	.byte	3
	.byte	7
	.byte	8
	.byte	4
	.long	60
	.byte	5
	.long	65
	.byte	3
	.long	73
	.byte	6
	.byte	3
	.byte	27
	.byte	3
	.long	51
	.byte	5
	.byte	2
	.byte	45
	.byte	4
	.long	65
	.byte	4
	.long	91
	.byte	5
	.long	96
	.byte	3
	.long	104
	.byte	9
	.byte	3
	.byte	24
	.byte	3
	.long	112
	.byte	8
	.byte	2
	.byte	38
	.byte	2
	.byte	7
	.byte	8
	.byte	1
	.byte	4
	.long	96
	.byte	6
	.byte	0
	.long	.Lfunc_end0-.Lfunc_begin0
	.byte	1
	.byte	87

	.byte	11
	.byte	0
	.byte	4


	.byte	7
	.byte	0
	.byte	12
	.byte	0
	.byte	4
	.long	252
	.byte	7
	.byte	1
	.byte	13
	.byte	0
	.byte	4
	.long	253
	.byte	8
	.byte	1
	.byte	81
	.byte	14
	.byte	0
	.byte	4
	.long	259
	.byte	9
	.byte	2
	.byte	16
	.byte	0
	.byte	7
	.long	43
	.byte	9
	.byte	3
	.byte	17
	.byte	0
	.byte	8
	.long	43
	.byte	9
	.byte	7
	.byte	20
	.byte	0
	.byte	22
	.long	259
	.byte	10
	.byte	1
	.long	.Ltmp19-.Ltmp5
	.byte	9
	.byte	4
	.byte	18
	.byte	0
	.byte	11
	.long	259
	.byte	10
	.byte	2
	.long	.Ltmp16-.Ltmp6
	.byte	9
	.byte	5
	.byte	19
	.byte	0
	.byte	13
	.long	259
	.byte	0
	.byte	0
	.byte	10
	.byte	3
	.long	.Ltmp36-.Ltmp20
	.byte	9
	.byte	6
	.byte	19
	.byte	0
	.byte	24
	.long	259
	.byte	0
	.byte	10
	.byte	4
	.long	.Ltmp50-.Ltmp36
	.byte	9
	.byte	8
	.byte	19
	.byte	0
	.byte	28
	.long	259
	.byte	0
	.byte	0
	.byte	11
	.byte	4
	.long	258
	.byte	12
	.byte	3
	.long	51
	.byte	15
	.byte	4
	.byte	46
	.byte	0
.Ldebug_info_end0:
	.section	.debug_str_offsets,"",@progbits
	.long	88
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"Ubuntu clang version 14.0.0-1ubuntu1.1"
.Linfo_string1:
	.asciz	".tmp/mem_cpy/kernel_4.c"
.Linfo_string2:
	.asciz	"/home/jun/work/super/trusted_lift/scripts"
.Linfo_string3:
	.asciz	"unsigned long"
.Linfo_string4:
	.asciz	"uintptr_t"
.Linfo_string5:
	.asciz	"__uint64_t"
.Linfo_string6:
	.asciz	"uint64_t"
.Linfo_string7:
	.asciz	"unsigned char"
.Linfo_string8:
	.asciz	"__uint8_t"
.Linfo_string9:
	.asciz	"uint8_t"
.Linfo_string10:
	.asciz	"DW_ATE_unsigned_64"
.Linfo_string11:
	.asciz	"mem_cpy"
.Linfo_string12:
	.asciz	"dest"
.Linfo_string13:
	.asciz	"src"
.Linfo_string14:
	.asciz	"n"
.Linfo_string15:
	.asciz	"size_t"
.Linfo_string16:
	.asciz	"dest_ptr"
.Linfo_string17:
	.asciz	"src_ptr"
.Linfo_string18:
	.asciz	"blocks"
.Linfo_string19:
	.asciz	"i"
.Linfo_string20:
	.asciz	"rem"
	.section	.debug_str_offsets,"",@progbits
	.long	.Linfo_string0
	.long	.Linfo_string1
	.long	.Linfo_string2
	.long	.Linfo_string3
	.long	.Linfo_string4
	.long	.Linfo_string5
	.long	.Linfo_string6
	.long	.Linfo_string7
	.long	.Linfo_string8
	.long	.Linfo_string9
	.long	.Linfo_string10
	.long	.Linfo_string11
	.long	.Linfo_string12
	.long	.Linfo_string13
	.long	.Linfo_string14
	.long	.Linfo_string15
	.long	.Linfo_string16
	.long	.Linfo_string17
	.long	.Linfo_string18
	.long	.Linfo_string19
	.long	.Linfo_string20
	.section	.debug_addr,"",@progbits
	.long	.Ldebug_addr_end0-.Ldebug_addr_start0
.Ldebug_addr_start0:
	.short	5
	.byte	8
	.byte	0
.Laddr_table_base0:
	.quad	.Lfunc_begin0
	.quad	.Ltmp5
	.quad	.Ltmp6
	.quad	.Ltmp20
	.quad	.Ltmp36
.Ldebug_addr_end0:
	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.section	.debug_line,"",@progbits
.Lline_table_start0:
