import Mathlib

lemma Filter.atTop_isBoundedUnder_ge_iff {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atTop.IsBoundedUnder (· ≥ ·) f) ↔ ∃ b, ∀ a, b ≤ f a := by
  sorry
