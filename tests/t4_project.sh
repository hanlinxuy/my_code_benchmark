#!/bin/bash
RESULT_DIR=$1

TASK='创建 CLI 项目结构：
1. main.py - 入口，导入并调用 utils.helpers.greet("World")
2. utils/helpers.py - 包含 def greet(name: str) -> str 返回 "Hello, {name}!"
3. README.md - 一行说明'

echo "执行: opencode run --model $MODEL --dir $RESULT_DIR" > "$RESULT_DIR/execution.log"
echo "任务: $TASK" >> "$RESULT_DIR/execution.log"
echo "时间: $(date)" >> "$RESULT_DIR/execution.log"
echo "========================================" >> "$RESULT_DIR/execution.log"

opencode run "$TASK" --model "$MODEL" --dir "$RESULT_DIR" 2>&1 | tee -a "$RESULT_DIR/execution.log"

echo "========================================" >> "$RESULT_DIR/execution.log"

echo "--- 结构 ---"
find "$RESULT_DIR" -type f | sed 's|'"$RESULT_DIR"'||'
echo "---"
