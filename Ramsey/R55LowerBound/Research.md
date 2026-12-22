# R(5,5) ≥ 43: an explicit colouring of K₄₂ with a hand proof

**Status.** This proves the checkpoint R(5,5) ≥ 43. It does not determine R(5,5). I ran neither the Python nor the Lean below, and the hand proof does not depend on them.

## The colouring

The vertices are 0,…,41. Let

- S = {1,2,3,4,7,11,14,15,17,19,20}
- T = {5,6,8,9,10,12,13,16,18,21}

These partition the nonzero distances mod 43. Let D = ±T mod 43 = {5,6,8,9,10,12,13,16,18,21,22,25,27,30,31,33,34,35,37,38}.

Let A = {a ∈ [0,39] : a mod 9 ∈ {1,3,5,8}} = {1,3,5,8,10,12,14,17,19,21,23,26,28,30,32,35,37,39}.

Colour ij (i<j) **blue** if j−i ∈ D, or if j = i+2 and i ∈ A (a "flipped" edge). Colour all other edges **red**.

**Theorem.** This colouring has no monochromatic K₅, so R(5,5) ≥ 43.

## Proof

### Step 0: gap method

First consider the unflipped circulant colouring on Z₄₃. Substitute y = 2x. Then S and T become, in the x-coordinate,

- S₀ = {1,2,7,10,12,13,14,16,18,20,21}
- T₀ = {3,4,5,6,8,9,11,15,17,19}

A 5-set is a cyclic sequence of five positive gaps with sum 43. Its ten distances are the five gaps and the five sums of cyclically adjacent gaps. So it is monochromatic in ±S₀ (or ±T₀) iff all ten of these numbers lie in that set. Write "row m" for the set of gaps allowed next to m. For consecutive gaps x,m,y, call the other two u,v, in cyclic order x,m,y,u,v. Then u+v must also lie in the set.

### Step 1: in the circulant, the only red K₅'s are {i,i+1,i+2,i+3,i+4} mod 43

±S₀ = {1,2,7,10,12,13,14,16,18,20,21,22,23,25,27,29,30,31,33,36,41,42}.

**A gap 1 occurs.** Row 1 is {1,12,13,20,21,22,29,30}.

*Neither neighbour is 1.* Requiring u+v in the set leaves:

| (x,y) | u+v | outcome |
|---|---|---|
| (12,12) | 18 | only 2+16, but 16+12 = 28 is bad |
| (12,20) | 10 | not a sum of two gaps |
| (13,13) | 16 | only 2+14, but 2+13 = 15 is bad |
| (13,22) | 7 | not a sum of two gaps |
| (20,20) | 2 | 1+1, giving (20,1,20,1,1), valid |

*Two adjacent 1's: x,1,1,y,z.* Here z+x = 41−y and z+y = 41−x must be in the set, so x,y ∈ {12,20,21,29}. Then z = 41−x−y ≥ 1 is one of 17, 9, 8, 1. Only 1 is allowed, which gives the same cyclic sequence.

**No 1, but a gap 2 occurs.** Row 2 is {10,12,14,16,18,20,21,23,25,27,29,31}, so x+y ≥ 20 and u+v ≤ 21.
- The possible sums u+v of two allowed adjacent gaps ≥2 are 12,14,16,18,20,21.
- So x+y ∈ {29,27,25,23,21,20}.
- The smallest odd x+y is 10+21 = 31, so x = y = 10 and {u,v} = {7,14}. But 7+10 = 17 is bad.

**No 1 or 2, but a gap 7 occurs.** Row 7 begins 7,13,14,16,…, and u+v ≥ 14 forces x+y ≤ 22.
- (7,7) gives u+v = 22 = 10+12, which puts 10 or 12 next to 7 on each side. But 7+10 = 17 is bad.
- (7,13) gives 16, which is not a sum of two gaps ≥7.
- (7,14) gives 15, which is bad.

**All gaps ≥ 10.** The sum is at least 50, which is impossible.

The surviving sequence is the orbit of {0,1,2,22,23}. Under y = 2x it becomes {0,2,4,1,3}, an interval. ∎

### Step 2: the circulant has no blue K₅

±T₀ = {3,4,5,6,8,9,11,15,17,19,24,26,28,32,34,35,37,38,39,40}. Every gap is at most 43−12 = 31. The rows are:

- 3: 3,5,6,8
- 4: 4,5,11,15,24,28
- 5: 3,4,6,19
- 6: 3,5,9,11,26,28
- 8: 3,9,11,24,26
- 9: 6,8,15,17,19,26,28
- 11: 4,6,8,15,17,24,26,28

Take m to be the minimum gap. Only pairs (x,y) with u+v ∈ ±T₀ and u+v ≥ 2m are listed. Here u ∈ row y and v ∈ row x.

- **m=3:**
  - (3,3): 34 is too large for row 3 + row 3.
  - (3,5): 32 needs u ≥ 24 in row 5, impossible.
  - (6,6): 28 is not in row 6 + row 6.
  - (6,8): 26 is not in row 8 + row 6.
  - (8,8): 24 is not in row 8 + row 8.
- **m=4:**
  - (4,11): 24 is not in row 11 + row 4.
  - (4,24): 11 needs v ∈ {4,5}, so u ∈ {7,6}, and neither can follow 24.
  - (5,15): 19 needs v=4,u=15 (15+15 = 30 is bad) or v=6,u=13 (bad).
  - (11,11): 17 is not in row 11 + row 11.
  - (15,15): 9 = 4+5, but 5+15 = 20 is bad.
- **m=5:** (6,6): 26 is not in row 6 + row 6.
- **m=6:**
  - (9,9): 19 is not in row 9 + row 9.
  - (9,11): 17 needs v=6,u=11 or v=8,u=9, and neither u is in row 11.
  - (11,11): 15 is not in row 11 + row 11.
- **m=8:** (9,9): 17 = 8+9, but 9+9 = 18 is bad.
- **m≥9:** the sum is at least 45.

Reversed pairs (y,x) follow by reflection. ∎

### Step 3: one flipped edge creates no blue K₅

Return to the y-coordinate. By translation, take the flipped edge to be {0,2}. The common D-neighbours of 0 and 2 are

{8,10,12} ∪ {18} ∪ {27} ∪ {33,35,37}.

- P = {8,10,12} and Q = {33,35,37} are D-independent, since their differences are 2 and 4.
- 18 has no D-neighbour in Q (differences 15,17,19).
- 27 has no D-neighbour in P (differences 19,17,15).

A D-triangle has at most one vertex in each of P and Q, so it contains 18 or 27.
- If it contains both, the third vertex misses one of them.
- If it contains exactly one, it has a vertex in each of P and Q, and 18 or 27 misses one of these.

So there is no triangle, and no blue K₅ has exactly one flipped edge. ∎

### Step 4: no blue K₅ contains two flipped edges

Flipped edges sharing a vertex would be {a,a+2,a+4}, but distance 4 is red and never flipped. So the two flipped edges are disjoint, {a,a+2} and {b,b+2} with a<b. No cross edge is flipped, for the same reason.

Put t = b−a. Then t−2, t, t+2 ∈ D. Inspecting D gives t ∈ {8,10,33,35}. This is excluded:

- **t = 8 or 10:** t ≡ ∓1 (mod 9), but no two of the residues 1,3,5,8 differ by ±1 mod 9.
- **t = 33:** a ≤ 6, so a ∈ {1,3,5} and b ∈ {34,36,38}, which is disjoint from A.
- **t = 35:** a ≤ 4, so a ∈ {1,3} and b ∈ {36,38}, which is disjoint from A. ∎

### Step 5: conclusion

Steps 2–4 exclude blue K₅'s. Flips only remove red edges, so by Step 1 a red K₅ would be {i,…,i+4} with 0 ≤ i ≤ 37, because vertex 42 is absent. Any three consecutive integers include one with residue 1, 3, 5 or 8 mod 9, so some a ∈ {i,i+1,i+2} lies in A. Then {a,a+2} is a blue edge inside the set, a contradiction. ∎

## Independent check (Python)

```python
from itertools import combinations
T={5,6,8,9,10,12,13,16,18,21}
def blue(i,j):                       # i<j
    d=j-i
    return min(d,43-d) in T or (d==2 and i%9 in (1,3,5,8))
bad=[c for c in combinations(range(42),5)
     if len({blue(i,j) for i,j in combinations(c,2)})==1]
print(len(bad))                      # the proof says 0
```

## Lean sublemma (combinatorial core of Steps 4 and 5)

`flips_ok` says that every window of three starts is hit, and that two flipped edges never have all their cross-differences in D.

```lean
import Std

def InA (a : Nat) : Prop :=
  a % 9 = 1 ∨ a % 9 = 3 ∨ a % 9 = 5 ∨ a % 9 = 8

def isD (n : Nat) : Bool :=
  [5,6,8,9,10,12,13,16,18,21,22,25,27,30,31,33,34,35,37,38].contains n

theorem offset : ∀ t : Fin 40,
    isD t.val = true → isD (t.val + 2) = true → isD (t.val - 2) = true →
    t.val = 8 ∨ t.val = 10 ∨ t.val = 33 ∨ t.val = 35 := by
  decide +kernel

theorem flips_ok :
    (∀ i : Nat, InA i ∨ InA (i + 1) ∨ InA (i + 2)) ∧
    (∀ a b : Nat, InA a → InA b → a < b → b ≤ 39 →
      ¬ (isD (b - a) = true ∧ isD (b - a + 2) = true ∧
         isD (b - a - 2) = true)) := by
  constructor
  · intro i
    unfold InA
    omega
  · intro a b ha hb hab hb39 h
    obtain ⟨h1, h2, h3⟩ := h
    have hlt : b - a < 40 := by omega
    have key : b - a = 8 ∨ b - a = 10 ∨ b - a = 33 ∨ b - a = 35 :=
      offset ⟨b - a, hlt⟩ h1 h2 h3
    unfold InA at ha hb
    omega

#print axioms flips_ok
```

## Prior work and what was derived here

- **Prior work:** The bound R(5,5) ≥ 43 is due to Exoo (1989). I recalled from that work the base circulant S₀ on 43 points and the strategy of deleting a vertex and then recolouring. Exoo repaired the colouring by computer search.
- **Derived here:** I worked out the gap-sequence proofs, the change of coordinate turning the bad K₅'s into intervals, the observation that distance-2 flips interact only at offsets 8 and 10 mod 43, and the periodic mod-9 repair. I do not claim novelty. The resulting colouring may be isomorphic to a known one.

## What is missing

Determining R(5,5) would need a matching upper bound, which I have not proved. Improving the lower bound to 44 would need a good colouring of K₄₃. The argument above does not give one. It uses the deleted vertex at the ends of the interval, where the wrap-around red intervals disappear and only the offsets 33 and 35 remain to be avoided. I have not determined whether flips at other distances could close the cycle.