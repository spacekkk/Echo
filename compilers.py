"""Compiler versions and optimization flags used by Echo."""

GCC_COMPILERS = {
    "gcc-3": "3.4.6",
    "gcc-4": "4.8.5",
    "gcc-5": "5.5.0",
    "gcc-6": "6.5.0",
    "gcc-7": "7.5.0",
    "gcc-8": "8.5.0",
    "gcc-9": "9.5.0",
    "gcc-10": "10.5.0",
    "gcc-11": "11.2.0",
    "gcc-12": "12.3.0",
    "gcc-13": "13.2.0",
    "gcc-14": "14.4.0",
    "gcc-15": "15.2.0",
    "gcc-16": "16.1.0",
}

CLANG_COMPILERS = {
    "clang-7": "7.1.0",
    "clang-8": "8.0.1",
    "clang-9": "9.0.1",
    "clang-10": "10.0.1",
    "clang-11": "11.1.0",
    "clang-12": "12.0.1",
    "clang-13": "13.0.1",
    "clang-14": "14.0.6",
    "clang-15": "15.0.6",
    "clang-16": "16.0.0",
    "clang-17": "17.0.6",
    "clang-18": "18.1.8",
    "clang-19": "19.1.7",
    "clang-20": "20.1.8",
    "clang-21": "21.1.0",
}

BASIC_FLAGS = {
    "gcc": [["-O0"], ["-O1"], ["-O2"], ["-O3"], ["-Os"]],
    "clang": [["-O0"], ["-O1"], ["-O2"], ["-O3"], ["-Os"], ["-Oz"]],
}

COMMON_FLAGS = [
    ["-O2", "-fPIC"],
    ["-O3", "-fPIC"],
    ["-O2", "-fPIE"],
    ["-O3", "-fPIE"],
    ["-O2", "-fno-omit-frame-pointer"],
    ["-O3", "-fno-omit-frame-pointer"],
    ["-O2", "-fPIC", "-fno-omit-frame-pointer"],
    ["-O3", "-fPIC", "-fno-omit-frame-pointer"],
    ["-O2", "-fno-strict-aliasing"],
    ["-O3", "-fno-strict-aliasing"],
    ["-O2", "-fwrapv"],
    ["-O3", "-fwrapv"],
    ["-O3", "-fwrapv", "-fPIC"],
    ["-O2", "-fPIC", "-fvisibility=hidden"],
    ["-O3", "-fPIC", "-fvisibility=hidden"],
    ["-O2", "-fstack-protector-strong"],
    ["-O2", "-fPIC", "-fstack-protector-strong"],
    ["-O2", "-fstack-protector-all"],
    ["-O2", "-fcf-protection=branch"],
    ["-O2", "-fcf-protection=full"],
    ["-O2", "-fPIC", "-fstack-protector-strong", "-fcf-protection=branch"],
    ["-Os", "-fno-stack-protector", "-fomit-frame-pointer"],
]

compiler_config = {
    "gcc": {
        "compilers": GCC_COMPILERS,
        "executable": "gcc/{major}/bin/gcc",
        "basic_flags": BASIC_FLAGS["gcc"],
        "common_flags": COMMON_FLAGS,
    },
    "clang": {
        "compilers": CLANG_COMPILERS,
        "executable": "clang/{major}/bin/clang",
        "basic_flags": BASIC_FLAGS["clang"],
        "common_flags": COMMON_FLAGS
        + [["-Oz", "-fno-stack-protector", "-fomit-frame-pointer"]],
    },
}
