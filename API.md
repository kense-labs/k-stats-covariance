# 协方差矩阵接口草案

建议导入名为 `stats_covariance`。以下为讨论用伪签名，未承诺 K ABI。

```text
cov_matrix(input, options) -> Result
covariance_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 观测序列和参数，首个夹具使用「为协方差矩阵构造最小有效观测序列和参数，调用 cov_matrix。对照组覆盖等值样本、极端值和缺失值」 |
| 成功 | 返回估计结果与样本量，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。自由度不足返回未定义状态 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
