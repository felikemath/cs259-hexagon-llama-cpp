#!/usr/bin/env bash
set -euo pipefail

# Path to Windows adb.exe from WSL
ADB="/mnt/c/Android/platform-tools/adb.exe"

log_file="model_stats.txt"

echo "Running with Sliding Window KV Cache" >> "$log_file"

# echo "=== Running TruthfulQA benchmarks (all models) ==="
# ./run_truthful_qa_eval_all.sh

# echo "=== Running LongBench benchmarks (all models) ==="
# ./run_longbench_all.sh

# echo "=== Updating llama.cpp package on device via adb ==="

# # Run all the device-side commands in one adb shell
# "$ADB" shell << 'EOF'
# cd /data/local/tmp/llama.cpp

# rm -rf bin include lib

# mv pkg-snapdragon/* .

# rm -rf pkg-snapdragon

# chmod +x bin/*
# EOF

# echo "=== Device update done. Re-running benchmarks ==="

# echo "Running with standard KV Cache" >> "$log_file"

# echo "=== Running TruthfulQA benchmarks (all models) again ==="
# ./run_truthful_qa_eval_all.sh

echo "=== Running LongBench benchmarks (all models) again ==="
./run_longbench_all.sh

echo "=== All done 🎉 ==="
