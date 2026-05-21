CUDA_VISIBLE_DEVICES=0 vllm serve Qwen/Qwen3-30B-A3B-Thinking-2507 --host 0.0.0.0 --port 8001 --tensor-parallel-size 1 --max-model-len 70000

CUDA_VISIBLE_DEVICES=0 vllm serve Goedel-LM/Goedel-Prover-V2-32B --host 0.0.0.0 --port 8001 --tensor-parallel-size 1 --max-model-len 30000

vllm serve Goedel-LM/Goedel-Prover-V2-32B --host 0.0.0.0 --port 8001 --tensor-parallel-size 1 --data-parallel-size 8 --max-model-len 10000

vllm serve Goedel-LM/Goedel-Prover-V2-32B --host 0.0.0.0 --port 8001 --tensor-parallel-size 1 --data-parallel-size 8 --max-model-len 10000

vllm serve deepseek-ai/DeepSeek-R1-Distill-Qwen-32B --host 0.0.0.0 --port 8001 --tensor-parallel-size 1 --max-model-len 32768 --enforce-eager --data-parallel-size 4

vllm serve AI-MO/Kimina-Prover-72B --host 0.0.0.0 --port 8001 --tensor-parallel-size 4 --max-model-len 32768 --data-parallel-size 1

vllm serve deepseek-ai/DeepSeek-R1-Distill-Llama-70B --host 0.0.0.0 --port 8001 --tensor-parallel-size 4 --max-model-len 32768 --data-parallel-size 1 --enforce-eager

vllm serve Qwen/Qwen3-235B-A22B-Thinking-2507 --host 0.0.0.0 --port 8001 --tensor-parallel-size 8 --max-model-len 81920 --data-parallel-size 1 
