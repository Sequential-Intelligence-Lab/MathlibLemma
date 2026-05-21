import Mathlib

lemma Filter.tendsto_atTop_atTop_of_le_const {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} {c : β}
    (hf : Monotone f) (hc : ∀ a, c ≤ f a) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry
