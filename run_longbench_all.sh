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
    rm -rf qmsum_outputs/

    export M="$model"

    echo "Running longbench test for ${model}" >> "$log_file"

    python longbench_test.py

    python parse_log.py debug.log >> "$log_file"

    python longbench_eval.py

    echo "" >> "$log_file"
done
