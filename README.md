# Model Benchmark

测试不同模型的代码任务处理能力。

## 目录结构

```
model_benchmark/
├── README.md
├── run.sh              # 主入口
├── tests/              # 测试脚本
│   ├── t1_file.sh      # 基础文件操作
│   ├── t2_code.sh      # 代码生成
│   ├── t3_format.sh    # 格式遵循
│   ├── t4_project.sh   # 多文件项目
│   └── t5_constraint.sh # 约束与细节
└── results/            # 测试结果
    └── <model>_<test>/
        ├── execution.log   # AI 完整执行过程
        └── <output_files>  # 生成的文件
```

## 快速开始

```bash
# 运行单个测试
./run.sh zai-coding-plan/glm-5 t1
./run.sh myprovider/deepseek-v3.2 t2

# 运行所有测试
./run.sh zai-coding-plan/glm-5 all
```

## 可用模型

```bash
opencode models  # 查看完整列表

# 常用
zai-coding-plan/glm-5
myprovider/deepseek-v3.2
kimi-for-coding/k2p5
minimax-cn-coding-plan/MiniMax-M2.5
```

## 测试说明

| 测试 | 能力 | 难度 | 检查点 |
|------|------|------|--------|
| t1 | 基础文件 | ⭐ | empty.md 存在且为空 |
| t2 | 代码生成 | ⭐⭐ | 函数、类型、docstring |
| t3 | 格式遵循 | ⭐⭐ | YAML 缩进和嵌套 |
| t4 | 项目结构 | ⭐⭐⭐ | 目录、多文件、导入关系 |
| t5 | 约束精确 | ⭐⭐⭐ | JSON 字段、值约束 |

## 结果说明

每个测试结果目录包含：
- `execution.log` - AI 的完整执行过程（思考、步骤、输出）
- 生成的文件（如 `empty.md`, `fibonacci.py` 等）

```bash
# 查看执行过程
cat results/zai-coding-plan_glm-5_t5/execution.log

# 查看生成的文件
cat results/zai-coding-plan_glm-5_t2/fibonacci.py
```

## 对比不同模型

```bash
# 测试多个模型
./run.sh zai-coding-plan/glm-5 t5
./run.sh myprovider/deepseek-v3.2 t5

# 对比结果
diff results/zai-coding-plan_glm-5_t5/users.json \
     results/myprovider_deepseek-v3.2_t5/users.json
```
