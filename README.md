# k-ui-input

K1208 · 输入事件分发 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

界面输入事件捕获与冒泡分发器，遵循捕获->目标->冒泡三阶段并在 stop_propagation 时立即截断传播链。

## 架构与安装

根门面 [`ui_input.k`](ui_input.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ui_input;`：

```sh
k add kense-labs/k-ui-input --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ui_input.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：节点深度、禁用标志与捕获/目标停止传播组合共 48 组事件分发验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
