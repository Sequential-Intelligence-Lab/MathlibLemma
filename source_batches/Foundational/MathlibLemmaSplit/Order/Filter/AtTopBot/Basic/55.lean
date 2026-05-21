import Mathlib

lemma Filter.map_atBot_eq_iff {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f : α → β} :
    Filter.map f Filter.atBot = Filter.atBot ↔
      Filter.Tendsto f Filter.atBot Filter.atBot := by
  sorry
