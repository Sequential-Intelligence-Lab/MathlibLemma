import Mathlib

lemma toLeft_subset {α β} {u v : Finset (α ⊕ β)} :
    u ⊆ v → u.toLeft ⊆ v.toLeft := by
  intro h x hx
  rw [Finset.mem_toLeft] at hx⊢
  exact h hx
