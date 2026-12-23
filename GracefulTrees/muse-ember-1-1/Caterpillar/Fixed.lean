import Std

theorem caterpillar_interval_step (L U a : Int) (ha : 0 ≤ a) (hfit : a ≤ U - L) :
    ((U + 1) - L = U - L + 1) ∧
    (U - (L - 1) = U - L + 1) ∧
    (U - L = (U - L + 1) - 1) ∧
    ((U - a + 1) - L = (U - L + 1) - a) ∧
    (U - (L + a - 1) = (U - L + 1) - a) ∧
    ((U - a) - (L + 1) + 1 = (U - L + 1) - 1 - a) ∧
    ((U - 1) - (L + a) + 1 = (U - L + 1) - 1 - a) ∧
    (L + 1 ≤ U - a + 1) ∧
    (L + a - 1 ≤ U - 1) := by
  refine ⟨by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega⟩

#print axioms caterpillar_interval_step
