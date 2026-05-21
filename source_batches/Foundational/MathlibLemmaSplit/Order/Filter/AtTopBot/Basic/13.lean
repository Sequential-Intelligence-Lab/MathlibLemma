import Mathlib

lemma Filter.atBot_isBoundedUnder_le_iff {α β} [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atBot.IsBoundedUnder (· ≤ ·) f) ↔ ∃ b, ∀ a, f a ≤ b := by
  sorry
