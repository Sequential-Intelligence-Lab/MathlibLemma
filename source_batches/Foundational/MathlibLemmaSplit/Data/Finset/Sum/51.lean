import Mathlib

lemma toLeft_eq_toLeft_iff {α β} {u v : Finset (α ⊕ β)} :
    u.toLeft = v.toLeft ↔ ∀ a, .inl a ∈ u ↔ .inl a ∈ v := by
  sorry
