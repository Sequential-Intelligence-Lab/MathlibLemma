import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Set.subsingleton_of_subset_singleton {s : Set α} {a : α}
    (h : s ⊆ {a}) : s.Subsingleton := by
  sorry
