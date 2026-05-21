from create_jobs import job_dir_topics, replace_folders_in_path
from persistqueue import Queue
from pathlib import Path
from datetime import datetime
import json
import threading
import os
import wandb
import weave
import re
from kimina_client import KiminaClient
from components.lean_utils import extract_lean_code_after_marker
from components.paths import *
from components.llm import LLM

weave_project = os.environ.get("MATHLIBLEMMA_WEAVE_PROJECT")
if weave_project:
    weave.init(weave_project)
run = wandb.init(
    project=os.environ.get("MATHLIBLEMMA_WANDB_PROJECT", "mathliblemma"),
    entity=os.environ.get("MATHLIBLEMMA_WANDB_ENTITY"),
    mode=os.environ.get("WANDB_MODE", "disabled"),
    config={"topics": topics},
)
# lean_client = KiminaClient(api_url="http://localhost:8000")
generator_config = {
    # "model": "gpt-5-nano",
    "model": "gpt-5.1",
    "max_tokens": 50000,
}
generator = LLM(generator_config)


def process_topic(topic):
    topic_path = MATHLIB_PATH / topic
    topic_file_content = topic_path.read_text()

    @weave.op()
    def brainstorm_lemmas(prompt):
        return generator.generate(prompt)

    marker = "brainstormed mathlib lemmas"
    prompt = f'{topic_file_content}\n The lean file above contains many basic lemmas but not all of them. Many are still missing. I am frequently surprised that some very obvious lemmas are not formalized yet. Try to figure out those lemmas. You can guess based on the names of existing ones or try to make analogue of existing ones. When you brainstorm the lemmas, think not only the topic of the file itself but also how it may interact with topics of other files. You will write the statement of the lemmas in Lean. Do not try to prove the lemma at all. Just put a sorry. Generate at least 100 lemmas. Make sure the lemmas you generate are diverse and are not just repeating each other. Make sure they are not merely renaming existing lemmas in Mathlib. Make sure they cannot be trivially proved by just using simp, trivial, or aesop. You can sketch your plan for brainstorming lemmas first in natural language. After your thinking process, start a new line and write down "{marker}". You will then start with "import Mathlib" and do not add any other imports. Do not add namespace or section. Then write down the lemmas you figure out.'
    lemmas = brainstorm_lemmas(prompt)
    lemmas = extract_lean_code_after_marker(lemmas, marker)
    if not lemmas:
        print(f'No lemmas generated for topic {topic}')
        return False
    target_path = MATHLIBLEMMA_PATH / topic
    target_path.parent.mkdir(parents=True, exist_ok=True)
    target_path.write_text(lemmas, encoding="utf-8")

q = Queue(job_dir_topics)
def start():
    while not q.empty():
        task = q.get()
        print(task)
        try:
            process_topic(task)
            q.task_done()
        except Exception as e:
            print(e)

def start_multi_thread(num_threads):
    workers = []
    for _ in range(num_threads):
        worker = threading.Thread(target=start, daemon=True)
        worker.start()
        workers.append(worker)
    try:
        for worker in workers:
            worker.join()
    except KeyboardInterrupt:
        pass

def split_lemmas_impl(lean_file_path):
    def ensure_trailing_newline(value: str) -> str:
        return value if not value or value.endswith("\n") else value + "\n"

    text = Path(lean_file_path).read_text(encoding="utf-8")

    import_match = re.match(r"(?:\s*import[^\n]+\n)+", text)
    import_end = import_match.end() if import_match else 0
    imports_block = ensure_trailing_newline(
        import_match.group(0) if import_match else ""
    )

    namespace_match = re.search(r"^\s*namespace\s+[^\n]+", text, flags=re.MULTILINE)
    if namespace_match:
        namespace_line_end = text.find("\n", namespace_match.end())
        if namespace_line_end == -1:
            namespace_line_end = namespace_match.end()
        else:
            namespace_line_end += 1
    else:
        namespace_line_end = import_end

    closing_match = None
    for match in re.finditer(r"^\s*end\b.*", text, flags=re.MULTILINE):
        closing_match = match

    closing_start = closing_match.start() if closing_match else len(text)
    closing_text = text[closing_start:]

    body = text[namespace_line_end:closing_start]
    if not body.strip():
        return []

    lemma_pattern = re.compile(r"(?m)^\s*(?:theorem|lemma)\b")
    lemma_matches = list(lemma_pattern.finditer(body))
    if not lemma_matches:
        return []

    def extend_to_context(start_idx: int) -> int:
        block_start = start_idx
        while True:
            doc_start = body.rfind("/--", 0, block_start)
            if doc_start == -1:
                break
            doc_end = body.find("-/", doc_start, block_start)
            if doc_end == -1 or body[doc_end + 2 : block_start].strip():
                break
            block_start = doc_start
        pos = block_start
        while pos > 0:
            prev_newline = body.rfind("\n", 0, pos - 1)
            line_start = 0 if prev_newline == -1 else prev_newline + 1
            segment = body[line_start:pos]
            stripped = segment.strip()
            if not stripped:
                pos = line_start
                continue
            if stripped.startswith("--") or stripped.startswith("@"):
                pos = line_start
                continue
            break
        return pos

    lemma_starts = [extend_to_context(m.start()) for m in lemma_matches]
    context = body[: lemma_starts[0]]
    prefix = text[import_end:namespace_line_end] + context

    prefix = ensure_trailing_newline(prefix)
    closing_text = ensure_trailing_newline(closing_text) if closing_text else ""

    lemma_chunks = []
    for idx, start in enumerate(lemma_starts):
        end = lemma_starts[idx + 1] if idx + 1 < len(lemma_starts) else len(body)
        lemma_body = body[start:end].strip()
        if not lemma_body:
            continue
        snippet = prefix + lemma_body
        snippet = ensure_trailing_newline(snippet)
        if closing_text:
            if not snippet.endswith("\n") and not closing_text.startswith("\n"):
                snippet += "\n"
            snippet += closing_text
        lemma_chunks.append(f'{imports_block}\n{snippet}')

    return lemma_chunks

def split_lemmas():
    lean_files = MATHLIBLEMMA_PATH.rglob("*.lean")
    for lean_file in lean_files:
        lemmas = split_lemmas_impl(lean_file)
        folder_name = lean_file.with_suffix("")
        folder_name = replace_folders_in_path(
            folder_name, 'MathlibLemma', 'MathlibLemmaSplit')
        folder_name.mkdir(parents=True, exist_ok=True)
        for i, lemma in enumerate(lemmas):
            target_file = folder_name / f"{i}.lean"
            target_file.write_text(lemma, encoding="utf-8")

if __name__ == "__main__":
    # generate_lemmas()
    # start_multi_thread(len(topics))
    split_lemmas()
