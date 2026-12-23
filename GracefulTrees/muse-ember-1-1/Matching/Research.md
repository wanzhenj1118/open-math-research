设 $T$ 有 $m$ 条边，完美匹配为 $M$。顶点数为偶数，记
\[
N=|M|=\frac{m+1}{2},\qquad m=2N-1 .
\]
若 $N=1$，直接标号 $0,1$。下设 $N\ge 2$。

取一条使所有顶点距其至多 $2$ 的路径
$S=s_1\cdots s_k$。由树中到 $S$ 的路径唯一性，
距 $S$ 为 $2$ 的顶点只有朝向 $S$ 的邻居，故是叶；
距 $S$ 为 $1$ 的顶点 $y$ 邻居除唯一 $s_i$ 外只能是其
距 $S$ 为 $2$ 的子叶。

叶只能与唯一邻居匹配。于是：每个 $y$ 至多有一个
距 $S$ 为 $2$ 的子叶；若有，记为 $x$，则 $yx\in M$；
若无，则 $y$ 为叶且 $s_iy\in M$，故每个 $s_i$ 至多有
一个这种叶 $y$。若 $s_i$ 没有这种叶，它的匹配伙伴
不能是已与子叶匹配的 $y$，只能是相邻的 $s_{i\pm1}$。
因此脊柱顶点被分成两类块：与叶匹配的单点块，
和沿脊柱相邻匹配的二点块，按顺序排成路径。

将 $M$ 的每条边收缩，得到树 $T_c$，恰有 $N$ 个顶点、
$N-1$ 条边；其边与 $T$ 的非匹配边一一对应。
脊柱块在 $T_c$ 中仍成一条路径；每对 $(y,x)$ 收缩后
只通过边 $s_iy$ 接到含 $s_i$ 的块，是这条路径的叶。
故 $T_c$ 是毛毛虫树。引用已知结论，$T_c$ 有优美标号
\[
h:V(T_c)\to\{0,\dots,N-1\},
\]
边差恰为 $1,\dots,N-1$。

定义置换 $\psi$：
\[
\psi(2a)=a,\qquad \psi(2b+1)=N-1-b .
\]
偶数映到前半段、奇数映到后半段，故 $\psi$ 是双射。
取 $g=\psi^{-1}\circ h$。直接验算得：若 $g,g'$ 同奇偶，
$|\psi(g)-\psi(g')|=|g-g'|/2$；若异奇偶，写
$g=2a,g'=2b+1$，则
\[
|\psi(g)-\psi(g')|=N-1-a-b=\frac{m-(g+g')}2 .
\]

给 $T_c$ 任取二部着色 $c$，给 $T$ 任取二部着色
$X/Y$。对收缩点 $s$ 令翻转位
$\mathrm{fl}(s)=c(s)\oplus (g(s)\bmod 2)$。
$M$ 中与 $s$ 对应的边两端分别在 $X,Y$；若
$\mathrm{fl}(s)=0$，给 $X,Y$ 端标号 $g(s),m-g(s)$；
若为 $1$，交换。当 $g(s)$ 取遍 $0,\dots,N-1$ 时，
这些互补数对划分 $\{0,\dots,m\}$，故得单射标号 $f$。

匹配边差为 $m-2g(s)$，当 $g(s)=0,\dots,N-1$ 时恰为
$m,m-2,\dots,1$。

非匹配边对应 $T_c$ 的边 $st$。$c(s)\ne c(t)$，故
$\mathrm{fl}(s)=\mathrm{fl}(t)$ 当且仅当 $g(s),g(t)$
异奇偶。若翻转位相等，该边差为 $m-g(s)-g(t)$；
若不等，差为 $|g(s)-g(t)|$。两种情形恰与上面
$\psi$ 恒等式对应，边差都是 $2|h(s)-h(t)|$。
$h$ 优美给出这些值恰为 $2,4,\dots,2N-2=m-1$。

于是 $f$ 的边差恰为 $1,\dots,m$，即优美标号。证毕。

```lean
import Std

def psi (N g : Nat) : Nat :=
  if g % 2 = 0 then g / 2 else N - 1 - g / 2

theorem psi_mixed (N a b : Nat) (ha : 2 * a < N) (hb : 2 * b + 1 < N) :
    psi N (2 * b + 1) - psi N (2 * a) = N - 1 - a - b := by
  have hodd : ¬ (2 * b + 1) % 2 = 0 := by omega
  have heven : (2 * a) % 2 = 0 := by omega
  have hdiv1 : (2 * b + 1) / 2 = b := by omega
  have hdiv2 : (2 * a) / 2 = a := by omega
  unfold psi
  rw [if_neg hodd, if_pos heven, hdiv1, hdiv2]
  omega

#print axioms psi_mixed
```