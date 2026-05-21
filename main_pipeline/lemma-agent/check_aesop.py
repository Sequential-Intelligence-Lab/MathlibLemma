from create_jobs import job_dir_compilable_lemmas
from persistqueue import Queue
from pathlib import Path
from datetime import datetime
import json
import threading
import os
import wandb
import weave
from kimina_client import KiminaClient
from components.paths import *

weave_project = os.environ.get("MATHLIBLEMMA_WEAVE_PROJECT")
if weave_project:
    weave.init(weave_project)
run = wandb.init(
    project=os.environ.get("MATHLIBLEMMA_WANDB_PROJECT", "mathliblemma"),
    entity=os.environ.get("MATHLIBLEMMA_WANDB_ENTITY"),
    mode=os.environ.get("WANDB_MODE", "disabled"),
    config={
        'topics': topics,
        'file': __file__,
    }
)
lean_client = KiminaClient(api_url=os.environ.get("KIMINA_URL", "http://localhost:8000"))

def check_aesop(lemma_statement):
    lemma_statement = lemma_statement.replace('sorry', 'aesop') 
    responses = lean_client.check(
        lemma_statement,
        timeout=6000,
    )
    try:
        msgs = responses.results[0].response["messages"]
    except Exception as e:
        print(e)
        return False
    error_free = True
    for msg in msgs:
        if msg["severity"] == "error":
            error_free = False
    return error_free

def process_lean_file(lean_file_path):
    lean_file_path = Path(lean_file_path)
    try:
        lemma = lean_file_path.read_text(encoding='utf-8')
    except Exception as e:
        print(e)
    res = check_aesop(lemma)
    run.log({'aesop': res})
    if res:
        target_path = lean_file_path.with_suffix('.aesop')
        target_path.write_text('', encoding="utf-8")

q = Queue(job_dir_compilable_lemmas)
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
    start_multi_thread(15)
    # start()
