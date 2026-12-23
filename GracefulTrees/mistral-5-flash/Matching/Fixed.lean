import Std

namespace LobsterLift

/-- 提升构造中的偶数标签 A_h = 2h。 -/
def evenLab (h : Int) : Int := 2 * h

/-- 提升构造中的奇数标签 B_h = 2k-1-2h。 -/
def oddLab (k h : Int) : Int := 2 * k - 1 - 2 * h

theorem evenLab_add_oddLab (k h : Int) :
    evenLab h + oddLab k h = 2 * k - 1 := by
  dsimp [evenLab, oddLab]
  omega

/-- 同为 A 类时，有向边差放大两倍。 -/
theorem evenLab_sub (x y : Int) :
    evenLab x - evenLab y = 2 * (x - y) := by
  dsimp [evenLab]
  omega

/-- 同为 B 类时，也有相同的绝对差放大两倍。 -/
theorem oddLab_sub (k x y : Int) :
    oddLab k x - oddLab k y = 2 * (y - x) := by
  dsimp [oddLab]
  omega

theorem evenLab_bounds {k h : Int} (hk : 0 < k)
    (hh0 : 0 ≤ h) (hh1 : h < k) :
    0 ≤ evenLab h ∧ evenLab h ≤ 2 * k - 1 := by
  constructor
  · dsimp [evenLab]
    omega
  · dsimp [evenLab]
    omega

theorem oddLab_bounds {k h : Int} (hk : 0 < k)
    (hh0 : 0 ≤ h) (hh1 : h < k) :
    0 ≤ oddLab k h ∧ oddLab k h ≤ 2 * k - 1 := by
  constructor
  · dsimp [oddLab]
    omega
  · dsimp [oddLab]
    omega

theorem oddLab_is_odd (k h : Int) :
    ∃ t : Int, oddLab k h = 2 * t + 1 := by
  refine ⟨k - h - 1, ?_⟩
  dsimp [oddLab]
  omega

end LobsterLift

#print axioms LobsterLift.evenLab_add_oddLab
#print axioms LobsterLift.evenLab_sub
#print axioms LobsterLift.oddLab_sub
#print axioms LobsterLift.evenLab_bounds
#print axioms LobsterLift.oddLab_bounds
#print axioms LobsterLift.oddLab_is_odd
