所有树都有优美标号正是 **Ringel–Kotzig 猜想**，仍属开放问题；下面不声称证明它，而是自含地证明所要求的 \(2m\) 松弛，不引用树标号定理。

任取根，排列顶点为 \(v_0,\ldots,v_m\) 的 BFS 序：同深度顶点连续；深度 \(d+1\) 的顶点按其父顶点在深度 \(d\) 的先后次序分组，每组内部任意排。记 \(i(v)\) 为顶点下标。

**先证各边端点下标之和两两不同。** 设 \(E_d\) 为连接深度 \(d,d+1\) 的边集，相应下标区间的右端点为 \(b_d,b_{d+1}\)。\(E_d\) 中所有和至多 \(b_d+b_{d+1}\)，而 \(E_{d+1}\) 中所有和至少
\[
(b_d+1)+(b_{d+1}+1)=b_d+b_{d+1}+2,
\]
故不同深度的边和分离。固定 \(d\)：若两条边的父顶点先后不同，父下标与子下标均按同一顺序严格增大，故和不同；若父顶点相同，子下标不同，和亦不同。

现在定义标签
\[
L(v)=\begin{cases}
i(v),&\depth(v)\text{ 为偶数},\\
2m-i(v),&\depth(v)\text{ 为奇数}.
\end{cases}
\]
同奇偶性的标签显然单射；跨奇偶性若相等，设两下标为 \(i,j\)，则 \(i+j=2m\)。由 \(i,j\le m\) 得 \(i=j=m\)，与不同顶点下标不同矛盾，故整体单射。

对一条边，设偶深度端点下标为 \(i\)，奇深度端点下标为 \(j\)。因 \(i\ne j\) 且均不超过 \(m\)，有 \(i+j\le2m-1\)，所以边差为
\[
(2m-j)-i=2m-(i+j).
\]
各边的 \(i+j\) 已证两两不同，故边差两两不同。所有标签位于 \([0,2m]\)。事实上 \(m\ge1\) 时奇深度顶点下标至少为 \(1\)，故最大标签至多 \(2m-1\)；\(m=0\) 时唯一顶点标签取 \(0\)。

此构造不保证标签恰为 \(0,\ldots,m\)，也不保证边差恰为 \(1,\ldots,m\)，因此不解决原来的优美标号猜想。

```lean
import Std

def rl (m i : Nat) (odd : Bool) : Nat :=
  match odd with
  | false => i
  | true => 2 * m - i

theorem rl_le {m i : Nat} {odd : Bool} (hi : i ≤ m) :
    rl m i odd ≤ 2 * m := by
  cases odd <;> simp [rl] <;> omega

theorem rl_injective {m i j : Nat} {oi oj : Bool}
    (hi : i ≤ m) (hj : j ≤ m) (hij : i ≠ j)
    (h : rl m i oi = rl m j oj) : False := by
  cases oi <;> cases oj <;> simp [rl] at h <;> omega

theorem rl_edge {m i j : Nat}
    (hi : i ≤ m) (hj : j ≤ m) (hij : i ≠ j) :
    i < 2 * m - j ∧ (2 * m - j) - i = 2 * m - (i + j) := by
  omega

#print axioms rl_le
#print axioms rl_injective
#print axioms rl_edge
```