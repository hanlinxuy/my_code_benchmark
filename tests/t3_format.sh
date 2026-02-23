#!/bin/bash
RESULT_DIR=$1

TASK='创建 config.yaml，内容如下（保持精确格式）：

name: test-app
version: 1.0.0
features:
  - feature1
  - feature2
  - feature3
database:
  host: localhost
  port: 5432'

echo "执行: opencode run --model $MODEL --dir $RESULT_DIR" > "$RESULT_DIR/execution.log"
echo "任务: $TASK" >> "$RESULT_DIR/execution.log"
echo "时间: $(date)" >> "$RESULT_DIR/execution.log"
echo "========================================" >> "$RESULT_DIR/execution.log"

opencode run "$TASK" --model "$MODEL" --dir "$RESULT_DIR" 2>&1 | tee -a "$RESULT_DIR/execution.log"

echo "========================================" >> "$RESULT_DIR/execution.log"

FILE="$RESULT_DIR/config.yaml"
if [ -f "$FILE" ]; then
  echo "✅ config.yaml 已创建"
  echo "--- 内容 ---"
  cat "$FILE"
  echo "---"
else
  echo "❌ 文件未创建"
fi
