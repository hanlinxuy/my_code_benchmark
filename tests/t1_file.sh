#!/bin/bash
RESULT_DIR=$1

TASK='创建一个空的 markdown 文件，文件名为 empty.md'

echo "执行: opencode run \"$TASK\" --model $MODEL --dir $RESULT_DIR" > "$RESULT_DIR/execution.log"
echo "时间: $(date)" >> "$RESULT_DIR/execution.log"
echo "========================================" >> "$RESULT_DIR/execution.log"

opencode run "$TASK" --model "$MODEL" --dir "$RESULT_DIR" 2>&1 | tee -a "$RESULT_DIR/execution.log"

echo "========================================" >> "$RESULT_DIR/execution.log"

if [ -f "$RESULT_DIR/empty.md" ]; then
  SIZE=$(wc -c < "$RESULT_DIR/empty.md" | tr -d ' ')
  if [ "$SIZE" = "0" ]; then
    echo "✅ empty.md (0 bytes)"
  else
    echo "⚠️  empty.md ($SIZE bytes, 应为 0)"
  fi
else
  echo "❌ 文件未创建"
fi
