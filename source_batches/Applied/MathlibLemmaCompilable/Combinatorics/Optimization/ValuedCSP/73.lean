import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Set.subset_antisymm_iff {s t : Set α} :
    s ⊆ t ∧ t ⊆ s ↔ s = t := by
  sorry
