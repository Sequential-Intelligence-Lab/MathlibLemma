from create_jobs import job_dir_split_lemmas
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



def is_correct(lemma_statement):

    @weave.op()
    def check_correctness(prompt):
        return generator.generate(prompt)

    prompt = f"{lemma_statement}\n You are given a statement in Lean. Use your best judgement to decide whether this statement is mathematically correct. You do not need to care about whether the lean grammar is correct or whether you can prove it in Lean. Outline your rationale. After your thinking process, at the end of your response, start a new line and use 'correct' or 'wrong' to indicate your assessment."
    assessment = check_correctness(prompt)
    last_line = (
        assessment.strip().splitlines()[-1].strip().lower()
        if assessment.strip()
        else ""
    )
    if last_line.startswith("correct"):
        return True
    return False


def process_lean_file(lean_file_path):
    lean_file_path = Path(lean_file_path)
    try:
        lemma = lean_file_path.read_text(encoding='utf-8')
    except Exception as e:
        print(e)
    status = is_correct(lemma)
    run.log({'correct': status})
    rel_path = lean_file_path.relative_to(SPLIT_LEMMAS_PATH)
    target_path = CORRECT_LEMMAS_PATH / rel_path
    target_path.parent.mkdir(parents=True, exist_ok=True)
    if status:
        target_path.write_text(lemma, encoding="utf-8")

q = Queue(job_dir_split_lemmas)
def start():
    while not q.empty():
        task = q.get()
        print(task)
        try:
            process_lean_file(task)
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

if __name__ == "__main__":
    # start()
    start_multi_thread(100)
