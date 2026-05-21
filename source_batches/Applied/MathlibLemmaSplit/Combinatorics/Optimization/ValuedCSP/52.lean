import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Multiset.sum_image_eq_sum_erase_dups
    [AddCommMonoid β] (s : Multiset α) (f : α → β) :
    (s.eraseDups.map f).sum = (s.map f).sum := by
  sorry

/-! ### List lemmas -/
