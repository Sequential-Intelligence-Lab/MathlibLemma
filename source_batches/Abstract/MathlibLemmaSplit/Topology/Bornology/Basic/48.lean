import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_Inter_heterogeneous [Bornology α]
    {s : ι → Set α} (hnonempty : (⋂ i, s i).Nonempty) :
    IsBounded (⋂ i, s i) → ∀ i, IsBounded (s i) := by
  sorry
