import Std

/-- Caterpillar 构造中，奇数步从区间下方、偶数步从区间上方取标号时，
第 j 个新标号所处的位置。这里 D = R + 1 - L 是区间长度。 -/
theorem caterpillar_interval_update (L R D j : Int)
    (hD : D = R + 1 - L) :
    (L - 1) + (D - j + 1) = R + 1 - j ∧
      (R + 1) - (D - j + 1) = L + j - 1 := by
  constructor <;> omega

#print axioms caterpillar_interval_update
