import os
import random


config_end_token = "\n// <|end_of_config|>\n"


# ------------------------------------------------------------
# Configuration
# ------------------------------------------------------------

cc_path = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "../../scripts/cc",
)

# Probability of sampling a basic optimization configuration.
# Common configurations are sampled with probability:
# 1.0 - BASIC_FLAGS_PROBABILITY
BASIC_FLAGS_PROBABILITY = 0.5


# ------------------------------------------------------------
# Compilers
# ------------------------------------------------------------

gcc_compilers = {
    "gcc-9": os.path.join(cc_path, "gcc/9/bin/gcc"),
    "gcc-10": os.path.join(cc_path, "gcc/10/bin/gcc"),
    "gcc-11": os.path.join(cc_path, "gcc/11/bin/gcc"),
    "gcc-12": os.path.join(cc_path, "gcc/12/bin/gcc"),
    "gcc-13": os.path.join(cc_path, "gcc/13/bin/gcc"),
}

clang_compilers = {
    "clang-10": os.path.join(cc_path, "clang/10/bin/clang"),
    "clang-11": os.path.join(cc_path, "clang/11/bin/clang"),
    "clang-12": os.path.join(cc_path, "clang/12/bin/clang"),
    "clang-13": os.path.join(cc_path, "clang/13/bin/clang"),
    "clang-14": os.path.join(cc_path, "clang/14/bin/clang"),
    "clang-15": os.path.join(cc_path, "clang/15/bin/clang"),
    "clang-16": os.path.join(cc_path, "clang/16/bin/clang"),
}

name2compiler = gcc_compilers | clang_compilers


# ------------------------------------------------------------
# Basic optimization configurations
# ------------------------------------------------------------

gcc_basic_flags = [
    ["-O0"],
    ["-O1"],
    ["-O2"],
    ["-O3"],
    ["-Os"],
]

clang_basic_flags = [
    ["-O0"],
    ["-O1"],
    ["-O2"],
    ["-O3"],
    ["-Os"],
    ["-Oz"],
]


# ------------------------------------------------------------
# Representative real-world configurations
# ------------------------------------------------------------

gcc_common_flags = [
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
    [
        "-O2",
        "-fPIC",
        "-fstack-protector-strong",
        "-fcf-protection=branch",
    ],

    ["-Os", "-fno-stack-protector", "-fomit-frame-pointer"],
]

clang_common_flags = [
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
    [
        "-O2",
        "-fPIC",
        "-fstack-protector-strong",
        "-fcf-protection=branch",
    ],

    ["-Os", "-fno-stack-protector", "-fomit-frame-pointer"],
    ["-Oz", "-fno-stack-protector", "-fomit-frame-pointer"],
]


cc_info = {
    "gcc": {
        "compilers": list(gcc_compilers),
        "basic_flags": gcc_basic_flags,
        "common_flags": gcc_common_flags,
    },
    "clang": {
        "compilers": list(clang_compilers),
        "basic_flags": clang_basic_flags,
        "common_flags": clang_common_flags,
    },
}


def get_cc_type(compiler: str) -> str:
    cc_type = compiler.split("-", maxsplit=1)[0]
    assert cc_type in cc_info, f"Unsupported compiler type: {cc_type}"
    return cc_type


def rm_config(code: str) -> str:
    lines = code.split("\n")
    lines = [line for line in lines if not line.startswith("//")]
    return "\n".join(lines)


class Config:
    def __init__(
        self,
        compiler: str | None = None,
        flags: list[str] | None = None,
    ):
        self.compiler = compiler
        self.flags = flags
        self.sep = " || "
        self.tag = "// Config: "

    def to_str(self) -> str:
        if self.compiler is None:
            raise ValueError("Compiler is not set")

        if self.flags is None:
            raise ValueError("Compiler flags are not set")

        return self.tag + self.compiler + self.sep + " ".join(self.flags)

    def __str__(self) -> str:
        return self.to_str()

    def __repr__(self) -> str:
        return self.to_str()

    def from_str(self, ss: str) -> None:
        if self.tag not in ss:
            raise ValueError(f"Invalid configuration string: {ss!r}")

        ss = ss.replace(self.tag, "", 1)

        try:
            compiler, flags = ss.split(self.sep, maxsplit=1)
        except ValueError as exc:
            raise ValueError(
                f"Invalid configuration string: {ss!r}"
            ) from exc

        compiler = compiler.strip()

        if compiler not in name2compiler:
            raise ValueError(f"Unknown compiler: {compiler}")

        self.compiler = compiler
        self.flags = flags.split()

    def get_compiler_bin(self) -> str:
        if self.compiler is None:
            raise ValueError("Compiler is not set")

        try:
            return name2compiler[self.compiler]
        except KeyError as exc:
            raise ValueError(
                f"Unknown compiler: {self.compiler}"
            ) from exc

    def get_flags(self) -> list[str]:
        if self.flags is None:
            raise ValueError("Compiler flags are not set")

        return self.flags

    def from_code(self, code: str) -> None:
        for line in code.splitlines():
            if self.tag in line:
                self.from_str(line)
                return

        raise ValueError("No compiler configuration found in code")

    def change_code(self, code: str) -> str:
        config_string = self.to_str()
        output_lines = []
        replaced = False

        for line in code.split("\n"):
            if self.tag in line:
                line = config_string
                replaced = True

            output_lines.append(line)

        if not replaced:
            raise ValueError("No compiler configuration found in code")

        return "\n".join(output_lines)

    def sample(self) -> None:
        cc_type = random.choice(list(cc_info))
        compiler_info = cc_info[cc_type]

        self.compiler = random.choice(compiler_info["compilers"])

        if random.random() < BASIC_FLAGS_PROBABILITY:
            flag_pool = compiler_info["basic_flags"]
        else:
            flag_pool = compiler_info["common_flags"]

        self.flags = list(random.choice(flag_pool))


def make_config_from_code(code: str) -> Config:
    config = Config()
    config.from_code(code)
    return config