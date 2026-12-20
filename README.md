# k-http-negotiate

K0431 · 内容协商 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从最多 64 个无参数媒体类型中按 Accept 选择，支持精确、类型通配和全通配，最具体项优先决定 q 值，同分沿用服务端顺序。省略头用空字符串表示。仅支持最多三位小数的权重，未支持其他参数、语言、字符集及压缩协商。

## 架构与安装

公开接口与实现位于 [`http_negotiate.k`](http_negotiate.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import http_negotiate;`：

```sh
k add kense-labs/k-http-negotiate --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](http_negotiate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：精确和类型通配各七档权重，全通配五档。按独立等级与优先顺序检查选择、零权重拒绝、非法权重和旧索引保留。另测大小写、截断、缺省和 406。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
