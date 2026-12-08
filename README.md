<p align="center">
  <img src="https://raw.githubusercontent.com/hzdw327/dsh-finance-review/main/docs/cover.png" alt="dsh-finance-review" width="100%">
</p>

<h1 align="center">dsh-finance-review</h1>

<p align="center">
  <b>每个数字都有去处。</b><br>
  财务核查与制表工作法 · DeepSeek Harness 技能插件
</p>

<p align="center">
  <a href="https://www.npmjs.com/package/dsh-finance-review"><img alt="npm" src="https://img.shields.io/npm/v/dsh-finance-review?color=1f5c93"></a>
  <a href="https://github.com/hzdw327/dsh-finance-review/blob/main/LICENSE"><img alt="license" src="https://img.shields.io/badge/license-MIT-2fbf7f"></a>
  <img alt="dsh" src="https://img.shields.io/badge/DSH-%5E0.2.0--rc.1-0d2440">
</p>

---

## 这是什么

不是计算器，也不带任何数据。它固定的是**流程**：

先验数据链路再动手 → 源表只读、改动落副本 → 每一格差异可追到源表行 → 交付前跑完三道闸门 → 交出带校验页的表，而不是一句「已核对」。

装好后，技能目录里出现 `finance-review`。任务落到应收账龄、调整分录、试算平衡、预收重分类、勾稽核对、台账匹配时，模型会自动按这套方法做事。

## 为什么值得装

| 常见的坑 | 这个技能的做法 |
| --- | --- |
| 口径没锁就开算，返工三轮 | 先写口径卡：期间、税额、汇总层级、档位边界 |
| 改了表，事后说不清动了哪格 | 源表只读，改动另存并逐格留痕 |
| 合计对上了，分布是错的 | 先验合计再验分布，末档倒挤兜底 |
| 匹配不上的悄悄放过或填 0 | 匹配不上进清单，汇总置零、明细单列 |
| 交付只有一个文件 | 主表 + 核对页 + 待判断清单 + 口径说明 |

## 安装

```bash
npm install dsh-finance-review
```

或在 DSH Desktop 里：**设置 → 插件 → 添加插件**，搜索「财务核查」。

## 七篇分册

| 分册 | 讲什么 |
| --- | --- |
| `01-口径与前提` | 期间、税额、审定余额，先锁死再动手 |
| `02-数据核查` | 拿到别人的表，先做哪几项体检 |
| `03-账龄与分档` | 分档规则、边界处理、层滚与封顶 |
| `04-调整与凭证` | 调整、冲销、预收重分类的写法 |
| `05-交付与校验` | 交付前必过的闸门与校验页版式 |
| `06-常见坑与返工` | 踩过的坑、返工的真实原因 |
| `07-输出模板` | 核对表、问题清单、说明页的固定骨架 |

分册按需读取，不在开头一次性灌入上下文。

## 边界

- 只给方法与版式，不含客户数据、真实金额、内部路径。
- 不替代判断：口径选择、补数、并号等业务决策仍由人拍板。
- 不改变工作簿结构，不做公式重算。

## License

MIT © hzdw327
