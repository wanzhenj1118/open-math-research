import Std

theorem key_diffs (k i : Nat) (hi : i < k) :
    (8 - 0 = 8 ∧ 8 - 1 = 7 ∧ 8 - 2 = 6 ∧ 7 - 2 = 5 ∧
      3 - 1 = 2 ∧ 6 - 3 = 3 ∧ 5 - 1 = 4 ∧ 5 - 4 = 1) ∧
    9 ≤ 9 + i ∧ 9 + i ≤ k + 8 := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩ <;> omega

#print axioms key_diffs
