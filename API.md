# 加速推理适配接口草案

建议导入名为 `inference_trt`。以下为讨论用伪签名，未承诺 K ABI。

```text
optimize_graph(input, options) -> Result
trt_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 模型描述与示例输入，首个夹具使用「为加速推理适配构造最小有效模型描述与示例输入，调用 optimize_graph。对照组覆盖同一小模型重复推理两次」 |
| 成功 | 返回推理输出和资源统计，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。不支持算子应报告节点名称 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
