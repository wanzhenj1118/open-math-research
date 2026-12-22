import Std

def InA (a : Nat) : Prop :=
  a % 9 = 1 ∨ a % 9 = 3 ∨ a % 9 = 5 ∨ a % 9 = 8

def isD (n : Nat) : Bool :=
  [5,6,8,9,10,12,13,16,18,21,22,25,27,30,31,33,34,35,37,38].contains n

theorem offset : ∀ t : Fin 40,
    isD t.val = true → isD (t.val + 2) = true → isD (t.val - 2) = true →
    t.val = 8 ∨ t.val = 10 ∨ t.val = 33 ∨ t.val = 35 := by
  decide +kernel

theorem flips_ok :
    (∀ i : Nat, InA i ∨ InA (i + 1) ∨ InA (i + 2)) ∧
    (∀ a b : Nat, InA a → InA b → a < b → b ≤ 39 →
      ¬ (isD (b - a) = true ∧ isD (b - a + 2) = true ∧
         isD (b - a - 2) = true)) := by
  constructor
  · intro i
    unfold InA
    omega
  · intro a b ha hb hab hb39 h
    obtain ⟨h1, h2, h3⟩ := h
    have hlt : b - a < 40 := by omega
    have key : b - a = 8 ∨ b - a = 10 ∨ b - a = 33 ∨ b - a = 35 :=
      offset ⟨b - a, hlt⟩ h1 h2 h3
    unfold InA at ha hb
    omega

#print axioms flips_ok
