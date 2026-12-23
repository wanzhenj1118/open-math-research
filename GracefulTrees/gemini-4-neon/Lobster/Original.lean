import Std

theorem alpha_glue_diff (m Pj P1 Q1 R1 pj fx fy : Int)
    (h1 : m + 1 = P1 + Q1 + R1) (h2 : P1 = Pj + pj) :
    (m + 1 - Q1 - pj + fy) - (Pj + fx) = R1 + (fy - fx) := by
  omega

#print axioms alpha_glue_diff
