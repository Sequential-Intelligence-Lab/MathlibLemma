import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.sum_image_eq_sum_preimage
    [DecidableEq β] [AddCommMonoid γ] (s : Finset α) (f : α → β) (g : β → γ) :
    (s.image f).sum g = s.sum (fun a => g (f a)) := by
  sorry
