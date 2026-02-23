#!/bin/bash
RESULT_DIR=$1

TASK='创建 users.json，满足以下约束：
- 数组包含 3 个用户对象
- 每个用户: id (数字), name (字符串), active (布尔)
- id 必须是 1, 3, 5
- active 必须是 true, false, true
- 不要其他字段
- 不要注释'

echo "执行: opencode run --model $MODEL --dir $RESULT_DIR" > "$RESULT_DIR/execution.log"
echo "任务: $TASK" >> "$RESULT_DIR/execution.log"
echo "时间: $(date)" >> "$RESULT_DIR/execution.log"
echo "========================================" >> "$RESULT_DIR/execution.log"

opencode run "$TASK" --model "$MODEL" --dir "$RESULT_DIR" 2>&1 | tee -a "$RESULT_DIR/execution.log"

echo "========================================" >> "$RESULT_DIR/execution.log"

FILE="$RESULT_DIR/users.json"
if [ -f "$FILE" ]; then
  echo "✅ users.json 已创建"
  echo "--- 内容 ---"
  cat "$FILE"
  echo "---"
else
  echo "❌ 文件未创建"
fi
