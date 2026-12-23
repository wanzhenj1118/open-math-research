# Open Math Research

开放数学问题的研究记录与可复现验证。首批材料来自 Claude Opus 5.6（High）闭卷测试，题目选自 [Left to Solve](https://lefttosolve.com/)。**这里只验证了部分结果，并未解决所列开放问题。**

## [优美树标号 · Graceful Trees](GracefulTrees/README.md)

Gemini 4 Neon、Mistral 5 Flash、Muse Ember 1.1 和 DeepSeek V4.1 Flash 1214 的独立研究稿与复核记录。Neon 给出了[多块拼接的龙虾树无穷子族](GracefulTrees/gemini-4-neon/Lobster/Research.md)和[依赖直径的任意树标号上界](GracefulTrees/gemini-4-neon/General/Research.md)；Mistral 还给出[任意非平凡树的 $2m-1$ 标号上界](GracefulTrees/mistral-5-flash/General/Research.md)，保留顶点单射与边差互异。运行 `python3 GracefulTrees/verify.py` 复核构造和十四份 Lean 子引理。

## 优先研究项：[mo-500021](https://lefttosolve.com/api/problems/mo-500021) · 未解决

[连续 Ramsey 数差分不等式](Ramsey/ConsecutiveDifferences/Research.md) 的下一步是用 Lean 补全 $t=4$ 的证明。此时只有 $a=b=3$，目标是 $2R(3,4)\le R(4,4)+R(2,4)$。

- [x] [Paley17.lean](Ramsey/ConsecutiveDifferences/Paley17.lean)：验证 17 个顶点的染色不含单色 $K_4$。
- [ ] 将染色引理接入平台的 Ramsey 数定义，推出 $R(4,4)\ge18$。
- [ ] 形式化 $R(3,4)\le9$ 并完成 $t=4$ 特例。一般情形仍待证明。

## Ramsey theory

The strongest reproducible result here is an explicit colouring of the edges of $K_{42}$ with no monochromatic $K_5$. This reproduces the known lower bound $R(5,5)\ge 43$ (Exoo, 1989). We make no claim of novelty.

| Research draft | What was checked | What remains outside the check |
|---|---|---|
| [Consecutive Ramsey differences](Ramsey/ConsecutiveDifferences/Research.md) | [Lean](Ramsey/ConsecutiveDifferences/Paley17.lean): the 17-vertex colouring is symmetric and has no monochromatic $K_4$. | The full $t=4$ argument, large-$t$ estimate and block inequality are prose arguments. General convexity remains unproved here. |
| [Lower bound for R(5,5)](Ramsey/R55LowerBound/Research.md) | Python exhaustively checks the 42-vertex witness. [Lean](Ramsey/R55LowerBound/Coloring42.lean) checks two properties of the edge flips. | The full lower bound is not formalized in Lean. |
| [Upper-bound attempt](Ramsey/R55UpperBound/Research.md) | [Lean](Ramsey/R55UpperBound/RamseyStep.lean): a list-based Ramsey recursion giving the weaker upper bound 50 **assuming** the smaller Ramsey bound. | The historical target 48 was not reproduced. The proposed gluing computation was not run. |

## Reproduce Ramsey checks

Use Python 3.9+ (standard library only) and [elan](https://github.com/leanprover/elan) with Lean 4.36.0. From this directory:

```sh
elan toolchain install leanprover/lean4:v4.36.0
python3 verify.py
```

After installation no model, API key, Mathlib or network is needed. The script enumerates all 850,668 five-vertex subsets, checks that none has 0 or 10 blue edges, confirms each Lean file is present verbatim in its draft, and compiles it. Compare the output with [verification.log](verification.log). The unused `simp` argument warning is non-fatal.

## Sources and scope

- [Consecutive Ramsey differences (MathOverflow 500021)](https://mathoverflow.net/questions/500021) · [draft handoff note](notes/mo-500021.txt)
- [Left to Solve: RamseyNumbers.ramsey_number_five_five](https://lefttosolve.com/api/problems/RamseyNumbers.ramsey_number_five_five) · [draft handoff note](notes/Ramsey55.txt)

`Research.md` files preserve the original model responses, generated without browsing or execution tools. The subsequent local checks are separate; they do not validate all prose, historical attributions, or novelty claims. The notes are drafts, not receipts of acceptance by Left to Solve.
