import Mathlib

lemma Filter.atBot_coe_subtype_Icc {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {a b : α} (h : b ≤ a) :
    Filter.map (Subtype.val : Set.Icc b a → α) Filter.atBot = Filter.atBot := by
  sorry
