import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_unionᵢ_monotone [Bornology α] {s : ι → Set α}
    (hmono : Monotone s) (hnonempty : ∃ i, IsBounded (s i)) :
    IsBounded (⋃ i, s i) := by
  sorry
