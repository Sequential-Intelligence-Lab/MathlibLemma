import os
import re

from components.llm import LLM


def extract_lean_code(text: str) -> str:
    fenced_match = re.search(r"```[^\n]*\n(.*?)```", text, re.DOTALL)
    if fenced_match:
        return fenced_match.group(1).strip()
    return text.strip()


def build_llm() -> LLM:
    api_key = os.environ.get("LLM_API_KEY") or os.environ.get("OPENAI_API_KEY", "EMPTY")
    config = {
        "model": os.environ.get("LLM_MODEL", "local-model"),
        "max_tokens": int(os.environ.get("LLM_MAX_TOKENS", "1024")),
        "api_key": api_key,
    }

    base_url = os.environ.get("LLM_BASE_URL")
    if base_url:
        config["url"] = base_url

    temperature = os.environ.get("LLM_TEMPERATURE")
    if temperature is not None:
        config["temperature"] = float(temperature)

    reasoning_effort = os.environ.get("LLM_REASONING_EFFORT")
    if reasoning_effort:
        config["reasoning_effort"] = reasoning_effort

    return LLM(config)
