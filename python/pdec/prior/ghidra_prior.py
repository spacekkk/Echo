import json
import tempfile
import os
import subprocess
import argparse
from tqdm import tqdm,trange
import tempfile
import os
import signal
import subprocess
from multiprocessing import Pool
def gen_prior_(bin_path: str, ghidra_user_home: str):
    timeout = 30
    script_path = os.path.abspath(__file__)
    script_dir = os.path.dirname(script_path)

    ghidra_path = os.path.join(
        script_dir,
        "../../../thirdparty/ghidra_11.4.2_PUBLIC/support/analyzeHeadless"
    )
    postscript = os.path.join(script_dir, "ghidra_helper.py")

    env = os.environ.copy()

    os.makedirs(ghidra_user_home, exist_ok=True)
    env["JAVA_TOOL_OPTIONS"] = f"-Dapplication.settingsdir={ghidra_user_home}"

    with tempfile.TemporaryDirectory() as workdir:
        output_path = os.path.join(workdir, "out.p")

        command = [
            ghidra_path,
            workdir,
            "tmp_proj",
            "-import", bin_path,
            "-postScript", postscript, output_path,
            "-deleteProject",
        ]

        proc = None
        try:
            proc = subprocess.Popen(
                command,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                env=env,
                start_new_session=True,
                text=True,
            )
            proc.wait(timeout=timeout)
        except Exception as e:
            print(e)
            if proc is not None:
                os.killpg(proc.pid, signal.SIGKILL)

        if not os.path.exists(output_path):
            return None
        with open(output_path, "r") as f:
            return f.read()

def _worker_entry(args):
    bin_list = args
    ghidra_user_home = tempfile.mkdtemp(prefix="ghidra_user_")
    results = []
    for idx, bin_path in bin_list:
        try:
            res = gen_prior_(bin_path, ghidra_user_home)
        except Exception as e:
            res = None
        results.append((idx, res))
    return results

def gen_priors_(bin_list, n_proc: int = 1):
    if n_proc == 1:
        results = []
        ghidra_user_home = tempfile.mkdtemp(prefix="ghidra_user_")
        for bin_path in bin_list:
            res = gen_prior_(bin_path, ghidra_user_home)
            results.append(res)
        return results

    chunks = [[] for _ in range(n_proc)]
    for i, bin_path in enumerate(bin_list):
        chunks[i % n_proc].append((i, bin_path))

    with Pool(processes=n_proc) as pool:
        worker_results = pool.map(_worker_entry, chunks)
    flat_results = []
    for chunk_res in worker_results:
        flat_results.extend(chunk_res)
    flat_results = sorted(flat_results, key=lambda x: x[0])
    return [x[-1] for x in flat_results]

def gen_ghidra_priors_with_names(bins :list, fnames: list, n_proc: int = 1):
    priors = gen_priors_(bins, n_proc = n_proc)
    res = []
    for prior, fname in zip(priors, fnames):
        lines = prior.split("\n")
        catch = []
        start = False
        for line in lines:
            if "// Function:" in line and start:
                break
            if start:
                catch.append(line)
            if "// Function:" in line and fname in line:
                start = True
        code = "\n".join(catch)
        code = code.replace("processEntry ", "")
        res.append(code)
    return res

# Extract prcessEntry funcs, since we only have one function per binary
def gen_ghidra_priors(bins :list, n_proc: int = 1):
    priors = gen_priors_(bins, n_proc = n_proc)
    res = []
    for prior in priors:
        if prior == None:
            res.append("")
            continue
        lines = prior.split("\n")
        catch = []
        start = False
        for line in lines:
            if "// Function:" in line and start:
                break
            if start:
                catch.append(line)
            if "// Function:" in line:
                start = True
        code = "\n".join(catch)
        res.append(code)
    return res

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Lift assembly to C.")
    parser.add_argument("--bin", type = str, required = True)
    args = parser.parse_args()

   #print(gen_prior(args.bin))
    print(gen_ghidra_priors([args.bin]))

