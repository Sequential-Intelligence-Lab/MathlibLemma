import Mathlib

lemma Filter.atBot_isBoundedUnder_ge_iff {α β} [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atBot.IsBoundedUnder (· ≥ ·) f) ↔ ∃ b, ∀ a, b ≤ f a := by
  sorry
