import Std

theorem alternating_pair_bounds {a b : Int} (hab : b < a) (hb : 0 < b) :
    0 < a - b ∧ a - b < a := by
  omega

theorem alternating_triple_bounds {a b c : Int} (hab : b < a) (hbc : c < b)
    (hc : 0 < c) : 0 < a - b + c ∧ a - b + c < a := by
  omega

#print axioms alternating_pair_bounds
#print axioms alternating_triple_bounds
