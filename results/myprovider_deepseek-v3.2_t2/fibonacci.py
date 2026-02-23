#!/usr/bin/env python3
"""
斐波那契数列实现模块。
提供计算斐波那契数列相关函数的工具。
"""

from typing import List


def fib(n: int) -> int:
    """
    计算第 n 个斐波那契数。

    斐波那契数列定义为：
    fib(0) = 0
    fib(1) = 1
    fib(n) = fib(n-1) + fib(n-2) for n > 1

    Args:
        n (int): 要计算的斐波那契数的索引（非负整数）

    Returns:
        int: 第 n 个斐波那契数

    Raises:
        ValueError: 如果 n 是负数

    Examples:
        >>> fib(0)
        0
        >>> fib(1)
        1
        >>> fib(10)
        55
    """
    if n < 0:
        raise ValueError("n must be non-negative")

    # 基础情况
    if n == 0:
        return 0
    elif n == 1:
        return 1

    # 使用迭代方法计算，避免递归导致栈溢出
    a, b = 0, 1
    for _ in range(2, n + 1):
        a, b = b, a + b
    return b


def fib_list(n: int) -> List[int]:
    """
    生成前 n 个斐波那契数的列表。

    列表包含从 fib(0) 到 fib(n-1) 的斐波那契数。

    Args:
        n (int): 要生成的斐波那契数的数量（非负整数）

    Returns:
        List[int]: 包含前 n 个斐波那契数的列表

    Raises:
        ValueError: 如果 n 是负数

    Examples:
        >>> fib_list(0)
        []
        >>> fib_list(1)
        [0]
        >>> fib_list(5)
        [0, 1, 1, 2, 3]
    """
    if n < 0:
        raise ValueError("n must be non-negative")

    if n == 0:
        return []

    result = [0]
    if n == 1:
        return result

    result.append(1)
    if n == 2:
        return result

    # 生成剩余的斐波那契数
    a, b = 0, 1
    for _ in range(2, n):
        a, b = b, a + b
        result.append(b)

    return result


if __name__ == "__main__":
    # 简单测试
    print("斐波那契数列测试:")
    print(f"fib(0) = {fib(0)}")
    print(f"fib(1) = {fib(1)}")
    print(f"fib(5) = {fib(5)}")
    print(f"fib(10) = {fib(10)}")
    print(f"fib(20) = {fib(20)}")

    print("\n斐波那契列表测试:")
    print(f"fib_list(0) = {fib_list(0)}")
    print(f"fib_list(1) = {fib_list(1)}")
    print(f"fib_list(5) = {fib_list(5)}")
    print(f"fib_list(10) = {fib_list(10)}")

    # 验证两个函数的一致性
    print("\n一致性验证:")
    test_n = 15
    fib_nums = fib_list(test_n)
    for i in range(test_n):
        if fib_nums[i] != fib(i):
            print(f"不一致: fib({i}) = {fib(i)}, fib_list[{i}] = {fib_nums[i]}")
            break
    else:
        print("两个函数输出一致！")
