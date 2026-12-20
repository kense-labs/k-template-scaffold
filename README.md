# k-template-scaffold

K0374 · 目录脚手架 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

目录脚手架规划器，展开模板化相对文件路径列表，严格拒绝路径穿越 (..)、绝对路径与重复目标文件冲突。

## 架构与安装

根门面 [`template_scaffold.k`](template_scaffold.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import template_scaffold;`：

```sh
k add kense-labs/k-template-scaffold --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](template_scaffold.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖合法路径集、重复路径冲突、.. 穿越路径与绝对路径共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
