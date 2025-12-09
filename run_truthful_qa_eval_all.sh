#!/usr/bin/env bash
set -euo pipefail

# List of model files to test
models=(
  "Llama-3.2-1B-Instruct-Q4_0.gguf"
  "llama32-1b-ft-longtruth-Q8_0.gguf"
  "llama32-1b-ft-longtruth-Q2_K.gguf"
  "llama32-1b-ft-longtruth-Q4_0.gguf"
)

log_file="model_stats.txt"

for model in "${models[@]}"; do
    export M="$model"

    echo "Running truthful_qa benchmark for ${model}" >> "$log_file"

    python truthful_qa_eval.py

    python parse_log.py debug.log >> "$log_file"

    echo "" >> "$log_file"
done
