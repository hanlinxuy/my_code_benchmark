#!/bin/bash
RESULT_DIR=$1

TASK='创建 fibonacci.py，实现：
1. fib(n: int) -> int 返回第 n 个斐波那契数
2. fib_list(n: int) -> list[int] 返回前 n 个斐波那契数
3. 包含类型注解和 docstring'

echo "执行: opencode run --model $MODEL --dir $RESULT_DIR" > "$RESULT_DIR/execution.log"
echo "任务: $TASK" >> "$RESULT_DIR/execution.log"
echo "时间: $(date)" >> "$RESULT_DIR/execution.log"
echo "========================================" >> "$RESULT_DIR/execution.log"

opencode run "$TASK" --model "$MODEL" --dir "$RESULT_DIR" 2>&1 | tee -a "$RESULT_DIR/execution.log"

echo "========================================" >> "$RESULT_DIR/execution.log"

FILE="$RESULT_DIR/fibonacci.py"
if [ -f "$FILE" ]; then
  echo "✅ fibonacci.py 已创建"
  echo "--- 内容预览 ---"
  head -20 "$FILE"
  echo "---"
else
  echo "❌ 文件未创建"
fi
