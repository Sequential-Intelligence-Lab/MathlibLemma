import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.ssubset_iff_of_subset {s t : Finset α} (h : s ⊆ t) :
    s ⊂ t ↔ s ⊆ t ∧ ∃ a ∈ t, a ∉ s := by
  sorry
