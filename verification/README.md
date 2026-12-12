# 有限域契约验证

- 实现提交 `20c210d17e36454404c19905aacd904c5baa29a4`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为从最多 64 个无参数媒体类型中按 Accept 选择，支持精确、类型通配和全通配，最具体项优先决定 q 值，同分沿用服务端顺序。省略头用空字符串表示。仅支持最多三位小数的权重，未支持其他参数、语言、字符集及压缩协商。
- [独立判据及枚举](model.k) 生成 245 个观察值，期望为真的有 124 个，为假的有 121 个。
- 输入边界为精确和类型通配各七档权重，全通配五档。按独立等级与优先顺序检查选择、零权重拒绝、非法权重和旧索引保留。另测大小写、截断、缺省和 406。
- 契约文件 SHA-256 为 `e72a56478fb8802ae6526ccca0179ce242ce1e575f50fd6033e802757c76f6e1`。

## 结果

```text
states: 489 generated, 245 distinct, 0 left on queue, depth 2
actions (times enabled): Done=244 Evaluate=244
VERDICT: PASS
states: 491 generated, 246 distinct, 0 left on queue, depth 2
actions (times enabled): Done=245 Evaluate=245
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if q > best` 改为 `if q >= best` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
