# k-sql-pool

K 语言的数据库连接池库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

最多 16 个由调用方持有的数据库连接，独占借用、票据回收，事务未清理或错误连接隔离。无驱动自建连接。

## 使用

```k
import sql_pool from "kense-labs/k-sql-pool@main";
```

[实际接口](sql_pool.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为事务状态、回滚结果与归还票号组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
