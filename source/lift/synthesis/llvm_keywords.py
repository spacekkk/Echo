
llvm_opcodes = [
    # Arithmetic (Integer and Floating Point)
    "add", "fadd", "sub", "fsub", "mul", "fmul",
    "udiv", "sdiv", "fdiv", "urem", "srem", "frem",

    # Bitwise
    "shl", "lshr", "ashr", "and", "or", "xor",

    # Comparison
    "icmp", "fcmp",

    # Memory Access
    "alloca", "load", "store", "getelementptr",

    # Conversion
    "trunc", "zext", "sext", "fptrunc", "fpext",
    "fptoui", "fptosi", "uitofp", "sitofp", "ptrtoint", "inttoptr", "bitcast", "addrspacecast",

    # Control Flow
    "br", "switch", "indirectbr", "invoke", "resume", "unreachable", "ret",

    # Other / Misc
    "phi", "select", "call", "va_arg", "landingpad", "catchpad", "cleanuppad",
]

llvm_data_types = [
    # basic
    "void",
    "label",
    "metadata",
    "token",
    "i1", "i8", "i16", "i32", "i64", "i128",
    "half", "bfloat", "float", "double",
    "fp128", "x86_fp80", "ppc_fp128",

    # pointers
    "void*", "label*", "metadata*", "token*",
    "i1*", "i8*", "i16*", "i32*", "i64*", "i128*",
    "half*", "bfloat*", "float*", "double*",
    "fp128*", "x86_fp80*", "ppc_fp128*",

    # others
    "pointer", "array", "vector", "struct", "function", "opaque"
]

llvm_predicate_icmp = [
    "eq",   # equal
    "ne",   # not equal
    "ugt",  # unsigned greater than
    "uge",  # unsigned greater or equal
    "ult",  # unsigned less than
    "ule",  # unsigned less or equal
    "sgt",  # signed greater than
    "sge",  # signed greater or equal
    "slt",  # signed less than
    "sle",  # signed less or equal
]

llvm_instruction_modifiers = [
    "nuw",
    "nsw",
    "exact",
    "inbounds",
    "align",
    "nonnull",
    "noundef",
    "dereferenceable",
    "dereferenceable_or_null",
    "noalias",
    "nocapture",
    "readnone",
    "readonly",
    "writeonly",
    "immarg",
    "returned",
    "sret",
    "byval",
    "byref",
    "preallocated",
    "inalloca",
    "nest",
    "swiftself",
    "swifterror",
    "alignstack",
    "sanitize_address",
    "sanitize_thread",
    "sanitize_memory",
    "noprofile",
    "speculatable",
    "optnone",
    "willreturn",
    "nosync",
    "nofree",
    "nonnull_return",
    "mustprogress",
    "noinline",
    "alwaysinline",
    "cold",
    "hot",
    "minsize",
    "optsize",
    "argmemonly",
    "convergent",
    "inaccessiblememonly",
    "inaccessiblemem_or_argmemonly",
    "memory",
    "readnone",
    "readonly",
    "writeonly",
    "sideeffect",
    "nounwind",
    "noreturn",
    "nocallback",
    "willreturn",
    "tail",
    "musttail",
    "notail",
    "fast",
    "nnan",
    "ninf",
    "nsz",
    "arcp",
    "contract",
    "afn",
    "reassoc"
]
