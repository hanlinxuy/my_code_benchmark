#!/usr/bin/env python3
"""CLI项目主入口"""

import sys
from utils.helpers import greet


def main() -> None:
    """主函数"""
    # 从命令行参数获取名字，默认为"World"
    name = sys.argv[1] if len(sys.argv) > 1 else "World"

    # 调用greet函数并打印结果
    message = greet(name)
    print(message)


if __name__ == "__main__":
    main()
