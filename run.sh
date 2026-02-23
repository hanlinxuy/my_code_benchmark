#!/bin/bash
set -e

ROOT="/Users/hanlinxuy/Documents/CodeSpace/model_benchmark"

if [ -z "$1" ] || [ -z "$2" ]; then
  echo "用法: ./run.sh <model> <test>"
  echo ""
  echo "示例:"
  echo "  ./run.sh zai-coding-plan/glm-5 t1"
  echo "  ./run.sh myprovider/deepseek-v3.2 all"
  echo ""
  echo "查看模型: opencode models"
  echo "可用测试: t1, t2, t3, t4, t5, all"
  exit 1
fi

MODEL=$1
TEST=$2
MODEL_TAG=$(echo "$MODEL" | sed 's/\//_/g')

run() {
  local t=$1
  local result_dir="$ROOT/results/${MODEL_TAG}_${t}"
  rm -rf "$result_dir"
  mkdir -p "$result_dir"

  echo "▶ $MODEL / $t"
  echo "  目录: $result_dir"

  local script=""
  case $t in
    t1) script="t1_file.sh" ;;
    t2) script="t2_code.sh" ;;
    t3) script="t3_format.sh" ;;
    t4) script="t4_project.sh" ;;
    t5) script="t5_constraint.sh" ;;
  esac

  source "$ROOT/tests/$script" "$result_dir"
}

if [ "$TEST" = "all" ]; then
  for t in t1 t2 t3 t4 t5; do
    run $t
    echo ""
  done
else
  run $TEST
fi
