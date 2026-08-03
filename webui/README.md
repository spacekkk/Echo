# PDec Workbench

A local web interface that reuses the Ghidra analysis, decompilation,
recompilation, and repair pipeline from `python/pdec`. It supports uploading an
individual ELF binary, uploading a directory, or entering a path local to the
machine running the service. Function names and boundaries are recovered by
Ghidra.

## Starting the Workbench

Run the following commands from the project root:

```bash
source env.sh
/home/jun/anaconda3/bin/python webui/app.py
```

Then open <http://127.0.0.1:7860>. The default model server is
`http://localhost:8000`; it can be changed under **Runtime Settings**.

Common options:

```bash
/home/jun/anaconda3/bin/python webui/app.py --host 0.0.0.0 --port 7860
```

Uploaded files and job intermediates are stored in `/tmp/pdec-web` by default.
Set `PDEC_WEB_DATA` to use another directory.

## Workflow

1. Select a binary or directory, or enter a local path.
2. Select a binary and wait for Ghidra to list its non-external functions.
3. Search for and select functions. The current function's target assembly is
   shown immediately on the right.
4. Adjust model or compiler settings as needed, then start decompilation. The
   best C candidate appears on the left and the target/recompiled assembly
   difference appears on the right.

Functions can be sorted by address, name, or size. The top button hides the
sidebar. Drag the sidebar edge or center divider to resize the panels; double
click a divider to restore its default width. Sidebar visibility and panel
widths are remembered.

The default is `Unknown configuration`. In this mode no fixed `Config` is
passed to `Decompiler.set_tasks()`; compiler settings are inferred from model
candidates and configuration synthesis. Switch to `Known` under **Runtime
Settings** to specify the compiler. The **Load Target** and **BINARIES**
sections can be collapsed independently, and the function list expands to use
the released space.

After an Unknown job completes, the inferred Compiler and Flags for the
current function are copied into Runtime Settings and the mode changes to
`Known`. The values remain editable. Subsequent recompilations and jobs use
the values currently shown in those fields. Switching between multi-function
results loads each function's inferred or edited configuration.

After decompilation, the C code on the left is editable. Click **Recompile &
Compare** to compile it with the result's final configuration and refresh the
distance and unified assembly difference. Compilation failures open a
diagnostic panel containing the failing stage, actual command, and compiler
stderr/stdout. Temporary build paths are normalized to `<build>`, and the
diagnostics can be copied.

The right-side view can switch between the unified assembly difference and
Ghidra pseudocode. In the unified difference, `-` lines belong to the target
and `+` lines belong to the recompiled candidate.

The downstream `DisAssembler` uses `pyelftools`, so the web interface accepts
ELF binaries only. Recovered Ghidra names such as `FUN_*` are displayed
unchanged.
