# 优美树标号：三组独立构造与复核

[Left to Solve · GracefulLabeling.graceful_tree_conjecture](https://lefttosolve.com/api/problems/GracefulLabeling.graceful_tree_conjecture) 问：每棵 $m$ 边树能否将顶点单射标到 $0,\ldots,m$，使绝对边差恰为 $1,\ldots,m$？以下只复现特例和弱化结果，**未解决一般猜想，也不主张原创性**。

研究稿由表头所列模型独立生成（高推理档，每题新会话，无浏览或执行工具）。复核、代码修订及整理：OpenAI 编程助手。链接保留原回答，包括未通过编译的片段；正文结论以本页复核说明为准。各轮提示和重试预算有差异，不宜据此作综合排名。

| 题目 | Mistral 5 Flash | Muse Ember 1.1 | DeepSeek V4.1 Flash 1214 |
|---|---|---|---|
| 毛毛虫树 | [交替取端点](mistral-5-flash/Caterpillar/Research.md) | [分段分配](muse-ember-1-1/Caterpillar/Research.md) | [平移并接叶](deepseek-v4-1-flash-1214/Caterpillar/Research.md) |
| 有完美匹配的龙虾树 | [根向定向](mistral-5-flash/Matching/Research.md) | [置换与翻转](muse-ember-1-1/Matching/Research.md) | [匹配边翻色](deepseek-v4-1-flash-1214/Matching/Research.md) |
| 一般龙虾树：仅得无穷子族 | [六边核心](mistral-5-flash/Lobster/Research.md) | [八边核心](muse-ember-1-1/Lobster/Research.md) | [五边核心](deepseek-v4-1-flash-1214/Lobster/Research.md) |
| 任意树：最大标号松弛 | [BFS 反射](mistral-5-flash/General/Research.md) | [正权路径和](muse-ember-1-1/General/Research.md) | [删叶归纳](deepseek-v4-1-flash-1214/General/Research.md) |
| 进一步尝试 | [交错和的碰撞](mistral-5-flash/Bounds/Research.md) | [贪心计数](muse-ember-1-1/Bounds/Research.md) | [禁位重叠](deepseek-v4-1-flash-1214/Bounds/Research.md) |

## 哪些结论成立？

- 前两行复现已知结果。沿脊柱交替取区间两端可标毛毛虫树。龙虾树收缩完美匹配后得到毛毛虫树；提升标号使匹配边取全部奇差，其余边取商树边差的两倍。
- 三个龙虾树子族都利用同一事实：在标号 0 的点加叶，可把标号和边差同时向上延长。各取原稿指定的参数范围，删叶后仍有分叉，并可用奇阶或同一支点多叶排除完美匹配。DeepSeek 的五边核心本身有三个非叶点而非四个，结论不依赖这一笔误。
- **任意树的线性界。** 对 $m\ge1$，按 BFS 顺序从 0 编号，同层按父节点顺序分组。每条边的两端编号之和互异：同一层间，子编号严格递增而父编号不减；相邻层间的和区间不重叠。偶层保留编号 $i$，奇层改为 $2m-i$。不同顶点的编号之和最多 $2m-1$，故跨层异色标号不相等，边差正好是 $2m$ 减端点编号和。奇层编号至少为 1，最大标号至多 $2m-1$。单点标 0。这没有把标号限制在 $0,\ldots,m$。
- Muse 的正权构造只把**边差**限制到 $2m$，顶点上界为 $m(m+1)$；另一轮给出 $3m-2$ 的贪心界（$m\ge1$）。DeepSeek 从 $3m$ 改进到 $3m-3$（$m\ge2$），利用父点的一个旧邻点已占据一个禁位。Mistral 后序交错和只能保证根路径内单射，跨分支有反例。最后一轮前两款挑战系数小于 2，DeepSeek 挑战 $2m$，均未达标。

## 离线复核

在仓库根目录使用 Python 3.9+ 标准库和 Lean 4.36.0（`import Std`）：

```sh
python3 GracefulTrees/verify.py
```

见 [复核输出](verification.log)。Mistral 与 Muse 各检验 5,460 个毛毛虫参数、666,600 个提升局部条件、995 或 999 个龙虾树实例，并在 2–7 点全部 18,248 棵有标号树上测试一般构造（固定根为 0）。交错和只检验路径内性质。DeepSeek 的 1b、2、3、4b、5b 依次对应表中五行：431 组毛毛虫参数、34,121 种提升、1,000 个龙虾树实例、两次各 46,234 个至多八边的生长序列。均非按同构去重。有限枚举不能替代证明。

`Original.lean` 是原样可编译片段（4 份），`Fixed.lean` 是另存修订版（6 份，主要改用 Std 语法、整数类型或列表成员检查）。Mistral 的五份覆盖端点算术、互补标签、核心常数、反射与交错和；Muse 的三份覆盖区间、置换减法和核心算术；DeepSeek 的两份覆盖列表不重复与核心差值。其余原稿的 Lean 未通过，未作为可编译文件发布。警告涉及未使用的假设或弃用名称。**没有一份 Lean 文件形式化了整棵树的构造定理。**
