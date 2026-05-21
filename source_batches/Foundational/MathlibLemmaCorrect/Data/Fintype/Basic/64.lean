import Mathlib

lemma Finite.exists_eq_card_fintype (α : Type*) [Finite α] :
    ∃ n, Fintype.card α = n := by
  classical
  obtain ⟨n, e⟩ := Finite.exists_equiv_fin α
  refine ⟨n, ?_⟩
  simpa using Fintype.card_congr e
