import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Multiset.sum_filter_add_sum_filter_not
    [AddCommMonoid β] (s : Multiset α) (p : α → Prop) [DecidablePred p] (f : α → β) :
    (s.filter p).map f |>.sum +
      (s.filter fun a => ¬ p a).map f |>.sum =
      s.map f |>.sum := by
  sorry
