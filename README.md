# NLP 课程作业 · 第 1 讲：课程导言与分词

> 经济与管理学院 · 2026 秋季 · 姓名：费裕鑫
> 本次作业覆盖课程布置的 4 项任务，代码、截图、PPT 与说明均在仓库内。

## 作业完成情况

| # | 作业要求 | 完成情况 | 位置 |
| --- | --- | --- | --- |
| 1 | 学习使用在线 NLPIR / 微词云 / 清华 THULAC 分词系统（案例演示截图） | ✅ 使用 THULAC 在线演示系统，截图 + 结果分析 | [01_在线分词演示](第1讲_分词与NER/01_在线分词演示/说明.md) |
| 2 | 安装 Python（Anaconda），编写输出 `Hello World. Hello '费裕鑫'` | ✅ Anaconda 2026.07-1 / Python 3.14.6，`hello_world.py` 运行通过 | [02_HelloWorld](第1讲_分词与NER/02_HelloWorld) |
| 3 | 完成课后作业 001-004（4 份代码的运行） | ✅ 4 份 notebook 全部执行通过，输出已嵌入 | [03_作业代码](第1讲_分词与NER/03_作业代码) |
| 4 | 阅读实体抽取论文并做 1-2 页 PPT 阅读总结 | ✅ 2 页 PPT + Markdown 版总结 | [04_论文阅读总结](第1讲_分词与NER/04_论文阅读总结) |

## 仓库结构

```
nlp-course-homework/
└── 第1讲_分词与NER/
    ├── 01_在线分词演示/
    │   ├── THULAC_在线分词演示.png    # 案例演示截图
    │   ├── demo_input.txt / demo_output.txt
    │   └── 说明.md
    ├── 02_HelloWorld/
    │   ├── hello_world.py
    │   └── 运行结果.txt
    ├── 03_作业代码/
    │   ├── 001-word_cut_基本分词.ipynb
    │   ├── 002-word_cut_科学家文本.ipynb
    │   ├── 003-NER-企业年报-数字技术-安全管理.ipynb
    │   ├── 004_使用大语言模型提取科技文献中的实体.ipynb
    │   ├── dict.txt / stop_words.txt
    │   └── README.md
    └── 04_论文阅读总结/
        ├── 基于全文内容的学术论文研究方法自动分类_阅读总结.pptx
        └── 论文阅读总结.md
```

## 环境

| 项目 | 版本 |
| --- | --- |
| 操作系统 | Windows 11 |
| Python | 3.14.6（Anaconda3 2026.07-1） |
| conda | 26.5.3 |
| 主要依赖 | jieba 0.42、snownlp 0.9、requests、jupyter |

复现方式：

```powershell
conda create -n nlp python=3.11 -y
conda activate nlp
pip install -r requirements.txt
jupyter notebook
```

## 各作业要点

**作业 1 · 在线分词**
使用清华 THULAC 在线演示系统对 4 句经典歧义句分词，截图见上。结论：常见歧义（南京市/长江大桥、研究/生命）切分正确；「工信处女干事」被误切为「工信/处女/干事」，说明交叉歧义与未登录词仍是难点，需要用自定义词典补充领域词。

**作业 2 · Hello World**
`hello_world.py` 按要求输出 `Hello World. Hello '费裕鑫'`，并附带 Python 版本与解释器路径，用于证明 Anaconda 安装成功。

**作业 3 · 001-004**
四份 notebook 均可从头上直接运行。补全内容：001 补黄旭华文本分词与效果评估、002 补词频 Top10、003 回答 3 个思考题并新增去停用词词频与句内/词窗共现分析、004 改为环境变量读取 API Key 并新增 JSON 解析与关系抽取演示。

**作业 4 · 论文阅读总结**
《基于全文内容的学术论文研究方法自动分类研究》（情报学报，2020）：820 篇 LIS 论文全文、7 类研究方法、7 种多标签模型。核心结论：全文把 F1 从 0.656 提升到 0.705，NB + 分类器链最优；实验法/计量法最易识别，内容分析法最难。
