import Mathlib

lemma Filter.atBot_le_atBot_iff {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f g : α → α} :
    Filter.map f Filter.atBot ≤ Filter.map g Filter.atBot ↔
      ∀ s ∈ Filter.atBot, g ⁻¹' s ∈ Filter.map f Filter.atBot := by
  sorry
