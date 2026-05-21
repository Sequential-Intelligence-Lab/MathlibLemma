from create_jobs import job_dir_correct_lemmas
from persistqueue import Queue
from pathlib import Path
from datetime import datetime
import json
import threading
import os
import wandb
import weave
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
    config={
        'topics': topics
    }
)
lean_client = KiminaClient(api_url=os.environ.get("KIMINA_URL", "http://localhost:8000"))
generator_config = {
    # "model": "gpt-5-nano",
    "model": "gpt-5.1",
    "max_tokens": 50000,
}
generator = LLM(generator_config)

class IsCompilableRes:
    DUPLICATE = -1
    TIMEOUT = -2
    def __init__(self, num_trials, compilable_statement, prompt):
        self.num_trials = num_trials
        self.compilable_statement = compilable_statement
        self.prompt = prompt
    def json(self):
        return {
            "num_trials": self.num_trials,
            "compilable_statement": self.compilable_statement,
            "prompt": self.prompt,
        }

def is_compilable(lemma_statement):

    @weave.op()
    def fix_error(prompt):
        return generator.generate(prompt)

    num_trials = 10
    history = ''
    prompt = None
    for trial in range(num_trials):
        responses = lean_client.check(
            lemma_statement,
            timeout=6000,
        )
        try:
            msgs = responses.results[0].response["messages"]
        except Exception as e:
            print(e)
            continue
        if "has already been declared" in str(msgs):
            return IsCompilableRes(IsCompilableRes.DUPLICATE, None, None)
        error_free = True
        for msg in msgs:
            if msg["severity"] == "error":
                error_free = False
        if error_free:
            return IsCompilableRes(trial, lemma_statement, prompt)
        else:
            history = f'{history}\n {lemma_statement} \n {str(msgs)} \n'
            marker = 'error-free code'
            prompt = f"{history} Try your best to fix the errors. You are using Lean 4. Do not overthink. Try to add missing stuff first in the errors. Never try to prove the lemma. There is no need to prove it. Just put a sorry. Focus on making the lemma statement compilable. Do not make any assumption on the environment variables. Make sure the lemma statement is self-contained. You can assume every related file is already imported so do not add any new import. But the namesapce may not be opened properly. At the end of your response, start a newline with '{marker}' and then write down the error-free lean code."
            new_code = fix_error(prompt)
            lemma_statement = extract_lean_code_after_marker(new_code, marker)
            if not lemma_statement:
                break
    return IsCompilableRes(IsCompilableRes.TIMEOUT, None, None)

def process_lean_file(lean_file_path):
    lean_file_path = Path(lean_file_path)
    try:
        lemma = lean_file_path.read_text(encoding='utf-8')
    except Exception as e:
        print(e)
    res = is_compilable(lemma)
    run.log({'trials': res.num_trials})
    rel_path = lean_file_path.relative_to(CORRECT_LEMMAS_PATH)
    target_path = COMPILABLE_LEMMAS_PATH / rel_path
    target_path.parent.mkdir(parents=True, exist_ok=True)
    if res.num_trials >= 0:
        target_path.write_text(res.compilable_statement, encoding="utf-8")
    target_path = target_path.with_suffix('.json')
    target_path.write_text(json.dumps(res.json()), encoding="utf-8")


q = Queue(job_dir_correct_lemmas)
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

if __name__ == '__main__':
    # start()
    start_multi_thread(30)
