import Mathlib

lemma Filter.atTop_le_atTop_iff {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f g : α → α} :
    Filter.map f Filter.atTop ≤ Filter.map g Filter.atTop ↔
      ∀ s ∈ Filter.atTop, g ⁻¹' s ∈ Filter.map f Filter.atTop := by
  sorry
