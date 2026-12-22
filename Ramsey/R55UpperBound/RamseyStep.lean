import Std

def Mono {V : Type} (c : V → V → Bool) (b : Bool) (K : List V) : Prop :=
  K.Pairwise (fun x y => c x y = b)

theorem filter_split {V : Type} (p : V → Bool) (S : List V) :
    (S.filter p).length + (S.filter (fun x => !p x)).length = S.length := by
  induction S with
  | nil => rfl
  | cons a S ih =>
    cases h : p a <;> simp [List.filter_cons, h] <;> omega

theorem ramsey_step {V : Type} (c : V → V → Bool)
    (H : ∀ (b : Bool) (L : List V), L.Nodup → 25 ≤ L.length →
      (∃ K : List V, K.Sublist L ∧ K.length = 4 ∧ Mono c b K) ∨
      (∃ K : List V, K.Sublist L ∧ K.length = 5 ∧ Mono c (!b) K))
    (L : List V) (hn : L.Nodup) (hL : 50 ≤ L.length) :
    ∃ (b : Bool) (K : List V), K.Sublist L ∧ K.length = 5 ∧ Mono c b K := by
  cases L with
  | nil => simp at hL
  | cons v T =>
    have hT : T.Nodup := (List.nodup_cons.mp hn).2
    have hlen : 49 ≤ T.length := by
      simp only [List.length_cons] at hL
      omega
    have key : ∀ (b : Bool) (p : V → Bool),
        (∀ x, p x = true → c v x = b) → 25 ≤ (T.filter p).length →
        ∃ (b : Bool) (K : List V),
          K.Sublist (v :: T) ∧ K.length = 5 ∧ Mono c b K := by
      intro b p hp hb
      have hsub : (T.filter p).Sublist T := by
        first
          | exact List.filter_sublist
          | exact List.filter_sublist _
      have hnd : (T.filter p).Nodup := List.Pairwise.sublist hsub hT
      rcases H b _ hnd hb with ⟨K, hs, hl, hm⟩ | ⟨K, hs, hl, hm⟩
      · refine ⟨b, v :: K, List.cons_sublist_cons.mpr (hs.trans hsub), ?_, ?_⟩
        · simp [hl]
        · unfold Mono
          exact List.pairwise_cons.mpr
            ⟨fun x hx => hp x (List.mem_filter.mp (hs.subset hx)).2, hm⟩
      · exact ⟨!b, K, List.Sublist.cons _ (hs.trans hsub), hl, hm⟩
    have hs := filter_split (c v) T
    by_cases h : 25 ≤ (T.filter (c v)).length
    · exact key true (c v) (fun x hx => hx) h
    · exact key false (fun x => !c v x) (fun x hx => by simpa using hx)
        (by omega)

#print axioms ramsey_step
