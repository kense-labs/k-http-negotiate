# k-http-negotiate

K0431 · 内容协商 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从最多 64 个无参数媒体类型中按 Accept 选择，支持精确、类型通配和全通配，最具体项优先决定 q 值，同分沿用服务端顺序。省略头用空字符串表示。仅支持最多三位小数的权重，未支持其他参数、语言、字符集及压缩协商。

## 使用与验证

在消费项目运行 `k add kense-labs/k-http-negotiate` 和 `k lock`，然后在源码中使用 `import http_negotiate;`。

[实现](http_negotiate.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

精确和类型通配各七档权重，全通配五档。按独立等级与优先顺序检查选择、零权重拒绝、非法权重和旧索引保留。另测大小写、截断、缺省和 406。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
