import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Equiv.sum_comp_apply
    [AddCommMonoid β] (e : α ≃ α) (s : Finset α) (f : α → β) :
    s.sum (fun x => f (e x)) = (s.image e).sum f := by
  sorry
