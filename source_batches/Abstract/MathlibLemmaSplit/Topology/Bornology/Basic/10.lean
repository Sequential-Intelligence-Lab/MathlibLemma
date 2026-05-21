import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_sum_iff [Bornology α] [Bornology β] [Bornology (Sum α β)]
    {s : Set (Sum α β)} :
    IsBounded s ↔
      IsBounded (Sum.inl ⁻¹' s : Set α) ∧ IsBounded (Sum.inr ⁻¹' s : Set β) := by
  sorry
