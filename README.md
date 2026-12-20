# k-agent-tools

K1768 · 工具参数契约 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

工具参数位掩码契约校验器，校验必选参数齐全、禁止未声明未知参数并验证数值参数闭区间约束。

## 架构与安装

根门面 [`agent_tools.k`](agent_tools.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import agent_tools;`：

```sh
k add kense-labs/k-agent-tools --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](agent_tools.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：传入参数掩码、必选掩码、允许掩码与数值范围共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
