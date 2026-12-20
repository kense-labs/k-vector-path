# k-vector-path

K1441 · 矢量路径操作 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 矢量路径构建器，支持 move_to/line_to/close_path 增量记录并维护精确包围盒，拒绝越界坐标与满载溢出。

## 架构与安装

根门面 [`vector_path.k`](vector_path.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vector_path;`：

```sh
k add kense-labs/k-vector-path --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vector_path.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：坐标范围(-100001..100001)、段数与闭合操作共 32 组路径状态验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
