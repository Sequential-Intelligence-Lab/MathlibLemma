import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.card_product_eq_mul (s : Finset α) (t : Finset β) :
    (s.product t).card = s.card * t.card := by
  sorry
