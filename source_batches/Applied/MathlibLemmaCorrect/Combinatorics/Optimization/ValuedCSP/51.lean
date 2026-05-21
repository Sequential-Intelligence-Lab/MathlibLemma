import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Multiset.sum_add_distrib' [AddCommMonoid β]
    (s : Multiset α) (f g : α → β) :
    (s.map fun x => f x + g x).sum = (s.map f).sum + (s.map g).sum := by
  sorry
