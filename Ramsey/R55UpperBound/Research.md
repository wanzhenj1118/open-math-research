# Result and status

I did **not** reach the checkpoint R(5,5) ≤ 48. What I prove is:

- **Theorem A:** R(5,5) ≤ 50, using the attributed result R(4,5) = 25.
- **Theorem B:** strong structural constraints on any hypothetical 49-vertex counterexample. Given one further recalled literature fact, every local graph must have exactly 132 edges.
- **Theorem C:** an exact finite gluing problem whose negative solution would give R(5,5) ≤ 48. I have not carried out that computation.

**Conventions.** Edges are red or blue. An (s,t,n)-colouring is a colouring of K_n with no red K_s and no blue K_t. N(v) and M(v) are the red and blue neighbourhoods of v.

**Attributed inputs**
- R(3,5) = 14 and R(4,4) = 18 (Greenwood–Gleason 1955).
- R(4,5) = 25 (McKay–Radziszowski 1995, computer-assisted).

## Theorem A: R(5,5) ≤ 50

Take a (5,5,n)-colouring and a vertex v.

- N(v) contains no red K₄, since adding v would give a red K₅. It also contains no blue K₅. So |N(v)| ≤ R(4,5) − 1 = 24.
- By colour symmetry, |M(v)| ≤ 24.

Hence n = 1 + |N(v)| + |M(v)| ≤ 49. ∎

## Theorem B: structure of a (5,5,49)-colouring

Suppose such a colouring exists.

**B1. Both colours are 24-regular.** The two degrees at each vertex sum to 48 and each is at most 24.

**B2. Codegree windows.** Let c(u,v) be the number of common red neighbours.

*Red edge uv.*
- N(u)∩N(v) has no red K₃ and no blue K₅, so c ≤ 13.
- The c' = 23 − c vertices red to u and blue to v (other than v) have no red K₄ and no blue K₄, so 23 − c ≤ 17.
- Thus **6 ≤ c ≤ 13**.

*Blue edge uv.*
- The number of common blue neighbours is 49 − 2 − (48 − c) = c − 1.
- By colour symmetry this lies in [6,13], so **7 ≤ c ≤ 14**.

**B3. Exact local balance at every vertex.** Let e be the number of red edges inside N(v), and f the number of blue edges inside M(v). Then **e + f = 264**.

*Proof.*
- Summing red degrees over N(v): 24·24 = 24 + 2e + x, where x is the number of red edges between N(v) and M(v). So x = 552 − 2e.
- Summing red degrees over M(v): 24·24 = 2r + x, where r is the number of red edges inside M(v). So r = 12 + e.
- Therefore f = C(24,2) − r = 276 − 12 − e = 264 − e. ∎

Let E(4,5,24) be the maximum number of red edges in a (4,5,24)-colouring. N(v) is such a colouring, and so is M(v) with colours swapped. So at every vertex, one of the two local graphs has at least 132 edges in its K₄-free colour. In particular, **if E(4,5,24) ≤ 131 then R(5,5) ≤ 49.**

**B4. Near-conference matrix form.** Let S have entries +1 on red, −1 on blue and 0 on the diagonal. Then S𝟏 = 0.

- For a red edge there are 2c + 1 agreements and 46 − 2c disagreements among the other 47 vertices, so (S²)_{uv} = 4c − 45.
- For a blue edge there are 2c − 1 agreements and 48 − 2c disagreements, so (S²)_{uv} = 4c − 49.

Hence

 S² = 49I − J + 4D,

where D is symmetric with zero diagonal, D_{uv} = c − 11 on red edges and D_{uv} = c − 12 on blue edges. This gives:

- By B2, every off-diagonal entry of D lies in **{−5,…,2}**.
- From S𝟏 = 0, every row of D sums to 0.
- 49I − J + 4D is positive semidefinite, being S².
- The red part of row v of D sums to 2e − 264, and the blue part to 264 − 2e.

**B5. Conditional rigidity.** I recall from McKay–Radziszowski (1997) the computational result **E(4,5,24) = 132**. I have not verified it. Granting it, e ≤ 132 and f ≤ 132, so B3 forces e = f = 132 at every vertex. Then:

- All 98 local graphs are edge-extremal.
- D has zero row sums on each colour separately.
- There are exactly 49·132/3 = 2156 red triangles and 2156 blue triangles.

**Missing step for 49.** One must exclude this fully extremal configuration. B1–B5 alone do not: a conference graph on 49 vertices has D = 0 and satisfies all these numerical identities. The K₅ constraints must be used through the actual list of 132-edge (4,5,24)-graphs. I have no certified copy of that list here.

## Theorem C: a concrete reduction for 48

Suppose a (5,5,48)-colouring exists. The degrees at each vertex sum to 47 and are at most 24, so they are {23,24}. After possibly swapping colours, the set T of vertices of red degree 24 has |T| ≥ 24.

Since T has no blue K₅, it contains a red edge ab. (In fact it contains a red triangle, because 24 ≥ R(3,5).) Put

- K = N(a)∩N(b), with d = |K|
- X = N(a) \ (K∪{b})
- Y = N(b) \ (K∪{a})
- Z = the remaining vertices

Then:

- |X| = |Y| = 23 − d. Since |N(a)∪N(b)| = 48 − d, also |Z| = d.
- K has no red K₃ and no blue K₅, so d ≤ 13. X and Y have no monochromatic K₄, so 23 − d ≤ 17. Hence **6 ≤ d ≤ 13**.
- N(a) = {b}∪K∪X and N(b) = {a}∪K∪Y are both (4,5,24)-colourings and agree on K. In them, b and a respectively have red degree d.

**Gluing problem.** The inputs are:
- two (4,5,24)-colourings G and H;
- vertices b∈G and a∈H of equal red degree d∈[6,13];
- a colour-preserving isomorphism φ from the red neighbourhood of b in G to that of a in H.

Identify the two neighbourhoods via φ to form K. Introduce one Boolean variable for each X–Y pair, giving (23 − d)² variables, between 100 and 289. For each 5-set in K∪X∪Y meeting both X and Y, require that it is not monochromatic.

**Claim.** The satisfying assignments are exactly the (5,5)-colourings of {a,b}∪K∪X∪Y extending the data.

*Proof.* Check each kind of 5-set.
- A 5-set containing a, together with a vertex of X∪K∪{b} and a vertex of Y, sees both colours at a, so it is not monochromatic. The same holds for b with X and Y exchanged.
- The set {a}∪Q with Q⊂Y would, if monochromatic, be blue with Q a blue K₄ in Y. But Y lies in N(b) and is blue to a, and H, which contains a, has no blue K₅. So this cannot occur. The case {b}∪Q with Q⊂X is symmetric.
- The set {a}∪Q with Q⊂N(a) is not red because G has no red K₄. It is not blue because a is red to N(a). The case of b is symmetric.
- A 5-set inside K∪X or K∪Y lies in G or H. It is not blue because G and H have no blue K₅, and not red because they have no red K₄.
- The remaining 5-sets are exactly those constrained. ∎

**Consequence.** If every instance is unsatisfiable, then R(5,5) ≤ 48. Coverage is complete because T always contains a red edge. A checkable proof would consist of:
1. a certified complete catalogue of (4,5,24)-colourings;
2. all pairs (G,b), (H,a) and all isomorphisms φ, modulo automorphisms;
3. an UNSAT proof for each instance, or an extension argument over Z for any satisfiable one.

**Missing step for 48.** Items 1–3 have not been executed here. The catalogue has several hundred thousand graphs, and Angeltveit and McKay's published proof of R(5,5) ≤ 48 used very large-scale gluing of this general type. I therefore do not claim 48.

**An additional filter.** Goodman's count gives C(48,3) − ½·48·23·24 = 4048 monochromatic triangles. So the average over v of (red edges in N(v)) + (blue edges in M(v)) is 3·4048/48 = **253**. Granting E(4,5,24) = 132, some vertex has a 23-vertex local graph with at least 121 edges in its K₄-free colour.

## Prior versus potentially new

- **Prior work:** all the Ramsey values used, Theorem A, the triangle-count method, E(4,5,24) = 132, and the gluing strategy.
- **Derived here, novelty not claimed:** the pointwise identity e + f = 264 and the bounded-deviation form S² = 49I − J + 4D with entries of D in {−5,…,2}. These are elementary and may well be known.

## Lean: the step from R(4,5) ≤ 25 to R(5,5) ≤ 50

The hypothesis `H` is R(4,5) ≤ 25 in both colour orientations. Cliques are represented as sublists with pairwise constant colour. I have not compiled this code.

```lean
import Std

def Mono {V : Type} (c : V → V → Bool) (b : Bool) (K : List V) : Prop :=
  K.Pairwise (fun x y => c x y = b)

theorem filter_split {V : Type} (p : V → Bool) (S : List V) :
    (S.filter p).length + (S.filter (fun x => !p x)).length = S.length := by
  induction S with
  | nil => rfl
  | cons a S ih =>
    cases h : p a <;> simp [List.filter_cons, h] <;> omega

theorem ramsey_step {V : Type} (c : V → V → Bool)
    (H : ∀ (b : Bool) (L : List V), L.Nodup → 25 ≤ L.length →
      (∃ K : List V, K.Sublist L ∧ K.length = 4 ∧ Mono c b K) ∨
      (∃ K : List V, K.Sublist L ∧ K.length = 5 ∧ Mono c (!b) K))
    (L : List V) (hn : L.Nodup) (hL : 50 ≤ L.length) :
    ∃ (b : Bool) (K : List V), K.Sublist L ∧ K.length = 5 ∧ Mono c b K := by
  cases L with
  | nil => simp at hL
  | cons v T =>
    have hT : T.Nodup := (List.nodup_cons.mp hn).2
    have hlen : 49 ≤ T.length := by
      simp only [List.length_cons] at hL
      omega
    have key : ∀ (b : Bool) (p : V → Bool),
        (∀ x, p x = true → c v x = b) → 25 ≤ (T.filter p).length →
        ∃ (b : Bool) (K : List V),
          K.Sublist (v :: T) ∧ K.length = 5 ∧ Mono c b K := by
      intro b p hp hb
      have hsub : (T.filter p).Sublist T := by
        first
          | exact List.filter_sublist
          | exact List.filter_sublist _
      have hnd : (T.filter p).Nodup := List.Pairwise.sublist hsub hT
      rcases H b _ hnd hb with ⟨K, hs, hl, hm⟩ | ⟨K, hs, hl, hm⟩
      · refine ⟨b, v :: K, List.cons_sublist_cons.mpr (hs.trans hsub), ?_, ?_⟩
        · simp [hl]
        · unfold Mono
          exact List.pairwise_cons.mpr
            ⟨fun x hx => hp x (List.mem_filter.mp (hs.subset hx)).2, hm⟩
      · exact ⟨!b, K, List.Sublist.cons _ (hs.trans hsub), hl, hm⟩
    have hs := filter_split (c v) T
    by_cases h : 25 ≤ (T.filter (c v)).length
    · exact key true (c v) (fun x hx => hx) h
    · exact key false (fun x => !c v x) (fun x hx => by simpa using hx)
        (by omega)

#print axioms ramsey_step
```

## Conclusion

The bound proved here is **R(5,5) ≤ 50**, given R(4,5) = 25. The checkpoint 48 is **not** established. The missing part is the certified gluing computation in Theorem C. For the intermediate bound 49, what is missing is the exclusion of the all-132-edge configuration in B5.