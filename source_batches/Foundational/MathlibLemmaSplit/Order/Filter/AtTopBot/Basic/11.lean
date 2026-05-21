import Mathlib

lemma Filter.atTop_isBoundedUnder_le_iff {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atTop.IsBoundedUnder (· ≤ ·) f) ↔ ∃ b, ∀ a, f a ≤ b := by
  sorry
