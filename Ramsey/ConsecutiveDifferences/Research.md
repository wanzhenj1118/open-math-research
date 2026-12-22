**Status.** I prove the t=4 case in full. I also prove the case a=b=3 for every t ≥ 10¹², and a block-averaged version for all parameters. I do not solve the general problem.

## 1. Reformulation

Fix t and put d_s = R(s,t) − R(s−1,t). The question asks whether d_a ≤ d_{b+1} for 3 ≤ a ≤ b ≤ t−1. This is equivalent to d_3 ≤ d_4 ≤ … ≤ d_t, that is, to local convexity:

(C_a) 2R(a,t) ≤ R(a+1,t) + R(a−1,t), for 3 ≤ a ≤ t−1.

The cases b=a are exactly (C_a), and chaining them gives every other case.

## 2. Checkpoint: t=4

The only case is a=b=3, which says 2R(3,4) ≤ R(4,4) + R(2,4).

**R(2,4)=4.** Either some edge is red, or everything is blue.

**R(3,3) ≤ 6.** A vertex of K₆ has three incident edges of one colour, say to x, y, z. Either an edge among x, y, z has that colour, giving a triangle, or xyz is a triangle of the other colour.

**R(3,4) ≤ 9.** Suppose K₉ is coloured with no red K₃ and no blue K₄.
- Each red degree is at most 3. A red neighbourhood is entirely blue, so four red neighbours would form a blue K₄.
- Each blue degree is at most 5. Six blue neighbours would contain a red K₃, or a blue K₃ that extends to a blue K₄.
- The two degrees sum to 8, so every red degree is exactly 3.
- The red degree sum is then 27, which is odd. This is a contradiction.

**R(4,4) ≥ 18.** On Z₁₇, colour xy red iff x−y ∈ Q = {1,2,4,8,9,13,15,16}, the nonzero squares. Since −1 = 16 ∈ Q, this is well defined.
- Suppose there is a red K₄. Translate and multiply by a suitable square, both of which preserve colours, so that it contains 0 and 1.
- The other two vertices x satisfy x ∈ Q and x−1 ∈ Q. Checking the eight elements of Q leaves x ∈ {2, 9, 16}.
- The differences among these are 7, 7 and 14, and none is in Q. So no two of them are joined in red, a contradiction.
- Multiplication by the nonsquare 3 swaps the colours, so there is no blue K₄ either.

Hence 2R(3,4) ≤ 18 < 18 + 4 ≤ R(4,4) + R(2,4). **The t=4 case is proved.** ∎

## 3. The case a=b=3 for all t ≥ 10¹²

**Claim.** R(4,t) ≥ 2R(3,t) − R(2,t) for every t ≥ 10¹².

**Step 1: it suffices that R(4,t) ≥ t².** The neighbourhood recursion gives R(3,t) ≤ R(3,t−1) + R(2,t) = R(3,t−1) + t. With R(3,2)=3, this yields R(3,t) ≤ t(t+1)/2. Therefore 2R(3,t) − R(2,t) ≤ t(t+1) − t = t².

**Step 2: R(4,t) > t².** I use the asymmetric Lovász Local Lemma as a standard tool. Let n=t², L=ln t and p=3L/t, and take the random graph G(n,p). The bad events are:
- A_S: the 4-set S is a clique. Its probability is p⁶.
- B_T: the t-set T is independent. Its probability is at most exp(−p·t(t−1)/2) = exp(−1.5(t−1)L).

Events are dependent only if their vertex sets share a pair.
- Each A_S depends on at most 6·C(n,2) ≤ 3n² other A-events.
- Each B_T depends on at most C(t,2)·C(n,2) ≤ t²n²/4 A-events.
- Every event depends on at most N = C(n,t) ≤ (en/t)^t = (et)^t B-events.

Assign weight x = 8p⁶ to the A-events and y = 1/N to the B-events. Use (1−y)^N ≥ 1/4, and 1−x ≥ e^{−2x} for x ≤ 1/2.

*Condition for A.* We need p⁶ ≤ x(1−x)^{3n²}(1−y)^N. The right side is at least 8p⁶·e^{−6n²x}·(1/4). So it suffices that 6n²x = 34992·L⁶/t² ≤ ln 2, which clearly holds for t ≥ 10¹².

*Condition for B.* We need P(B_T) ≤ y(1−x)^{t²n²/4}(1−y)^N. Since 2x·t²n²/4 = 4p⁶t⁶ = 2916L⁶, it suffices that

1.5(t−1)L ≥ t(L+1) + ln 4 + 2916L⁶.

At t=10¹² we have L≈27.63. Then 0.5tL − t − 1.5L − ln 4 ≈ 1.28·10¹³, while 2916L⁶ ≈ 1.3·10¹². The inequality persists for larger t, because L⁶/t is decreasing for L>6 while 0.5L−1 increases.

So with positive probability no bad event occurs. This gives a K₄-free graph on t² vertices with no independent t-set. ∎

## 4. A block inequality for all a, b, t

**Proposition.** For all a ≥ 2, b ≥ 1, t ≥ 2,

d_{b+1} + d_{b+2} + … + d_{b+a−1} ≥ d_2 + d_3 + … + d_a = R(a,t) − 1.

*Proof.* Let f(s) = R(s+1,t) − 1.
- Take extremal colourings on f(p) and f(q) vertices, with no red K_{p+1} and no red K_{q+1} respectively, and neither with a blue K_t.
- Colour all edges between them red. Red cliques then have size at most p+q, and each blue clique lies in one part.
- So f(p+q) ≥ f(p) + f(q). Put p=b−1 and q=a−1, and telescope. ∎

**Consequences.**
- Some j in [b+1, b+a−1] has d_j ≥ (R(a,t)−1)/(a−1). This is the average of the first a−1 differences.
- For a=3, max(d_{b+1}, d_{b+2}) ≥ (d_3 + t − 1)/2. So among any two consecutive later differences, one exceeds half of d_3.
- Taking a=2 gives d_{b+1} ≥ t−1 pointwise.

So the convexity inequality holds in block-summed form, compared with the initial block. The proposition does not give d_a ≤ d_{b+1} individually.

## 5. Where the argument stops

**(i) a=b=3, all t.** We need a K₄-free graph on 2R(3,t)−t−1 vertices with independence number below t. Here is a doubling attempt.
- Let G be an extremal triangle-free graph on R(3,t)−1 vertices with α(G)<t, and orient its edges.
- Take copies V and V′ of G. Join u to v′ iff u=v or u→v.
- *The result H is K₄-free.* Each copy is triangle-free, so a K₄ must be u,v,x′,y′ with uv and xy edges of G. Then x and y both lie in N[u]∩N[v] = {u,v}, which forces both u→v and v→u, a contradiction.
- An independent set of H is a pair of disjoint independent sets A, B of G in which every edge between them is oriented from B to A.

**Exact missing step:** find an extremal G with an orientation in which every such "one-way" pair has |A|+|B| ≤ t−1. This would even give R(4,t) ≥ 2R(3,t)−1. It would also suffice to destroy all larger pairs by deleting at most t−1 vertices of H. I cannot prove that either is always possible.

**(ii) a=b=4, large t.** The method of Section 3 gives R(5,t) ≥ c(t/log t)³. The elementary upper bound on 2R(4,t) has order t³. The method therefore fails by logarithmic factors, and for larger fixed a the gap is polynomial.

**(iii) a<b.** Even for a=3 and fixed b ≥ 4, one needs a pointwise bound d_{b+1} ≥ R(3,t)−t. Large lower bounds on R(b+1,t) do not supply this, because they do not control the single difference R(b+1,t) − R(b,t). Section 4 controls only sums of differences.

## 6. Prior work and possible novelty

- **Prior or standard:** the bounds in Section 2, the neighbourhood recursion, the Local Lemma method for R(4,t) (Spencer, with stronger bounds known), and the join construction giving superadditivity. Stronger versions of the join inequality exist in the literature.
- **Possibly new, but simple and unchecked against the literature:** the reduction of a=b=3 to R(4,t) ≥ t² with an explicit threshold, the block form of the convexity question, and the oriented-doubling criterion in 5(i).

## 7. Lean sublemma

This formalizes the key lower-bound step in Section 2: the Z₁₇ colouring is symmetric and has no monochromatic K₄, so R(4,4) ≥ 18. It uses kernel evaluation, not `native_decide`. I had no tools here, so I have not compiled it.

```lean
import Std

def q17 (n : Nat) : Bool :=
  n == 1 || n == 2 || n == 4 || n == 8 ||
  n == 9 || n == 13 || n == 15 || n == 16

def col17 (a b : Fin 17) : Bool :=
  q17 ((a.val + 17 - b.val) % 17)

theorem paley17_no_mono_K4 :
    (∀ a b : Fin 17, col17 a b = col17 b a) ∧
    (∀ a b : Fin 17, a ≠ b →
      ∀ c : Fin 17, a ≠ c → b ≠ c →
        col17 a c = col17 a b → col17 b c = col17 a b →
      ∀ d : Fin 17, a ≠ d → b ≠ d → c ≠ d →
        col17 a d = col17 a b → col17 b d = col17 a b →
        col17 c d = col17 a b → False) := by
  constructor
  · decide +kernel
  · decide +kernel

#print axioms paley17_no_mono_K4
```