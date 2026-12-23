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
