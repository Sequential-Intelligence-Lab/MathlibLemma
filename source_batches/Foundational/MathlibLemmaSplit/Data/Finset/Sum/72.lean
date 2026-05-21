import Mathlib

lemma toLeft_product {α β γ} (u : Finset (α ⊕ β)) (v : Finset γ) :
    (u.product v).toLeft = u.toLeft.product v := by
  sorry
