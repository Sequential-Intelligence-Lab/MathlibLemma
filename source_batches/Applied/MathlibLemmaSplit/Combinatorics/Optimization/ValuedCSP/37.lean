import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.sum_erase_add {β} [AddCommMonoid β]
    (s : Finset α) {a : α} (ha : a ∈ s) (f : α → β) :
    s.erase a |>.sum f + f a = s.sum f := by
  sorry
