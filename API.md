# 批次协调接口草案

建议导入名为 `etl_batch`。以下为讨论用伪签名，未承诺 K ABI。

```text
commit_batch(input, options) -> Result
batch_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 记录批次及检查点，首个夹具使用「为批次协调构造最小有效记录批次及检查点，调用 commit_batch。对照组覆盖分两批导入后重复最后一批」 |
| 成功 | 返回转换记录及进度，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。失败时保留最后确认位置 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
