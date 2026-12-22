import Std

def q17 (n : Nat) : Bool :=
  n == 1 || n == 2 || n == 4 || n == 8 ||
  n == 9 || n == 13 || n == 15 || n == 16

def col17 (a b : Fin 17) : Bool :=
  q17 ((a.val + 17 - b.val) % 17)

theorem paley17_no_mono_K4 :
    (∀ a b : Fin 17, col17 a b = col17 b a) ∧
    (∀ a b : Fin 17, a ≠ b →
      ∀ c : Fin 17, a ≠ c → b ≠ c →
        col17 a c = col17 a b → col17 b c = col17 a b →
      ∀ d : Fin 17, a ≠ d → b ≠ d → c ≠ d →
        col17 a d = col17 a b → col17 b d = col17 a b →
        col17 c d = col17 a b → False) := by
  constructor
  · decide +kernel
  · decide +kernel

#print axioms paley17_no_mono_K4
