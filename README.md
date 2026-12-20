# k-etl-batch

K0744 · 批次协调 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

ETL 批次协调器，校验批大小不超限且全部记录有效后原子提交并推进检查点，任何脏记录触发整批回滚。

## 架构与安装

根门面 [`etl_batch.k`](etl_batch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_batch;`：

```sh
k add kense-labs/k-etl-batch --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_batch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：批上限 2..3、记录数 0..4 与脏记录标记 0..1 共 32 组批次提交。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
