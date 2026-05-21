import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Multiset.subset_iff {s t : Multiset α} :
    s ≤ t ↔ ∀ ⦃a⦄, a ∈ s → a ∈ t := by
  sorry
