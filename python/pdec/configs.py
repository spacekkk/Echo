import importlib.util
import os
import random
import difflib
import re
import shlex
from collections.abc import Mapping


config_end_token = "\n// <|end_of_config|>\n"


def config_from_environment(
    environ: Mapping[str, str] | None = None,
    *,
    compiler_key: str = "DEFAULT_CC",
    flags_key: str = "DEFAULT_CC_FLAG",
) -> tuple["Config", str, str, list[str]]:
    """Build a compiler config from shell-style environment variables.

    The returned metadata keeps command-line entry points from having to
    parse the same variables again for status messages.  ``environ`` is
    injectable so callers and tests are not tied to process-global state.
    """
    source = os.environ if environ is None else environ
    compiler = source[compiler_key]
    flags_text = source[flags_key]
    flags = shlex.split(flags_text)
    return Config(compiler=compiler, flags=flags), compiler, flags_text, flags


def prediction_configs(code: str, default: "Config") -> list["Config"]:
    """Return prediction config first, followed by the default fallback.

    Invalid config text is treated like a failed prediction and falls back to
    the benchmark configuration.  Duplicate defaults are removed.
    """
    configs = []
    if code and "// Config:" in code:
        try:
            predicted = Config()
            predicted.from_code(code)
            configs.append(predicted)
        except (TypeError, ValueError):
            pass
    if not configs or configs[0].compiler != default.compiler or configs[0].flags != default.flags:
        configs.append(default)
    return configs


# ------------------------------------------------------------
# Configuration
# ------------------------------------------------------------

project_path = os.path.abspath(os.path.join(os.path.dirname(__file__), "../.."))
cc_path = os.path.join(project_path, "scripts/cc")
compiler_config_path = os.path.join(project_path, "compilers.py")
compiler_config_spec = importlib.util.spec_from_file_location(
    "pdec_compiler_config", compiler_config_path
)
if compiler_config_spec is None or compiler_config_spec.loader is None:
    raise ImportError(f"Cannot load compiler configuration: {compiler_config_path}")
compiler_config_module = importlib.util.module_from_spec(compiler_config_spec)
compiler_config_spec.loader.exec_module(compiler_config_module)
compiler_config = compiler_config_module.compiler_config


def validate_compiler_config() -> None:
    for cc_type, info in compiler_config.items():
        required = {"compilers", "executable", "basic_flags", "common_flags"}
        missing = required - info.keys()
        if missing:
            raise ValueError(
                f"Missing {cc_type} compiler configuration keys: {sorted(missing)}"
            )

        for name, version in info["compilers"].items():
            expected_name = f"{cc_type}-{version.split('.', maxsplit=1)[0]}"
            if name != expected_name:
                raise ValueError(
                    f"Compiler {name!r} must be named {expected_name!r} for version {version}"
                )


validate_compiler_config()

# Probability of sampling a basic optimization configuration.
# Common configurations are sampled with probability:
# 1.0 - BASIC_FLAGS_PROBABILITY
BASIC_FLAGS_PROBABILITY = 0.5


# ------------------------------------------------------------
# Compilers
# ------------------------------------------------------------

def make_compilers(cc_type: str) -> dict[str, str]:
    info = compiler_config[cc_type]
    executable = info["executable"]
    return {
        name: os.path.join(
            cc_path,
            executable.format(
                version=version,
                major=version.split('.', maxsplit=1)[0],
            ),
        )
        for name, version in info["compilers"].items()
    }


gcc_compilers = make_compilers("gcc")
clang_compilers = make_compilers("clang")

name2compiler = gcc_compilers | clang_compilers


def canonical_compiler_name(name: str) -> str:
    """Resolve an exact-release spelling to the configured major-only name."""
    if name in name2compiler:
        return name
    match = re.fullmatch(r"(gcc|clang)-(\d+)(?:\.\d+){1,2}", name)
    if match:
        candidate = f"{match.group(1)}-{match.group(2)}"
        if candidate in name2compiler:
            return candidate
    return name


# ------------------------------------------------------------
# Basic optimization configurations
# ------------------------------------------------------------

gcc_basic_flags = compiler_config["gcc"]["basic_flags"]
clang_basic_flags = compiler_config["clang"]["basic_flags"]


# ------------------------------------------------------------
# Representative real-world configurations
# ------------------------------------------------------------

gcc_common_flags = compiler_config["gcc"]["common_flags"]
clang_common_flags = compiler_config["clang"]["common_flags"]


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
    if code == None:
        return None
    lines = code.split("\n")
    lines = [line for line in lines if not line.startswith("//")]
    return "\n".join(lines)


def infer_or_sample_config(code: str) -> "Config":
    """Parse a config, recover its closest supported form, or sample one."""
    try:
        config = Config()
        config.from_code(code)
        return config
    except Exception:
        pass

    config_text = None
    for line in (code or "").splitlines():
        if "Config" in line or re.search(r"\b(?:gcc|clang)[-_]?\d+(?:\.\d+){0,2}\b", line):
            config_text = line
            break

    if config_text is None:
        config = Config()
        config.sample()
        return config

    compiler_match = re.search(
        r"\b(?:gcc|clang)[-_]?\d+(?:\.\d+){0,2}\b", config_text
    )
    compiler_hint = compiler_match.group(0).replace("_", "-") if compiler_match else ""
    compiler_hint = canonical_compiler_name(compiler_hint)
    closest = difflib.get_close_matches(
        compiler_hint,
        list(name2compiler),
        n=1,
        cutoff=0.0,
    )
    if not closest:
        config = Config()
        config.sample()
        return config

    compiler = closest[0]
    flag_matches = re.findall(r"(?<!\w)-[A-Za-z0-9][A-Za-z0-9=+_.-]*", config_text)
    if not flag_matches:
        cc_type = get_cc_type(compiler)
        flag_matches = list(random.choice(cc_info[cc_type]["basic_flags"]))
    return Config(compiler=compiler, flags=flag_matches)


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

        compiler = canonical_compiler_name(compiler.strip())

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
