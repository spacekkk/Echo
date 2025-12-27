import logging
import os
from typing import Any, Optional
from uuid import uuid4

from verl.utils.reward_score import gsm8k

from .base import BaseInteraction
from pdec.metric import edit_dist
from pdec.compiler import Compiler

logger = logging.getLogger(__name__)
logger.setLevel(os.getenv("VERL_LOGGING_LEVEL", "WARN"))


class PDecInteraction(BaseInteraction):
    def __init__(self, config: dict):
        super().__init__(config)
        self._instance_dict = {}

    async def start_interaction(self, instance_id   : Optional[str] = None,
                                      ground_truth  : Optional[str] = None,
                                      **kwargs
                               ) -> str:
        if instance_id is None:
            instance_id = str(uuid4())
        self._instance_dict[instance_id] = {
            "response"      : "",
            "ground_truth"  : ground_truth,
            "compiler"      : kwargs["compiler"],
            "flags"         : kwargs["flags"],
            "reward"        : 0.0,
            "prev_score"    : 0.0,
            "turn_id"       : 0,
        }
        return instance_id

    async def generate_response(self, instance_id: str,
                                      messages: list[dict[str, Any]],
                                      **kwargs
                                ) -> tuple[bool, str, float, dict]:
        content = ""
        for i in range(len(messages) - 1, -1, -1):
            item = messages[i]
            if item.get("role") == "assistant":
                content = item.get("content")
                break

        self._instance_dict[instance_id]["response"] = content

        score = await self.calculate_score(instance_id)
        if score == 1.0:
            response = "Your response is correct!"
            should_terminate_sequence = True
        else:
            response = "Incorrect response with edit distance %f. Try again, what is the source code?"%(1 - score)
            should_terminate_sequence = False
        turn_id = self._instance_dict[instance_id]["turn_id"]
        if turn_id == 1:
            should_terminate_sequence = True
        reward = score
       #reward = score - self._instance_dict[instance_id]["prev_score"]
       #if reward < 0:
       #    reward = 0
        print([turn_id, response, reward, content[:100]])
        self._instance_dict[instance_id]["prev_score"] = score
        self._instance_dict[instance_id]["turn_id"] += 1
        return should_terminate_sequence, response, reward, {}

    async def calculate_score(self, instance_id: str, **kwargs) -> float:
        try:
            compiler = Compiler(self._instance_dict[instance_id]["compiler"],
                                self._instance_dict[instance_id]["flags"]
                                ) 
            asm_bwd, error = compiler.apply(self._instance_dict[instance_id]["response"])
        except Exception as ex:
            print(ex)
            asm_bwd = None
        if not asm_bwd:
            score = 0.0
        else:
            score = 1 - edit_dist(asm_bwd, self._instance_dict[instance_id]["ground_truth"])
        return score

    async def finalize_interaction(self, instance_id: str, **kwargs) -> None:
        del self._instance_dict[instance_id]

