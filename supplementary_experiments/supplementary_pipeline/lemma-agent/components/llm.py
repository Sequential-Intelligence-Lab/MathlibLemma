import time

from openai import OpenAI


class LLM:
    def __init__(self, config):
        self.config = config
        if "url" in config:
            self.client = OpenAI(base_url=config["url"], api_key=config["api_key"])
        else:
            self.client = OpenAI(api_key=config.get("api_key"))

    def generate(self, prompt):
        start = time.time()
        first_tok_time = None
        usage = None
        text_parts = []

        messages = [{"role": "user", "content": prompt}]
        if "messages" in self.config:
            messages = self.config["messages"] + messages

        chat_kwargs = {
            "model": self.config["model"],
            "messages": messages,
            "max_completion_tokens": self.config["max_tokens"],
        }
        if "temperature" in self.config:
            chat_kwargs["temperature"] = self.config["temperature"]
        if "reasoning_effort" in self.config:
            chat_kwargs["reasoning_effort"] = self.config["reasoning_effort"]
        if "top_p" in self.config:
            chat_kwargs["top_p"] = self.config["top_p"]

        stream = self.client.chat.completions.create(
            stream=True,
            stream_options={"include_usage": True},
            **chat_kwargs,
        )

        for chunk in stream:
            if getattr(chunk, "usage", None):
                usage = chunk.usage

            choices = getattr(chunk, "choices", None) or []
            if choices:
                delta = choices[0].delta.content or ""
                if delta:
                    if first_tok_time is None:
                        first_tok_time = time.time()
                    text_parts.append(delta)

        end = time.time()
        text = "".join(text_parts)

        prefill_latency = (first_tok_time - start) if first_tok_time else None
        decode_time = (end - first_tok_time) if first_tok_time else None

        if usage and decode_time and decode_time > 0:
            comp = usage.completion_tokens
            print(f"Prefill latency: {prefill_latency:.3f}s")
            print(f"Decode time:     {decode_time:.3f}s")
            print(f"Completion toks: {comp}")
            print(f"Decode rate:     {comp / decode_time:.2f} tok/s")
        else:
            print("No usage returned and fallback tokenizer unavailable.")

        return text
