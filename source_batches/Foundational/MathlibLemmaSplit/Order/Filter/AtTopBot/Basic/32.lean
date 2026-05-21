import Mathlib

lemma Filter.atTop_coe_subtype_Icc {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {a b : α} (h : a ≤ b) :
    Filter.map (Subtype.val : Set.Icc a b → α) Filter.atTop = Filter.atTop := by
  sorry
