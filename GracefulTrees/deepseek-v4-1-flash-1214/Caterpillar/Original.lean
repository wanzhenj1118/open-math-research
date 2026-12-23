import Std

def good (M : Nat) (xs : List Nat) : Prop :=
  xs.Nodup ∧ xs.length = M + 1 ∧ ∀ x ∈ xs, x ≤ M

theorem nodup_map_succ :
    ∀ (xs : List Nat), xs.Nodup →
      (xs.map (fun x => x + 1)).Nodup
  | [], _ => by simp
  | a :: t, hnd => by
      rw [List.nodup_cons] at hnd
      rcases hnd with ⟨ha, ht⟩
      have hrec := nodup_map_succ t ht
      rw [List.map_cons, List.nodup_cons]
      constructor
      · intro hmem
        rcases List.mem_map.mp hmem with ⟨b, hb, hbeq⟩
        have hba : b = a := by omega
        exact ha (hba ▸ hb)
      · exact hrec

theorem zero_not_mem_map_succ (xs : List Nat) :
    0 ∉ xs.map (fun x => x + 1) := by
  intro hmem
  rcases List.mem_map.mp hmem with ⟨b, hb, hbeq⟩
  omega

theorem nodup_append_single (a : Nat) :
    ∀ (xs : List Nat), xs.Nodup → a ∉ xs →
      (xs ++ [a]).Nodup
  | [], _, _ => by simp
  | b :: t, hnd, hnot => by
      rw [List.nodup_cons] at hnd
      rcases hnd with ⟨hbt, ht⟩
      have hab : a ≠ b := by
        intro hEq
        exact hnot (by simp [hEq])
      have hat : a ∉ t := by
        intro hmem
        exact hnot (by simp [hmem])
      have hrec := nodup_append_single a t ht hat
      simp only [List.cons_append]
      rw [List.nodup_cons]
      constructor
      · intro hmem
        rcases List.mem_append.mp hmem with hmemt | hsing
        · exact hbt hmemt
        · simp only [List.mem_singleton] at hsing
          exact hab hsing.symm
      · exact hrec

theorem good_append_max {M : Nat} {xs : List Nat}
    (h : good M xs) :
    good (M + 1) (xs ++ [M + 1]) := by
  rcases h with ⟨hnd, hlen, hle⟩
  have hnot : M + 1 ∉ xs := by
    intro hmem
    have := hle (M + 1) hmem
    omega
  have hnd' := nodup_append_single (M + 1) xs hnd hnot
  refine ⟨hnd', ?_, ?_⟩
  · rw [List.length_append, hlen]
    simp
  · intro x hx
    simp only [List.mem_append, List.mem_singleton] at hx
    rcases hx with hx | rfl
    · have := hle x hx
      omega
    · omega

theorem good_shift_zero {M : Nat} {xs : List Nat}
    (h : good M xs) :
    good (M + 1) (0 :: xs.map (fun x => x + 1)) := by
  rcases h with ⟨hnd, hlen, hle⟩
  have hmapnd := nodup_map_succ xs hnd
  have h0 := zero_not_mem_map_succ xs
  refine ⟨?_, ?_, ?_⟩
  · rw [List.nodup_cons]
    exact ⟨h0, hmapnd⟩
  · simp [hlen]
  · intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hxmap
    · omega
    · rcases List.mem_map.mp hxmap with ⟨y, hy, hyx⟩
      have := hle y hy
      omega

#print axioms nodup_map_succ
#print axioms nodup_append_single
#print axioms good_append_max
#print axioms good_shift_zero
