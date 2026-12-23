import Std

namespace GracefulLobster

def baseDiffs : List Nat :=
  [(5 : Nat) - 0, (5 : Nat) - 1, (4 : Nat) - 1,
   (5 : Nat) - 3, (3 : Nat) - 2]

theorem baseDiffs_eq : baseDiffs = [5, 4, 3, 2, 1] := rfl

theorem baseDiffs_nodup : baseDiffs.Nodup := by
  simp [baseDiffs]

theorem appended_labels_spec (m k : Nat) :
    (∀ t : Nat, 1 ≤ t → t ≤ k → m < m + t) ∧
    (∀ s t : Nat, 1 ≤ s → s ≤ k → 1 ≤ t → t ≤ k →
      m + s = m + t → s = t) := by
  constructor
  · intro t ht htk
    omega
  · intro s t hs hsk ht htk hEq
    omega

#print axioms baseDiffs_nodup
#print axioms appended_labels_spec

end GracefulLobster
