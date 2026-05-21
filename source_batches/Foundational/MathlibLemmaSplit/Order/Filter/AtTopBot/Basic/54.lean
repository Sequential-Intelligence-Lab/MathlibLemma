import Mathlib

lemma Filter.map_atTop_eq_iff {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)]
    {f : α → β} :
    Filter.map f Filter.atTop = Filter.atTop ↔
      Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry
