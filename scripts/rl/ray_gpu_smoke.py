import os
import time
import traceback

import ray


ray.init(address="auto")


@ray.remote(num_gpus=1)
def check_gpu():
    import torch

    context = ray.get_runtime_context()
    accelerator_ids = context.get_accelerator_ids().get("GPU", [])
    visible = os.environ.get("CUDA_VISIBLE_DEVICES")
    selected = int(accelerator_ids[0])
    result = {
        "pid": os.getpid(),
        "accelerator_ids": accelerator_ids,
        "CUDA_VISIBLE_DEVICES": visible,
        "selected": selected,
        "device_count": torch.cuda.device_count(),
    }
    try:
        torch.cuda.set_device(selected)
        tensor = torch.ones(1, device=f"cuda:{selected}")
        time.sleep(5)
        result.update(
            current_device=torch.cuda.current_device(),
            device_name=torch.cuda.get_device_name(selected),
            tensor=tensor.item(),
        )
    except Exception:
        result["error"] = traceback.format_exc()
    return result


results = ray.get([check_gpu.remote()])
print("[RAY GPU CHECK]", results)
if any("error" in result for result in results):
    raise RuntimeError("One or more Ray actors cannot access their assigned GPU")
