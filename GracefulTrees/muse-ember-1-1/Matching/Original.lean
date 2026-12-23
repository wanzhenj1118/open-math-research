import Std

def psi (N g : Nat) : Nat :=
  if g % 2 = 0 then g / 2 else N - 1 - g / 2

theorem psi_mixed (N a b : Nat) (ha : 2 * a < N) (hb : 2 * b + 1 < N) :
    psi N (2 * b + 1) - psi N (2 * a) = N - 1 - a - b := by
  have hodd : ¬ (2 * b + 1) % 2 = 0 := by omega
  have heven : (2 * a) % 2 = 0 := by omega
  have hdiv1 : (2 * b + 1) / 2 = b := by omega
  have hdiv2 : (2 * a) / 2 = a := by omega
  unfold psi
  rw [if_neg hodd, if_pos heven, hdiv1, hdiv2]
  omega

#print axioms psi_mixed
