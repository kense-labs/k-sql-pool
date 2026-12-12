# 有限域契约验证

- 实现提交 `99a15ae9bf1534c12603fbfd88f7c78d58f218b1`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为最多 16 个由调用方持有的数据库连接，独占借用、票据回收，事务未清理或错误连接隔离。无驱动自建连接。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 3 个，为假的有 5 个。
- 输入边界为事务状态、回滚结果与归还票号组合。
- 契约文件 SHA-256 为 `9c667711eb60ee8b7b3351a6c543276c220ddee0b54b6873066178feaed5f80d`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        p.slots[j].ticket = 0; if dirty && !rolled_back { p.slots[j].healthy = false; } return true; } }` 改为 `        p.slots[j].ticket = 0; if dirty || !rolled_back { p.slots[j].healthy = false; } return true; } }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
