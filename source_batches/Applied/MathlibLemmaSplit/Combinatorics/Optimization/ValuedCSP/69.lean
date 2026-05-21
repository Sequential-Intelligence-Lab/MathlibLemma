import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Multiset.sum_nonneg' [OrderedCancelAddCommMonoid β]
    (s : Multiset α) (f : α → β) (h : ∀ x ∈ s, 0 ≤ f x) :
    0 ≤ (s.map f).sum := by
  sorry
