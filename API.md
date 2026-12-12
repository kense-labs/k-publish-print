# 印刷出血与裁切接口草案

建议导入名为 `publish_print`。以下为讨论用伪签名，未承诺 K ABI。

```text
check_bleed(input, options) -> Result
print_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 出版文档和目标格式，首个夹具使用「为印刷出血与裁切构造最小有效出版文档和目标格式，调用 check_bleed。对照组覆盖跨页内容、链接和混排文字」 |
| 成功 | 返回页面或出版资源，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少字体或外部资源时保留诊断 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
