import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Set.subset_preimage_iff {f : α → β} {s : Set α} {t : Set β} :
    s ⊆ f ⁻¹' t ↔ f '' s ⊆ t := by
  sorry

/-! ### Fintype lemmas -/
