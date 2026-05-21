import Mathlib

lemma toRight_product {α β γ} (u : Finset (α ⊕ β)) (v : Finset γ) :
    (u.product v).toRight = u.toRight.product v := by
  sorry
