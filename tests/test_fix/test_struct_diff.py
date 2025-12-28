from pdec.fixer.edits import get_asm_edits
from transformers import AutoTokenizer, AutoModelForCausalLM

pred_s = """
        dotProduct
.LBB_start
        endbr64
        xorl    %r8d, %r8d
        testq   %rdx, %rdx
        je       .LBB_0
        movq    %rdi, %rcx
        movq    %rdx, %rdi
        andq    $-4, %rdx
        je       .LBB_1
        leaq    -1(%rdx), %r9
        xorl    %eax, %eax
        pxor    %xmm3, %xmm3
        xorl    %edx, %edx
        movq    %r9, %r8
        shrq    $2, %r8
        addq    $1, %r8
        nopw    (%rax,%rax)
.LBB_2:
        movdqu  (%rsi,%rax), %xmm0
        movdqu  (%rcx,%rax), %xmm2
        addq    $1, %rdx
        movdqu  (%rsi,%rax), %xmm1
        movdqu  (%rcx,%rax), %xmm4
        addq    $16, %rax
        psrlq   $32, %xmm0
        psrlq   $32, %xmm2
        pmuludq %xmm4, %xmm1
        pmuludq %xmm2, %xmm0
        pshufd  $8, %xmm1, %xmm1
        pshufd  $8, %xmm0, %xmm0
        punpckldq       %xmm0, %xmm1
        paddd   %xmm1, %xmm3
        cmpq    %r8, %rdx
        jb       .LBB_2
        movdqa  %xmm3, %xmm0
        movq    %r9, %rdx
        psrldq  $8, %xmm0
        andq    $-4, %rdx
        paddd   %xmm0, %xmm3
        addq    $4, %rdx
        movdqa  %xmm3, %xmm0
        psrldq  $4, %xmm0
        paddd   %xmm0, %xmm3
        movd    %xmm3, %r8d
        cmpq    %rdx, %rdi
        jbe      .LBB_0
.LBB_1:
        leaq    1(%rdx), %r9
        movq    %rdi, %rax
        pushq   %rbx
        movl    $1, %ebx
        subq    %rdx, %rax
        cmpq    %r9, %rdi
        cmovaeq %rax, %rbx
        subq    $1, %rax
        cmpq    $2, %rax
        jbe      .LBB_3
        cmpq    %r9, %rdi
        jb       .LBB_3
        movq    %rbx, %r10
        leaq    (,%rdx,4), %r9
        pxor    %xmm3, %xmm3
        xorl    %eax, %eax
        shrq    $2, %r10
        leaq    (%rcx,%r9), %r11
        addq    %rsi, %r9
        shlq    $4, %r10
nopw    %cs:(%rax,%rax)
.LBB_4:
        movdqu  (%r9,%rax), %xmm0
        movdqu  (%r11,%rax), %xmm2
        movdqu  (%r9,%rax), %xmm1
        movdqu  (%r11,%rax), %xmm5
        addq    $16, %rax
        psrlq   $32, %xmm0
        psrlq   $32, %xmm2
        pmuludq %xmm5, %xmm1
        pmuludq %xmm2, %xmm0
        pshufd  $8, %xmm1, %xmm1
        pshufd  $8, %xmm0, %xmm0
        punpckldq       %xmm0, %xmm1
        paddd   %xmm1, %xmm3
        cmpq    %rax, %r10
        jne      .LBB_4
        movdqa  %xmm3, %xmm0
        psrldq  $8, %xmm0
        paddd   %xmm0, %xmm3
        movdqa  %xmm3, %xmm0
        psrldq  $4, %xmm0
        paddd   %xmm0, %xmm3
        movd    %xmm3, %eax
        addl    %eax, %r8d
        movq    %rbx, %rax
        andq    $-4, %rax
        addq    %rax, %rdx
        cmpq    %rbx, %rax
        je       .LBB_5
        leaq    1(%rdx), %r9
.LBB_3:
        movl    (%rsi,%rdx,4), %r10d
        imull   (%rcx,%rdx,4), %r10d
        leaq    (,%rdx,4), %rax
        addl    %r10d, %r8d
        cmpq    %rdi, %r9
        jae      .LBB_5
        movl    4(%rcx,%rax), %r9d
        imull   4(%rsi,%rax), %r9d
        addq    $2, %rdx
        addl    %r9d, %r8d
        cmpq    %rdx, %rdi
        jbe      .LBB_5
        movl    8(%rsi,%rax), %edx
        imull   8(%rcx,%rax), %edx
        addl    %edx, %r8d
.LBB_5:
        movl    %r8d, %eax
        popq    %rbx
        retq
        nopw    (%rax,%rax)
.LBB_0:
        movl    %r8d, %eax
        retq
"""

truth = """
        dot
.LBB_start
        endbr64
        movq    %rdi, %rcx
        movl    %edx, %edi
        testl   %edx, %edx
        jle      .LBB_0
        leal    -1(%rdx), %eax
        cmpl    $2, %eax
        jbe      .LBB_1
        shrl    $2, %edx
        xorl    %eax, %eax
        pxor    %xmm3, %xmm3
        shlq    $4, %rdx
        nopw    (%rax,%rax)
.LBB_2:
        movdqu  (%rcx,%rax), %xmm0
        movdqu  (%rsi,%rax), %xmm2
        movdqu  (%rcx,%rax), %xmm1
        movdqu  (%rsi,%rax), %xmm4
        addq    $16, %rax
        psrlq   $32, %xmm0
        psrlq   $32, %xmm2
        pmuludq %xmm4, %xmm1
        pmuludq %xmm2, %xmm0
        pshufd  $8, %xmm1, %xmm1
        pshufd  $8, %xmm0, %xmm0
        punpckldq       %xmm0, %xmm1
        paddd   %xmm1, %xmm3
        cmpq    %rdx, %rax
        jne      .LBB_2
        movdqa  %xmm3, %xmm0
        movl    %edi, %edx
        psrldq  $8, %xmm0
        andl    $-4, %edx
        paddd   %xmm0, %xmm3
        movdqa  %xmm3, %xmm0
        psrldq  $4, %xmm0
        paddd   %xmm0, %xmm3
        movd    %xmm3, %eax
        testb   $3, %dil
        je       .LBB_3
.LBB_5:
        movslq  %edx, %r10
        movl    (%rcx,%r10,4), %r9d
        imull   (%rsi,%r10,4), %r9d
        leaq    (,%r10,4), %r8
        addl    %r9d, %eax
        leal    1(%rdx), %r9d
        cmpl    %r9d, %edi
        jle      .LBB_4
        movl    4(%rcx,%r8), %r9d
        imull   4(%rsi,%r8), %r9d
        addl    $2, %edx
        addl    %r9d, %eax
        cmpl    %edx, %edi
        jle      .LBB_4
        movl    8(%rsi,%r8), %edx
        imull   8(%rcx,%r8), %edx
        addl    %edx, %eax
        retq
        nopl    (%rax)
.LBB_0:
        xorl    %eax, %eax
.LBB_4:
        retq
        nopl    (%rax,%rax)
.LBB_3:
        retq
.LBB_1:
        xorl    %edx, %edx
        xorl    %eax, %eax
        jmp      .LBB_5
"""
if __name__ == "__main__":
    diff = get_asm_edits(truth, pred_s)
    print(diff)