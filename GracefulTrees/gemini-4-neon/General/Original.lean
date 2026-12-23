import Std
theorem level_diff_sep (l1 r1 l2 r0 n : Int)
    (h1 : r1 - l1 = n - 1) (h2 : l2 - r0 = n) :
    (l1 - r0) - (r1 - l2) = 1 := by
  omega
#print axioms level_diff_sep
