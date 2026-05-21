from logging import error
from create_jobs import job_dir_compilable_lemmas
from persistqueue import Queue
from pathlib import Path
from datetime import datetime
import json
import threading
import wandb
import weave
import os
from kimina_client import KiminaClient
from components.lean_utils import extract_lean_code_after_marker
from components.paths import *
from components.llm import LLM

model = os.environ.get("MATHLIBLEMMA_PROVER_MODEL", "gpt-reasoning")

weave_project = os.environ.get("MATHLIBLEMMA_WEAVE_PROJECT")
if weave_project:
    weave.init(weave_project)
run = wandb.init(
    project=os.environ.get("MATHLIBLEMMA_WANDB_PROJECT", "mathliblemma"),
    entity=os.environ.get("MATHLIBLEMMA_WANDB_ENTITY"),
    mode=os.environ.get("WANDB_MODE", "disabled"),
    config={
        'topics': topics,
        'model': model,
        'file': __file__,
    }
)
lean_client = KiminaClient(api_url=os.environ.get("KIMINA_URL", "http://localhost:8000"))

if model == 'gpt':
    PROVED_LEMMAS_PATH = PROJECT_ROOT / "mathlib4-lemma/MathlibLemmaProvedGPT"
    prover_config = {
        # "model": "gpt-5-nano",
        "model": "gpt-5.1",
        "max_tokens": 50000,
    }
    max_trials = 3
elif model == 'gpt-reasoning':
    # PROVED_LEMMAS_PATH = PROJECT_ROOT / "mathlib4-lemma/MathlibLemmaProvedGPTReasoning"
    PROVED_LEMMAS_PATH = COMPILABLE_LEMMAS_PATH.with_name('MathlibLemmaProvedGPTLowReasoning') 
    prover_config = {
        # "model": "gpt-5-nano",
        "model": "gpt-5.1",
        "reasoning_effort": "low",
        "max_tokens": 50000,
    }
    max_trials = 3
elif model == 'gemini':
    # PROVED_LEMMAS_PATH = PROJECT_ROOT / "mathlib4-lemma/MathlibLemmaProvedGemini"
    PROVED_LEMMAS_PATH = COMPILABLE_LEMMAS_PATH.with_name('MathlibLemmaProvedGemini') 
    prover_config = {
        "model": "gemini-2.5-pro",
        # "model": "gemini-3-pro-preview",
        "url": "https://generativelanguage.googleapis.com/v1beta/openai/",
        "api_key": os.environ["GEMINI_API_KEY"],
        "reasoning_effort": "low",
        "max_tokens": 50000,
    }
    max_trials = 3
elif model == 'goedel':
    PROVED_LEMMAS_PATH = PROJECT_ROOT / "mathlib4-lemma/MathlibLemmaProvedGoedel"
    prover_config = {
        "model": "Goedel-LM/Goedel-Prover-V2-32B",
        "max_tokens": 20000,
        "url": "http://0.0.0.0:8001/v1",
        "api_key": "EMPTY",
    }
    max_trials = 3
elif model == 'deepseek':
    # PROVED_LEMMAS_PATH = PROJECT_ROOT / "mathlib4-lemma/MathlibLemmaProvedDeepseek"
    PROVED_LEMMAS_PATH = COMPILABLE_LEMMAS_PATH.with_name('MathlibLemmaProvedDeepseek') 
    prover_config = {
        "model": "deepseek-ai/DeepSeek-R1-Distill-Qwen-32B",
        "max_tokens": 20000,
        "url": "http://0.0.0.0:8001/v1",
        "api_key": "EMPTY",
        "temperature": 0.6,
    }
    max_trials = 3
elif model == 'deepseek70b':
    # PROVED_LEMMAS_PATH = PROJECT_ROOT / "mathlib4-lemma/MathlibLemmaProvedDeepseek"
    PROVED_LEMMAS_PATH = COMPILABLE_LEMMAS_PATH.with_name('MathlibLemmaProvedDeepseek70B') 
    prover_config = {
        "model": "deepseek-ai/DeepSeek-R1-Distill-Llama-70B",
        "max_tokens": 20000,
        "url": "http://0.0.0.0:8001/v1",
        "api_key": "EMPTY",
        "temperature": 0.6,
    }
    max_trials = 3
elif model == 'kimina':
    # PROVED_LEMMAS_PATH = PROJECT_ROOT / "mathlib4-lemma/MathlibLemmaProvedKimina"
    PROVED_LEMMAS_PATH = COMPILABLE_LEMMAS_PATH.with_name('MathlibLemmaProvedKimina') 
    prover_config = {
        "model": "AI-MO/Kimina-Prover-72B",
        "max_tokens": 20000,
        "url": "http://0.0.0.0:8001/v1",
        "api_key": "EMPTY",
        "temperature": 0.6,
        "top_p": 0.95,
        "messages": [{
            "role": "system", 
            "content": "You are an expert in mathematics and proving theorems in Lean 4."}]
    }
    max_trials = 3
elif model == 'qwen':
    PROVED_LEMMAS_PATH = COMPILABLE_LEMMAS_PATH.with_name('MathlibLemmaProvedQwen') 
    prover_config = {
        "model": "Qwen/Qwen3-235B-A22B-Thinking-2507",
        "max_tokens": 60000,
        "url": "http://0.0.0.0:8001/v1",
        "api_key": "EMPTY",
        "temperature": 0.6,
        "top_p": 0.95,
    }
    max_trials = 3
else:
    raise ValueError(f'Unknown model: {model}')


generator = LLM(prover_config)

class IsProvedRes:
    TIMEOUT = -2
    def __init__(self, num_trials, lemma_proof, prompt):
        self.num_trials = num_trials
        self.lemma_proof = lemma_proof
        self.prompt = prompt
    def json(self):
        return {
            "num_trials": self.num_trials,
            "lemma_proof": self.lemma_proof,
            "prompt": self.prompt,
        }

def open_namespace_for_goedel(lemma_statement):
    namespace = (
        "import Aesop\n"
        "set_option maxHeartbeats 0\n"
        "open BigOperators Real Nat Topology Rat\n"
    )
    if namespace in lemma_statement:
        return lemma_statement

    lines = lemma_statement.splitlines()
    last_import_idx = -1
    for idx, line in enumerate(lines):
        if line.lstrip().startswith("import "):
            last_import_idx = idx

    if last_import_idx == -1:
        return f"{namespace}\n{lemma_statement}" if lemma_statement else namespace

    lines.insert(last_import_idx + 1, namespace)
    return "\n".join(lines)

def insert_imports_for_goedel(lemma_proof):
    imports = (
        "import Mathlib\n"
        "import Aesop\n"
        "set_option maxHeartbeats 0\n"
        "open BigOperators Real Nat Topology Rat\n"
    )
    if lemma_proof.startswith("import Mathlib"):
        return lemma_proof
    return f"{imports}\n{lemma_proof}"

def is_proved(lemma_statement):

    if model in ['goedel', 'deepseek', 'kimina', 'deepseek70b', 'qwen']:
        lemma_statement = open_namespace_for_goedel(lemma_statement)

    @weave.op()
    def generate_proof(prompt):
        return generator.generate(prompt)

    history = ''
    prompt = None
    for trial in range(max_trials):
        marker = '### Complete Lean 4 Proof'
        prompt = f"{lemma_statement}\n Complete the proof in Lean. Below is your previous failed trials and corresponding errors. \n {history} \n You are using Lean 4. Make sure you use correct API and make sure the solution you generate can compile. You can assume every related file is already imported so do not add any new import. But the namesapce may not be opened properly. Before producing the Lean 4 code to formally prove the given theorem, provide a detailed proof plan outlining the main proof steps and strategies. The plan should highlight key ideas, intermediate lemmas, and proof structures that will guide the construction of the final formal proof. At the end of your response, start a newline with '{marker}' and then write down the error-free lean code with complete proof. Write the complete lemma with proof including everything you see at the beginning of this message. Do not just write the proof."
        try:
            new_code = generate_proof(prompt)
            lemma_proof = extract_lean_code_after_marker(new_code, marker)
        except Exception as e:
            print(e)
            wandb.log({'error': str(e)})
            continue
        if not lemma_proof:
            continue
        if model in ['goedel', 'deepseek', 'kimina', 'deepseek70b', 'qwen']:
            lemma_proof = insert_imports_for_goedel(lemma_proof)
        responses = lean_client.check(
            lemma_proof,
            timeout=6000,
        )
        try:
            msgs = responses.results[0].response["messages"]
        except Exception as e:
            print(e)
            wandb.log({'error': str(e)})
            continue
        error_free = True
        for msg in msgs:
            if msg["severity"] == "error":
                error_free = False
        if error_free:
            return IsProvedRes(trial, lemma_proof, prompt)
        else:
            history = f'{history}\n {lemma_proof} \n {str(msgs)} \n'
    return IsProvedRes(IsProvedRes.TIMEOUT, None, history)

def process_lean_file(lean_file_path):
    lean_file_path = Path(lean_file_path)
    try:
        lemma = lean_file_path.read_text(encoding='utf-8')
    except Exception as e:
        print(e)
    res = is_proved(lemma)
    run.log({'trials': res.num_trials})
    rel_path = lean_file_path.relative_to(COMPILABLE_LEMMAS_PATH)
    target_path = PROVED_LEMMAS_PATH / rel_path
    target_path.parent.mkdir(parents=True, exist_ok=True)
    if res.num_trials >= 0:
        target_path.write_text(res.lemma_proof, encoding="utf-8")
    target_path = target_path.with_suffix('.json')
    target_path.write_text(json.dumps(res.json()), encoding="utf-8")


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
    # start_multi_thread(16)
    start()
