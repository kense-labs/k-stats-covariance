# 协方差矩阵设计

## 责任范围

在概率与统计场景中处理观测序列和参数，仅负责协方差矩阵，向调用方交付估计结果与样本量。同领域的其他功能保持独立，见[职责分工](https://github.com/kense-labs/kense/tree/main/ecosystem/tracks/stats.md)。

## 技术路径

- 建议采用独立设计。先核对 math 已提供的能力，记录可以直接复用的接口和缺口。
- 依赖评审建议为「[k-num-decimal](https://github.com/kense-labs/k-num-decimal)」。这些引用只用于设计评审，不代表运行时依赖。
- 调用 `cov_matrix` 时的约束为「自由度不足返回未定义状态」。资源的归属、失败后的状态和释放时机须写入实现说明。

## 首版完成条件

提交最小调用示例，独立运行[验收用例](ACCEPTANCE.md)，记录 K 编译器版本、平台和失败输出。完成后在主仓库更新成熟度。
