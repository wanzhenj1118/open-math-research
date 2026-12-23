import Std

theorem match_diff_inj (n x y : Int)
    (h : (2 * n - 1 - 4 * x).natAbs = (2 * n - 1 - 4 * y).natAbs) : x = y := by
  omega

#print axioms match_diff_inj
