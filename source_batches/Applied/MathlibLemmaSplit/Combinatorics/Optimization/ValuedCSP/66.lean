import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.sum_le_sum_of_nonneg
    [OrderedCancelAddCommMonoid β]
    (s : Finset α) {f g : α → β}
    (hfg : ∀ x ∈ s, f x ≤ g x)
    (hgnn : ∀ x ∈ s, 0 ≤ g x) :
    s.sum f ≤ s.sum g := by
  sorry
