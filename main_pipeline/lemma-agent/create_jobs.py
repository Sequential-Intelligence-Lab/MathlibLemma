from persistqueue import Queue
from components.paths import *
from collections import defaultdict
import json
import random
import shutil
import numpy as np

job_dir = PROJECT_ROOT / 'jobs'
job_dir.mkdir(parents=True, exist_ok=True)

job_dir_split_lemmas = job_dir / 'split_lemmas'
job_dir_correct_lemmas = job_dir / 'correct_lemmas'
job_dir_compilable_lemmas = job_dir / 'compilable_lemmas'
job_dir_topics = job_dir / 'topics'

def all_split_lemmas():
    q = Queue(job_dir_split_lemmas.as_posix())
    lean_files = SPLIT_LEMMAS_PATH.rglob("*.lean")
    lean_files = list(lean_files)
    for file in lean_files:
        q.put(file.as_posix())
    print(f'{len(lean_files)} jobs added to the queue.')

def all_correct_lemmas():
    q = Queue(job_dir_correct_lemmas.as_posix())
    lean_files = CORRECT_LEMMAS_PATH.rglob("*.lean")
    lean_files = list(lean_files)
    for file in lean_files:
        q.put(file.as_posix())
    print(f'{len(lean_files)} jobs added to the queue.')

def all_compilable_lemmas(skip_aesop=False):
    q = Queue(job_dir_compilable_lemmas.as_posix())
    lean_files = COMPILABLE_LEMMAS_PATH.rglob("*.lean")
    lean_files = list(lean_files)
    n = 0
    for file in lean_files:
        if skip_aesop:
            aesop_file = file.with_suffix('.aesop')
            if aesop_file.exists():
                print(f'skipping {file.as_posix()} due to existing aesop file')
                continue
        q.put(file.as_posix())
        n += 1
    print(f'{n} jobs added to the queue.')

def human_quality_check():
    for batch in np.arange(1, 4):
        SPLIT_LEMMAS_PATH = PROJECT_ROOT / f"mathlib4-lemma/Batch{batch}/MathlibLemmaSplit"
        CORRECT_LEMMAS_PATH = PROJECT_ROOT / f"mathlib4-lemma/Batch{batch}/MathlibLemmaCorrect"
        COMPILABLE_LEMMAS_PATH = PROJECT_ROOT / f"mathlib4-lemma/Batch{batch}/MathlibLemmaCompilable"
        split_lean_files = list(SPLIT_LEMMAS_PATH.rglob("*.lean"))
        correct_lean_files = list(CORRECT_LEMMAS_PATH.rglob("*.lean"))
        print(f'Batch {batch}: {len(correct_lean_files)} correct lemmas in {len(split_lean_files)} proposed lemmas, {len(correct_lean_files)/len(split_lean_files)*100:.2f}%')

        compilable_lean_files = list(COMPILABLE_LEMMAS_PATH.rglob("*.lean"))
        compilable_json_files = list(COMPILABLE_LEMMAS_PATH.rglob("*.json"))
        print(f'Batch {batch}: {len(compilable_lean_files)} compilable lemmas in {len(compilable_json_files)} correct lemmas, {len(compilable_lean_files)/len(compilable_json_files)*100:.2f}%')

        num_trials = dict() 
        for json_file in compilable_json_files:
            data = json.load(open(json_file, 'r'))
            if data['num_trials'] not in num_trials:
                num_trials[data['num_trials']] = 0
            num_trials[data['num_trials']] += 1
        for k in sorted(num_trials.keys()):
            print(f'{k} trials: {num_trials[k]} lemmas, {num_trials[k]/len(compilable_json_files)*100:.2f}%')
        
        aesop_files = []
        nontrivial_lemmas = []
        for lean_file in compilable_lean_files:
            aesop_file = lean_file.with_suffix('.aesop')
            if aesop_file.exists():
                aesop_files.append(aesop_file)
            else:
                nontrivial_lemmas.append(lean_file)
        print(f'Batch {batch}: {len(aesop_files)} trivial lemmas in {len(compilable_lean_files)} compilable lemmas, {len(aesop_files)/len(compilable_lean_files)*100:.2f}%')
        all_proved_lemmas = set()
        for model in ['GPT', 'GPTLowReasoning', 'Goedel', 'Deepseek', 'Kimina', 'Deepseek70B']:
            proved_lemmas = set()
            PROVED_LEMMAS_PATH = PROJECT_ROOT / f"mathlib4-lemma/Batch{batch}/MathlibLemmaProved{model}"
            json_files = list(PROVED_LEMMAS_PATH.rglob("*.json"))
            num_trials = dict()
            for json_file in json_files:
                aesop_file = replace_folders_in_path(Path(json_file), f'MathlibLemmaProved{model}', 'MathlibLemmaCompilable').with_suffix('.aesop')
                if aesop_file.exists():
                    print(aesop_file)
                    continue
                with open(json_file, 'r') as f:
                    data = json.load(f)
                if data['num_trials'] >= 0:
                    lemma_file_name = json_file.relative_to(PROVED_LEMMAS_PATH)
                    proved_lemmas.add(lemma_file_name)
                if data['num_trials'] not in num_trials:
                    num_trials[data['num_trials']] = 0
                num_trials[data['num_trials']] += 1
            for k in sorted(num_trials.keys()):
                print(f'Batch {batch} {model}: {k} trials: {num_trials[k]} lemmas, {num_trials[k]/len(json_files)*100:.2f}%')
            n_lemma = len(all_proved_lemmas)
            all_proved_lemmas = all_proved_lemmas.union(proved_lemmas)
            print(f'{len(all_proved_lemmas) - n_lemma} newly proved lemmas by {model}')
        print(f'{len(all_proved_lemmas)} total proved lemmas in {len(nontrivial_lemmas)} nontrivial lemmas, {len(all_proved_lemmas)/len(nontrivial_lemmas)*100:.2f}%')
        topic_to_lemmas = defaultdict(list)
        for lemma in nontrivial_lemmas:
            json_file = lemma.relative_to(COMPILABLE_LEMMAS_PATH).with_suffix('.json')
            if json_file in all_proved_lemmas:
                continue
            topic_to_lemmas[lemma.parent.name].append(lemma)
        for topic, lemmas in topic_to_lemmas.items():
            if not lemmas:
                continue
            for lemma in random.sample(lemmas, k=min(2, len(lemmas))):
                print(f'Batch {batch} topic {topic}: {lemma}')
                target_file = replace_folders_in_path(lemma, 'MathlibLemmaCompilable', 'HumanQualityCheck')
                target_file.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(lemma, target_file)

def all_topics():
    q = Queue(job_dir_topics.as_posix())
    for topic in topics:
        q.put(topic)

def regenerate_fail_jobs(target_dir):
    q = Queue(job_dir_compilable_lemmas.as_posix())
    json_files = (PROJECT_ROOT / target_dir).rglob("*.json")
    for json_file in json_files:
        try:
            data = json.loads(json_file.read_text(encoding='utf-8'))
            if data['prompt'] == '':
                lean_file = json_file.with_suffix('.lean')
                if 'MathlibLemmaProvedGoedel' in lean_file.parts:
                    parts = list(lean_file.parts)
                    parts[parts.index('MathlibLemmaProvedGoedel')] = 'MathlibLemmaCompilable'
                    lean_file = Path(*parts)
                print(lean_file.as_posix())
                q.put(lean_file.as_posix())
        except Exception as e:
            print(e)

if __name__ == '__main__':
    # all_topics()
    # all_split_lemmas()
    # all_correct_lemmas()
    # all_compilable_lemmas(skip_aesop=True)
    human_quality_check()