### 问题现状与结果说明

“每棵有限非空树都有优美标号”即著名的**优美树猜想**（Ringel–Kotzig 猜想），目前仍为公开未解难题，因此无法给出原命题的完整证明。

下文给出不依赖任何树标号已有定理、对**所有**有限非空树成立的严格定量松弛：构造单射 $f: V(T)\to \{0,1,\dots,N\}$ 使所有边差两两不同，且满足
$$N = 2m - h - n_h + 1 \le 2m - \operatorname{diam}(T) \le 2m$$
（对 $m\ge 1$ 更有 $N\le 2m-1$）。其中“已知/已证”为上述 $N\le 2m$ 构造，“缺口”在于同奇偶相邻层区间之间预留了大小为 $n_{k-1}-1$ 的空位，导致总标号范围较 $m$ 多出 $\sum_{k=1}^{h-1}(n_k-1)=m-h-n_h+1$；当 $T$ 为路（$n_k=1$）或星（$h=1,n_1=m$）时，该构造自动退化为 $N=m$ 的优美标号。

---

### 定量松弛的构造与证明

**定理.** 设 $T=(V,E)$ 是有 $m\ge 0$ 条边的有限非空树，则存在单射 $f:V\to\{0,1,\dots,N\}$，满足 $N\le 2m$ 且 $\{|f(u)-f(v)| : uv\in E\}$ 恰含 $m$ 个互不相同的正整数。

**证明.**

**边界情形 $m=0$**：$T$ 仅含单顶点 $r$，令 $f(r)=0$，最大标号 $0=2m$，边集为空，结论显然成立。

**一般情形 $m\ge 1$**：任取 $T$ 的一条最长路的端点 $r$ 为根，令 $L_k=\{v\in V:\operatorname{dist}_T(r,v)=k\}$（$0\le k\le h$），其中 $h=\max_{v\in V}\operatorname{dist}_T(r,v)=\operatorname{diam}(T)\ge 1$。记 $n_k=|L_k|\ge 1$（$n_0=1$），前缀和 $S_k=\sum_{i=1}^k n_i$（$S_0=0,\,S_h=m$）。因 $T$ 为树，对每个 $k\ge 1$，每个 $v\in L_k$ 在 $L_{k-1}$ 中有唯一父节点 $p(v)$，且边集无交分解为 $E=\bigsqcup_{k=1}^h E_k$，其中 $E_k=\{p(v)v:v\in L_k\}$。

令 $N=2m-h-n_h+1$。由 $m=\sum_{k=1}^{h-1}n_k+n_h\ge (h-1)+n_h$ 得 $N\ge m\ge 1$；又由 $h,n_h\ge 1$ 得 $N\le 2m-h\le 2m-1<2m$。对每个 $0\le k\le h$ 定义闭整数区间 $I_k=[l_k,r_k]$：
- 若 $k=2j$ 为偶数：$r_{2j}=S_{2j}-j$，$l_{2j}=r_{2j}-n_{2j}+1$；
- 若 $k=2j+1$ 为奇数：$l_{2j+1}=N-S_{2j+1}+j+1$，$r_{2j+1}=l_{2j+1}+n_{2j+1}-1$。

逐步核查区间性质：
1. **区间长度**：对一切 $k$，$r_k-l_k=n_k-1$，故 $|I_k|=n_k=|L_k|$。
2. **同奇偶层间距**：显然 $l_0=r_0=0$，$r_1=N$。对 $j\ge 1$：
   - 当 $2j\le h$ 时，$l_{2j}-r_{2j-2}=(S_{2j}-j-n_{2j}+1)-(S_{2j-2}-j+1)=S_{2j-1}-S_{2j-2}=n_{2j-1}\ge 1$；
   - 当 $2j+1\le h$ 时，$l_{2j-1}-r_{2j+1}=(N-S_{2j-1}+j)-(N-S_{2j+1}+j+n_{2j+1})=S_{2j}-S_{2j-1}=n_{2j}\ge 1$。
3. **奇偶层分离**：记 $k_e=2\lfloor h/2\rfloor$、$k_o=2\lfloor(h-1)/2\rfloor+1$ 为不超过 $h$ 的最大偶、奇下标。
   - 若 $h=2q$（$q\ge 1$）：$r_{k_e}=m-q$，$l_{k_o}=(2m-2q-n_{2q}+1)-(m-n_{2q})+q=m-q+1$；
   - 若 $h=2q+1$（$q\ge 0$）：$r_{k_e}=m-n_{2q+1}-q$，$l_{k_o}=(2m-2q-n_{2q+1})-m+q+1=m-n_{2q+1}-q+1$。

   两种情形均有 $l_{k_o}=r_{k_e}+1$。于是
   $$0=l_0\le r_0<l_2\le\dots\le r_{k_e}<l_{k_o}\le\dots<l_1\le r_1=N.$$
   因此 $I_0,\dots,I_h$ 是 $\{0,\dots,N\}$ 的两两不交子集，且所有偶层标号严格小于所有奇层标号。

**逐层构造标号 $f$**：令 $f(r)=0$。按 $k=1,\dots,h$ 递推：
- 若 $k$ 为奇数，将 $L_k$ 排为 $v_1,\dots,v_{n_k}$ 使 $f(p(v_1))\le\dots\le f(p(v_{n_k}))$，令 $f(v_t)=r_k-(t-1)\in I_k$；
- 若 $k$ 为偶数，将 $L_k$ 排为 $v_1,\dots,v_{n_k}$ 使 $f(p(v_1))\ge\dots\ge f(p(v_{n_k}))$，令 $f(v_t)=l_k+(t-1)\in I_k$。

因每层 $L_k\to I_k$ 为双射且 $I_k$ 两两不交，$f:V\to\{0,\dots,N\}$ 是单射。

**验证边差两两不同**：
- **层内单调与范围**：
  - 若 $k$ 为奇数，对 $v_t\in L_k$ 有 $f(v_t)>f(p(v_t))$，边差为 $f(v_t)-f(p(v_t))$。当 $s<t$ 时 $f(v_s)>f(v_t)$ 且 $f(p(v_s))\le f(p(v_t))$，故 $f(v_s)-f(p(v_s))>f(v_t)-f(p(v_t))$，同层边差互异，且均落入 $[\Delta_k^{\min},\Delta_k^{\max}]=[l_k-r_{k-1},\,r_k-l_{k-1}]$。
  - 若 $k$ 为偶数，对 $v_t\in L_k$ 有 $f(p(v_t))>f(v_t)$，边差为 $f(p(v_t))-f(v_t)$。当 $s<t$ 时 $f(p(v_s))\ge f(p(v_t))$ 且 $f(v_s)<f(v_t)$，故 $f(p(v_s))-f(v_s)>f(p(v_t))-f(v_t)$，同层边差互异，且均落入 $[\Delta_k^{\min},\Delta_k^{\max}]=[l_{k-1}-r_k,\,r_{k-1}-l_k]$。
- **层间严格分离**：对一切 $2\le k\le h$：
  - 若 $k=2j$，$\Delta_{2j-1}^{\min}-\Delta_{2j}^{\max}=(l_{2j-1}-r_{2j-2})-(r_{2j-1}-l_{2j})=(l_{2j}-r_{2j-2})-(r_{2j-1}-l_{2j-1})=n_{2j-1}-(n_{2j-1}-1)=1$；
  - 若 $k=2j+1$，$\Delta_{2j}^{\min}-\Delta_{2j+1}^{\max}=(l_{2j-1}-r_{2j})-(r_{2j+1}-l_{2j})=(l_{2j-1}-r_{2j+1})-(r_{2j}-l_{2j})=n_{2j}-(n_{2j}-1)=1$。

由此 $\Delta_h^{\min}\le\Delta_h^{\max}<\Delta_{h-1}^{\min}\le\dots<\Delta_1^{\min}\le\Delta_1^{\max}$，不同 $E_k$ 的边差集合两两不交。结合各层内互异，全部 $m$ 条边的端点标号差两两不同。证毕。

---

### Lean 4.36.0 局部算术子引理（对应层间边差分离恒等式）

```lean
import Std
theorem level_diff_sep (l1 r1 l2 r0 n : Int)
    (h1 : r1 - l1 = n - 1) (h2 : l2 - r0 = n) :
    (l1 - r0) - (r1 - l2) = 1 := by
  omega
#print axioms level_diff_sep
```