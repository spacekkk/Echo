from pdec.fixer.edits import get_asm_edits
from transformers import AutoTokenizer, AutoModelForCausalLM

pred_s = """
        min
.LBB_start
        endbr64
        testl   %esi, %esi
        jle      .LBB_0
        movslq  %esi, %rsi
        xorl    %edx, %edx
        movl    $4294967295, %eax
        movl    $2147483647, %r8d
        nopl    (%rax,%rax)
.LBB_2:
        movl    (%rdi,%rdx,4), %ecx
        cmpl    %ecx, %r8d
        jle      .LBB_1
        movl    %edx, %eax
        movl    %ecx, %r8d
.LBB_1:
        addq    $1, %rdx
        cmpq    %rdx, %rsi
        jne      .LBB_2
        retq
.LBB_0:
        movl    $4294967295, %eax
        retq
"""

truth = """
        min
.LBB_start
        endbr64
        testl   %esi, %esi
        jle      .LBB_0
        movslq  %esi, %rsi
        xorl    %eax, %eax
        movl    $2147483647, %ecx
        movl    $4294967295, %r8d
        nopl    (%rax,%rax)
.LBB_2:
        movl    (%rdi,%rax,4), %edx
        cmpl    %edx, %ecx
        jle      .LBB_1
        movl    %edx, %ecx
        movl    %eax, %r8d
.LBB_1:
        addq    $1, %rax
        cmpq    %rax, %rsi
        jne      .LBB_2
        movl    %r8d, %eax
        retq
        nopl    (%rax)
.LBB_0:
        movl    $4294967295, %r8d
        movl    %r8d, %eax
        retq
"""
if __name__ == "__main__":
    diff = get_asm_edits(truth, pred_s)
    print(diff)