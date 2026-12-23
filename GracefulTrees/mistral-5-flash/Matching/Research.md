设 \(T\) 有完美匹配 \(M\)。顶点数为偶数，记 \(n=2k\)，故
\[
m=n-1=2k-1,\qquad |M|=k .
\]
以下只引用题目允许的“所有毛毛虫树都有优美标号”。

### 1. 收缩完美匹配，得到一棵毛毛虫

把每条匹配边收缩成一个顶点，记所得图为 \(Q\)。它有 \(k\) 个顶点、\(k-1\) 条边且连通，所以 \(Q\) 是树。每个 \(x\in V(Q)\) 对应 \(T\) 中的一对相邻顶点 \(x^0,x^1\)；每条商边 \(e=xy\) 唯一对应一条非匹配原边 \(x^{a_e}y^{b_e}\)。

取 \(T\) 的龙虾主干 \(P\)。将 \(P\) 投影到 \(Q\)，并删去连续重复，所得为路径 \(R\)；若出现非连续重复，则相应匹配边会与 \(P\) 的一段构成环，不可能。这里 \(R\) 允许只有一个顶点。

我们证明 \(Q\) 中每个顶点距 \(R\) 至多 \(1\)。投影一条长度为 \(t\) 的 \(T\)-路径，至多产生 \(t\) 次商图中的边移动，因此对 \(X=\{x^0,x^1\}\)，
\[
d_Q(X,R)\le d_T(x^i,P)\le2\qquad(i=0,1). \tag{1}
\]
若 \(d_Q(X,R)>2\)，立得矛盾。若等于 \(2\)，则由 (1)，从 \(x^0,x^1\) 到 \(P\) 的最短路都恰好长度 \(2\)，且两条边都必须是非匹配边；否则投影后无法在两步内走完商图中的距离 \(2\)。于是得到投影路径
\[
X-Y_i-Z_i,\qquad Z_i\in R,\quad d_Q(Y_i,R)=1\qquad(i=0,1).
\]
两条首边不能投影到同一条商边，因为每条商边只有一条原边代表，而它只接触 \(x^0,x^1\) 中的一个；故 \(Y_0\ne Y_1\)。这样 \(X\) 就有两个不同的邻点更靠近连通路径 \(R\)，它们到 \(R\) 的路与 \(R\) 中的路会合成环，与 \(Q\) 是树矛盾。

所以 \(d_Q(X,R)\le1\)，即 **\(Q\) 是毛毛虫**。

### 2. 把 \(Q\) 的优美标号提升到 \(T\)

由所允许的结论，取 \(Q\) 的优美标号
\[
h:V(Q)\longrightarrow\{0,\ldots,k-1\}.
\)（\(k=1\) 时取 \(h=0\)，条件空真。）对每个 \(x\in V(Q)\)，定义一对标签
\[
A_x=2h(x),\qquad B_x=2k-1-2h(x).
\]
当 \(x\) 遍历 \(Q\) 时，\(A_x\) 恰好遍历所有偶数
\[
0,2,\ldots,2k-2,
\]
而 \(B_x\) 恰好遍历所有奇数
\[
1,3,\ldots,2k-1.
\]
故把每对 \(A_x,B_x\) 分配给 \(x^0,x^1\)，就得到 \(T\) 到 \(\{0,\ldots,2k-1\}=\{0,\ldots,m\}\) 的双射。

还需适当选择每对内部是否交换 \(A_x,B_x\)。任取 \(Q\) 的根，固定根对的方向，再按根树逐层处理：到达一个子对时，只选择是否交换该子对，使连接父对、子对的原边两端**同为 \(A\) 类或同为 \(B\) 类**。父对方向 thereafter 不再改变，所以已处理的边不受影响；因 \(Q\) 无环，这能处理所有商边。

现在检查边差：

* **匹配边。** 其差为
  \[
  D_x=|A_x-B_x|=|2k-1-4h(x)|,
  \]
  必为奇数。若 \(D_x=D_y\)，则或者 \(h(x)=h(y)\)，或者
  \[
  2k-1=2\bigl(h(x)+h(y)\bigr),
  \]
  后者因奇偶性不可能。故这 \(k\) 个差互不相同；它们又都属于恰好含 \(k\) 个奇数的集合 \(\{1,3,\ldots,2k-1\}\)，所以恰好遍历其中所有奇数。

* **非匹配边。** 由上述方向选择，其两端同为 \(A\) 类或同为 \(B\) 类，对应商边 \(xy\) 的差均为
  \[
  |A_x-A_y|=|B_x-B_y|=2|h(x)-h(y)|.
  \]
  因为 \(h\) 是 \(Q\) 的优美标号，这些差恰好遍历
  \[
  2,4,\ldots,2k-2.
  \]

奇数差与偶数差合起来恰为 \(1,2,\ldots,2k-1=m\)，各出现一次。因此所得标号就是 \(T\) 的优美标号。\(k=1\) 时构造退化为 \(K_2\) 的标号 \(0,1\)，同样成立。$\blacksquare$

```lean
import Std

namespace LobsterLift

/-- 提升构造中的偶数标签 A_h = 2h。 -/
def evenLab (h : ℤ) : ℤ := 2 * h

/-- 提升构造中的奇数标签 B_h = 2k-1-2h。 -/
def oddLab (k h : ℤ) : ℤ := 2 * k - 1 - 2 * h

theorem evenLab_add_oddLab (k h : ℤ) :
    evenLab h + oddLab k h = 2 * k - 1 := by
  dsimp [evenLab, oddLab]
  omega

/-- 同为 A 类时，有向边差放大两倍。 -/
theorem evenLab_sub (x y : ℤ) :
    evenLab x - evenLab y = 2 * (x - y) := by
  dsimp [evenLab]
  omega

/-- 同为 B 类时，也有相同的绝对差放大两倍。 -/
theorem oddLab_sub (k x y : ℤ) :
    oddLab k x - oddLab k y = 2 * (y - x) := by
  dsimp [oddLab]
  omega

theorem evenLab_bounds {k h : ℤ} (hk : 0 < k)
    (hh0 : 0 ≤ h) (hh1 : h < k) :
    0 ≤ evenLab h ∧ evenLab h ≤ 2 * k - 1 := by
  constructor
  · dsimp [evenLab]
    omega
  · dsimp [evenLab]
    omega

theorem oddLab_bounds {k h : ℤ} (hk : 0 < k)
    (hh0 : 0 ≤ h) (hh1 : h < k) :
    0 ≤ oddLab k h ∧ oddLab k h ≤ 2 * k - 1 := by
  constructor
  · dsimp [oddLab]
    omega
  · dsimp [oddLab]
    omega

theorem oddLab_is_odd (k h : ℤ) :
    ∃ t : ℤ, oddLab k h = 2 * t + 1 := by
  refine ⟨k - h - 1, ?_⟩
  dsimp [oddLab]
  omega

end LobsterLift

#print axioms LobsterLift.evenLab_add_oddLab
#print axioms LobsterLift.evenLab_sub
#print axioms LobsterLift.oddLab_sub
#print axioms LobsterLift.evenLab_bounds
#print axioms LobsterLift.oddLab_bounds
#print axioms LobsterLift.oddLab_is_odd
```