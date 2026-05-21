import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Set.preimage_subset_preimage_iff {f : α → β} {s t : Set β} :
    f ⁻¹' s ⊆ f ⁻¹' t ↔ s ∩ Set.range f ⊆ t := by
  sorry
