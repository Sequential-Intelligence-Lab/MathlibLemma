import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_Union_of_mono_subtype [Bornology α] {s : ι → Set α} {t : Set ι}
    (hmono : ∀ ⦃i j⦄, i ∈ t → j ∈ t → i ≠ j → Disjoint (s i) (s j))
    (hfin : (⋃ i ∈ t, s i).Finite) :
    IsBounded (⋃ i ∈ t, s i) := by
  sorry
