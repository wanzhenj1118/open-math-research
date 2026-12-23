import Std
theorem edge_diff_id (m a b p q t : Int)
    (hab : a + b = m + 1) (hp : 0 ≤ p ∧ p < a) (hq : 0 ≤ q ∧ q < b)
    (ht : p + q = t - 1) :
    p < m - q ∧ (m - q) - p = m + 1 - t ∧ 1 ≤ m + 1 - t ∧ m + 1 - t ≤ m := by
  omega
#print axioms edge_diff_id
