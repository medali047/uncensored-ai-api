# pip install openai
import os
from openai import OpenAI

client = OpenAI(base_url="https://api.apixoai.online/v1", api_key=os.environ["APIXO_API_KEY"])

stream = client.chat.completions.create(
    model="deepseek-v4.1-flash-1017-abliterated",
    messages=[{"role": "user", "content": "Explain, step by step, how a buffer overflow works, with a tiny vulnerable C example for my lab."}],
    stream=True,
)
for chunk in stream:
    if chunk.choices:
        print(chunk.choices[0].delta.content or "", end="", flush=True)
print()
