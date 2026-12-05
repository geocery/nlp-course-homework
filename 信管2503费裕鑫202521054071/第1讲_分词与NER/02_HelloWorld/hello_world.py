# -*- coding: utf-8 -*-
"""
第 1 讲 作业 2：安装 Python（Anaconda）并输出 Hello World

要求输出：Hello World. Hello '你的姓名'
运行：python hello_world.py
"""

import platform
import sys

NAME = "费裕鑫"


def main() -> None:
    # 作业要求的输出
    print(f"Hello World. Hello '{NAME}'")

    # 附带输出环境信息，证明 Python / Anaconda 安装成功
    print("-" * 48)
    print(f"Python 版本 : {sys.version.split()[0]}")
    print(f"解释器路径 : {sys.executable}")
    print(f"操作系统   : {platform.system()} {platform.release()}")


if __name__ == "__main__":
    main()
