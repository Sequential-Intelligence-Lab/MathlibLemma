import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.sum_nonneg' [OrderedCancelAddCommMonoid β]
    (s : Finset α) (f : α → β) (h : ∀ x ∈ s, 0 ≤ f x) :
    0 ≤ s.sum f := by
  sorry
