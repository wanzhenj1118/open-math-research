## 结论与缺口

精确优美标号要求最大标号为 \(m\)，且边差恰为 \(1,\dots,m\)。下面的构造不宣称解决这一精确情形，而是证明对所有有限树都成立的严格松弛：

- 顶点标号单射、非负；
- 边差两两不同且均不超过 \(2m\)；
- 最大顶点标号至多 \(m(m+1)\)。

因此它没有达到所争取的 \(2m\) 最大标号界；差距来自正权根路径和可能达到的二次量级，尚缺少带符号边权及全局范围控制。

## 构造

若 \(m=0\)，只有一个顶点，标号为 \(0\)。下设 \(m\ge1\)。

任取根 \(r\)，按距根距离不减的顺序排列顶点
\[
v_0=r,v_1,\dots,v_m,
\]
使每个 \(v_i\;(i\ge1)\) 都有一个距根更小、且排列在前面的父顶点 \(p_i\)。第 \(i\) 条生成边记为 \(p_iv_i\)。

依次选择正整数权 \(w_i\)，定义
\[
f(r)=0,\qquad f(v_i)=f(p_i)+w_i.
\]
在已标号 \(v_0,\dots,v_{i-1}\) 后，\(w_i\) 须避开：

1. 已用的 \(i-1\) 个权；
2. 使 \(f(p_i)+w_i\) 等于某个已有标号的权，这类权至多 \(i\) 个，因为_map \(w\mapsto f(p_i)+w\) 单射）。

候选集 \(\{1,\dots,2i\}\) 有 \(2i\) 个元素，禁集至多 \(2i-1\) 个，故可选 \(w_i\le 2i\)，且所有 \(w_i\) 互不相同，新标号也不同于所有旧标号。附录子引理正是这一计数步骤的抽象形式。

于是 \(f\) 单射，非负。每条树边都对应某个 \(p_iv_i\)，其标号差为 \(w_i\)，故边差两两不同且不超过 \(2m\)。

顶点 \(v\) 的标号是根到 \(v\) 路径上边权之和。路径边权互不相同，且若其权 \(w_i\) 的下标为 \(i\)，则 \(w_i\le2i\)；故
\[
f(v)\le \sum_{i=1}^{m}2i=m(m+1).
\]
边界 \(m=0\) 时公式也给出 \(0\)。这证明了上述对任意树形有效的松弛结果，但不是精确优美标号。

## Lean 子引理

```lean
import Std

lemma exists_fresh {t : ℕ} {A B : Finset ℕ}
    (hA : A.card ≤ t) (hB : B.card ≤ t) :
    ∃ w : ℕ, w < 2 * t + 1 ∧ w ∉ A ∧ w ∉ B := by
  by_contra h
  have hsub : Finset.range (2 * t + 1) ⊆ A ∪ B := by
    intro w hw
    rw [Finset.mem_range] at hw
    by_cases hwA : w ∈ A
    · exact Finset.mem_union_left B hwA
    · by_cases hwB : w ∈ B
      · exact Finset.mem_union_right A hwB
      · exact absurd ⟨w, hw, hwA, hwB⟩ h
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_range] at hcard
  have hunion := Finset.card_union_le A B
  omega

#print axioms exists_fresh
```