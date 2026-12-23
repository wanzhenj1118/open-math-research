记树 \(T\) 有 \(m\) 条边，因而有 \(m+1\) 个顶点。把顶点单射到 \(\{0,\dots ,m\}\) 等价于用这些数各一次。

### 1. 毛毛虫树的标准表示

由定义，存在路径
\[
P=(v_0,v_1,\dots ,v_k)\qquad(k\ge 0),
\]
使所有顶点到 \(P\) 的距离至多为 \(1\)。对任意不在 \(P\) 上的顶点 \(x\)，它必与某个 \(v_i\) 相邻且度为 \(1\)：否则若 \(x\) 还有异于 \(v_i\) 的邻点 \(y\)，则因树中无圈，\(y\) 到 \(P\) 的距离至少为 \(2\)，矛盾。因此整棵树由脊柱 \(P\) 以及挂在 \(v_i\) 上的 \(l_i\ge 0\) 片叶子组成，且
\[
m=k+\sum_{i=0}^{k}l_i.
\]
这里允许 \(k=0\)（包括星形树及单点树）以及某些乃至全部 \(l_i=0\)（路径）。

### 2. 两个保优美性的扩张操作

设当前已标号的树有 \(e\) 条边，标号集合恰为
\[
\{0,1,\dots ,e\},
\]
且已经出现的边差恰为 \(1,\dots ,e\)。称这样的标号为 \(e\)-优美的。

现在给当前树添加一个挂在新叶位置上的顶点，即只增加一条边。

- **操作 A：** 若被连接顶点当前标号为 \(0\)，则给新顶点标号 \(e+1\)。  
  旧标号不变；新边差为 \(e+1\)，旧边差不变，标号集合变成 \(\{0,\dots ,e+1\}\)。

- **操作 B：** 若被连接顶点当前标号为 \(e\)，则把全部旧标号加 \(1\)，并给新顶点标号 \(0\)。  
  旧边差不变；被连接顶点的新标号为 \(e+1\)，故新边差为 \(e+1\)；标号集合仍恰为 \(\{0,\dots ,e+1\}\)。

两种操作都保持归纳不变量。注意 \(e=0\) 时 \(0=e\)，选操作 A 即可。

### 3. 对任意参数的构造

输入脊柱长度 \(k\ge 0\) 和叶子数 \(l_0,\dots ,l_k\ge 0\)。

1. 先只放置 \(v_0\)，令 \(e=0\)，标号 \(f(v_0)=0\)。
2. 对 \(v_0\) 的 \(l_0\) 片叶子逐一使用操作 A。每次 \(v_0\) 仍保持标号 \(0\)，故可重复。
3. 对 \(i=0,1,\dots ,k-1\) 依次执行：
   - 若 \(i\) 为偶数，此时 \(v_i\) 的标号为 \(0\)，用操作 A 添加脊柱顶点 \(v_{i+1}\)；
   - 若 \(i\) 为奇数，此时 \(v_i\) 的标号为当前最大标号 \(e\)，用操作 B 添加 \(v_{i+1}\)；
   - 随后给 \(v_{i+1}\) 挂上它的 \(l_{i+1}\) 片叶子：若 \(i+1\) 为偶数，则 \(v_{i+1}\) 标号为 \(0\)，重复使用操作 A；若 \(i+1\) 为奇数，则 \(v_{i+1}\) 为当前最大标号，重复使用操作 B。

等价地，可写成：

```text
e ← 0; f(v0) ← 0
重复 l0 次：对 v0 使用 A
for i = 0,...,k-1:
    若 i 偶：对 vi 使用 A 得到 v_{i+1}
    若 i 奇：对 vi 使用 B 得到 v_{i+1}
    若 i+1 偶：对其新顶点 v_{i+1} 重复 l_{i+1} 次 A
    若 i+1 奇：对其新顶点 v_{i+1} 重复 l_{i+1} 次 B
```

### 4. 归纳核对

设处理完 \(v_i\) 及其全部叶子后当前边数为 \(e\)，则始终有：

\[
f(v_i)=
\begin{cases}
0,&i\ \text{为偶数},\\
e,&i\ \text{为奇数}.
\end{cases}
\]

初始 \(i=0\) 时成立。若 \(i\) 偶，用 A 得到最大标号的 \(v_{i+1}\)，其后用 B 挂叶子时 \(v_{i+1}\) 始终是最大标号；若 \(i\) 奇，用 B 得到标号 \(0\) 的 \(v_{i+1}\)，其后用 A 挂叶子时 \(v_{i+1}\) 始终为 \(0\)。故归纳成立，且与各 \(l_i\) 的大小无关。

过程结束时一共增加
\[
l_0+\sum_{i=0}^{k-1}(1+l_{i+1})
 =k+\sum_{i=0}^{k}l_i=m
\]
条边。每一步新边的边差恰为当时的“旧边数 \(+1\)”，所以全部边差依次恰为
\[
1,2,\dots ,m,
\]
且顶点标号恰为 \(0,1,\dots ,m\) 各一次。于是得到优美标号。

### 5. 边界情形

- \(m=0\)：单顶点取路径 \(k=0,l_0=0\)，标号 \(0\)，边差集合为空，结论成立。
- \(k=0\)：即星形树，\(v_0\) 标号 \(0\)，叶子依次标号 \(1,\dots ,m\)。
- 某些 \(l_i=0\)：相应“挂叶子”循环为空；添加脊柱边仍使 \(i\) 的奇偶性翻转，归纳不受影响。
- 全部 \(l_i=0\)：即路径，上述过程同样给出标号，例如前三步产生 \(1,2,0,3\) 的典型交替模式。
- 端点叶子数为 \(0\) 或脊柱端点本身度为 \(1\) 均无需额外处理。

因此每棵毛毛虫树都有优美标号。

```lean
import Std

def good (M : Nat) (xs : List Nat) : Prop :=
  xs.Nodup ∧ xs.length = M + 1 ∧ ∀ x ∈ xs, x ≤ M

theorem nodup_map_succ :
    ∀ (xs : List Nat), xs.Nodup →
      (xs.map (fun x => x + 1)).Nodup
  | [], _ => by simp
  | a :: t, hnd => by
      rw [List.nodup_cons] at hnd
      rcases hnd with ⟨ha, ht⟩
      have hrec := nodup_map_succ t ht
      rw [List.map_cons, List.nodup_cons]
      constructor
      · intro hmem
        rcases List.mem_map.mp hmem with ⟨b, hb, hbeq⟩
        have hba : b = a := by omega
        exact ha (hba ▸ hb)
      · exact hrec

theorem zero_not_mem_map_succ (xs : List Nat) :
    0 ∉ xs.map (fun x => x + 1) := by
  intro hmem
  rcases List.mem_map.mp hmem with ⟨b, hb, hbeq⟩
  omega

theorem nodup_append_single (a : Nat) :
    ∀ (xs : List Nat), xs.Nodup → a ∉ xs →
      (xs ++ [a]).Nodup
  | [], _, _ => by simp
  | b :: t, hnd, hnot => by
      rw [List.nodup_cons] at hnd
      rcases hnd with ⟨hbt, ht⟩
      have hab : a ≠ b := by
        intro hEq
        exact hnot (by simp [hEq])
      have hat : a ∉ t := by
        intro hmem
        exact hnot (by simp [hmem])
      have hrec := nodup_append_single a t ht hat
      simp only [List.cons_append]
      rw [List.nodup_cons]
      constructor
      · intro hmem
        rcases List.mem_append.mp hmem with hmemt | hsing
        · exact hbt hmemt
        · simp only [List.mem_singleton] at hsing
          exact hab hsing.symm
      · exact hrec

theorem good_append_max {M : Nat} {xs : List Nat}
    (h : good M xs) :
    good (M + 1) (xs ++ [M + 1]) := by
  rcases h with ⟨hnd, hlen, hle⟩
  have hnot : M + 1 ∉ xs := by
    intro hmem
    have := hle (M + 1) hmem
    omega
  have hnd' := nodup_append_single (M + 1) xs hnd hnot
  refine ⟨hnd', ?_, ?_⟩
  · rw [List.length_append, hlen]
    simp
  · intro x hx
    simp only [List.mem_append, List.mem_singleton] at hx
    rcases hx with hx | rfl
    · have := hle x hx
      omega
    · omega

theorem good_shift_zero {M : Nat} {xs : List Nat}
    (h : good M xs) :
    good (M + 1) (0 :: xs.map (fun x => x + 1)) := by
  rcases h with ⟨hnd, hlen, hle⟩
  have hmapnd := nodup_map_succ xs hnd
  have h0 := zero_not_mem_map_succ xs
  refine ⟨?_, ?_, ?_⟩
  · rw [List.nodup_cons]
    exact ⟨h0, hmapnd⟩
  · simp [hlen]
  · intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hxmap
    · omega
    · rcases List.mem_map.mp hxmap with ⟨y, hy, hyx⟩
      have := hle y hy
      omega

#print axioms nodup_map_succ
#print axioms nodup_append_single
#print axioms good_append_max
#print axioms good_shift_zero
```