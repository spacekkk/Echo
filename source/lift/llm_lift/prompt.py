import random
def gen_prompt(args):
    llvm_code, holes, asm = args
    desc1 = """
You are a compiler engineer that knows a lot about assembly and LLVM intermediate representation.
I have a piece of llvm ir translated from an assembly code.
I need to repair errors in my llvm ir with holes on it.
Each hole is noted as <mask-type-n>, where n serves as mask identifier, type denotes the type of the masked codes.
The types are as follows:
1) <mask-un-n>, unknown type of hole, can be multiple instructions or simple operands.
2) <mask-vn-n>, the hole is a virtual register.
3) <mask-num-n>, the hole is a constant number.
4) <mask-op-n>, the hole is an llvm opcode.
5) <mask-type-n>, the hole is an llvm data type.
6) <mask-imod-n>, the hole is an llvm instruction modifier.
Your task is to fill the holes correctly.
The ground truth assembly is:\n:
%s\n
The error llvm code is:\n
%s\n
The ir with holes is:\n
%s\n
Please follow the instrucions below:\n\n
1. Your corrected code should in the following pattern:
```llvm\n\
(code here)\n\
```\n\
2. Your answer must be different from the given llvm ir for every masked position.\n
3. Do not add any comments in the code block
4. All bb labels should be integer numbers
    """%(asm, llvm_code, holes)
    return desc1
