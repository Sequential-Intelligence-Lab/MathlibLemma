import Mathlib

lemma Filter.tendsto_atTop_atTop_of_const_le {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} {c : β}
    (hf : Monotone f) (hc : ∀ a, f a ≤ c → False) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry
