import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.subset_iff {s t : Finset α} :
    s ⊆ t ↔ ∀ ⦃a⦄, a ∈ s → a ∈ t := by
  sorry
