import re
import os
import openai
from typing import List, Dict
openai.base_url = 'https://aigc.x-see.cn/v1/'
openai.api_key = os.getenv("OPENAI_API_KEY")
#openai.org_id = os.getenv("OPENAI_ORG_ID")

class ChatBot():
    def __init__(self, model="gpt-4o", timeout=60):
        self.timeout  = timeout
        self.model  = model

    def raw_query(self, client, msgs: List[Dict],  **config):
        config.setdefault("timeout", self.timeout)
        try:
            res = client.chat.completions.create(messages=msgs, **config)
            return res
        except Exception as e:
            print(e)
            return None

    def answer(self, content):
        message = {"role": "user", "content": content}
        response = self.raw_query(openai, [message], model=self.model)
        print(response)
        if response:
            msg = response.choices[0].message
            response_message = msg.content or getattr(msg, "reasoning_content", "")
        else:
            response_message = ""
        return response_message
