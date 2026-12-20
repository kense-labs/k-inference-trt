# 有限域契约验证

- 实现提交 `277439c74e33ee4e8194677d5f3c53dbef8ceea5`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为加速推理图算子融合优化器，自动融合相邻 MATMUL+BIAS 与 BIAS+RELU 链，遇未知算子报告失败节点号。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 9 个，为假的有 3 个。
- 输入边界为图节点序列（含合法融合链与不支持算子）共 24 组状态，保证融合后节点数 <= 原节点数。
- 契约文件 SHA-256 为 `5896723ca6906f6f63861c02b2ac3dd87cb2f71e860cde31b805155797b23c1d`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ops[i] < 1 || ops[i] > 3 {` 改为 `    if ops[i] < 1 || ops[i] >= 3 {` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
