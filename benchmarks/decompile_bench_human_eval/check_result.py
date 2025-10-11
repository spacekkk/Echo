import os
import subprocess
import argparse

def run_all_tasks(root_dir, rname):
    total = 0
    passed = 0

    for name in sorted(os.listdir(root_dir)):
        task_path = os.path.join(root_dir, name)
        if os.path.exists(os.path.join(task_path, f"test.cpp")):
            lang = "cpp"
        else:
            lang = "c"

        main_file = os.path.join(task_path, "main." + lang)
        if rname == "ref":
            ref_name = "ref." + lang
        elif rname == "res":
            ref_name = "res." + lang
        else:
            assert 0

        ref_file = os.path.join(task_path, )
        with open(os.path.join(task_path, "test." + lang), "r") as f:
            test = f.read() 
        with open(os.path.join(task_path, ref_name), "r") as f:
            ref = f.read() 
        with open(main_file, "w") as f:
            f.write(ref + "\n" +  test)
        exe_path = os.path.join(task_path, "a.out")

        if lang == "cpp":
            cmd_compile = ["g++", "-O3", '-std=c++17', main_file,  "-o", exe_path, "-lm"]
        else:
            cmd_compile = ["gcc", "-O3", main_file,  "-o", exe_path, "-lm"]

        total += 1

        try:
            subprocess.run(cmd_compile, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
            result = subprocess.run([exe_path], timeout=5, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
            if result.returncode == 0:
                passed += 1
                print(f"[PASS] {name}")
            else:
                print(f"[FAIL] {name}: return code {result.returncode}")
        except subprocess.CalledProcessError as e:
            print(f"[COMPILE ERROR] {name}: {e.stderr.decode(errors='ignore')[:300]}")
        except subprocess.TimeoutExpired:
            print(f"[TIMEOUT] {name}")
        except Exception as e:
            print(f"[ERROR] {name}: {e}")

    print(f"Summary: {passed} / {total} Ratio: ({passed/total*100:.1f}%)")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Test correctness.")
    parser.add_argument("--name", type = str, required = True)
    args = parser.parse_args()
    run_all_tasks("examples", args.name)
