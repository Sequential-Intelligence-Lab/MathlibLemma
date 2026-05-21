import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.sum_eq_zero_of_nonneg_of_le
    [OrderedCancelAddCommMonoid β]
    (s : Finset α) (f : α → β)
    (hnn : ∀ x ∈ s, 0 ≤ f x)
    (hle : s.sum f ≤ 0) :
    s.sum f = 0 := by
  sorry

/-! ### Probability-like / averaging lemmas (without explicit prob structures) -/
