# 内容协商接口草案

建议导入名为 `http_negotiate`。以下为讨论用伪签名，未承诺 K ABI。

```text
select_variant(input, options) -> Result
negotiate_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 请求及传输选项，首个夹具使用「为内容协商构造最小有效请求及传输选项，调用 select_variant。对照组覆盖空正文、多段正文和连续请求」 |
| 成功 | 返回响应或消息状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。截断报文不得污染下一个请求 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
