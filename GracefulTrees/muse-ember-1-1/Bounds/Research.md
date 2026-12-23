**结论**：一般情形下 $(1+\varepsilon)m$ 未证明；不引用树优美标号定理。本文只给可核查的弱结果，并明确缺口。

设树有 $m$ 条边、$m+1$ 个顶点。$m=0$ 时单点标 $0$。以下设 $m\ge1$。

**贪心构造（一般树，最大标号 $\le 3m-2$）**
任取根，按父先于子的顺序（BFS/DFS）列顶点 $v_0,\dots,v_m$，$v_0$ 为根。每个 $v_i(i\ge1)$ 在先前顶点中恰有一个邻居，即其父 $p_i$；已标前 $i$ 个顶点诱导出连通子树，边 $i-1$ 条。

取槽位 $\{0,\dots,3m-2\}$，共 $3m-1$ 个。令 $v_0$ 标 $0$。归纳标 $v_i$：已用差集为 $D_{i-1}$，$|D_{i-1}|=i-1$，且互异。禁止自由槽为
$$\{\text{已用标号}\}\cup\{p_i+d,\ p_i-d:\ d\in D_{i-1}\}.$$
每条旧边至多禁止 $2$ 个槽，故禁止的自由槽 $\le 2(i-1)$；自由槽数为 $(3m-1)-i$。当 $i\le m$，
$$(3m-1)-i>2(i-1)\iff 3m+1>3i,$$
成立。于是可选新槽 $y$，使 $|y-p_i|\notin D_{i-1}$ 且 $y$ 未用。归纳得顶点标号单射、边差两两不同、最大标号 $\le3m-2$。边界 $m=1$：$0,1$，差为 $1$。此为上述计数可得的一般界，未达 $c<2$。

**特殊类达到 $m$**
星图：中心 $0$，叶 $1,\dots,m$，差为 $1,\dots,m$。
路径 $p_0\dots p_m$：令偶位 $p_{2k}\mapsto k$，奇位 $p_{2k+1}\mapsto m-k$；边差依次为 $m,m-1,\dots,1$。

**缺口**
$c<2$（尤其 $(\Delta\le3$ 时 $(1+\varepsilon)m$）需利用重排/交换引理降低每条旧边约 $2$ 个禁止槽的贪心界；二部分离虽把每差降为 $1$ 个禁止槽，却使各部槽位提前耗尽。本文计数未克服此障碍，故不声称 $c<2$ 或 $(1+\varepsilon)m$。

**Lean 子引理**（对应贪心选取步）：
```lean
import Std

theorem exists_notMem_of_card_lt {U A B : Finset ℤ}
    (h : (A ∪ B).card < U.card) :
    ∃ x ∈ U, x ∉ A ∧ x ∉ B := by
  by_contra hc
  push_neg at hc
  have hsub : U ⊆ A ∪ B := by
    intro x hx
    have hx' := hc x hx
    exact Finset.mem_union.mpr hx'
  have hle := Finset.card_le_card hsub
  omega

theorem forbidden_card_le {D : Finset ℤ} (p : ℤ) :
    ((D.image fun d => p + d) ∪ (D.image fun d => p - d)).card ≤ 2 * D.card := by
  have h1 := Finset.card_union_le (D.image fun d => p + d) (D.image fun d => p - d)
  have h2 := Finset.card_image_le (s := D) (f := fun d => p + d)
  have h3 := Finset.card_image_le (s := D) (f := fun d => p - d)
  omega

#print axioms exists_notMem_of_card_lt
#print axioms forbidden_card_le
```