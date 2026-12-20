# 有限域契约验证

- 实现提交 `30d44f9cd6a36a56f387bffb2eb35b16213fb4bc`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为等距圆柱（Equirectangular）地理经纬度投影器，严格校验经度 [-180,180] 与纬度 [-90,90] 并投影至地图画布像素。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 9 个，为假的有 23 个。
- 输入边界为经度、纬度与地图宽高共 48 组地理投影验证。
- 契约文件 SHA-256 为 `ba16ac01b3d1aad4d3afad431f62097ca90e6ed50c573ffc7e5d97b696042adf`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let py = ((90 - lat_deg) * map_h) / 180;` 改为 `    let py = ((lat_deg + 90) * map_h) / 180;` 后，第 21 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
