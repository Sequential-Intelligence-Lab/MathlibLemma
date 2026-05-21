import re


def extract_lean_code_after_marker(text, marker):
    think_block_pattern = re.compile(
        r"<think>.*?(?:<\\think>|</think>)", re.DOTALL | re.IGNORECASE
    )
    cleaned_response = think_block_pattern.sub("", text).strip()
    marker_idx = cleaned_response.lower().rfind(marker.lower())
    code_section = (
        cleaned_response[marker_idx + len(marker) :].strip()
        if marker_idx != -1
        else cleaned_response
    )
    code_block_matches = list(
        re.finditer(
            r"```(?:lean(?:4)?)?\s*(.*?)```", code_section, re.DOTALL | re.IGNORECASE
        )
    )
    if code_block_matches:
        return code_block_matches[-1].group(1).strip()
    return code_section
