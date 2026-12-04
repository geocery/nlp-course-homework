# 作业 3：001-004 四份代码（运行通过）

本目录为课程下发的 4 份 notebook，均已在 Anaconda（Python 3.14.6）环境中**完整执行**，输出已嵌入 notebook，可直接查看，也可从头重新运行。

| 文件 | 内容 | 完成情况 |
| --- | --- | --- |
| `001-word_cut_基本分词.ipynb` | jieba 基本分词、自定义词典、停用词、SnowNLP 对比 | 补全课后作业 4：黄旭华文本分词 + 效果评估（新增 4 个单元格） |
| `002-word_cut_科学家文本.ipynb` | 黄旭华文本分词的完整流程 | 补全结尾：词频 Top10 统计 + 分词效果评估 |
| `003-NER-企业年报-数字技术-安全管理.ipynb` | 美思德 2023 年报词频统计 | 回答 3 个思考题；新增「去停用词高频词」「句内/词窗共现」演示 |
| `004_使用大语言模型提取科技文献中的实体.ipynb` | DeepSeek API 抽取论文实体 | 密钥改为环境变量读取；新增 JSON 解析、关系抽取演示与 3 个提问的回答 |

配套数据文件（必须与 notebook 放在同一目录，代码使用相对路径）：

- `dict.txt`：自定义词典（南京工业最好大学 / 二次元小魔仙 / 中船重工集团公司），用于复现课件中的合并效果；
- `stop_words.txt`：课件使用的 8 个停用词。

## 运行方式

```powershell
conda activate base
cd 第1讲_分词与NER\03_作业代码
jupyter notebook
```

依赖：`jieba`、`snownlp`、`requests`。

## 关于 004 的 API Key

为避免把密钥写进 notebook，004 从环境变量读取：

```powershell
$env:DEEPSEEK_API_KEY = "sk-你的key"
jupyter notebook
```

- 设置了 key：真实调用 DeepSeek API；
- 没设置 key：自动进入「离线演示」模式，用示例响应跑通实体解析、关系抽取的完整流程（不改代码也能看到结果）。
